#!/usr/bin/env bash
# Compile every LLM draft under LLM_Assistance_Test/Scripts/ with Neptune.
#
# Run on the Linux machine from anywhere (the script moves to the
# Neptune_2026 root itself, so `poetry run fluigi` and user_components/ work):
#
#   bash Neptune_2026/Microfluidics-Benchmarks/LLM_Assistance_Test/run_llm_test.sh
#
# Options (environment variables):
#   PROVIDERS="claude chatgpt deepseek gemini qwen"   subset of providers
#   LANGS="LFR MINT"                                    subset of languages
#   CASES="01 05"                                       subset of case numbers
#   LIMIT=600                                           seconds per draft
#   e.g.  PROVIDERS=qwen LANGS=MINT bash .../run_llm_test.sh
#
# Inputs : Scripts/<provider>/LFR/NN_<device>.lfr
#          Scripts/<provider>/MINT/NN_<device>.mint
# Outputs: Microfluidics-Benchmarks/Results/LLM_Assistance_Test/
#            LFR/<provider>/NN_<device>/   fluigi synthesize --pre-load <this folder>
#            MINT/<provider>/NN_<device>/  fluigi synthesizeFromMINT
#            LFR|MINT/<provider>/NN_<device>.log   full console output
#            compile_log.csv                       one row per draft
#
# Status per draft:
#   empty        file is empty (placeholder not yet filled): skipped
#   compile_fail no *_fromLFR.json / *_fromMINT.json written (syntax or compile error)
#   pr_fail      compiled, but no *_PR.json (place-and-route failed)
#   timeout      stopped after LIMIT seconds
#   ok           *_PR.json written
# A draft that still contains Markdown fences (```) is compiled as-is and
# flagged in the notes column.
#
# `import "library/<Part>.lfr" in a draft resolves through --pre-load to
# LLM_Assistance_Test/library/; the part geometry comes from
# Neptune_2026/user_components/<Part>.json.

set -u
TEST_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BENCH_DIR="$(dirname "$TEST_DIR")"
NEPTUNE_ROOT="$(dirname "$BENCH_DIR")"
OUT_DIR="$BENCH_DIR/Results/LLM_Assistance_Test"
LIMIT="${LIMIT:-600}"
PROVIDERS="${PROVIDERS:-claude chatgpt deepseek gemini qwen}"
LANGS="${LANGS:-LFR MINT}"
CASES="${CASES:-}"

for tool in poetry timeout; do
  command -v "$tool" >/dev/null 2>&1 || { echo "error: '$tool' not found on PATH" >&2; exit 1; }
done
cd "$NEPTUNE_ROOT" || exit 1
[ -f pyproject.toml ] || { echo "error: $NEPTUNE_ROOT is not the Neptune_2026 root" >&2; exit 1; }

mkdir -p "$OUT_DIR"
LOG="$OUT_DIR/compile_log.csv"
echo "provider,language,case,status,seconds,pr_json,notes" > "$LOG"

want_case () {   # case stem -> 0 if selected
  [ -z "$CASES" ] && return 0
  local n
  for n in $CASES; do case "$1" in "$n"_*) return 0;; esac; done
  return 1
}

run_one () {   # provider language file
  local p="$1" lang="$2" f="$3" stem dest t0 rc status pr notes=""
  stem="$(basename "${f%.*}")"
  dest="$OUT_DIR/$lang/$p"
  mkdir -p "$dest"
  if [ ! -s "$f" ]; then
    echo "$p,$lang,$stem,empty,0,," >> "$LOG"
    echo "[empty]        $p $lang $stem"
    return
  fi
  grep -q '^[[:space:]]*```' "$f" && notes="contains markdown fence"
  # Drop outputs of an earlier run of this draft so the status reflects this run.
  if [ -n "$stem" ] && [ -d "$dest/$stem" ]; then rm -r -- "$dest/$stem"; fi

  t0=$(date +%s)
  if [ "$lang" = LFR ]; then
    timeout "$LIMIT" poetry run fluigi synthesize --pre-load "$TEST_DIR" -o "$dest" "$f" \
      > "$dest/$stem.log" 2>&1
  else
    timeout "$LIMIT" poetry run fluigi synthesizeFromMINT -o "$dest" "$f" \
      > "$dest/$stem.log" 2>&1
  fi
  rc=$?

  pr="$(find "$dest/$stem" -name '*_PR.json' 2>/dev/null | head -n 1)"
  if [ "$rc" -eq 124 ]; then
    status=timeout
  elif [ -n "$pr" ]; then
    status=ok
  elif find "$dest/$stem" \( -name '*_fromLFR.json' -o -name '*_fromMINT.json' \) 2>/dev/null | grep -q .; then
    status=pr_fail
  else
    status=compile_fail
  fi
  echo "$p,$lang,$stem,$status,$(( $(date +%s) - t0 )),${pr#"$OUT_DIR"/},$notes" >> "$LOG"
  printf '[%-12s] %s %s %s\n' "$status" "$p" "$lang" "$stem"
}

for p in $PROVIDERS; do
  for lang in $LANGS; do
    ext="$(echo "$lang" | tr 'A-Z' 'a-z')"
    for f in "$TEST_DIR/Scripts/$p/$lang/"*."$ext"; do
      [ -e "$f" ] || continue
      want_case "$(basename "$f")" || continue
      run_one "$p" "$lang" "$f"
    done
  done
done

echo
echo "Summary (ok / compiled-but-PR-failed / compile_fail / timeout / empty):"
for p in $PROVIDERS; do
  for lang in $LANGS; do
    awk -F, -v p="$p" -v l="$lang" '
      $1==p && $2==l { n[$4]++ }
      END { printf "  %-9s %-4s  ok %d  pr_fail %d  compile_fail %d  timeout %d  empty %d\n",
            p, l, n["ok"], n["pr_fail"], n["compile_fail"], n["timeout"], n["empty"] }' "$LOG"
  done
done
echo "Details: $LOG"
