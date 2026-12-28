#!/usr/bin/env bash
# scripts/mail_keys.sh — the ONE place the "does this memo name me" keys live.
# Sourced by fire_check.sh and mail_check.sh; tested by scripts/test_mail_keys.sh.
#
# Brief 12-21 (Klatch unit-660): a fix's own count of its call sites is not the
# population; count the sites keyed on the hazardous call itself, not on the
# fix. Counted 2026-12-21 keyed on the literal 'tessera' inside a grep: the
# filename key was typed in two scripts (identical that day, free to drift),
# the to:/cc: key in two, and the fire check's "addressed to tessera" line used
# a THIRD key (to-tessera|to-all) that missed cc- memos. One key each now;
# test_mail_keys.sh counts the bare grep sites left in both scripts and fails
# when a new one appears.
#
# naming_me_key: stdin = memo filenames, one per line, with or without the
# docs/mail/ prefix; prints those addressed to me — to- or cc-tessera, or a
# broadcast (to-all) — never my own outbound (tessera-to-). A broadcast is
# `<sender>-to-all-…`: "to-all" as the memo's FIRST recipient token. A later
# "to-all" is subject text (12-27: "…-slack-wake-routing-to-all-for-probe-6-…"
# and "…-rsvp-to-all-guests-…" woke this seat for memos addressed to others;
# 2 of the 6 to-all filenames in the two hubs were such text).
naming_me_key() { grep -viE '^(docs/mail/)?(memo-|reply-|question-)?tessera-to-' | awk '{ s=tolower($0) } s ~ /tessera/ { print; next } { sub(/^(docs\/mail\/)?(memo-|reply-|question-)?/, "", s); i=index(s, "-to-"); if (i > 0 && substr(s, i, 8) == "-to-all-") print }'; }
# naming_me_complement: the same list minus what naming_me_key keeps (the names
# whose frontmatter must be opened). Exact-line match; the sentinel keeps the
# pattern file non-empty when nothing matched (an empty -f file is "match
# nothing" on GNU and undefined elsewhere).
naming_me_complement() { local all; all=$(cat); printf '%s\n' "$all" | grep . | grep -vxF -f <(printf '%s\n' "$all" | naming_me_key; printf '<<no match>>\n'); }
# fm: stdin = a memo; prints the frontmatter body between its --- fences.
fm() { awk 'NR==1&&/^---/{f=1;next} f&&/^---/{exit} f'; }
# addressed_to_me_fm: stdin = a memo; prints its to:/cc: frontmatter lines that
# name me (exit 0 when there is one, 1 when none).
addressed_to_me_fm() { fm | grep -iE '^(to|cc):.*tessera'; }
