#!/usr/bin/env bash
# Batch-compile every LLM draft in Scripts/ (one run on the Linux machine).
#
#   cd Neptune_2026
#   bash Microfluidics-Benchmarks/LLM_Assistance_Test/run_llm_test.sh
#
# LFR drafts : Scripts/<provider>/LFR/NN_<device>.lfr
#   -> fluigi synthesize --pre-load <this folder>
#   -> Results/LLM_Assistance_Test/LFR/<provider>/NN_<device>/
# MINT drafts: Scripts/<provider>/MINT/NN_<device>.mint
#   -> fluigi synthesizeFromMINT
#   -> Results/LLM_Assistance_Test/MINT/<provider>/NN_<device>/
#
# --pre-load points at this folder, so `import "library/<Part>.lfr" in a draft
# resolves to library/ here. Library-part JSON comes from user_components/
# at the Neptune_2026 root, so run from that root.
# Each run has a time limit; the outcome of every draft is written to
# Results/LLM_Assistance_Test/compile_log.csv (status: ok / fail / timeout / empty).

set -u
TEST_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BENCH_DIR="$(dirname "$TEST_DIR")"
OUT_DIR="$BENCH_DIR/Results/LLM_Assistance_Test"
LIMIT="${LIMIT:-600}"            # seconds per draft
PROVIDERS="${PROVIDERS:-claude chatgpt deepseek gemini qwen}"

mkdir -p "$OUT_DIR"
LOG="$OUT_DIR/compile_log.csv"
echo "provider,language,file,status,seconds,pr_json" > "$LOG"

run_one () {   # provider language file
  local p="$1" lang="$2" f="$3" stem dest t0 rc status pr
  stem="$(basename "${f%.*}")"
  dest="$OUT_DIR/$lang/$p"
  mkdir -p "$dest"
  if [ ! -s "$f" ]; then
    echo "$p,$lang,$(basename "$f"),empty,0," >> "$LOG"; return
  fi
  t0=$(date +%s)
  if [ "$lang" = LFR ]; then
    timeout "$LIMIT" poetry run fluigi synthesize --pre-load "$TEST_DIR" -o "$dest" "$f" \
      > "$dest/$stem.log" 2>&1
  else
    timeout "$LIMIT" poetry run fluigi synthesizeFromMINT -o "$dest" "$f" \
      > "$dest/$stem.log" 2>&1
  fi
  rc=$?
  pr="$(ls "$dest/$stem"/*_PR.json 2>/dev/null | head -n 1)"
  if [ $rc -eq 124 ]; then status=timeout
  elif [ $rc -eq 0 ] && [ -n "$pr" ]; then status=ok
  else status=fail; fi
  echo "$p,$lang,$(basename "$f"),$status,$(( $(date +%s) - t0 )),${pr#$OUT_DIR/}" >> "$LOG"
  echo "[$status] $p $lang $(basename "$f")"
}

for p in $PROVIDERS; do
  for f in "$TEST_DIR/Scripts/$p/LFR/"*.lfr;  do [ -e "$f" ] && run_one "$p" LFR  "$f"; done
  for f in "$TEST_DIR/Scripts/$p/MINT/"*.mint; do [ -e "$f" ] && run_one "$p" MINT "$f"; done
done
echo "Done. Summary: $LOG"
