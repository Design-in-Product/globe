#!/usr/bin/env bash
# Drain guard: reads ADDED log lines on stdin (the "+" side of a staged diff,
# prefixes stripped) and refuses when a new entry lacks a "Drain:" line, or a
# Drain line defers work without naming a blocker. Exit 0 = pass, 1 = refuse.
#
# xian's rule via Janus, 2026-10-08: "the fire is a wake, not a time-box"
# (designinproduct/docs/conventions/duty-cycle-drain.md). Called from
# scripts/hooks/pre-commit; tested by scripts/test_check_drain.sh.
#
# Brief 11-23 (Klatch unit-505): this gate reads bytes, not intent. A body line
# that OPENS with "Drain:" counts as the Drain line whatever it goes on to say,
# and a mid-line "Drain:" counts as nothing — so a note about the convention
# must never open with the token. Pinned both ways in the tests.
#
# Deferral vocabulary widened 2026-10-23 after One Job's hook caught "postponed/on hold"
# variants the narrower list let through (brief 10-23).
# Brief 12-08 (Klatch unit-589vocab): a hand-typed vocabulary fails both ways at
# once. Measured against all 219 Drain lines in logs/ on 2026-12-08: ten of the
# twelve deferral terms never occur ("deferred" 138, "next fire" 2, the rest 0)
# and two of the seven blocker phrases never occur — dead weight that looks like
# coverage. The gap half was structural, not lexical: 85 of the 219 Drain lines
# wrap onto a second physical line, and this gate read only the first, so a
# blocker on the continuation was invisible (six corpus paragraphs would be
# refused today) and a deferral on the continuation was unchecked (none in the
# corpus, by luck). The gate now joins a Drain paragraph — the Drain line plus
# every following non-blank line up to a blank line or heading — before
# applying the vocabulary. The dead-weight terms stay: no authority source
# enumerates deferral words, and removing them buys nothing but a shorter line.
# Block opener: ANY "## " heading. Brief 10-19 (One Job, DinP): a guard that
# opens blocks only on one canonical heading shape ("## HH:MM PT — ...")
# silently checks nothing once the headings drift — here they drifted to
# "## 16:22 fire", "## 21:16 wake — ...", "## 11:35–12:00 PT" on 10-16 and
# eight entries went unchecked. Every ## section in a tessera log is an
# entry (one per fire or wake), so every one carries a Drain line.
set -uo pipefail
bad=0; head=""; seen_drain=0; in_block=0; body=0; dpara=""
# A heading with NO added body lines is an edit to an existing heading (a
# rename, a time fix), not a new entry: its Drain line is unchanged and so
# not in the diff. Only a heading followed by added body is checked.
# Brief 12-22 (Klatch units 663-665): a gate's red message names exactly what
# was measured, not the neighbouring meaning it gets read as. This gate reads
# bytes: "no line opening with Drain:" and "a deferral TERM present and none of
# the blocker PHRASES", never "defers work". On 2026-12-21 a Drain paragraph
# that deferred nothing ("this commit's proof is read at the next fire") was
# refused as "defers work without naming a blocker" and the author had to guess
# which word tripped it. Both messages now say the measurement and print the
# matched term and the phrase list.
DEFER_RE='\b(defer|deferred|deferring|later|next (fire|cycle|time|session)|tomorrow|postponed?|on hold|parked?|punt(ed)?|when (I|time) (get|allow)s?|by [0-9]{1,2}:[0-9]{2})\b'
BLOCKER_RE='(blocked on|blocker:|waits? on|waiting on|needs .* from|owed by|awaits)'
NEGATION_RE='\b(nothing|none|no|not) (is |was |were )?(deferred|postponed|parked|punted|on hold)\b'
BLOCKER_LIST='blocked on / blocker: / waits on / waiting on / needs … from / owed by / awaits'
check_block() {
  if [ "$in_block" = 1 ] && [ "$body" -gt 0 ] && [ "$seen_drain" = 0 ]; then
    echo "check_drain: entry has no line opening with 'Drain:' (measured: no added line in the entry starts with the token) — refused:" >&2; echo "    $head" >&2; bad=1
  fi
}
# The deferral vocabulary runs over the whole Drain paragraph (brief 12-08):
# called when the paragraph closes — at a blank line, a heading, or the end.
check_dpara() {
  [ -n "$dpara" ] || return 0
  local term
  term=$(printf '%s' "$dpara" | grep -oiE "$DEFER_RE" | head -1)
  if [ -n "$term" ] && \
     ! printf '%s' "$dpara" | grep -qiE "$BLOCKER_RE" && \
     ! printf '%s' "$dpara" | grep -qiE "$NEGATION_RE"; then
    echo "check_drain: Drain paragraph has a deferral term ('$term') and none of the blocker phrases ($BLOCKER_LIST) — refused:" >&2
    echo "    ${dpara:0:160}" >&2; bad=1
  fi
  dpara=""
}
while IFS= read -r line; do
  if printf '%s' "$line" | grep -qE '^## '; then
    check_dpara; check_block; head="$line"; in_block=1; seen_drain=0; body=0
  elif [ -z "${line// /}" ]; then
    check_dpara
  elif [ "$in_block" = 1 ]; then
    body=$((body+1))
  fi
  # Key widened 2026-11-19 (brief 11-19, Klatch): "**Drain**:" and a Drain line
  # indented up to three spaces render exactly as "Drain:" and flipped this gate
  # in a no-op cripple — a key a meaning-preserving rewrite can flip measures
  # textual coincidence. Four spaces is a Markdown code block, so not covered.
  if printf '%s' "$line" | grep -qiE '^ {0,3}\**Drain\**:'; then
    check_dpara; seen_drain=1; dpara="$line"
  elif [ -n "$dpara" ] && [ -n "${line// /}" ] && ! printf '%s' "$line" | grep -qE '^## '; then
    dpara="$dpara $line"   # continuation of a wrapped Drain line (brief 12-08)
  fi
done
check_dpara
check_block
if [ "$bad" != 0 ]; then
  echo "    Rule: a fire is a wake, not a time-box. Do unblocked work now; defer only with a named blocker." >&2
  exit 1
fi
exit 0
