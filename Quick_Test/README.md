# Quick_Test

Small MINT subset for batch regression via `scripts/run_all_Quick_Test.sh`.

## Current contents

- `Literature_Benchmarks/` — literature MINT devices for quick end-to-end `synthesizeFromMINT` checks:
  - `Device_1_Bacteria_Diagnostics` (Xiong et al. 2018, MiChip), `Device_2_AST_Droplet_Library` (Postek & Garstecki 2022, test data), `Device_3_mRNA_Isolation` (Hong et al. 2004 mRNA chip)
  - `papers/` — PDFs of the source papers that are available locally
- `Functional_Chips/` — functional chips (not literature benchmarks): `Device_1_Mixer_Ytree8`, `Device_2_Mixer_Junction_Two_Chambers` (+ `Device_2_Mixer_Junction_Two_Chambers_node0.mint`, zero-keepout NODE contrast case) and `Device_3_Droplet_Trunk_Valved_Outlets`
  - `Device_2_Mixer_Junction_Two_Chambers` tests how the NODE `componentSpacing` value affects the layout: the two MINT files differ only in `node_1` (`componentSpacing=1000` vs `componentSpacing=0`, `radius=0`).
- `*.lfr` next to a `*.mint` (Literature `Device_2`, `Device_3`; all three functional chips) — LFR written back from the MINT to describe the chip's logic function. They compile with `fluigi synthesize`, but LFR cannot place junction nodes or individual valves, so the layout details that match the cited paper are controlled in the MINT. The batch script only reads `*.mint`.

Outputs land under `Results/Quick_Test/<Category>/<Stem>/` (`*_fromMINT.json`, `*_fromMINT_PR.json`, topology PDF). Fluigi polish is off: only pure TREE-PLACE `*_PR.json` is written. Zero-keepout NODE behavior: Neptune `docs/NODE_ZERO_KEEPOUT_PR_NOTE.md`.

Env for the batch script:

- `ONLY_SUBFOLDER` — restrict to one category folder
- `SKIP_TOPLEVEL=1` — skip any `*.mint` directly under `Quick_Test/`
