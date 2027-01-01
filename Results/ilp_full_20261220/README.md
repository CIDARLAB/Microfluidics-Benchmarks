# MILP (staged, standard / best-verified)

Formal 2026-12-20 MILP run used for the paper (Section 2.4, Table 1, ED 5).

Copied from `Neptune_2026/outputs/fair_20261220_99130ba_cpu1/ilp_run` at Neptune_2026 `f2387ba`. The original run covered 454 inputs. 51 inputs whose test case was later removed from `LFR_TestCases` / `MINT_TestCases` were dropped (listed under `filtered_from.removed_cases` in `detailed_report.json`). Every remaining row maps to one compiled input under `Results/<suite>/`; its `input_sha256` matches that file after converting line endings to CRLF, as in the run.

| Suite | Inputs | Success | Fail | Timeout |
|---|---:|---:|---:|---:|
| lfr | 136 | 106 | 12 | 18 |
| mint | 226 | 174 | 27 | 25 |
| quick | 27 | 27 | 0 | 0 |
| quick_test | 14 | 14 | 0 | 0 |
| all | 403 | 321 | 39 | 43 |

- `detailed_report.json`: per-case status, timing, DRC and paths (paths relative to this folder).
- `artifacts/<case>/`: layouts of successful cases (and diagnostics of some failures).
- `scores.csv`: quality scores; cases without a layout have empty scores.
