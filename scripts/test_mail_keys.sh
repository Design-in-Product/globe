#!/usr/bin/env bash
# Tests for scripts/mail_keys.sh, the one source of the "does this memo name
# me" keys (brief 12-21, Klatch unit-660: count the sites keyed on the hazard,
# not on the fix, put the count in a test, and remove a guard once to see the
# test fail). Run: bash scripts/test_mail_keys.sh
set -uo pipefail
cd "$(dirname "$0")/.."
T=$(mktemp -d "${TMPDIR:-/tmp}/mail_keys.XXXXXX"); trap 'rm -rf "$T"' EXIT
. scripts/mail_keys.sh
pass=0; fail=0
ok() { pass=$((pass+1)); }
bad() { fail=$((fail+1)); echo "FAIL: $*"; }
keep() { [ "$(printf '%s\n' "$1" | naming_me_key)" = "$1" ] && ok || bad "$2 — '$1' should be kept by naming_me_key"; }
drop() { [ -z "$(printf '%s\n' "$1" | naming_me_key)" ] && ok || bad "$2 — '$1' should be dropped by naming_me_key"; }
keep docs/mail/memo-janus-to-tessera-x-2026-12-21.md            "1: to-tessera with the docs/mail prefix"
drop docs/mail/reply-tessera-to-janus-x-2026-12-21.md           "2: my own outbound reply- is not mail to me"
keep docs/mail/janus-to-pard-cc-tessera-x-2026-12-21.md         "3: cc-tessera is mail to me"
keep janus-to-tessera-cc-xian-x-2026-12-21.md                   "4: bare filename (ls output) to-tessera"
drop tessera-to-janus-x-2026-12-21.md                           "5: bare filename of my own outbound"
keep docs/mail/xian-via-janus-to-all-points-of-contact-x.md     "6: a to-all broadcast is mail to me"
drop docs/mail/question-tessera-to-xian-x-2026-12-21.md         "7: my own question- outbound"
drop docs/mail/memo-pard-to-janus-globe-topic-2026-12-21.md     "8: a memo about my project that does not name me"
drop docs/mail/calliope-to-pard-cc-xian-set-routing-to-all-for-probe-6-2026-12-27.md "8b: to-all inside the subject slug is not a broadcast (12-27 false wake)"
drop docs/mail/janus-to-themis-cc-xian-bounces-are-an-rsvp-to-all-guests-2026-10-24.md "8c: a second to-all shape from the hubs, addressed to another seat"
keep docs/mail/exec-to-all-xian-thanks-the-crew-2026-10-30.md    "8d: a one-token sender's to-all broadcast is kept"
fmok() { printf '%b' "$1" | addressed_to_me_fm >/dev/null && ok || bad "$2 — frontmatter should read as addressed to me"; }
fmno() { printf '%b' "$1" | addressed_to_me_fm >/dev/null && bad "$2 — frontmatter should NOT read as addressed to me" || ok; }
fmok '---\nfrom: janus\nto: tessera\n---\nbody\n'                 "9: to: tessera"
fmok '---\nfrom: janus\nto: pard\ncc: Tessera (globe)\n---\nbody\n' "10: cc: Tessera, any case"
fmno '---\nfrom: janus\nto: pard\n---\nask tessera about it\n'      "11: my name only in the body"
fmno 'to: tessera\nno fences here\n'                                "12: no frontmatter fences, the to: line is body"
# 13: the complement is exactly the list minus the key's keep set, in order
got=$(printf '%s\n' docs/mail/memo-janus-to-tessera-x.md docs/mail/reply-tessera-to-janus-x.md docs/mail/memo-pard-to-janus-globe-x.md | naming_me_complement | paste -sd' ' -)
[ "$got" = "docs/mail/reply-tessera-to-janus-x.md docs/mail/memo-pard-to-janus-globe-x.md" ] && ok || bad "13: complement read '$got'"
# 14: census of bare key sites — a non-comment grep over to-/cc and my name in
# either consumer is a second copy of the key (the 12-21 defect); must be 0.
# Positive control: the same census over mail_keys.sh itself must see the keys (>= 2).
census() { grep -vE '^\s*#' "$1" | grep -cE "grep.*(to-|cc).*tessera|grep.*tessera.*(to-|cc)"; }
c1=$(census scripts/fire_check.sh); c2=$(census scripts/mail_check.sh); c0=$(census scripts/mail_keys.sh)
if [ "${c0:-0}" -lt 2 ]; then bad "14: census control saw $c0 key sites in mail_keys.sh, expected at least 2 — the census is blind"
elif [ "${c1:-0}" -ne 0 ] || [ "${c2:-0}" -ne 0 ]; then bad "14: bare key sites outside mail_keys.sh: fire_check.sh $c1, mail_check.sh $c2 (expected 0, 0)"
else ok; fi
# 15: cripple — replace the key line with one lacking the outbound exclusion; case 2 must then fail
sed "s/^naming_me_key() .*/naming_me_key() { grep -iE 'tessera|to-all'; }/" scripts/mail_keys.sh > "$T/crippled.sh"
if grep '^naming_me_key' "$T/crippled.sh" | grep -q 'tessera-to-'; then bad "15: cripple did not remove the exclusion (test cannot prove it can fail)"
else got=$(bash -c ". '$T/crippled.sh'; printf '%s\n' docs/mail/reply-tessera-to-janus-x.md | naming_me_key")
  [ -n "$got" ] && ok || bad "15: crippled key still dropped my outbound — case 2 cannot fail, the guard is not what the test measures"; fi
echo "mail keys tests: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
