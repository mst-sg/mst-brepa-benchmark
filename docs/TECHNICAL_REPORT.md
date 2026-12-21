# MST-BRepA Technical Note: Scale-Aware Dihedral B-Rep Graph Learning, 0.07 ms 3D Fingerprinting & Native SOLIDWORKS Verification

**Author:** Moore Solution Technology Pte. Ltd. (`MST Engineering Intelligence`)  
**Model Version:** `MST-BRepA v5-MechAware` (26.02M parameters)  
**Live Verification Endpoint:** `https://app.mst-us.ai/api/brepa/status`  
**Formatted 4-Page PDF Preprint:** [`docs/MST-BRepA_v5-MechAware_Technical_Report.pdf`](./MST-BRepA_v5-MechAware_Technical_Report.pdf)

---

## 1. Motivation: Why Mesh-Based 3D AI Fails Mechanical & Semiconductor Engineering

General-purpose 3D generative models represent geometry as triangle meshes, SDFs, or neural radiance fields. While visually appealing for gaming or industrial styling, triangle soups fail manufacturing workflows for three structural reasons:

1. **No analytical surfaces**: A machined counterbore or SEMI F78 IGS gas port must be an exact cylindrical/planar B-Rep surface with millimeter/micrometer tolerances, coaxial axes, and datum relationships — not faceted triangles.
2. **No editable feature history**: Engineers receiving a "dumb STEP" (`.step`/`.stp`) from a supplier or legacy PDM system cannot cleanly edit a hole diameter (`+2 mm`) or boss depth without manually rebuilding the SOLIDWORKS Feature Tree.
3. **Opaque PDM sprawl**: Mid-to-large manufacturing enterprises routinely accumulate **20%–40% hidden geometric duplicates** across different part numbers, suppliers, and CAD exports, inflating tooling, inventory, and sourcing costs by an estimated $1,500–$4,500 per redundant part number.

**MST-BRepA** addresses all three directly in **analytical B-Rep graph space**, coupled with deterministic **OpenCASCADE** geometry validation and native **SOLIDWORKS 2024 SP5** macro compilation.

---

## 2. System Architecture Overview

MST-BRepA treats an ISO-10303-21 STEP solid as an **attributed topological face-adjacency graph** $G = (V, E)$ (supporting up to 512 analyzed faces per solid on the public workbench):

- **Node Attributes ($v_i \in V$)**: Analytical surface type (plane, cylinder, cone, torus, sphere, B-spline), true physical scale metrics (area, principal radii, axis direction, local UV-sampled curvature & normal frames), and bounding-box relative positioning.
- **Edge Attributes ($e_{ij} \in E$)**: Curve type, edge length, convexity/concavity flag, and **exact signed dihedral angles** between adjacent faces (`v5-MechAware` mechanical-physics inductive bias).
- **Pretraining (`93,386` B-Rep Graphs)**: Self-supervised Dual-MAE pretraining across **93,386** B-Rep graphs, including **10,029** real industrial PDM solids (Domain-Adaptive Pretraining, DAPT), enabling strong few-shot transfer without massive manual labeling.
- **Multi-Task Downstream Heads**:
  1. **CNC Machining Feature Segmentation** (MFCAD++ & 8-class CNC machining operations)
  2. **3D Assembly Port & Sealing Face Segmentation** (`d=512, L=6` Mech-Aware transformer head for fluid/semiconductor ports, glands, bores, and mating faces)
  3. **20-Class Unknown-Filename Industrial Component Classification** (pure geometry, filenames stripped)
  4. **Pure-CPU 3D Geometric Fingerprint Index** (L2-normalized graph-pooled embedding indexed for **0.07 ms** similarity lookup without GPU inference at query time)
- **Deterministic Post-Processing & Verification**:
  - Analytical OpenCASCADE parameter extraction (exact bore diameter, counterbore depth, axis vector, planar datum, pocket loop)
  - CNC DFM checks & standard-dimension locking
  - Deterministic compilation to native **SOLIDWORKS VBA (`.bas`) Feature Tree macros**, verified directly against **SOLIDWORKS 2024 SP5**.

---

## 3. Quantitative Evaluation (`v5-MechAware`)

| Task | Dataset / Scope | Metric | Score |
| :--- | :--- | :--- | :---: |
| Machining Feature Seg (1% labels) | MFCAD++ | mIoU | **95.75%** |
| Machining Feature Seg (10% labels) | MFCAD++ | mIoU | **99.87%** |
| CNC 8-Class Feature Seg | Industrial CNC Benchmark | mIoU | **99.67%** |
| 3D Assembly Port Seg (Full) | Real Industrial PDM | mIoU / Face Acc | **83.95% / 92.47%** |
| 3D Assembly Port Seg (25% labels) | Real Industrial PDM | mIoU | **77.07%** |
| 3D Assembly Port Seg (10% labels) | Real Industrial PDM | mIoU | **69.18%** |
| Component Classification (20-class) | Filename-Stripped Industrial PDM | Top-1 / Top-3 / Coarse / Macro-F1 | **84.27% / 95.68% / 91.44% / 76.38%** |
| 3D Duplicate Vault Search | 5,452 Indexed Industrial Exemplars | Latency / Discovered Dup Rate | **0.07 ms / 37.57%** |
| Native SOLIDWORKS Rebuild | Real Generated `.bas` Macros | Clean Rebuild / Feature Pass | **100% / 87.2%** |

---

## 4. Verification & Reproducibility

Because model weights and industrial customer PDM graphs are proprietary, MST provides three open verification paths:

1. **Live API Reproducibility**: Run `python3 scripts/verify_live_benchmarks.py` to execute live inference on 4 public NIST & SEMI F78 benchmark STEP solids (`nist_ftc10`, `nist_ctc02`, `mst_igs_block`, `mst_igs_mfc`) and the demo PDM Vault Audit.
2. **Inspect Generated Native Macros**: Open [`examples/NIST_FTC-10_MST_BRep_SolidWorks.bas`](../examples/NIST_FTC-10_MST_BRep_SolidWorks.bas) and [`examples/NIST_CTC-02_MST_BRep_SolidWorks.bas`](../examples/NIST_CTC-02_MST_BRep_SolidWorks.bas) directly in SOLIDWORKS 2024+.
3. **Offline Local STEP Pre-Audit**: Run `python3 scripts/audit_step_folder_local.py <folder>` completely offline on your own STEP repository to inspect CAD provenance, surface topology histograms, and exact/topological duplicate candidates.
