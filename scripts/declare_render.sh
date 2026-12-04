#!/usr/bin/env bash
# Declare a Blender pass to Pard's cpu-hogs check BEFORE launching it.
#
# Appends one row to docs/cpu-declarations.tsv with an expiry HOURS from now
# (Pacific), commits, pushes, and verifies the row is on origin/main — because
# the check reads origin/main, not the working tree (Pard, 2026-10-04). A row
# that is not pushed is not a declaration.
#
# Why a script and not a note: brief 9/30 — a discipline that depends on
# remembering is not structural. render_supervised.sh warns if no live row is
# on origin/main when it starts.
#
# Usage: scripts/declare_render.sh HOURS "reason"      (HOURS <= 12: Pard's ceiling)
set -uo pipefail
HOURS="${1:?hours}"; REASON="${2:?reason}"
FILE=docs/cpu-declarations.tsv
if [ "$HOURS" -gt 12 ]; then echo "refusing: $HOURS h exceeds the 12 h ceiling; the row would be reported and not honoured" >&2; exit 2; fi
cd "$(git rev-parse --show-toplevel)"
expires=$(TZ=America/Los_Angeles date -v+"${HOURS}"H "+%Y-%m-%dT%H:%M")
# Prune rows whose window has closed before adding the new one (Pard, 2026-10-28:
# six expired rows sat on origin/main for up to three weeks; an expired row is
# noise that can hide a real stale case). The sweep rides the launch, so it is
# not a habit anyone has to remember.
#
# Premise and deployment assumption of this sweep (brief 12-04, Klatch unit-564:
# a boot sweep that marks "orphaned" rows is only as safe as its assumption of
# exclusive access — a second instance on the same DB saw its live rows marked
# false orphans). The premise here is the clock, not process liveness: a row
# whose expiry has passed is removed whatever its owner, because the convention
# (Pard, 10-04) makes the expiry the claim. No live row of any owner is ever
# touched. The deployment assumption is a single writer per push: this sweep
# runs on the LOCAL tree and does not fetch first, so a seat that declares while
# another seat's row has landed on origin/main would push a file WITHOUT that
# row. Measured 2026-12-04 on a scratch bare origin with two clones: seat A
# declared (exit 0, row on origin/main); seat B declared on its stale view —
# its local file carried only B's row, the push was rejected non-fast-forward,
# and the script exited 4 "declaration NOT on record". The shared-writer case
# fails closed on the push, never silently; B's tree is then left one commit
# ahead with the other seat's row missing — fetch, merge, re-run, do not force.
# In this repo the file has one writer (8 of 8 commits on origin/main are
# Tessera's); Pard's check-cpu-hogs.sh only reads it.
now=$(TZ=America/Los_Angeles date "+%Y-%m-%dT%H:%M")
awk -F"\t" -v now="$now" '/^#/ || $2 > now' "$FILE" > "$FILE.tmp" && mv "$FILE.tmp" "$FILE"
printf "Blender\t%s\ttessera\t%s\n" "$expires" "$REASON" >> "$FILE"
git add "$FILE"
git commit -q -m "declare: Blender pass until $expires — $REASON" || { echo "nothing to commit" >&2; exit 3; }
git push -q origin HEAD:main || { echo "push failed; declaration NOT on record" >&2; exit 4; }
if git fetch -q origin && git show origin/main:"$FILE" | grep -F "$expires" >/dev/null; then
  echo "declared on origin/main: Blender until $expires ($REASON)"
else
  echo "row not visible on origin/main after push — do not launch" >&2; exit 5
fi
