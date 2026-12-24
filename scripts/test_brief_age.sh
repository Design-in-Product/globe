#!/usr/bin/env bash
# Tests for scripts/brief_age.sh on a pinned clock and planted disk records and
# page bodies (brief 12-21, Klatch unit-660: the inline block this replaced had
# no test reaching it). Run: bash scripts/test_brief_age.sh
set -uo pipefail
cd "$(dirname "$0")/.."
T=$(mktemp -d "${TMPDIR:-/tmp}/brief_age.XXXXXX"); trap 'rm -rf "$T"' EXIT
export BRIEF_AGE_TODAY=2026-12-21
pass=0; fail=0
ok() { pass=$((pass+1)); }
bad() { fail=$((fail+1)); echo "FAIL: $*"; }
plant() { rm -rf "$T/d"; mkdir -p "$T/d"; for d in "$@"; do : > "$T/d/$d.md"; done; : > "$T/d/current.md"; }
# the record after 2026-12-24: current.md says the deliveries stopped
plant_closed() { plant "$@"; echo 'This file is no longer updated (since December 24, 2026). Read the newest brief at https://designinproduct.com/internal/briefs/latest/' > "$T/d/current.md"; }
# one file per body: the first version wrote every body to the same path, so a
# body planted earlier was silently replaced by the next one (found 12-24 when
# case 14 read case 16's page)
body() { local f; f=$(mktemp "$T/body.XXXXXX"); printf '%s\n' "$1" > "$f"; echo "$f"; }
run() {  # run <body-or-dash> <want-substring> <want-exit> <name>
  local out rc; out=$(BRIEF_LATEST_BODY="$1" bash scripts/brief_age.sh "$T/d" 2>&1); rc=$?
  case "$out" in *"$2"*) [ "$rc" -eq "$3" ] && ok || bad "$4 — exit $rc, wanted $3; output: $out";; *) bad "$4 — wanted '$2'; output: $out";; esac
}
fresh=$(body '<a href="/internal/briefs/2026-12-21-brief/">today</a>')
plant 2026-12-19 2026-12-20 2026-12-21
run "$fresh" "ok: newest brief 2026-12-21 (disk), age 0 d (record tolerates 1 d); disk 2026-12-21, latest page names 2026-12-21" 0 "1: fresh disk and fresh page agree, disk is the source"
plant 2026-12-10 2026-12-11 2026-12-12
run "$fresh" "ok: newest brief 2026-12-21 (web), age 0 d (record tolerates 1 d); disk 2026-12-12, latest page names 2026-12-21" 0 "2: stale disk, fresh page: the web is the source (the state after the copies stop)"
run - "STALE: newest brief 2026-12-12 (disk) is 9 d old; largest gap in record is 1 d; disk 2026-12-12, latest page HTTP 000" 1 "3: stale disk and a failed fetch is STALE"
run - "brief web read: https://designinproduct.com/internal/briefs/latest/ answered HTTP 000 after the retries — refused or unreachable, so the age below is read from disk alone — UNMEASURABLE (NOT OK)" 1 "3b: and the failed fetch has its own void line"
rm -rf "$T/d"
run "$fresh" "ok: newest brief 2026-12-21 (web), age 0 d (record tolerates 1 d); disk none, latest page names 2026-12-21" 0 "4: no disk record at all, fresh page"
run - "brief age: no dated brief on disk ($T/d) and latest page HTTP 000 — UNMEASURABLE (NOT OK)" 2 "5: no disk and no page is unmeasurable"
plant 2026-12-20 2026-13-45
run "$fresh" "a brief filename date on disk does not parse (newest '2026-13-45'" 2 "6: an unparsable filename is unmeasurable, not an abort (brief 11-25)"
rm -rf "$T/d"
two=$(body '/internal/briefs/2026-12-20-brief/ then <a href="/internal/briefs/2026-12-21-brief/">x</a> and /internal/briefs/latest/')
run "$two" "ok: newest brief 2026-12-21 (web)" 0 "7: a page naming two dates reads the later"
plant 2026-12-19 2026-12-20 2026-12-21
nodate=$(body '<a href="/internal/briefs/latest/">latest</a> nothing dated here')
run "$nodate" "read 200 but names no /internal/briefs/YYYY-MM-DD-brief/ address — the page changed shape, so the age below is read from disk alone — UNMEASURABLE (NOT OK)" 0 "8: a page with no dated address is a void line, disk still measures"
run - "ok: newest brief 2026-12-21 (disk), age 0 d (record tolerates 1 d); disk 2026-12-21, latest page HTTP 000" 0 "9: fresh disk and a failed fetch: ok from disk, exit 0"
plant 2026-12-14 2026-12-17 2026-12-18 2026-12-21
run "$fresh" "(record tolerates 3 d)" 0 "10: the tolerance is the record's largest gap"
plant 2026-12-15 2026-12-16 2026-12-18
run "$nodate" "STALE: newest brief 2026-12-18 (disk) is 3 d old; largest gap in record is 2 d" 1 "11: three days against a two-day record is STALE"
# 12: cripple — break the extractor's regex in a copy; the control line must fire and exit 2
sed 's/-brief\/'"'"'/-brif\/'"'"'/' scripts/brief_age.sh > "$T/crippled.sh"
if ! grep -q -- "-brif/'" "$T/crippled.sh"; then bad "12: cripple did not change the regex (the control cannot be shown to fail)"
else out=$(BRIEF_LATEST_BODY="$fresh" bash "$T/crippled.sh" "$T/d" 2>&1); rc=$?
  case "$out" in *"extractor control read 'nothing' for a planted body naming 2031-01-02"*) [ "$rc" -eq 2 ] && ok || bad "12: control fired but exit $rc, wanted 2";; *) bad "12: crippled extractor passed its own control: $out";; esac; fi
# 13-16: the closed record (Janus, 12-24): disk is a floor, the web is the only fresh source
plant_closed 2026-12-10 2026-12-11 2026-12-12
run - "brief age: latest page HTTP 000, and the disk record is closed (current.md says the pointer deliveries stopped), so the age cannot be measured this fire; disk 2026-12-12 is a floor, not the newest brief — UNMEASURABLE (NOT OK)" 2 "13: closed record and a failed fetch is unmeasurable, not STALE off the frozen record"
run "$fresh" "ok: newest brief 2026-12-21 (web), age 0 d (record tolerates 1 d); disk 2026-12-12 (record closed), latest page names 2026-12-21" 0 "14: closed record and a fresh page: ok from the web, the record named closed"
old=$(body '<a href="/internal/briefs/2026-12-15-brief/">x</a>')
run "$old" "STALE: newest brief 2026-12-15 (web) is 6 d old; largest gap in record is 1 d; disk 2026-12-12 (record closed), latest page names 2026-12-15" 1 "15: closed record and a page naming an old brief is STALE from the web"
run "$nodate" "brief age: latest page read 200 but names no dated brief, and the disk record is closed" 2 "16: closed record and a page with no dated address is unmeasurable"
echo "brief age tests: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
