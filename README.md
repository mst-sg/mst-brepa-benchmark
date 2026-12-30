# MST-BRepA: Deterministic B-Rep Foundation Model Benchmarks & Local STEP Audit Kit

[![Live Workbench](https://img.shields.io/badge/Live_Workbench-app.mst--us.ai-0ea5e9?style=for-the-badge)](https://app.mst-us.ai/step-to-feature-tree?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
[![v2.6 Changelog](https://img.shields.io/badge/Release-v2.6_Changelog-10b981?style=for-the-badge)](https://app.mst-us.ai/changelog?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
[![PDM 3D Dedup](https://img.shields.io/badge/PDM_3D_Dedup-0.07ms_CPU-06b6d4?style=for-the-badge)](https://app.mst-us.ai/pdm-duplicate-search?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25472231.svg)](https://doi.org/10.5281/zenodo.25472231)
[![PDF Technical Report](https://img.shields.io/badge/PDF-Technical_Report_v5-dc2626?style=for-the-badge)](./docs/MST-BRepA_v5-MechAware_Technical_Report.pdf)
[![Hugging Face Model Card](https://img.shields.io/badge/Hugging_Face-MST--BRepA--v5-ffd21e?style=for-the-badge&logo=huggingface&logoColor=black)](https://huggingface.co/mst-sg/MST-BRepA-v5-MechAware)
[![License: MIT](https://img.shields.io/badge/License-MIT-f59e0b?style=for-the-badge)](./LICENSE)

**MST-BRepA (`v5-MechAware`, 26.02M params)** is a domain-specific **B-Rep Graph Foundation Model + Deterministic OpenCASCADE Verification Engine** built by [Moore Solution Technology (MST)](https://mst-us.ai/).

Unlike generative mesh models that output uneditable triangle soups, MST-BRepA operates directly on analytical **ISO-10303-21 STEP B-Rep topology** (faces, dihedral angles, cylindrical/planar/conical geometry, and adjacency graphs) to deliver four production engineering workflows:

1. **Dumb STEP → Editable SOLIDWORKS 2024 SP5 Feature Tree Macros (`.bas`)** — recovers machining features (counterbores, thru/blind holes, pockets, bosses, chamfers, fillets) into verified native SOLIDWORKS rebuild code (**100% clean rebuild rate**, **87.2% feature-level pass rate** on SOLIDWORKS 2024 SP5).
2. **Pure-CPU 0.07 ms PDM 3D Geometric Duplicate Search** — uncovers hidden duplicate 3D parts across opaque ERP/PDM part numbers without GPUs or filenames (**37.57% hidden duplication rate** discovered across real industrial PDM vaults).
3. **Industrial 3D Assembly Port & Sealing Face Detection** — detects mating ports, bore axes, and sealing planes for semiconductor/fluid components (SEMI F78 IGS 1.125", VCR, MFC, valves) at **83.95% mIoU / 92.47% Face Accuracy**.
4. **Automated CNC DFM & Unknown-Filename 20-Class Part Identification** — classifies unnamed industrial components at **84.27% Top-1 / 95.68% Top-3** and flags machinability constraints before quoting or release.

<p align="center">
  <img src="./assets/mst_brepa_v4_launch_poster.png" alt="MST-BRepA Overview Poster" width="100%" />
</p>

---

## Verified Benchmarks (`MST-BRepA v5-MechAware`)

All numbers below are live on [`https://app.mst-us.ai/api/brepa/status`](https://app.mst-us.ai/api/brepa/status) and can be independently checked on public NIST/SEMI parts using [`scripts/verify_live_benchmarks.py`](./scripts/verify_live_benchmarks.py).

| Benchmark / Capability | Metric | Live `v5-MechAware` Score | Notes |
| :--- | :--- | :---: | :--- |
| **Pretraining Corpus** | B-Rep Topological Graphs | **93,386** | Includes **10,029** real industrial PDM graphs (up to 512 faces/part) |
| **MFCAD++ (1% labeled data)** | Face Segmentation mIoU | **95.75%** | Extreme low-shot generalization |
| **MFCAD++ (10% labeled data)** | Face Segmentation mIoU | **99.87%** | Near-exact machining feature recovery |
| **CNC 8-Class Feature Seg** | Face Segmentation mIoU | **99.67%** | Holes, counterbores, pockets, bosses, fillets, chamfers |
| **3D Assembly Port Seg (Real PDM)** | mIoU / Face Accuracy | **83.95% / 92.47%** | 77.07% mIoU at 25% labels; 69.18% at 10% labels |
| **20-Class Part Classification** | Top-1 / Top-3 / Coarse | **84.27% / 95.68% / 91.44%** | Filename-stripped industrial components (Macro-F1: **76.38%**) |
| **PDM 3D Duplicate Audit** | Pure-CPU Query Latency | **0.07 ms / query** | 5,452 indexed exemplars; **37.57%** real PDM duplicate rate found |
| **SOLIDWORKS 2024 SP5 Verification** | Clean Rebuild / Feature Pass | **100% / 87.2%** | Tested directly in native SOLIDWORKS 2024 SP5 (see [`examples/`](./examples/)) |
| **Multi-Z Stepped STEP (`v5.2`, Dec 2026)** | 3D Volumetric IoU / Volume Match | **89.6% / 95.7%** | Lifted from `21.2%` via multi-tier boss/cut slab decomposition + concave bore recovery |

<p align="center">
  <img src="./assets/01_v26_industrial_cad_breakthroughs.png" alt="MST AI Engineer v2.6 Real-World CAD & BOM Benchmarks" width="100%" />
</p>

> **Independent Native SOLIDWORKS 2024 Proof on GrabCAD:** Download, open, edit mates, and rebuild our 22-part `.SLDASM` / `.SLDPRT` semiconductor gas-box assembly directly in SOLIDWORKS:
> 👉 [SiH4 Purge Bridge Semiconductor GasBox Assembly (22 Native SOLIDWORKS Files)](https://grabcad.com/library/sih4-purge-bridge-semiconductor-gasbox-assembly-solidworks-2024-sldasm-1) · Release notes: [`app.mst-us.ai/changelog`](https://app.mst-us.ai/changelog) · Promo code **`PH2027`** / **`HN2027`** (3 free credits)

### Live Workbench Visual Proofs (100% Public NIST & SEMI Benchmark Parts)

| NIST FTC-10 CNC Feature Recovery (261 Faces) | SEMI F78 IGS 3D Port & Fingerprint Search |
| :---: | :---: |
| ![NIST FTC-10 Live Analysis](./assets/brepa_v3_ftc10_live.png) | ![SEMI F78 IGS Live Fingerprint](./assets/brepa_v4_live_igs_fingerprint.png) |

Inspect verified native SOLIDWORKS VBA Feature Tree macro outputs generated directly from dumb STEP files:
- [`examples/NIST_FTC-10_MST_BRep_SolidWorks.bas`](./examples/NIST_FTC-10_MST_BRep_SolidWorks.bas)
- [`examples/NIST_CTC-02_MST_BRep_SolidWorks.bas`](./examples/NIST_CTC-02_MST_BRep_SolidWorks.bas)

### Scaling Law & Native SOLIDWORKS 2024 SP5 Replay Charts

![MST-BRepA Scaling Law vs TUM/Siemens BRepA](./assets/fig1_scaling_law.png)

![Per-Class Accuracy and SolidWorks 2024 SP5 Replay](./assets/fig2_cls_and_sw2024.png)

📄 **Download the 4-page Technical Report (PDF):** [`docs/MST-BRepA_v5-MechAware_Technical_Report.pdf`](./docs/MST-BRepA_v5-MechAware_Technical_Report.pdf)  
📝 **Markdown source:** [`docs/TECHNICAL_REPORT.md`](./docs/TECHNICAL_REPORT.md)

### Additional Clean-Room Public Downloads (Zero Login, Zero Customer Data)
- **P&ID → Native `.SLDASM` Dual Packs** (`SEMI F78 IGS 1.125"` + `VCR`, 3-way P&ID ↔ 3D ↔ BOM highlight): [app.mst-us.ai/pid-to-3d](https://app.mst-us.ai/pid-to-3d?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
- **EN 1092-1 / ASME B16.5 Welded Pipe Spool Pack** (DN250 clean-room PDF + 17-solid AP214 STEP + cut list + `.bas`): [app.mst-us.ai/2d-to-3d/piping-spool-to-3d](https://app.mst-us.ai/2d-to-3d/piping-spool-to-3d?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
- **Assembly Drawing Readiness Checklist** (separates sourced `GB/T / ISO / DIN / EN / ASME / JIS` standard parts from missing custom sub-part drawings): [app.mst-us.ai/2d-to-3d](https://app.mst-us.ai/2d-to-3d?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)
- **AI Assembly Mates & Multi-Part Gas-Stick Chains (`Zero Face IDs`, Pure CPU)** — pairwise `v0.8` (`93.0%` 3D symmetry-exact, `25/25` OCC zero-clash, SolidWorks 2024 `12/12` face match) + `v1.1` anonymized `16p` (`15/15` POS, `0/29` clashes) / `32p` (`27/29` non-washer POS) / `40p` (`25/33` non-washer POS, `4/69` minor) chains (discloses `13p` `2/12` & `29`-face OOD `rank6_clash_warning`): [app.mst-us.ai/assembly-mates](https://app.mst-us.ai/assembly-mates?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark)

---

## What's Included in This Open-Source Kit (MIT)

No proprietary model weights or private server code are required to run these open tools:

### 1. 100% Offline Local STEP Folder Inspector & Duplicate Pre-Audit (`zero upload`)
Run on any confidential local folder of `.step` / `.stp` files with **zero network calls** and **zero third-party dependencies** (Python 3.9+ stdlib only):

```bash
python3 scripts/audit_step_folder_local.py /path/to/your/step_folder --out audit_report.json
```

What it reports locally:
- ISO-10303-21 schema (`AP203` / `AP214` / `AP242`) & originating CAD system (`SOLIDWORKS`, `CATIA`, `Creo`, `NX`, `Inventor`, `OpenCASCADE`, etc.)
- Exact B-Rep entity histograms (`MANIFOLD_SOLID_BREP`, `ADVANCED_FACE`, `PLANE`, `CYLINDRICAL_SURFACE`, `CONICAL_SURFACE`, `TOROIDAL_SURFACE`, `B_SPLINE_SURFACE`)
- **Exact byte duplicates** + **topological-signature duplicate candidates** (different filenames/part numbers with identical B-Rep surface topology)

> For full rotation-, scale-, and CAD-kernel-invariant **0.07 ms 3D geometric fingerprint deduplication** (detecting identical parts re-exported from different CAD kernels with different entity counts), try the interactive online vault demo on [app.mst-us.ai/pdm-duplicate-search](https://app.mst-us.ai/pdm-duplicate-search?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) or deploy the offline On-Premise Docker edition inside your firewall.

### 2. Live Public Benchmark Reproducibility Script
Independently verify live latencies, face counts, port detection, CNC DFM, and PDM vault audit results against the 4 public NIST/SEMI benchmark parts (`nist_ftc10`, `nist_ctc02`, `mst_igs_block`, `mst_igs_mfc`):

```bash
python3 scripts/verify_live_benchmarks.py
```

---

## Try Online (Free, No Login Required for Samples)

| Workbench | What You Can Test Immediately | Link |
| :--- | :--- | :--- |
| **Dumb STEP → SOLIDWORKS Feature Tree** | Run NIST FTC-10, NIST CTC-02, SEMI F78 IGS Block & MFC, or upload a non-confidential `.step` | [app.mst-us.ai/step-to-feature-tree](https://app.mst-us.ai/step-to-feature-tree?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |
| **PDM 3D Duplicate Audit (0.07 ms)** | Run the 1-click Demo Vault Audit or batch-compare up to 20 non-confidential `.step`/`.dwg` files | [app.mst-us.ai/pdm-duplicate-search](https://app.mst-us.ai/pdm-duplicate-search?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |
| **AI Assembly Mates (16p–40p Chains)** | Pairwise dumb STEP mating (`AddMate5` JSON) + interactive 16p/32p/40p gas-stick chains vs. SolidWorks GT | [app.mst-us.ai/assembly-mates](https://app.mst-us.ai/assembly-mates?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |
| **Live Benchmarks & Proof Hub** | Full MST-BRepA & NIST 2D-to-3D HLR benchmarks | [app.mst-us.ai/benchmarks/mst-brepa-v3](https://app.mst-us.ai/benchmarks/mst-brepa-v3?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |
| **CNC DFM Check** | Automated machinability & hole/pocket inspection from STEP | [app.mst-us.ai/step-to-feature-tree/cnc-dfm-check](https://app.mst-us.ai/step-to-feature-tree/cnc-dfm-check?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |
| **Free 2D DrawingDiff V2 & BOM Tools** | Fake-dimension trap detection, P&ID topology diff, vector BOM extraction | [app.mst-us.ai/drawing-diff](https://app.mst-us.ai/drawing-diff?utm_source=github&utm_medium=repo&utm_campaign=mst_brepa_benchmark) |

### Connect via MCP (Claude Desktop / Cursor / Claude Code / Windsurf)
Use our MIT-licensed MCP server [`mst-sg/mst-cad-mcp`](https://github.com/mst-sg/mst-cad-mcp) to invoke local STEP/DXF inspectors and cloud MST-BRepA tools directly inside AI coding & engineering agents:

```bash
npx -y github:mst-sg/mst-cad-mcp
```

---

## Privacy & Enterprise On-Premise Deployment

- **Public Cloud (`app.mst-us.ai`)** is strictly for built-in benchmarks and **non-confidential** evaluation files (24-hour physical purge + instant Delete Now). **Never upload ITAR, NDA, or proprietary customer drawings to the public cloud.**
- **Enterprise On-Premise (Docker / Air-Gapped CPU + Optional GPU)**: Deploy `MST-BRepA v5`, `0.07 ms PDM 3D Duplicate Search`, and `NeuroBox D` (`P&ID → Native SOLIDWORKS`) completely inside your own corporate network with zero external data transfer.
- Contact: `sales@mst-sg.com` · [mst-us.ai](https://mst-us.ai/)

---

## Citation

If you reference `MST-BRepA` benchmarks, technical report, or tooling in technical reports, evaluations, or papers, please cite via [`CITATION.cff`](./CITATION.cff) or the permanent Zenodo DOI ([`10.5281/zenodo.25472231`](https://doi.org/10.5281/zenodo.25472231)):

```bibtex
@techreport{mst2026brepa_v5,
  title       = {MST-BRepA v5-MechAware: Physics-Aware B-Rep Graph Pretraining, 0.07 ms CPU Vault Deduplication, and Verified Native SolidWorks Feature-Tree Replay},
  author      = {{Moore Solution Technology Pte. Ltd.}},
  institution = {Moore Solution Technology Pte. Ltd. (Singapore UEN 202315239E)},
  year        = {2026},
  month       = {December},
  doi         = {10.5281/zenodo.25472231},
  url         = {https://doi.org/10.5281/zenodo.25472231}
}
```

## License

[MIT](./LICENSE) © 2026 Moore Solution Technology Pte. Ltd.
