# Quick_Test

Small regression set for `scripts/run_all_Quick_Test.sh`: every `*.mint`, plus every `*.lfr` that has no `*.mint` next to it (LFR-only cases). Files under a `library/` folder are import headers, not cases.

## Current contents

- `Literature_Benchmarks/` — literature MINT devices for quick end-to-end `synthesizeFromMINT` checks:
  - `Device_1_Bacteria_Diagnostics` (Xiong et al. 2018, MiChip), `Device_2_AST_Droplet_Library` (Postek & Garstecki 2022, test data), `Device_3_mRNA_Isolation` (Hong et al. 2004 mRNA chip)
  - `papers/` — PDFs of the source papers that are available locally
- `Functional_Chips/` — functional chips (not literature benchmarks): `Device_1_Mixer_Ytree8`, `Device_2_Mixer_Junction_Two_Chambers` (+ `Device_2_Mixer_Junction_Two_Chambers_node0.mint`, zero-keepout NODE contrast case) and `Device_3_Droplet_Trunk_Valved_Outlets`
  - `Device_2_Mixer_Junction_Two_Chambers` tests how the NODE `componentSpacing` value affects the layout: the two MINT files differ only in `node_1` (`componentSpacing=1000` vs `componentSpacing=0`, `radius=0`).
- `Real_Chip/` — chips written LFR-first; the `*.mint` next to each starts from the `compile_lfr` output (`*_fromLFR.mint`, renamed), with layout-only edits noted per chip:
  - `Y_Junction_Ytree_DIY` — `inlet[0]` and `inlet[1]` merge in a true Y, then run in line through a DIY component (in left / terminal 4, out right / terminal 2) to `port_c`. The Y is a 2-to-1 YTREE (`#MAP "YTREE" "assign"`, leaves 2/3 = inlets, trunk 1 = merged stream): 3DuF draws its arms as two 45° channels, so the junction is diagonal even though TREE-PLACE routes the outside channels Manhattan-only. Arm spread / length = YTREE `leafSpace` / `stageSpace` (4000 / 4000 µm). In the MINT the ports are `port_1`..`port_3`. Replaces the earlier `Y_Junction_Node_DIY` (zero-keepout NODE junction), which could only produce a right-angle T.
  - `Cross_DIY_Four_Ports` — cross shape with a DIY component in the centre: `port_a` on the left (terminal 4) through a long arm, `port_b` / `port_c` / `port_d` on the up / right / down sides through short arms. The LFR only gives the topology. The long arm is set in the MINT: `port_1` (= `port_a`) has `componentSpacing=6000` against 2000 on the other ports, and TREE-PLACE keeps at least `componentSpacing(port) + componentSpacing(DIY)` between them. `channel_1` also records `length=minChannelLength=6000`, but TREE-PLACE does not read per-channel length.
  - `test_device_v1_MUX_4to1`, `test_device_v1_MUX_1to4`, `test_device_v2_2MUX`, `test_device_v3_2MUX_fork` — LFR-only MUX device demos, moved here from `Quick_Examples/` (inputs and results unchanged; results now under `Results/Quick_Test/Real_Chip/<stem>/`). v1 = standalone 4-to-1 / 1-to-4 MUX; v2 = two MUX4 joined at the 1-port trunk; v3 = v2 plus one VIA tap off the mid trunk. The batch runs them with `fluigi synthesize` (variant 0).
  - `test_device_v4_2MUX_fork2Via` — v3 with one change: the tap off the mid trunk no longer ends in one VIA but in a `TapFork` part (one component, imported with `library/TapFork.lfr` in this folder): a short stem perpendicular to the trunk, two prongs parallel to the trunk, each turning back outward to its own VIA (same VIA as v3, radius 700 µm), both on the same side of the trunk. Like the VIA it hangs off `mux_2` port 1 only, so TREE-PLACE keeps it beside the trunk between the two MUXes. Geometry: Neptune `user_components/TapFork.json`; see Neptune `docs/LIBRARY_TAP_PARTS.md`. The MINT uses `TAPFORK tapfork_1`.
  - `library/TapFork.lfr` — the TapFork black-box header (not a case).
- `*.lfr` next to a `*.mint` in `Literature_Benchmarks/` (`Device_2`, `Device_3`) and `Functional_Chips/` (all three) — LFR written back from the MINT to describe the chip's logic function. They compile with `fluigi synthesize`. LFR cannot place individual valves, so the layout details that match the cited paper are controlled in the MINT. The batch runs the `*.mint`, not these `*.lfr`.
- LFR can emit a junction NODE: `#MAP "NODE" "storage"` on the next `storage` net, with `#CONSTRAIN "storage" componentSpacing = 0` (and `radius = 0`) for a point junction. Every `assign` that drives that net connects to the NODE. A merge-only point NODE is folded into its downstream terminal before PR (Neptune `fluigi/node_merge.py`); for a visible Y junction use a 2-to-1 YTREE (`Real_Chip/Y_Junction_Ytree_DIY.lfr`).

Outputs land under `Results/Quick_Test/<Category>/<Stem>/` (`*_fromMINT.json`, `*_fromMINT_PR.json`, topology PDF; LFR-only cases write `*_fromLFR.mint`, `*_fromLFR.json`, `*_fromLFR_PR.json`). Fluigi polish is off: only pure TREE-PLACE `*_PR.json` is written. Zero-keepout NODE behavior: Neptune `docs/NODE_ZERO_KEEPOUT_PR_NOTE.md`.

Env for the batch script:

- `ONLY_SUBFOLDER` — restrict to one category folder
- `SKIP_TOPLEVEL=1` — skip any `*.mint` directly under `Quick_Test/`
