#!/bin/bash
# scripts/mail_check.sh [SINCE]
#
# The drain's mail re-check, as a script with the fire check's semantics
# instead of a retyped one-liner (brief 12-16, Weather: a source with its own
# gaps needs its own gap policy; silence from a failed read must not look like
# "nothing new"). Until 2026-12-16 the drain re-checks ran `git fetch -q` on
# each sibling clone and then `git log`, so a failed fetch read as a clean
# check. This script reports three states and exits with each:
#   0  CLEAN       every fetch succeeded and no memo naming me landed since SINCE
#   1  NEW         at least one memo naming me landed since SINCE (listed)
#   2  UNMEASURED  a fetch failed: that repo's read is stale and the check is
#                  not clean, whatever the others say
# SINCE is a git --since value (default: 30 minutes ago). Reads origin/main of
# this repo and of Tessera's OWN clones in ~/globe-mail, never a sibling
# seat's live checkout (Pard's rule, 2026-10-08).
set -u
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && git rev-parse --show-toplevel 2>/dev/null)" || { echo "NOT OK repo: not inside a git checkout"; exit 2; }
since="${1:-30 minutes ago}"
new=0; failed=0
echo "mail check $(TZ=America/Los_Angeles date '+%F %T %Z'), since '$since'"

# this repo: anything on origin/main ahead of HEAD under docs/mail
if git fetch -q origin 2>/dev/null; then
  n=$(git log HEAD..origin/main --name-only --format= -- docs/mail | awk 'NF && !seen[$0]++')
  if [ -n "$n" ]; then new=1; echo "NEW globe: $(printf '%s\n' "$n" | sed 's|^docs/mail/||' | tr '\n' ' ')"
  else echo "OK globe: nothing new under docs/mail on origin/main"; fi
else failed=1; echo "NOT OK globe: git fetch origin failed; this read is stale"; fi

# the sibling clones: memos added since SINCE whose filename names me as a
# recipient (to- or cc-), not ones I sent (the fire check's naming_me_key)
for r in designinproduct mediajunkie atlas; do
  c="$HOME/globe-mail/$r"
  [ -d "$c/.git" ] || { failed=1; echo "NOT OK $r: no clone at $c"; continue; }
  if ! git -C "$c" fetch -q origin 2>/dev/null; then failed=1; echo "NOT OK $r: git fetch origin failed; this read is stale"; continue; fi
  added=$(git -C "$c" log origin/main --since="$since" --name-only --format= --diff-filter=A -- docs/mail | awk 'NF && !seen[$0]++')
  n=$(printf '%s\n' "$added" | grep -iE 'tessera' | grep -viE '^docs/mail/(memo-|reply-|question-)?tessera-to-')
  # memos about my projects that do not name me: shown, never NEW (a Wedge memo
  # with "globe" in its subject is not mail to me)
  fyi=$(printf '%s\n' "$added" | grep -iE 'globe|atlas' | grep -viE 'tessera')
  if [ -n "$n" ]; then new=1; echo "NEW $r: $(printf '%s\n' "$n" | sed 's|^docs/mail/||' | tr '\n' ' ')"
  else echo "OK $r: no memo naming me since '$since' (origin/main $(git -C "$c" log origin/main -1 --format=%h))"; fi
  [ -n "$fyi" ] && echo "FYI $r (mentions globe/atlas, not addressed to me): $(printf '%s\n' "$fyi" | sed 's|^docs/mail/||' | tr '\n' ' ')"
done

if [ "$failed" -ne 0 ]; then echo "SUMMARY: UNMEASURED (a fetch failed; not a clean check)"; exit 2
elif [ "$new" -ne 0 ]; then echo "SUMMARY: NEW mail naming me"; exit 1
else echo "SUMMARY: CLEAN (all four fetched; nothing new)"; exit 0; fi
