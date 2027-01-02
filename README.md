# Microfluidics-Benchmarks

This repository includes microfluidic test cases and benchmarks in different categories. It is used by Neptune 2026 for compilation, place-and-route, and synthesis.

## Directory layout

Each **category folder is flat**: one `Xxx_Yyy.lfr` / `Xxx_Yyy.mint` per case (no nested `Protocols/MARS/` trees). Former folders `Chthesis`, `Test`, `Hmlp`, `Parser_Test`, `Ryuichi's_Designs`, and `New_Grid` were merged into `CIDAR_Lab_Past_Devices/`. File-level rename map: `stat_plot/rename_map.md`.

**Two groupings.** Folders below are **provenance** (source suite). Application function is a **multi-label** numbered map in [`CategoryMapping.md`](CategoryMapping.md): classes 1–9 literature assays, 10–11 structural (multiplexed addressing, transposer), then Other. Paths in more than one class are marked `(multi-function included)`. Plots: `stat_plot/benchmark_counts_by_category.png` (provenance) and `stat_plot/benchmark_counts_by_function.png` (function; bar heights are assignments and need not sum to the 158 unique LFR files). Original Device 10 (protein–DNA) is omitted; class 10 is multiplexed addressing. Contributions of additional devices and labels are welcome.

Neptune batch scripts live in the parent repo (`Neptune_2026/sh_scripts/`). From that repo root:

```bash
poetry run ./sh_scripts/run_all_LFR.sh              # every LFR_TestCases/**/*.lfr → *_PR.json
poetry run ./sh_scripts/run_all_MINT.sh             # every MINT_TestCases/**/*.mint → *_PR.json
poetry run ./sh_scripts/run_all_Quick_Examples.sh   # top-level Quick_Examples demos only
poetry run ./sh_scripts/run_all_Quick_Test.sh       # Quick_Test (Literature_Benchmarks + Functional_Chips + Real_Chip)
poetry run ./sh_scripts/run_all_LFR_no_PR.sh        # LFR compile only (no TREE-PLACE)
poetry run ./sh_scripts/run_all_MINT_no_PR.sh       # MINT compile only (no TREE-PLACE)
poetry run ./sh_scripts/run_all_Quick_Examples_no_PR.sh  # Quick_Examples compile only
ONLY_SUBFOLDER=Drop_Ref poetry run ./sh_scripts/run_all_LFR.sh
```

### LFR_TestCases/

LFR (Liquid Flow Representation) design files (`.lfr`). **136** cases. Each subfolder is a benchmark group:

