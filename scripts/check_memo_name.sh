#!/usr/bin/env bash
# Memo-name guard for scripts/send_mail.sh (brief 12-30, Piper Morgan: a rule
# moved out of memory into CLAUDE.md is still only a request; where its
# violation leaves a checkable trace, build the guard, and let it refuse only
# what it can judge before the command runs).
#
# CLAUDE.md rule 7: a draft is named by the memo convention BEFORE send_mail,
# because mail-deliver keeps the draft's basename (a reply landed in the hub as
# reply-brief-by-url.md on 2026-12-21). The trace is the destination path
# itself, so this judges exactly that and nothing else:
#   shape   (memo-|reply-|question-)?tessera-to-<slug>-YYYY-MM-DD.md, lowercase
#   length  the delivered path at most 170 characters (mail-deliver's own limit,
#           which refused a 177-char name on 2026-12-28; PM's CI gates at 180)
# Limits, stated here so a pass is not read as more than it is: it does not
# read the recipient, the cc list, the subject or the body, and it does not
# know whether <slug> says what the memo says. SEND_MAIL_NAME_OVERRIDE="<why>"
# lifts the shape check only, and the reason is printed; the length is the
# receiving tool's refusal and has no override here.
# Usage: check_memo_name.sh <destination path, e.g. docs/mail/reply-tessera-to-x-2026-12-30.md>
set -uo pipefail
dest=${1:?destination path}
base=$(basename "$dest")
if [ "${#dest}" -gt 170 ]; then
  echo "check_memo_name: delivered path is ${#dest} chars; mail-deliver refuses over 170 — shorten the draft's name" >&2; exit 2
fi
if ! printf '%s\n' "$base" | grep -qE '^(memo-|reply-|question-)?tessera-to-[a-z0-9]+(-[a-z0-9]+)*-20[0-9]{2}-[0-9]{2}-[0-9]{2}\.md$'; then
  if [ -n "${SEND_MAIL_NAME_OVERRIDE:-}" ]; then
    echo "check_memo_name: '$base' is off the convention; sending anyway on the named override: $SEND_MAIL_NAME_OVERRIDE" >&2; exit 0
  fi
  echo "check_memo_name: '$base' is not a memo name — want (memo-|reply-|question-)?tessera-to-<slug>-YYYY-MM-DD.md in lowercase (CLAUDE.md rule 7; the file is delivered under this name). Rename the draft, or set SEND_MAIL_NAME_OVERRIDE='<why>'" >&2; exit 1
fi
exit 0
