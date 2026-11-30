# Quick_Test

Small MINT subset for batch regression via `scripts/run_all_Quick_Test.sh`.

## Current contents

- `Literature_Benchmarks/` — literature MINT devices for quick end-to-end `synthesizeFromMINT` checks:
  - Device_4 (+ `Device_4_Molecular_Diagnostics_node0.mint`, zero-keepout NODE contrast case), Device_5 / device5, Device_7 / device7, Device_12 (Postek & Garstecki 2022, test data), Device_14 (Hong et al. 2004 mRNA chip)
  - `papers/` — PDFs of the source papers that are available locally
- `CIDAR_Lab_Past_Devices/` — `Device_2_Artificial_Cells.mint` (two-reagent mix and 1-to-8 split; moved out of the literature set)

Outputs land under `Results/Quick_Test/<Category>/<Stem>/` (`*_fromMINT.json`, `*_fromMINT_PR.json`, topology PDF). Fluigi polish is off: only pure TREE-PLACE `*_PR.json` is written. Zero-keepout NODE behavior: Neptune `docs/NODE_ZERO_KEEPOUT_PR_NOTE.md`.

Env for the batch script:

- `ONLY_SUBFOLDER` — restrict to one category folder
- `SKIP_TOPLEVEL=1` — skip any `*.mint` directly under `Quick_Test/`
