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
├── Prompt_Packets/<provider>/<provider>_en2{lfr,mint}.txt   one plain-text instruction file per provider and language
├── library/                           black-box LFR headers of the library parts
├── Scripts/<provider>/LFR/NN_<device>.lfr     LLM drafts, 9 per provider
├── Scripts/<provider>/MINT/NN_<device>.mint   LLM drafts, 9 per provider
├── run_llm_test.sh                    one batch run on Linux (see Scoring)
└── run_log.csv                        one row per draft

Results/LLM_Assistance_Test/           (Neptune outputs, written by run_llm_test.sh)
├── LFR/<provider>/NN_<device>/        fluigi synthesize output (*_PR.json)
├── MINT/<provider>/NN_<device>/       fluigi synthesizeFromMINT output (*_PR.json)
└── compile_log.csv                    provider, language, file, status, seconds
```

**What `library/` is for.** Briefs 05, 07, 08 and 09 use library parts (DIYcomponent, TapFork, YTreeInlet2, CrossJunction, CrossArm*). In LFR a draft uses such a part with `` `import "library/<Part>.lfr" `` and an instance line, so the compiler must find that header file. The files here are copies of `Quick_Examples/library/` and `Quick_Test/Real_Chip/library/`: each is only a module header that declares the part's ports (a black box). The part's geometry comes from `user_components/<Part>.json` at the Neptune_2026 root. `run_llm_test.sh` passes this folder to `--pre-load`, so drafts compile in place without copying files. MINT drafts do not use `library/`; they name the entity directly.

Providers: `claude`, `deepseek`, `gemini`, `chatgpt`, `qwen`.

The LFR and MINT briefs carry the same device description; only the library-part interface lines (import path and port names for LFR, entity name and terminal numbers for MINT) and the last sentence differ. The briefs give no syntax hints: language guidance comes only from the prompt package.

## Protocol

1. Instructions: `Prompt_Packets/<provider>/<provider>_en2lfr.txt` for LFR, `..._en2mint.txt` for MINT. Each file is the provider's `en2lfr_system.txt` / `en2mint_system.txt` from `Neptune_2026/Prompt/` followed by the matching syntax manual, as one UTF-8 text file (about 21k / 15k characters). The same delivery is used for all five providers: no zip, no custom-instruction field, no project files.
2. One new chat per draft (no shared history between devices or languages). The first and only message is the full packet text, a blank line, then the brief file text, unchanged. Thinking or reasoning modes: record whether they were on.
3. Save the model's code only (strip prose and Markdown fences) to `Scripts/<provider>/<LFR|MINT>/NN_<device>.<lfr|mint>` (same `NN_<device>` stem as the brief). If the reply contains no code, save an empty file and note it.
4. Record one row in `run_log.csv`: provider, model name and version as shown in the interface, date, device, language, file, notes (e.g. reasoning mode, reply had extra text).
5. Do not edit or retry a draft. One round only.

## Scoring

| Level | Question | Where |
|---|---|---|
| L1 syntax | Does the LFR / MINT parser accept the file? | local (pylfr / pymint grammar) |
| L2 compile | LFR → MINT (`compile_lfr`); MINT → unplaced JSON. No placement and routing. | Neptune on Linux, one batch run |
| L3 topology | Same component types and typed connections as the golden MINT (geometry ignored) | local |

L2 run (Linux, once, from the Neptune_2026 root):

```bash
bash Microfluidics-Benchmarks/LLM_Assistance_Test/run_llm_test.sh
# options: LIMIT=600 (seconds per draft), PROVIDERS="claude qwen"
```

It runs `fluigi synthesize --pre-load LLM_Assistance_Test` on each LFR draft and `fluigi synthesizeFromMINT` on each MINT draft, and writes into `Results/LLM_Assistance_Test/{LFR,MINT}/<provider>/`. Full synthesis also places and routes, so a draft that compiles but fails in TREE-PLACE is logged as `fail`; check its `.log` to tell compile errors from placement errors.

Table cells: ✓ compiles and topology matches; ◐ compiles, topology differs; ✗ does not compile.
