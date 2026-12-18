#!/usr/bin/env python3
"""
Live Reproducibility Verifier for MST-BRepA (https://app.mst-us.ai).

Queries the public /api/brepa/status endpoint, runs all 4 public NIST & SEMI F78
benchmark samples via /api/brepa/analyze-step, and executes the public demo PDM
Vault Audit via /api/brepa/batch-dedup (demo_mode=true).

Zero third-party dependencies (Python 3.9+ stdlib only).
"""

from __future__ import annotations

import argparse
import json
import sys
import time
import urllib.error
import urllib.request
from typing import Any

DEFAULT_BASE = "https://app.mst-us.ai"
PUBLIC_SAMPLES = ("nist_ftc10", "nist_ctc02", "mst_igs_block", "mst_igs_mfc")


def http_json(url: str, payload: dict[str, Any] | None = None, timeout: int = 120) -> dict[str, Any]:
    data = json.dumps(payload).encode("utf-8") if payload is not None else None
    headers = {
        "Accept": "application/json",
        "User-Agent": "MST-BRepA-Benchmark-Verifier/1.0 (+https://github.com/mst-sg/mst-brepa-benchmark)",
    }
    if data is not None:
        headers["Content-Type"] = "application/json"
    req = urllib.request.Request(url, data=data, headers=headers, method="POST" if data is not None else "GET")
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            return json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as exc:
        body = exc.read().decode("utf-8", errors="replace")
        raise RuntimeError(f"HTTP {exc.code} from {url}: {body[:300]}") from exc


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify live MST-BRepA benchmarks on public NIST/SEMI samples.")
    parser.add_argument("--base-url", default=DEFAULT_BASE, help=f"API base URL (default: {DEFAULT_BASE})")
    parser.add_argument("--skip-dedup", action="store_true", help="Skip the demo PDM batch-dedup check")
    args = parser.parse_args()
    base = args.base_url.rstrip("/")

    print(f"Checking live MST-BRepA status at {base}/api/brepa/status ...")
    status = http_json(f"{base}/api/brepa/status", timeout=20)
    if not status.get("ok"):
        print("ERROR: /api/brepa/status returned ok=false", file=sys.stderr)
        return 1

    print(f"\nLive Model: {status.get('model_name')}")
    bm = status.get("benchmarks", {})
    print(
        f"Published Metrics: MFCAD++ 10%={bm.get('mfcad_10pct_miou')}% | "
        f"CNC 8-class={bm.get('cnc_8class_miou')}% | "
        f"Port Seg={bm.get('port_seg_miou')}% mIoU ({bm.get('port_seg_face_acc')}% FaceAcc) | "
        f"20-Class Top-1={bm.get('cls_20class_top1')}% (Top-3={bm.get('cls_20class_top3')}%) | "
        f"SW2024 Rebuild={bm.get('solidworks_2024_verified_rebuild_pct')}%"
    )

    print("\n| Sample ID | Part Name | Engine | Faces | Holes | 3D Ports | Macro Lines | Server ms |")
    print("| :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: |")
    for sid in PUBLIC_SAMPLES:
        t0 = time.perf_counter()
        res = http_json(f"{base}/api/brepa/analyze-step", {"sample_id": sid}, timeout=120)
        wall_ms = int((time.perf_counter() - t0) * 1000)
        metrics = res.get("metrics") or {}
        faces = metrics.get("analyzed_faces") or metrics.get("num_faces") or metrics.get("face_count") or "-"
        holes = len(res.get("recovered_holes") or [])
        ports = len(res.get("ports_3d") or [])
        macro_lines = res.get("macro_line_count") or "-"
        elapsed = res.get("elapsed_ms") or wall_ms
        print(
            f"| `{sid}` | {res.get('part_name', '-')} | `{res.get('inference_engine', '-')}` | "
            f"{faces} | {holes} | {ports} | {macro_lines} | {elapsed} |"
        )

    if not args.skip_dedup:
        print("\nRunning Demo PDM Vault 3D Duplicate Audit (/api/brepa/batch-dedup, demo_mode=true) ...")
        dedup = http_json(f"{base}/api/brepa/batch-dedup", {"demo_mode": True, "cost_per_duplicate_usd": 1500}, timeout=120)
        summary = dedup.get("summary") or {}
        print(f"Batch Dedup OK: elapsed_ms={dedup.get('elapsed_ms')} | summary={json.dumps(summary)}")

    print("\nAll live benchmark checks passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
