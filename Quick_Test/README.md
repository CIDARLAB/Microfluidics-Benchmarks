# Quick_Test

Small MINT subset for batch regression via `scripts/run_all_Quick_Test.sh`.

## Current contents

- `Literature_Benchmarks/` — literature MINT devices for quick end-to-end `synthesizeFromMINT` checks:
  - `Device_1_Bacteria_Diagnostics` (Xiong et al. 2018, MiChip), `Device_2_AST_Droplet_Library` (Postek & Garstecki 2022, test data), `Device_3_mRNA_Isolation` (Hong et al. 2004 mRNA chip)
  - `papers/` — PDFs of the source papers that are available locally
- `Functional_Chips/` — functional chips (not literature benchmarks): `Device_1_Mixer_Ytree8`, `Device_2_Mixer_Junction_Two_Chambers` (+ `Device_2_Mixer_Junction_Two_Chambers_node0.mint`, zero-keepout NODE contrast case) and `Device_3_Droplet_Trunk_Valved_Outlets`
  - `Device_2_Mixer_Junction_Two_Chambers` tests how the NODE `componentSpacing` value affects the layout: the two MINT files differ only in `node_1` (`componentSpacing=1000` vs `componentSpacing=0`, `radius=0`).
- `Real_Chip/` — chips written LFR-first; the `*.mint` next to each starts from the `compile_lfr` output (`*_fromLFR.mint`, renamed), with layout-only edits noted per chip:
  - `Y_Junction_Node_DIY` — `port_a` and `port_b` merge in a Y at a zero-keepout NODE (`componentSpacing=0`, `radius=0`), then run in line through a DIY component (in left / terminal 4, out right / terminal 2) to `port_c`. In the MINT the ports are renumbered `port_1`..`port_3`.
  - `Cross_DIY_Four_Ports` — cross shape with a DIY component in the centre: `port_a` on the left (terminal 4) through a long arm, `port_b` / `port_c` / `port_d` on the up / right / down sides through short arms. The LFR only gives the topology. The long arm is set in the MINT: `port_1` (= `port_a`) has `componentSpacing=6000` against 2000 on the other ports, and TREE-PLACE keeps at least `componentSpacing(port) + componentSpacing(DIY)` between them. `channel_1` also records `length=minChannelLength=6000`, but TREE-PLACE does not read per-channel length.
  - `test_device_v3_2MUX_fork` — copy of `Quick_Examples/test_device_v3_2MUX_fork` with one change: the tap off the mid trunk no longer ends in a VIA. It runs a short channel from `mux_2` port 1 to a zero-keepout NODE, which splits perpendicular into two PORTs (`port_9`, `port_10`). `compile_lfr` also wires the NODE to `mux_1` port 1, because pylfr only treats a VIA as a one-sided trunk tap; the MINT drops that extra channel.
- `*.lfr` next to a `*.mint` in `Literature_Benchmarks/` (`Device_2`, `Device_3`) and `Functional_Chips/` (all three) — LFR written back from the MINT to describe the chip's logic function. They compile with `fluigi synthesize`. LFR cannot place individual valves, so the layout details that match the cited paper are controlled in the MINT. The batch script only reads `*.mint`.
- LFR can emit a junction NODE: `#MAP "NODE" "storage"` on the next `storage` net, with `#CONSTRAIN "storage" componentSpacing = 0` (and `radius = 0`) for a point junction. Every `assign` that drives that net connects to the NODE. See `Real_Chip/Y_Junction_Node_DIY.lfr`.

Outputs land under `Results/Quick_Test/<Category>/<Stem>/` (`*_fromMINT.json`, `*_fromMINT_PR.json`, topology PDF). Fluigi polish is off: only pure TREE-PLACE `*_PR.json` is written. Zero-keepout NODE behavior: Neptune `docs/NODE_ZERO_KEEPOUT_PR_NOTE.md`.

Env for the batch script:

- `ONLY_SUBFOLDER` — restrict to one category folder
- `SKIP_TOPLEVEL=1` — skip any `*.mint` directly under `Quick_Test/`