| Folder | Description |
|--------|-------------|
| `CIDAR_Lab_Past_Devices/` | CIDAR historical devices (former Chthesis, Test, Hmlp, Parser_Test, Ryuichi's_Designs) |
| `Drop_Ref/` | DropX + droplet-generator designs (`Dx_1`–`Dx_15`, `Dropx_Test_1`–`4`, `Droplet_Generator*`) |
| `COVID/` | COVID-related protocols (CRISPR, RT-PCR, ELISA, …) |
| `Distribute_Expressions/`, `Distribute_Library/` | Distribution expressions and reusable mux / grid / transposer library |
| `Expressions/` | Expression benchmarks |
| `Literature_Benchmarks/` | Encoded literature devices (scRNA-seq, bacteria diagnostics, organic synthesis). Numbered functional remap (assays 1–9, structural 10–11, Other): `CategoryMapping.md` |
| `Graph_Coverage/` | Leftover coverage cases (`Tree_Fanin`, `Tree_Fanout`) |
| `Technology_Mapping/` | Technology-mapping benchmarks |
| `Mars/` | MARS / iGEM 2017 BostonU devices (PCR, sorting, transformation, …) |
| `Protocols/` | Remaining protocol cases (`Cell_Sorting`, `Directed_Evolution`) |
| `Transport_Networks/` | Transport-network examples |

### MINT_TestCases/

MINT design files (`.mint`). **226** cases. Used when the pipeline starts from MINT instead of LFR. Shared category names match LFR_TestCases; extra MINT-only groups:

| Folder | Description |
|--------|-------------|
| `CIDAR_Lab_Past_Devices/` | CIDAR historical devices (including former New_Grid leftovers) |
| `Drop_Ref/` | DropX, DropX reference (`Dx_*_Ref`), and droplet-generator MINT |
| `Base/` | Base components and small nets (mux, transposer, tree tests, …) |
| `Constraints/` | Layout constraint tests |
| `Primitive/` | Primitive-level devices (mixer, valve, pump, …) |
| `COVID/`, `Distribute_Expressions/`, `Distribute_Library/`, `Expressions/` | Same groups as LFR |
| `Mars/`, `Protocols/`, `Technology_Mapping/`, `Transport_Networks/`, `Graph_Coverage/` | Same groups as LFR |

### Quick_Examples/

Small LFR/MINT demos for one-off runs. Neptune `run_all_Quick_Examples.sh` synthesizes **top-level** `*.lfr` / `*.mint` only (**22** LFR + **5** native MINT demos → `*_PR.json`). One-off `fluigi` without `-o` writes `<Neptune>/Output/<stem>/` instead of `Results/`.

| Path | Role |
|------|------|
| `flow_only_demo.lfr` / `.mint` | Flow layer only |
| `flow_and_control_demo.lfr` / `.mint` | Flow + control. Native `.mint` may set MIXER `channelWidth` / `edgeBend*` for flush pipe ends in 3DuF. |
| `import_mixer_and_incubator.lfr`, `import_parallel_premix.lfr`, `import_droplet_reaction.lfr` | Compose `library/` modules via `` `import "library/..." `` |
| `long_mixer.lfr`, `multi_mixer.lfr`, `diy_with_mixer_demo.lfr`, `test_DIY_fork.lfr`, `test_DIY_crossing.lfr` | Mixer / DIY demos. 3-in mix: use `three_in_mixer.lfr` / `library/three_in_mixer.lfr` (former `mixer_3to1.lfr` removed as duplicate). `long_mixer.lfr`: one MIXER via `+` with `#CONSTRAIN "+" numberOfBends = 3` (no `#MAP`). `multi_mixer.lfr`: `+` then three unary `#MAP "MIXER" "~"` stages; per-stage `#CONSTRAIN "CHANNEL"` (stage2 width 600 + square ends; final width 200) does not leak onto the next mixer. DIY keepout: `componentSpacing`, default **2000** µm (`library/DIYcomponent.lfr`) |
| `map_mixer.lfr`, `map_ytree.lfr`, `map_mux.lfr`, `map_via.lfr`, `map_droplet.lfr`, `constrain_mixer.lfr`, `constrain_pump.lfr` | `#MAP` / `#TERMINAL` / stacked `#CONSTRAIN` demos. `map_droplet.lfr` uses `#TERMINAL` role→net (no instantiate). Pump-like process = unary `#MAP "PUMP" "~"`, not a `pump` mode. `constrain_pump.lfr` sets `valveWidthY = 800`. Param list: Neptune `docs/LFR_TestCases_wiki/Compiler_Directives.md`. |
| `DIYcomponent.lfr`, `two_in_mixer.lfr`, `three_in_mixer.lfr`, `incubator.lfr`, `droplet_generator.lfr` | Standalone copies of `library/` modules (also synthesized by the batch). Library files keep snake_case stems (`library/mux4to1.lfr`, `library/mux1to4.lfr`). |
| `test_device_v*` (moved) | The MUX device demos (v1 4-to-1 / 1-to-4, v2 two MUX trunks joined, v3 = v2 plus a VIA tap on the mid join, v4 = TapFork fork) now live in `Quick_Test/Real_Chip/`; results under `Results/Quick_Test/Real_Chip/<stem>/`. |
| `library/` | Canonical reusable LFR blocks for `` `import "library/..." `` — see `library/README.md` |
| `user_components_demo/` | `--component-library` black-box JSON demo. See `user_components_demo/README.md` |

### Quick_Test/

Focused re-run suite: **`Literature_Benchmarks/`** (literature devices 1–3), **`Functional_Chips/`** (functional chips 1–3, not from literature) and **`Real_Chip/`** (fabricated and test devices; LFR-only cases are synthesized from LFR). Details: `Quick_Test/README.md`. From Neptune root:

```sh
poetry run ./sh_scripts/run_all_Quick_Test.sh
```

Results: `Results/Quick_Test/<Category>/<Stem>/` (`*_PR.json` only; fluigi polish off). Not part of `run_all_Quick_Examples.sh`. The stored `Quick_Test` and `Quick_Examples` layouts were placed on 2027-01-01 with `TREE_PLACE_REFINE=1` (14/14 and 27/27 ok).

### Results/

Generated outputs (MINT, JSON, placed/routed JSON, logs, SVG) produced by Neptune 2026 scripts. Structure mirrors the test cases:

- `Results/LFR_TestCases/<Category>/<Stem>/`
- `Results/MINT_TestCases/<Category>/<Stem>/`
- `Results/Quick_Examples/<stem>/`
- `Results/Quick_Test/<Category>/<Stem>/` (from `run_all_Quick_Test.sh`)

Every `.lfr` / `.mint` case has exactly one result folder, and no result folder lacks a case.

**Place-and-route benchmark runs.** The benchmark has 403 place-and-route inputs: every compiled case above (136 LFR, 226 MINT, 27 Quick_Examples, 14 Quick_Test). Each run folder has one report row per input, a layout in `artifacts/<case>/` for every success, and `scores.csv`; see each folder's `README.md`.

| Folder | Method | LFR | MINT | Quick_Examples | Quick_Test | All |
|---|---|---:|---:|---:|---:|---:|
| `Results/tree_full_20261229/` | TREE-PLACE, `TREE_PLACE_REFINE=1` | 105/136 | 183/226 | 27/27 | 14/14 | 329/403 |
| `Results/ilp_full_20261220/` | Staged MILP (standard / best-verified) | 106/136 | 174/226 | 27/27 | 14/14 | 321/403 |

Counts are successes over inputs, with a limit of 1,800 s per input. The 74 TREE-PLACE failures are flow graphs that are not forests, which TREE-PLACE reports as unsupported. The MILP failures are 39 solver failures and 43 timeouts. By category:

| Suite | Category | Inputs | TREE-PLACE | MILP |
|---|---|---:|---:|---:|
| `LFR_TestCases` | `CIDAR_Lab_Past_Devices/` | 21 | 8 | 8 |
| `LFR_TestCases` | `COVID/` | 12 | 8 | 10 |
| `LFR_TestCases` | `Distribute_Expressions/` | 4 | 4 | 4 |
| `LFR_TestCases` | `Distribute_Library/` | 32 | 29 | 24 |
| `LFR_TestCases` | `Drop_Ref/` | 23 | 18 | 22 |
| `LFR_TestCases` | `Expressions/` | 15 | 13 | 14 |
| `LFR_TestCases` | `Graph_Coverage/` | 2 | 2 | 2 |
| `LFR_TestCases` | `Literature_Benchmarks/` | 3 | 2 | 2 |
| `LFR_TestCases` | `Mars/` | 8 | 8 | 7 |
| `LFR_TestCases` | `Protocols/` | 2 | 1 | 1 |
| `LFR_TestCases` | `Technology_Mapping/` | 11 | 9 | 9 |
| `LFR_TestCases` | `Transport_Networks/` | 3 | 3 | 3 |
| `MINT_TestCases` | `Base/` | 41 | 35 | 29 |
| `MINT_TestCases` | `CIDAR_Lab_Past_Devices/` | 25 | 12 | 13 |
| `MINT_TestCases` | `Constraints/` | 6 | 6 | 5 |
| `MINT_TestCases` | `COVID/` | 12 | 8 | 10 |
| `MINT_TestCases` | `Distribute_Expressions/` | 4 | 4 | 4 |
| `MINT_TestCases` | `Distribute_Library/` | 32 | 29 | 22 |
| `MINT_TestCases` | `Drop_Ref/` | 38 | 32 | 36 |
| `MINT_TestCases` | `Expressions/` | 15 | 11 | 12 |
| `MINT_TestCases` | `Graph_Coverage/` | 2 | 2 | 2 |
| `MINT_TestCases` | `Mars/` | 9 | 9 | 7 |
| `MINT_TestCases` | `Primitive/` | 26 | 25 | 26 |
| `MINT_TestCases` | `Protocols/` | 2 | 1 | 1 |
| `MINT_TestCases` | `Technology_Mapping/` | 11 | 6 | 6 |
| `MINT_TestCases` | `Transport_Networks/` | 3 | 3 | 1 |
| `Quick_Examples` | top-level demos (22 LFR, 5 MINT) | 27 | 27 | 27 |
| `Quick_Test` | `Functional_Chips/` | 4 | 4 | 4 |
| `Quick_Test` | `Literature_Benchmarks/` | 3 | 3 | 3 |
| `Quick_Test` | `Real_Chip/` | 7 | 7 | 7 |
| **All** | | **403** | **329** | **321** |

**Case tables.** `BenchmarkLFRInfo.csv` and `BenchmarkMINTInfo.csv` list every case with its folder, input lines (non-blank, non-comment) and, where TREE-PLACE produced a layout in `tree_full_20261229`, its component counts and layout-quality scores.

**Unplaced inputs for P&R (`*_fromLFR.json` / `*_fromMINT.json`)** were last regenerated on 2026-12-15 with `run_all_LFR_no_PR.sh` (136 cases), `run_all_MINT_no_PR.sh` (226) and `run_all_Quick_Examples.sh` (27); `Results/Quick_Test/Literature_Benchmarks` matches `run_all_Quick_Test.sh` output byte for byte. LFR compilation is now deterministic (same bytes under any `PYTHONHASHSEED`), so rerunning these scripts on an unchanged source leaves the files untouched. Compared with the previous (2026-10-17) files:

- Many LFR results only renamed ports and channels (`port_N` now follows `finput`/`foutput` declaration order); the netlists are graph-isomorphic. In `Tree_Storage_Bus_Mapping`, `ytree_1` and `ytree_2` swapped names.
- LFR VALVE3D now carries the rotation inferred from its FLOW channel (`fluigi/valve_geometry.py`), e.g. `rotation=90` in `Logic_04`, `Rotary_16` and `Aj_Rtpcr_8_Primer`.
- MINT components without an explicit `rotation` no longer get one injected (`LONG CELL TRAP` 270 and `PUMP3D` 90 were dropped).

`<Stem>` matches the source filename (`Dx_1`, `Mfd_005_Chip`, …). Inner artifacts use the same stem.

**Port conventions in sources:** `CIDAR_Lab_Past_Devices/Rotary_16` YTREE leaves use ports 2–17 (trunk 1). `Base/Transposer_Test.mint` VIA control uses port 1. `Mars/Pre_Processor_Dump.mint` MIXER uses ports 1–2.

**Super_MUX series:** sources are `MINT_TestCases/Base/Super_MUX_{2,4,8,16,32,64,128,256,512,1024}.mint` (`leafSpace` 4000). TREE-PLACE order search is capped (`PRalgorithm/core/order_and_mirror.py`, `MAX_ORDER_SEARCH=4096`); n≥8 skips the n! permutation walk. `Results/MINT_TestCases/Base/Super_MUX_<n>/` holds `Super_MUX_<n>_fromMINT.json` and `Super_MUX_<n>_fromMINT_topology.pdf`; run `run_all_MINT.sh` to create `*_fromMINT_PR.json`.

---

Users can contribute new benchmarks to make this microfluidic design benchmark set more robust.
