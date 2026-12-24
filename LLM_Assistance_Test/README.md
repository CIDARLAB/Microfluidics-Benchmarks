# LLM_Assistance_Test

English-to-LFR and English-to-MINT drafting test for the Neptune paper (Supplementary Section 1; Results §2.3; Fig. 2e).
It replaces the earlier three-round `prompt_test` stability run, which used an older prompt package and older language version.

**Design:** 9 devices × 5 LLMs × 2 languages (LFR, MINT) × 1 round = 90 drafts. Three devices from each of three evidence tiers: tier 1 single-feature examples, tier 2 composite functional chips, tier 4 fabricated chips. Tier 3 (literature devices) is left out: their layout details live in the MINT and cannot be stated fairly in an English description, and MiChip has no LFR.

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
├── Briefs/LFR/NN_<device>.txt         paste one file per chat for English→LFR
├── Briefs/MINT/NN_<device>.txt        same description, ends with "Write MINT code"
├── library/                           black-box LFR headers of the library parts
├── Scripts/<provider>/LFR/NN_<device>.lfr     LLM drafts, 9 per provider (empty placeholders until filled)
├── Scripts/<provider>/MINT/NN_<device>.mint   LLM drafts, 9 per provider (empty placeholders until filled)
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

1. Instructions: the prompts live only in `Neptune_2026/Prompt/` (this case repository holds no prompt files). Each provider has one package, `Neptune_2026/Prompt/packages/Neptune_prompt_<folder>.zip`, where `<folder>` is `anthropic` (claude), `openai` (chatgpt), `google_gemini` (gemini), `deepseek` or `alibaba_qwen` (qwen). Use `en2lfr.txt` from that package for LFR and `en2mint.txt` for MINT. Each file is that provider's rules followed by the matching syntax manual (about 21k / 15k characters). The same delivery is used for all five providers: the text of that one file is pasted into the chat, not the whole zip, so every model sees exactly the same instructions and only the ones for the task.
2. One new chat per draft (no shared history between devices or languages). The first and only message is the full text of `en2lfr.txt` or `en2mint.txt`, a blank line, then the brief file text, unchanged. Thinking or reasoning modes: record whether they were on.
3. Paste the model's code only (strip prose and Markdown fences) into the existing placeholder `Scripts/<provider>/<LFR|MINT>/NN_<device>.<lfr|mint>`. If the reply contains no code, save an empty file and note it.
4. Record one row in `run_log.csv`: provider, model name and version as shown in the interface, date, device, language, file, notes (e.g. reasoning mode, reply had extra text).
5. Do not edit or retry a draft. One round only.

## Scoring

| Level | Question | Where |
|---|---|---|
| L1 syntax | Does the LFR / MINT parser accept the file? | local (pylfr / pymint grammar) |
| L2 compile | LFR → MINT (`compile_lfr`); MINT → unplaced JSON. No placement and routing. | Neptune on Linux, one batch run |
| L3 topology | Same component types and typed connections as the golden MINT (geometry ignored) | local |

L2 run (Linux, once; the script moves to the Neptune_2026 root itself):

```bash
bash Neptune_2026/sh_scripts/run_llm_test.sh   # or ./sh_scripts/run_llm_test.sh from the Neptune_2026 root
# subsets: PROVIDERS="qwen deepseek"  LANGS=MINT  CASES="01 05"  LIMIT=600
```

Each LFR draft runs through `fluigi synthesize --pre-load LLM_Assistance_Test` and each MINT draft through `fluigi synthesizeFromMINT`. Outputs go to `Results/LLM_Assistance_Test/{LFR,MINT}/<provider>/NN_<device>/`, with the console output in `NN_<device>.log` next to it. `Results/LLM_Assistance_Test/compile_log.csv` has one row per draft with a status: `empty` (placeholder not filled, skipped), `compile_fail` (no `*_fromLFR.json` / `*_fromMINT.json`), `pr_fail` (compiled, no `*_PR.json`), `timeout`, or `ok`. Drafts that still contain Markdown fences are compiled as they are and flagged in the notes column. Re-running a draft replaces its earlier output folder.

Table cells: ✓ compiles and topology matches; ◐ compiles, topology differs; ✗ does not compile.
