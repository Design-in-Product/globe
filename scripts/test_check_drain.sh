#!/usr/bin/env bash
# Tests for scripts/check_drain.sh against REAL headings copied from recent
# logs (brief 10-19: a hook whose tests only pass the canonical input cannot
# detect format drift). Add a line to HEADS whenever a new heading shape
# appears in logs/. Run: scripts/test_check_drain.sh  (exit 0 = all pass)
set -uo pipefail
cd "$(dirname "$0")/.."
G=scripts/check_drain.sh
pass=0; fail=0
expect() {  # expect <0|1> <name> <<< input
  local want=$1 name=$2 got
  bash "$G" >/dev/null 2>&1; got=$?
  if [ "$got" = "$want" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: $name (want exit $want, got $got)"; fi
}
# Brief 10-25 (Klatch round 450): a test keyed on "did it refuse" cannot tell a
# guard from its backstop. expect_msg keys the REASON: the refusal must carry
# the named message substring.
MSG_NODRAIN="entry has no line opening with 'Drain:'"
MSG_DEFER='has a deferral term ('
expect_msg() {  # expect_msg <substring> <name> <<< input   (must refuse, with this reason)
  local want=$1 name=$2 err got
  err=$(bash "$G" 2>&1 >/dev/null); got=$?
  if [ "$got" = 1 ] && printf '%s' "$err" | grep -qF -- "$want"; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: $name (want refusal with '$want', got exit $got: ${err:0:120})"; fi
}
# Real heading shapes observed in logs/2026-10-1[2-9]-tessera-log.md as of 2026-10-19:
HEADS=(
  '## 10:22 PT — cycle fire'
  '## 16:22 fire'
  '## 21:16 wake — second cut complete; 1:03 root cause; scheduler misfire caught'
  '## 05:04 wake — prequel v3 Cycles pass launched'
  '## 11:35–12:00 PT — xian'"'"'s second round'
  '## 10:45–11:30 PT — xian in session: first-cut review'
  '## 16:22 PT — Duty-cycle fire (scheduled) — new rule: outside people'"'"'s details'
  '## 17:04 PT — mail wake: Pard'"'"'s "render is fine; one disk note"'
)
for h in "${HEADS[@]}"; do
  expect 1 "no Drain under: $h" <<< "$h
Sync: fine. Mail: none."
  expect 0 "Drain under: $h" <<< "$h
Sync: fine.
Drain: health check only; nothing else unblocked."
  expect 0 "bold Drain under: $h" <<< "$h
**Drain:** done."
  # Brief 11-19 (Klatch): a no-op transform that flips a gate exposes a key on
  # textual coincidence. Both forms below render identically to "Drain:" and
  # both refused on 2026-11-19 before the key was widened.
  expect 0 "bold closed before the colon under: $h" <<< "$h
**Drain**: done."
  expect 0 "Drain line indented three spaces under: $h" <<< "$h
   Drain: done."
done
# Deferral grammar
expect 1 "deferral without blocker" <<< '## 16:22 fire
Drain: deferred the ship to tomorrow.'
expect 0 "deferral with blocker:" <<< '## 16:22 fire
Drain: health check. Deferred: ship (blocker: xian has not watched the cut).'
expect 0 "deferral with waits on" <<< '## 16:22 fire
Drain: ship waits on xian watching the cut.'
# Deferral vocabulary (widened 2026-10-23, brief: One Job's hook caught these variants)
for w in 'postponed the ship' 'ship on hold' 'parked the ship' 'punted the ship' 'ship next cycle' 'ship next session' 'deferring the ship'; do
  expect 1 "deferral variant without blocker: $w" <<< "## 16:22 fire
Drain: $w."
  expect 0 "deferral variant with blocker: $w" <<< "## 16:22 fire
Drain: $w (blocker: xian has not watched the cut)."
done
# Ordinary words that are not deferrals must not trip it
expect 0 "prose containing 'later' only outside Drain" <<< '## 16:22 fire
Later in the day the render finished.
Drain: all done.'
expect 0 "Drain mentions a park (the noun) with no deferral" <<< '## 16:22 fire
Drain: done; nothing parked.'
# Two entries in one diff: the first lacks Drain, the second has it
expect 1 "first of two entries lacks Drain" <<< '## 10:22 fire
Sync.
## 16:22 fire
Drain: ok.'
# Editing an existing heading (rename, time fix) adds only the heading line;
# its Drain line is unchanged and absent from the diff — must pass.
expect 0 "renamed heading, no added body" <<< '## 16:51 — xian in session: second cut approved and SHIPPED (heading time from the ship commit'"'"'s clock)'
expect 0 "renamed heading then a new full entry" <<< '## 16:51 — ship (time fixed)
## 17:05 — mail wake
Pard acked.
Drain: corrections sent.'
expect 1 "renamed heading then a new entry lacking Drain" <<< '## 16:51 — ship (time fixed)
## 17:05 — mail wake
Pard acked.'
# Non-entry additions (a top-level title, body text) do not open a block
expect 0 "title and prose only" <<< '# 2026-10-19 — Tessera log
some added prose'
# Reason-keyed refusals: the two guards have different messages.
expect_msg "$MSG_NODRAIN" "missing Drain refuses for the missing-Drain reason" <<< '## 16:22 fire
Sync: fine.'
expect_msg "$MSG_DEFER" "bare deferral refuses for the deferral reason" <<< '## 16:22 fire
Drain: postponed the ship.'
# Brief 11-23 (Klatch unit-505): the gate reads bytes, not intent. A mid-line
# mention of the token is not the Drain line (refused); a body line that OPENS
# with the token satisfies the gate even when it is only a note about the
# convention — so a note must never open with it. Both directions pinned.
expect_msg "$MSG_NODRAIN" "a mid-line mention of the token is not the Drain line (brief 11-23)" <<< '## 10:22 PT — fire
the Drain: convention is enforced by pre-commit.'
expect 0 "a body line that opens with the token satisfies the gate — bytes, not intent (brief 11-23)" <<< '## 10:22 PT — fire
Drain: lines are enforced by the hook (a note about the convention, not a drain line).'
# Brief 12-08 (Klatch unit-589vocab): the vocabulary runs over the whole Drain
# PARAGRAPH. 85 of 219 corpus Drain lines wrap onto a second physical line; the
# first-line-only gate refused six real paragraphs whose blocker sat on the
# continuation and could not see a deferral written there. Shapes copied from
# logs/2026-10-08 and 2026-10-13.
expect 0 "wrapped Drain, blocker on the continuation (real 10-13 shape)" <<< '## 16:22 fire
Drain: health check; mail re-read, nothing new; nothing unblocked beyond
the running render (blocker: wall clock).'
expect_msg "$MSG_DEFER" "wrapped Drain, deferral on the continuation without a blocker" <<< '## 16:22 fire
Drain: health check; mail re-read, nothing new. The v8 ship is
deferred to the next fire.'
expect 0 "a deferral in prose after a blank line is not the Drain paragraph" <<< '## 16:22 fire
Drain: done; nothing deferred.

The ship itself is deferred until the cut is watched — noted for the handoff, not a drain deferral.'
expect_msg "$MSG_NODRAIN" "a wrapped Drain paragraph closes at the next heading" <<< '## 10:22 fire
Drain: done; the ship waits on xian
watching the cut.
## 16:22 fire
Sync: fine.'
# Cripple pass: delete one guard at a time in a scratch copy and prove the
# cases above go green against the crippled guard — i.e. they were testing THAT
# guard, not a backstop. If a crippled copy still refuses, the test is not binding.
SCRATCH="${TMPDIR:-/tmp}/check_drain_cripple.$$"
cripple() {  # cripple <name> <sed-expr> <input> : crippled guard must now exit 0
  local name=$1 expr=$2 input=$3 got
  sed -e "$expr" "$G" > "$SCRATCH"
  cmp -s "$G" "$SCRATCH" && { fail=$((fail+1)); echo "FAIL: cripple '$name' changed nothing (sed matched no line)"; return; }
  printf '%s\n' "$input" | bash "$SCRATCH" >/dev/null 2>&1; got=$?
  if [ "$got" = 0 ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: cripple '$name' still refuses (exit $got) — the test above is proving a backstop, not this guard"; fi
}
# Brief 12-22 (Klatch units 663-665): the red message names the measurement and
# the matched term. The 12-21 shape: a Drain paragraph that deferred nothing but
# carried "next fire" was refused as "defers work"; the message now says which
# term matched and which phrases would have cleared it.
expect_msg "deferral term ('next fire')" "red message names the matched deferral term (12-21 shape)" <<< '## 16:22 fire
- did a thing.

Drain: closed; this commit'"'"'s proof is read at the next fire. Deferrals as in the entries above.'
expect_msg "blocker phrases (blocked on / blocker:" "red message lists the blocker phrases that would clear it" <<< '## 16:22 fire
- x

Drain: deferred the read.'
cripple "no check_block at end"    '/^check_block$/d'                               '## 16:22 fire
Sync: fine.'
cripple "deferral branch disarmed" '/has a deferral term/,/bad=1/s/bad=1/:/' '## 16:22 fire
Drain: postponed the ship.'
cripple "continuation join disarmed (brief 12-08)" '/continuation of a wrapped Drain line/s/dpara="\$dpara \$line"/:/' '## 16:22 fire
Drain: health check; mail re-read, nothing new. The v8 ship is
deferred to the next fire.'
rm -f "$SCRATCH"
echo "check_drain tests: $pass passed, $fail failed"
[ "$fail" = 0 ]
