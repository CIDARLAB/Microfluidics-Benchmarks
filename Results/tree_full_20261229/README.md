# TREE-PLACE, TREE_PLACE_REFINE=1

Final 2026-12-29 TREE-PLACE run (algorithm caf7efa, refinement on) used for the paper.

Copied from `Neptune_2026/outputs/endpoint_repair_20261229/full_v3` at Neptune_2026 `f2387ba`. One row per place-and-route input of the benchmark (403: 136 LFR, 226 MINT, 27 Quick_Examples, 14 Quick_Test). Every row maps to one compiled input under `Results/<suite>/`; its `input_sha256` matches that file after converting line endings to CRLF, as in the run.

| Suite | Inputs | Success | Fail | Timeout |
|---|---:|---:|---:|---:|
| lfr | 136 | 105 | 31 | 0 |
| mint | 226 | 183 | 43 | 0 |
| quick | 27 | 27 | 0 | 0 |
| quick_test | 14 | 14 | 0 | 0 |
| all | 403 | 329 | 74 | 0 |

- `detailed_report.json`: per-case status, timing, DRC and paths (paths relative to this folder).
- `artifacts/<case>/`: layouts of successful cases (and diagnostics of some failures).
- `scores.csv`: quality scores; cases without a layout have empty scores.
