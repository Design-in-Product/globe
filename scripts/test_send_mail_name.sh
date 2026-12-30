#!/usr/bin/env bash
# Tests for scripts/check_memo_name.sh, the send-time memo-name gate (brief
# 12-30). Run: bash scripts/test_send_mail_name.sh
set -uo pipefail
cd "$(dirname "$0")/.."
pass=0; fail=0
ok() { pass=$((pass+1)); }
bad() { fail=$((fail+1)); echo "FAIL: $*"; }
G=scripts/check_memo_name.sh
accept() { out=$(bash $G "$1" 2>&1); rc=$?; [ $rc -eq 0 ] && ok || bad "$2 — '$1' refused (exit $rc): $out"; }
refuse() { out=$(bash $G "$1" 2>&1); rc=$?; [ $rc -eq "$3" ] && ok || bad "$2 — '$1' exit $rc, wanted $3: $out"; }
D=docs/mail
accept $D/reply-tessera-to-xian-via-claude-duet-cc-janus-clips-redrawn-2026-12-29.md   "1: reply- shape"
accept $D/tessera-to-janus-cc-xian-atlas-9-6-6-live-2026-12-21.md                       "2: bare tessera-to- shape"
accept $D/memo-tessera-to-janus-back-on-the-job-2026-07-13.md                            "3: the older memo- shape, still in the hub"
accept $D/question-tessera-to-xian-which-clip-first-2026-12-30.md                        "4: a question- letter"
refuse $D/reply-brief-by-url.md                        "5: the 12-21 defect, a scratch name"                 1
refuse $D/Reply-Tessera-To-Janus-x-2026-12-21.md       "6: uppercase"                                         1
refuse $D/reply-tessera-to-janus-no-date.md            "7: undated"                                           1
refuse $D/pard-to-tessera-cc-xian-topic-2026-12-29.md  "8: another seat's name, not my outbound"              1
refuse $D/reply-tessera-to-janus--double-hyphen-2026-12-30.md "9: a double hyphen"                            1
long=$D/reply-tessera-to-xian-via-claude-duet-cc-janus-$(printf 'x%.0s' $(seq 1 200))-2026-12-30.md
refuse "$long" "10: a path over 170 chars (${#long}) is refused with the length exit"      2
pre=reply-tessera-to-janus-; suf=-2026-12-30.md; n=$((170 - ${#D} - 1 - ${#pre} - ${#suf}))
edge=$D/$pre$(printf 'a%.0s' $(seq 1 $n))$suf
[ "${#edge}" -eq 170 ] && accept "$edge" "11: exactly 170 chars is accepted" || bad "11: edge case built ${#edge} chars, not 170"
out=$(SEND_MAIL_NAME_OVERRIDE="hub asked for this exact name" bash $G $D/reply-brief-by-url.md 2>&1); rc=$?
{ [ $rc -eq 0 ] && printf '%s' "$out" | grep -q 'hub asked for this exact name'; } && ok || bad "12: override should accept the shape miss and print its reason (exit $rc): $out"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
