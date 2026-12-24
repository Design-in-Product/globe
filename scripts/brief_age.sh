#!/usr/bin/env bash
# scripts/brief_age.sh [BRIEFS_DIR]
# The fire check's brief-age lines, as a script a test can drive (brief 12-21,
# Klatch unit-660: a test written against a fix exercises the fix where it was
# applied; this logic sat inline in fire_check.sh with no test reaching it).
#
# Two sources for "the newest brief":
#   disk  the dated pointer files in BRIEFS_DIR (the delivery record; it also
#         sets the tolerated lateness: the largest gap between consecutive
#         briefs in the last 30, 1 d when the record has fewer than two)
#   web   the hub's latest page, which names the newest brief's permanent dated
#         address (xian's "Switch", 2026-12-21: the pointer copies stop a few
#         days after every POC has switched, so the disk record alone would
#         read stale by design from then on)
# The newer of the two is the newest brief; its age against the tolerance is
# the verdict. A web read that fails is said so on its own line (Janus, 12-21:
# a seat that cannot fetch says "refused"), and is a void, not a failure: the
# age is still measured from disk while the copies arrive.
# The copies stopped on 2026-12-24 (xian's approval, Janus's memo): current.md
# holds one line saying so and the dated files stay. When current.md says the
# record is closed, disk is a floor, not the newest brief: a failed web read is
# then UNMEASURABLE (exit 2), never a STALE read off the frozen record.
#
# Env for tests: BRIEF_AGE_TODAY=YYYY-MM-DD pins the clock; BRIEF_LATEST_BODY=
# FILE stands in for the fetched page (BRIEF_LATEST_BODY=- means the fetch
# failed); BRIEF_LATEST_URL overrides the page address.
# Exit 0 ok, 1 stale, 2 unmeasurable. Every line is a verdict the fire check's
# keys read; the ok line carries no label word.
set -uo pipefail
dir=${1:-docs/briefs/cross-pollination}
latest_url=${BRIEF_LATEST_URL:-https://designinproduct.com/internal/briefs/latest/}
today=${BRIEF_AGE_TODAY:-$(TZ=America/Los_Angeles date +%F)}
# the dated addresses a page names, oldest first
brief_dates() { grep -oE '/internal/briefs/[0-9]{4}-[0-9]{2}-[0-9]{2}-brief/' | sed -E 's|/internal/briefs/([0-9-]{10})-brief/|\1|' | sort -u; }
# extractor control: a planted body naming two dated addresses and the latest
# page itself must read the later date (remove the guard and see it fail:
# test_brief_age.sh cripples the regex and expects this line)
ctl=$(printf '<a href="/internal/briefs/2030-12-31-brief/">x</a> /internal/briefs/2031-01-02-brief/ /internal/briefs/latest/\n' | brief_dates | tail -1)
if [ "$ctl" != 2031-01-02 ]; then echo "  brief age: extractor control read '${ctl:-nothing}' for a planted body naming 2031-01-02, expected 2031-01-02 — the web read is blind — UNMEASURABLE (NOT OK)"; exit 2; fi
# Parse at a fixed noon: `date -j -f %F` fills the CURRENT clock time into the
# missing fields, so two parses a second apart made a 3-day gap read as 2 (test
# case 11 flaked once on 2026-12-21). Dates, not instants.
parse() { date -j -f '%F %T' "$1 12:00:00" +%s 2>/dev/null; }
te=$(parse "$today") || te=""
if [ -z "$te" ]; then echo "  brief age: today '$today' does not parse — UNMEASURABLE (NOT OK)"; exit 2; fi

# disk; a closed record (current.md says the deliveries stopped) is a floor
closed=0; grep -qi 'no longer updated' "$dir/current.md" 2>/dev/null && closed=1
closed_note=""; [ "$closed" = 1 ] && closed_note=" (record closed)"
dated=$(ls "$dir" 2>/dev/null | grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}\.md$' | sort)
disk_newest=$(printf '%s\n' "$dated" | grep . | tail -1 | cut -c1-10)
maxgap=1
if [ -n "$dated" ]; then
  # Brief 11-25: an unparsable filename date here raised a bash arithmetic
  # error that ABORTED the fire check's run_checks (planted 2026-13-45.md read
  # as clean). Parse first and name the failure.
  maxgap=$(printf '%s\n' "$dated" | tail -30 | cut -c1-10 | python3 -c "
import sys,datetime as d
ds=[d.date.fromisoformat(l.strip()) for l in sys.stdin if l.strip()]
print(max((b-a).days for a,b in zip(ds,ds[1:])) if len(ds)>1 else 1)" 2>/dev/null) || maxgap=""
  if [ -z "$maxgap" ] || ! parse "$disk_newest" >/dev/null; then echo "  brief age: a brief filename date on disk does not parse (newest '$disk_newest', record gap '${maxgap:-unparsed}') — UNMEASURABLE (NOT OK)"; exit 2; fi
fi

# web
wcode=000; web_newest=""; web_line=""
if [ "${BRIEF_LATEST_BODY:-}" = "-" ]; then wcode=000
elif [ -n "${BRIEF_LATEST_BODY:-}" ]; then wcode=200; web_newest=$(brief_dates < "$BRIEF_LATEST_BODY" | tail -1)
else
  body=$(mktemp "${TMPDIR:-/tmp}/brief_latest.XXXXXX"); trap 'rm -f "$body"' EXIT
  try=0
  while :; do wcode=$(curl -s --max-time 20 -o "$body" -w '%{http_code}' "$latest_url" || echo 000); try=$((try+1))
    case "$wcode" in 5*|000) [ "$try" -ge 3 ] && break; sleep 3;; *) break;; esac; done
  [ "$wcode" = 200 ] && web_newest=$(brief_dates < "$body" | tail -1)
