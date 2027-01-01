# LLM_Assistance_Test

English-to-LFR and English-to-MINT drafting test for the Neptune paper (Supplementary Section 1; Results §2.3; Fig. 2e).
It replaces the earlier three-round `prompt_test` stability run, which used an older prompt package and older language version.

**Design:** 9 devices × 5 LLMs × 2 languages (LFR, MINT) = 90 planned drafts; 75 were made (ChatGPT runs a subset, see "Drafts in this folder and ChatGPT scope"). Three devices from each of three evidence tiers: tier 1 single-feature examples, tier 2 composite functional chips, tier 4 fabricated chips. Tier 3 (literature devices) is left out: their layout details live in the MINT and cannot be stated fairly in an English description, and MiChip has no LFR.

## Devices

| # | Tier | Device | Golden LFR | Golden MINT | Library parts |
|---|---|---|---|---|---|
| 01 | 1 | `flow_only_demo` | `Quick_Examples/flow_only_demo.lfr` | `Quick_Examples/flow_only_demo.mint` | - |
| 02 | 1 | `multi_mixer` | `Quick_Examples/multi_mixer.lfr` | `Quick_Examples/multi_mixer.mint` | - |
| 03 | 1 | `flow_and_control_demo` | `Quick_Examples/flow_and_control_demo.lfr` | `Quick_Examples/flow_and_control_demo.mint` | - |
| 04 | 2 | `Device_1_Mixer_Ytree8` | `Quick_Test/Functional_Chips/Device_1_Mixer_Ytree8.lfr` | `Quick_Test/Functional_Chips/Device_1_Mixer_Ytree8.mint` | - |
| 05 | 2 | `Device_2_Mixer_Junction_Two_Chambers` | `Quick_Test/Functional_Chips/Device_2_Mixer_Junction_Two_Chambers.lfr` | `Quick_Test/Functional_Chips/Device_2_Mixer_Junction_Two_Chambers.mint` | DIYcomponent |
| 06 | 2 | `Device_3_Droplet_Trunk_Valved_Outlets` | `Quick_Test/Functional_Chips/Device_3_Droplet_Trunk_Valved_Outlets.lfr` | `Quick_Test/Functional_Chips/Device_3_Droplet_Trunk_Valved_Outlets.mint` | - |
| 07 | 4 | `test_device_v4_2MUX_fork2Via` | `Quick_Test/Real_Chip/test_device_v4_2MUX_fork2Via.lfr` | `Quick_Test/Real_Chip/test_device_v4_2MUX_fork2Via.mint` | TapFork |
| 08 | 4 | `Y_Junction_Inlet2_DIY` | `Quick_Test/Real_Chip/Y_Junction_Inlet2_DIY.lfr` | `Quick_Test/Real_Chip/Y_Junction_Inlet2_DIY.mint` | DIYcomponent, YTreeInlet2 |
| 09 | 4 | `Cross_DIY_Four_Ports` | `Quick_Test/Real_Chip/Cross_DIY_Four_Ports.lfr` | `Quick_Test/Real_Chip/Cross_DIY_Four_Ports.mint` | CrossJunction, CrossArmSerpentine, CrossArmChamber, CrossArmFilter |

Golden paths are relative to `Microfluidics-Benchmarks/`. All nine devices already have a golden LFR and a golden MINT, so no Neptune run is needed to make the references.

## Folder layout

```text
LLM_Assistance_Test/                    (inputs and drafts)
├── Briefs/LFR/NN_<device>.txt         message text, one file per chat, for English→LFR
├── Briefs/MINT/NN_<device>.txt        same description, ends with "Write MINT code"
├── library/                           black-box LFR headers of the library parts
├── Scripts/<provider>/LFR/NN_<device>.lfr     LLM drafts
├── Scripts/<provider>/MINT/NN_<device>.mint   LLM drafts
└── run_log.csv                        one row per draft

Results/LLM_Assistance_Test/           (Neptune outputs, written by Neptune_2026/sh_scripts/run_llm_test.sh)
├── LFR/<provider>/NN_<device>/        fluigi synthesize output (*_PR.json)
├── MINT/<provider>/NN_<device>/       fluigi synthesizeFromMINT output (*_PR.json)
└── compile_log.csv                    provider, language, file, status, seconds
```

