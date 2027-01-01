#!/usr/bin/env bash
# scripts/mail_backlog.sh [INBOX_DIR [LOGS_DIR [CLOSED_LIST]]]
# Second arm of the mail check (brief 2027-01-01, Klatch/Iris: a check that reads
# only what is newer than its last checkpoint cannot find a request older than
# it; one sat twenty days). This arm reads EVERY memo in the inbox addressed to
# me, whatever its date, and reports the ones with no trace of being handled.
# A trace is exactly one of: the memo's basename appears in a log under LOGS_DIR
# (the convention since 2026-12-29: every handled memo is named by file in the
# fire's entry), or the basename is on CLOSED_LIST (the one-time closure of the
# older inbox, docs/operations/mail-closed-before-2027-01-01.txt, frozen).
# Addressed to me = basename contains "to-tessera" or the frontmatter has a
# to:/cc: line naming tessera (the same key the fire check's mail block uses).
# Limits: it judges names, not content; a memo named in a log was read, not
# necessarily answered (the Drain line of that entry says which). It cannot see
# a memo that never reached docs/mail/.
# Exit 0 and one "backlog:" line when every addressed memo has a trace; exit 1
# and a GAP: line naming the untraced memos otherwise; exit 2 if the inbox or
# logs cannot be read (UNMEASURABLE). The planted control below runs first and
# must report its one planted memo, or the arm is blind and says so.
set -u
inbox="${1:-docs/mail}"; logs="${2:-logs}"; closed="${3:-docs/operations/mail-closed-before-2027-01-01.txt}"
scan() { # scan INBOX LOGS CLOSED -> prints untraced basenames, one per line; "TOTAL n" first
  local ib="$1" lg="$2" cl="$3" f b n=0 l=0 m=0
  [ -d "$ib" ] && [ -d "$lg" ] || { echo "UNREADABLE"; return; }
  local logtext; logtext=$(cat "$lg"/*.md 2>/dev/null)
  for f in "$ib"/*.md; do
    [ -e "$f" ] || continue; b=$(basename "$f")
    if printf '%s' "$b" | grep -qi 'to-tessera' || sed -n '1,/^---$/p' "$f" | sed 1d | grep -qiE '^(to|cc):.*tessera'; then
      n=$((n+1))
      printf '%s' "$logtext" | grep -qF -- "$b" && { l=$((l+1)); continue; }
      [ -f "$cl" ] && grep -qF -- "$b" "$cl" && { m=$((m+1)); continue; }
      echo "$b"
    fi
  done
  echo "TOTAL $n LOGGED $l LISTED $m"
}
# Control: a planted memo in an empty inbox with empty logs and no closed list must be reported.
ctl=$(mktemp -d "${TMPDIR:-/tmp}/mail-backlog-ctl.XXXXXX"); mkdir -p "$ctl/in" "$ctl/logs"
printf -- '---\nfrom: control\nto: Tessera\n---\nplanted\n' > "$ctl/in/planted-to-tessera-2027-01-01.md"
cres=$(scan "$ctl/in" "$ctl/logs" "$ctl/none")
rm -r "$ctl" 2>/dev/null
if ! printf '%s\n' "$cres" | grep -q '^planted-to-tessera-2027-01-01.md$'; then
  echo "backlog: control planted one unhandled memo and the scan did not report it — the arm is blind (UNMEASURABLE) (NOT OK)"; exit 2; fi
res=$(scan "$inbox" "$logs" "$closed")
if [ "$res" = "UNREADABLE" ]; then echo "backlog: $inbox or $logs not readable — UNMEASURABLE (NOT OK)"; exit 2; fi
total=$(printf '%s\n' "$res" | awk '/^TOTAL /{print $2}'); inlogs=$(printf '%s\n' "$res" | awk '/^TOTAL /{print $4}'); onlist=$(printf '%s\n' "$res" | awk '/^TOTAL /{print $6}')
owed=$(printf '%s\n' "$res" | grep -v '^TOTAL ' | grep -c . || true)
if [ "${owed:-0}" -gt 0 ]; then
  echo "backlog: GAP: $owed of $total memo(s) addressed to me in $inbox have no trace in $logs or the closed list — read them now:"; printf '%s\n' "$res" | grep -v '^TOTAL ' | sed 's/^/    /'; exit 1
else
  echo "backlog: all $total memos addressed to me in $inbox have a trace ($inlogs named in $logs, $onlist on the pre-2027 closed list; control: planted memo reported)"; exit 0; fi