fi
if [ "$wcode" != 200 ]; then web_note="latest page HTTP $wcode"; web_line="  brief web read: $latest_url answered HTTP $wcode after the retries — refused or unreachable, so the age below is read from disk alone — UNMEASURABLE (NOT OK)"
elif [ -z "$web_newest" ]; then web_note="latest page read 200 but names no dated brief"; web_line="  brief web read: $latest_url read 200 but names no /internal/briefs/YYYY-MM-DD-brief/ address — the page changed shape, so the age below is read from disk alone — UNMEASURABLE (NOT OK)"
else web_note="latest page names $web_newest"; fi

if [ "$closed" = 1 ] && [ -z "$web_newest" ]; then
  echo "  brief age: $web_note, and the disk record is closed (current.md says the pointer deliveries stopped), so the age cannot be measured this fire; disk ${disk_newest:-none} is a floor, not the newest brief — UNMEASURABLE (NOT OK)"; exit 2
fi
if [ -z "$disk_newest" ] && [ -z "$web_newest" ]; then
  [ -n "$web_line" ] && echo "$web_line"
  echo "  brief age: no dated brief on disk ($dir) and $web_note — UNMEASURABLE (NOT OK)"; exit 2
fi
# the newer of the two sources is the newest brief
newest=$disk_newest; src=disk
if [ -n "$web_newest" ] && { [ -z "$disk_newest" ] || [[ "$web_newest" > "$disk_newest" ]]; }; then newest=$web_newest; src=web; fi
ne=$(parse "$newest") || { echo "  brief age: newest date '$newest' ($src) does not parse — UNMEASURABLE (NOT OK)"; exit 2; }
age=$(( (te - ne) / 86400 ))
[ -n "$web_line" ] && echo "$web_line"
if [ "$age" -gt "$maxgap" ]; then echo "  STALE: newest brief $newest ($src) is $age d old; largest gap in record is $maxgap d; disk ${disk_newest:-none}$closed_note, $web_note"; exit 1
else echo "  ok: newest brief $newest ($src), age $age d (record tolerates $maxgap d); disk ${disk_newest:-none}$closed_note, $web_note"; exit 0; fi
