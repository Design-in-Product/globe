#!/usr/bin/env bash
# Tests for fire_check.sh's VERDICT (brief 12-13, Klatch: an interrupted
# measurement records VOID, not FAIL — the two have opposite meanings, and a
# verdict that folds them inflates the evidence). Until 2026-12-13 the verdict
# was proven only by planting lines by hand (11-25); this suite plants them.
# Harness: the real script with run_checks' invocation replaced by a planted
# capture file, so every planted line is read through the real keys and the
# real verdict code. Run: bash scripts/test_fire_verdict.sh
set -uo pipefail
cd "$(dirname "$0")/.."
T=$(mktemp -d "${TMPDIR:-/tmp}/fire_verdict.XXXXXX"); trap 'rm -rf "$T"' EXIT
python3 - scripts/fire_check.sh "$T/fc.sh" <<'PY'
import sys
s=open(sys.argv[1]).read()
old='run_checks 2>&1 | tee "$out"'
assert s.count(old)==1, "harness anchor not found exactly once"
open(sys.argv[2],'w').write(s.replace(old,'cat "$PLANT" | tee "$out"'))
PY
[ -s "$T/fc.sh" ] || { echo "fire verdict tests: harness could not be built — exit 2"; exit 2; }
pass=0; fail=0
run() {  # run <want-substring> <name>  (planted capture at $T/plant)
  local want=$1 name=$2 got
  got=$(PLANT="$T/plant" bash "$T/fc.sh" 2>&1 | grep '^VERDICT')
  case "$got" in *"$want"*) pass=$((pass+1));; *) fail=$((fail+1)); echo "FAIL: $name — wanted '$want', verdict read: $got";; esac
}
S='--- end of checks ---'
printf '%s\n' "$S" > "$T/plant";                                                run "clean — no failure line in 1 lines" "A: sentinel alone is clean"
: > "$T/plant";                                                                 run "output is empty" "B: empty capture is not a pass"
printf '%s\n' "  a" "  b" > "$T/plant";                                         run "did not run to completion" "C: capture without the sentinel is not a pass"
printf '%s\n' "  x (NOT OK)" "$S" > "$T/plant";                                 run "1 LINE(S) TO READ above — 1 failure line(s)" "D: one failure line counts as failure"
printf '%s\n' "  x (NOT OK)" "$S" > "$T/plant";                                 run "; 0 unmeasured line(s)" "D2: and as no void"
printf '%s\n' "  y — UNMEASURABLE (NOT OK)" "$S" > "$T/plant";                  run "1 LINE(S) TO READ above — 0 failure line(s)" "E: an unmeasured line is not a failure"
printf '%s\n' "  y — UNMEASURABLE (NOT OK)" "$S" > "$T/plant";                  run "; 1 unmeasured line(s)" "E2: and is counted as a void"
printf '%s\n' "  pages: TIMEOUT — still in_progress" "  pages: did not run (exit 2) — not a pass" "  z (NOT OK)" "$S" > "$T/plant"; run "3 LINE(S) TO READ above — 1 failure line(s)" "F: mixed capture reads 1 failure"
printf '%s\n' "  pages: TIMEOUT — still in_progress" "  pages: did not run (exit 2) — not a pass" "  z (NOT OK)" "$S" > "$T/plant"; run "; 2 unmeasured line(s)" "F2: and 2 unmeasured"
printf '%s\n' "    memo-x-to-pard-timeout-unmeasurable-2026-12-13.md" "$S" > "$T/plant"; run "clean — no failure line in 2 lines" "G: a lowercase memo filename carrying label words stays clean"
# H: the void list is a subset of the failure list in the SCRIPT (read both
# lists from the file, not from this test's idea of them).
fl=$(sed -n "/^FAIL_LABELS='/,/'$/p" scripts/fire_check.sh | sed "s/^FAIL_LABELS='//; s/'$//")
vl=$(sed -n "/^VOID_LABELS='/,/'$/p" scripts/fire_check.sh | sed "s/^VOID_LABELS='//; s/'$//")
nv=0; miss=0
while IFS= read -r v; do [ -n "$v" ] || continue; nv=$((nv+1)); case $'\n'"$fl"$'\n' in *$'\n'"$v"$'\n'*) ;; *) miss=$((miss+1)); echo "  void label not in failure list: $v";; esac; done <<< "$vl"
if [ "$nv" -ge 1 ] && [ "$miss" -eq 0 ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: H: $nv void labels read, $miss missing from the failure list"; fi
# I: cripple control — a verdict that ignores the void key must FAIL this suite:
# with VOIDKEY emptied the mixed capture must no longer read 2 unmeasured.
sed 's/^VOIDKEY=.*/VOIDKEY="NEVER-MATCHES-ANY-LINE"/' "$T/fc.sh" > "$T/fc_crippled.sh"
printf '%s\n' "  pages: TIMEOUT — still in_progress" "  z (NOT OK)" "$S" > "$T/plant"
got=$(PLANT="$T/plant" bash "$T/fc_crippled.sh" 2>&1 | grep '^VERDICT')
case "$got" in *"0 unmeasured line(s)"*) pass=$((pass+1));; *) fail=$((fail+1)); echo "FAIL: I: crippled void key still counted voids: $got";; esac
echo "fire verdict tests: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
