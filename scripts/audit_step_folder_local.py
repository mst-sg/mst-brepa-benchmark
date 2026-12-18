#!/usr/bin/env python3
"""
100% Offline Local STEP (ISO-10303-21) Folder Inspector & Duplicate Pre-Auditor.

Zero uploads. Zero third-party dependencies (Python 3.9+ stdlib only).
Scans a local folder of .step / .stp files to extract:
  - ISO-10303-21 schema (AP203 / AP214 / AP242) and originating CAD system
  - Analytical B-Rep entity counts (solids, faces, planes, cylinders, cones, tori, B-splines)
  - Exact byte duplicates (SHA-256)
  - Topological-signature duplicate candidates (different filenames/exports with matching B-Rep topology)

Usage:
  python3 scripts/audit_step_folder_local.py /path/to/step_folder
  python3 scripts/audit_step_folder_local.py /path/to/step_folder --out report.json
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import time
from collections import defaultdict
from pathlib import Path
from typing import Any

ENTITY_KEYS = (
    "MANIFOLD_SOLID_BREP",
    "CLOSED_SHELL",
    "OPEN_SHELL",
    "ADVANCED_FACE",
    "PLANE",
    "CYLINDRICAL_SURFACE",
    "CONICAL_SURFACE",
    "TOROIDAL_SURFACE",
    "SPHERICAL_SURFACE",
    "B_SPLINE_SURFACE",
    "B_SPLINE_SURFACE_WITH_KNOTS",
    "EDGE_CURVE",
    "CIRCLE",
    "LINE",
    "NEXT_ASSEMBLY_USAGE_OCCURRENCE",
)

ENTITY_RE = re.compile(r"=\s*(" + "|".join(ENTITY_KEYS) + r")\s*\(")
SCHEMA_RE = re.compile(r"FILE_SCHEMA\s*\(\s*\(\s*'([^']+)'", re.IGNORECASE | re.DOTALL)
NAME_RE = re.compile(r"FILE_NAME\s*\((.*?)\)\s*;", re.IGNORECASE | re.DOTALL)
QUOTED_RE = re.compile(r"'((?:[^']|'')*)'")


def detect_cad_origin(header_text: str) -> str:
    h = header_text.lower()
    checks = [
        ("SOLIDWORKS", ("solidworks", "swx")),
        ("CATIA", ("catia", "dassault systemes")),
        ("Siemens NX", ("siemens", "unigraphics", "nx ")),
        ("PTC Creo / ProE", ("creo", "pro/engineer", "ptc")),
        ("Autodesk Inventor", ("inventor",)),
        ("Autodesk Fusion", ("fusion 360", "autodesk fusion")),
        ("Onshape", ("onshape",)),
        ("FreeCAD / OpenCASCADE", ("opencascade", "freecad")),
        ("Rhino", ("rhinoceros", "rhino")),
    ]
    for label, needles in checks:
        if any(n in h for n in needles):
            return label
    return "Unknown / Generic STEP"


def inspect_step_file(path: Path) -> dict[str, Any]:
    raw = path.read_bytes()
    sha256 = hashlib.sha256(raw).hexdigest()
    text = raw.decode("latin-1", errors="ignore")

    data_idx = text.find("DATA;")
    header = text[:data_idx] if data_idx != -1 else text[:4096]

    schema_m = SCHEMA_RE.search(header)
    schema = schema_m.group(1).strip() if schema_m else "UNKNOWN"

    origin_fields: list[str] = []
    name_m = NAME_RE.search(header)
    if name_m:
        origin_fields = [s.replace("''", "'").strip() for s in QUOTED_RE.findall(name_m.group(1))]
    origin_raw = " | ".join(f for f in origin_fields[4:7] if f)
    cad_system = detect_cad_origin(origin_raw or header)

    counts = {k: 0 for k in ENTITY_KEYS}
    for m in ENTITY_RE.finditer(text):
        counts[m.group(1)] += 1

    bspline_total = counts["B_SPLINE_SURFACE"] + counts["B_SPLINE_SURFACE_WITH_KNOTS"]
    is_assembly = counts["NEXT_ASSEMBLY_USAGE_OCCURRENCE"] > 0 or counts["MANIFOLD_SOLID_BREP"] > 1

    # Order- and filename-independent topological histogram signature
    sig_tuple = (
        counts["MANIFOLD_SOLID_BREP"],
        counts["ADVANCED_FACE"],
        counts["PLANE"],
        counts["CYLINDRICAL_SURFACE"],
        counts["CONICAL_SURFACE"],
        counts["TOROIDAL_SURFACE"],
        counts["SPHERICAL_SURFACE"],
        bspline_total,
        counts["CIRCLE"],
        counts["EDGE_CURVE"],
    )
    topo_sig = hashlib.sha1(json.dumps(sig_tuple).encode("ascii")).hexdigest()[:12]

    return {
        "file": str(path),
        "filename": path.name,
        "size_bytes": len(raw),
        "sha256": sha256,
        "schema": schema,
        "cad_system": cad_system,
        "is_assembly": is_assembly,
        "solids": counts["MANIFOLD_SOLID_BREP"],
        "faces": counts["ADVANCED_FACE"],
        "planes": counts["PLANE"],
        "cylinders": counts["CYLINDRICAL_SURFACE"],
        "cones": counts["CONICAL_SURFACE"],
        "tori": counts["TOROIDAL_SURFACE"],
        "spheres": counts["SPHERICAL_SURFACE"],
        "bspline_surfaces": bspline_total,
        "edges": counts["EDGE_CURVE"],
        "circles": counts["CIRCLE"],
        "assembly_occurrences": counts["NEXT_ASSEMBLY_USAGE_OCCURRENCE"],
        "topo_signature": topo_sig,
    }


def audit_folder(folder: Path, cost_per_duplicate_usd: int = 1500) -> dict[str, Any]:
    t0 = time.perf_counter()
    step_files = sorted(
        p for p in folder.rglob("*") if p.is_file() and p.suffix.lower() in (".step", ".stp")
    )

    records = [inspect_step_file(p) for p in step_files]

    by_sha: dict[str, list[dict[str, Any]]] = defaultdict(list)
    by_topo: dict[str, list[dict[str, Any]]] = defaultdict(list)
    cad_systems: dict[str, int] = defaultdict(int)

    for r in records:
        by_sha[r["sha256"]].append(r)
        if r["faces"] > 0:
            by_topo[r["topo_signature"]].append(r)
        cad_systems[r["cad_system"]] += 1

    exact_clusters = [
        {
            "sha256": sha[:16],
            "count": len(items),
            "files": [i["filename"] for i in items],
            "faces": items[0]["faces"],
        }
        for sha, items in by_sha.items()
        if len(items) > 1
    ]

    topo_clusters = []
    for sig, items in by_topo.items():
        if len(items) > 1:
            unique_shas = {i["sha256"] for i in items}
            topo_clusters.append(
                {
                    "topo_signature": sig,
                    "count": len(items),
                    "distinct_byte_hashes": len(unique_shas),
                    "faces": items[0]["faces"],
                    "cylinders": items[0]["cylinders"],
                    "planes": items[0]["planes"],
                    "files": [i["filename"] for i in items],
                }
            )
    topo_clusters.sort(key=lambda c: (-c["count"], -c["faces"]))

    redundant_exact = sum(c["count"] - 1 for c in exact_clusters)
    redundant_topo = sum(c["count"] - 1 for c in topo_clusters)
    elapsed_ms = round((time.perf_counter() - t0) * 1000.0, 2)

    return {
        "mode": "offline_local_topological_pre_audit",
        "network_calls": 0,
        "scanned_folder": str(folder.resolve()),
        "total_step_files": len(records),
        "elapsed_ms": elapsed_ms,
        "cad_systems": dict(sorted(cad_systems.items(), key=lambda kv: -kv[1])),
        "exact_duplicate_clusters": len(exact_clusters),
        "exact_redundant_files": redundant_exact,
        "topological_duplicate_clusters": len(topo_clusters),
        "topological_redundant_candidates": redundant_topo,
        "estimated_duplication_rate_pct": round((redundant_topo / len(records) * 100.0), 2) if records else 0.0,
        "estimated_annual_savings_usd": redundant_topo * cost_per_duplicate_usd,
        "cost_per_duplicate_usd": cost_per_duplicate_usd,
        "exact_clusters": exact_clusters,
        "topological_clusters": topo_clusters,
        "files": records,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="100% offline STEP folder topological inspector & duplicate pre-auditor (zero upload)."
    )
    parser.add_argument("folder", help="Local directory containing .step / .stp files")
    parser.add_argument("--out", help="Optional path to write full JSON report")
    parser.add_argument(
        "--cost-per-dup",
        type=int,
        default=1500,
        help="Estimated annual enterprise cost per redundant PDM part number in USD (default: 1500)",
    )
    args = parser.parse_args()

    folder = Path(args.folder)
    if not folder.is_dir():
        print(f"Error: directory not found: {folder}", file=sys.stderr)
        return 2

    report = audit_folder(folder, cost_per_duplicate_usd=args.cost_per_dup)

    print(f"\n=== MST-BRepA Offline Local STEP Audit (0 network calls) ===")
    print(f"Folder:           {report['scanned_folder']}")
    print(f"STEP files found: {report['total_step_files']}  (scanned in {report['elapsed_ms']} ms)")
    print(f"CAD Origins:      {report['cad_systems']}")
    print(
        f"Exact duplicates: {report['exact_redundant_files']} redundant files across {report['exact_duplicate_clusters']} clusters"
    )
    print(
        f"Topo candidates:  {report['topological_redundant_candidates']} redundant candidates "
        f"({report['estimated_duplication_rate_pct']}%) across {report['topological_duplicate_clusters']} clusters"
    )
    if report["topological_redundant_candidates"] > 0:
        print(
            f"Est. PDM savings: ${report['estimated_annual_savings_usd']:,} "
            f"(at ${report['cost_per_duplicate_usd']:,} / redundant part number)"
        )

    if report["topological_clusters"]:
        print("\nTop Duplicate-Candidate Clusters:")
        for c in report["topological_clusters"][:10]:
            print(
                f"  - [{c['topo_signature']}] {c['count']} files "
                f"(faces={c['faces']}, cyl={c['cylinders']}, planes={c['planes']}, distinct_sha={c['distinct_byte_hashes']}): "
                f"{', '.join(c['files'][:6])}"
            )

    if args.out:
        out_path = Path(args.out)
        out_path.write_text(json.dumps(report, indent=2), encoding="utf-8")
        print(f"\nSaved JSON report -> {out_path}")

    print(
        "\nNote: This offline script compares exact bytes & topological surface histograms.\n"
        "For full CAD-kernel/orientation-invariant 0.07 ms 3D geometric fingerprint search,\n"
        "try the interactive demo at https://app.mst-us.ai/pdm-duplicate-search or deploy On-Premise Docker."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