**What `library/` is for.** Briefs 05, 07, 08 and 09 use library parts (DIYcomponent, TapFork, YTreeInlet2, CrossJunction, CrossArm*). In LFR a draft uses such a part with `` `import "library/<Part>.lfr" `` and an instance line, so the compiler must find that header file. The files here are copies of `Quick_Examples/library/` and `Quick_Test/Real_Chip/library/`: each is only a module header that declares the part's ports (a black box). The part's geometry comes from `user_components/<Part>.json` at the Neptune_2026 root. `Neptune_2026/sh_scripts/run_llm_test.sh` passes this folder to `--pre-load`, so drafts compile in place without copying files. MINT drafts do not use `library/`; they name the entity directly.

Providers: `claude`, `deepseek`, `gemini`, `chatgpt`, `qwen`.

The LFR and MINT briefs carry the same device description; only the library-part interface lines (import path and port names for LFR, entity name and terminal numbers for MINT) and the last sentence differ. The briefs give no syntax hints: language guidance comes only from the prompt package.

## Protocol

1. Instructions: the prompts live only in `Neptune_2026/Prompt/` (this case repository holds no prompt files). Each provider has one package, `Neptune_2026/Prompt/packages/Neptune_prompt_<folder>.zip`, where `<folder>` is `anthropic` (claude), `openai` (chatgpt), `google_gemini` (gemini), `deepseek` or `alibaba_qwen` (qwen). Use `en2lfr.txt` from that package for LFR and `en2mint.txt` for MINT. Each file is that provider's rules followed by the matching syntax manual (about 23k / 15k characters). The same delivery is used for all five providers: that one `.txt` file is uploaded to the chat as an attachment, not the whole zip and not pasted as text, so every model receives the same rules (apart from the short provider note) and only the ones for the task.
2. One new chat per draft (no shared history between devices or languages). The first and only message has `en2lfr.txt` or `en2mint.txt` attached, and its text is the brief file text, unchanged, with nothing added. Use a temporary / incognito chat where the site offers one, so that memory and custom instructions do not carry over. Thinking or reasoning modes: record whether they were on.
3. Paste the model's code only (strip prose and Markdown fences) into `Scripts/<provider>/<LFR|MINT>/NN_<device>.<lfr|mint>`. If the reply contains no code, save an empty file and note it.
4. Record one row in `run_log.csv`: provider, model name and version as shown in the interface, date, device, language, file, notes (e.g. reasoning mode, reply had extra text).
5. Do not edit or retry a draft. A message is sent again only when the site returned no output or the wrong prompt file was attached; this is noted in `run_log.csv`.

## Drafts in this folder and ChatGPT scope

`Scripts/` holds one draft per case, all made with the final prompt (Neptune_2026 `Prompt/`): 39 LFR and 36 MINT, 75 in total. Claude, DeepSeek, Gemini and Qwen have all 9 devices in both languages; ChatGPT has three LFR drafts, one device per tier.

The prompt was revised after a first pass over the same nine devices, so the results show feasibility, not expected accuracy on new devices. Local checks (parser, `compile_lfr` / `compile_mint`, topology against the golden MINT; no placement and routing):

| Prompt | Drafts | Syntax | Compile | Topology matches |
|---|---|---|---|---|
| First version | 75 | 74 | 68 | 63 |
| Final version | 75 | 75 | 75 | 74 |

The Linux batch run placed and routed all 75 final drafts (39 LFR, 36 MINT; `Results/LLM_Assistance_Test/`). The stored results are from the rerun of 2026-12-31 with `TREE_PLACE_REFINE=1` (Neptune_2026 `f2387ba`): 74 of 75 layouts match the golden topology, and none has crossing control lines. Refinement changed 48 of the 75 layouts (devices 07 and 09 are unchanged); it kept every netlist and added no audit finding or channel contact compared with the 2026-12-29 run without refinement. In an earlier run three MINT layouts of device 07 (Claude, Gemini, Qwen) had two crossing control lines although the drafts are right; Neptune now rewrites that `NODE` fork before placement (`docs/PR_ALGORITHM_FIXES_2026-12-28.md` in Neptune_2026).

The one mismatch with the final prompt is Qwen MINT 03: one control port drives both valves. The first-pass drafts are not kept in this repository. The first pass had ChatGPT LFR 01-03, the final set has 03, 05 and 09.

| Tier | ChatGPT device | Why this one |
|---|---|---|
| 1 | 03 `flow_and_control_demo` | ChatGPT's first-pass draft did not compile; tests the control and nested-`if` rules |
| 2 | 05 `Device_2_Mixer_Junction_Two_Chambers` | tests the plain-fork and geometry rules |
| 4 | 09 `Cross_DIY_Four_Ports` | tests the statement-order rule for library parts |

**Why only three:** the test uses the free ChatGPT plan, and the prompt is delivered as a file attachment. In the first pass the plan stopped accepting attachments after three files and asked us to wait until the next day. Pasting the prompt as text instead would have changed the delivery method for one provider only. With three drafts available, one per tier covers all three tiers. Report ChatGPT as n = 3, LFR only, and do not compare its pass rate directly with providers that ran the full set.

## Scoring

| Level | Question | Where |
|---|---|---|
| L1 syntax | Does the LFR / MINT parser accept the file? | local (pylfr / pymint grammar) |
| L2 compile | LFR → MINT (`compile_lfr`); MINT → unplaced JSON. The batch run also places and routes; `pr_fail` still counts as compiled. | Neptune on Linux, one batch run |
| L3 topology | Same component types and typed connections as the golden MINT (geometry ignored; `NODE` rule below) | local |

**`NODE` rule (L3).** Channels that meet at a `NODE` and channels that connect directly count as the same topology. A `NODE` is only a meeting point, not a device component. This applies to drafts in both languages and to the golden MINT:

- Leave `NODE` out of the component comparison, and do not compare the number of `NODE`s or `CHANNEL`s.
- Treat all terminals joined through `NODE`s, or through channels that share a terminal, as one connection. Compare which component terminals are joined.
- Valves still count. Each valve must control the same branch as in the golden MINT, so do not merge across a channel that carries a valve.

Example, device 03: the golden MINT connects the mixer and inlet3 directly to the outlet `PORT`, with one valve on each channel. A draft that joins the two valved channels at a `NODE` and then runs one channel to the outlet matches. A draft with a single valve after the `NODE` does not. Device 07 follows the same rule: the TapFork may join the middle trunk at a `NODE` or directly at a MUX trunk terminal.

L2 run (Linux, once; the script moves to the Neptune_2026 root itself):

```bash
bash Neptune_2026/sh_scripts/run_llm_test.sh   # or ./sh_scripts/run_llm_test.sh from the Neptune_2026 root
# subsets: PROVIDERS="qwen deepseek"  LANGS=MINT  CASES="01 05"  LIMIT=600
```

The script runs every draft in `Scripts/` (75). `DRY_RUN=1` lists them without running anything. Commit the whole `Results/LLM_Assistance_Test/` folder afterwards; its `.log` files are exempt from the `Results/**/*.log` ignore rule.

Each LFR draft runs through `fluigi synthesize --pre-load LLM_Assistance_Test` and each MINT draft through `fluigi synthesizeFromMINT`. Outputs go to `Results/LLM_Assistance_Test/{LFR,MINT}/<provider>/NN_<device>/`, with the console output in `NN_<device>.log` next to it. `Results/LLM_Assistance_Test/compile_log.csv` has one row per draft with a status: `empty` (placeholder not filled, skipped), `compile_fail` (no `*_fromLFR.json` / `*_fromMINT.json`), `pr_fail` (compiled, no `*_PR.json`), `timeout`, or `ok`. Drafts that still contain Markdown fences are compiled as they are and flagged in the notes column. Re-running a draft replaces its earlier output folder.

Table cells: ✓ compiles and topology matches; ◐ compiles, topology differs; ✗ does not compile.
