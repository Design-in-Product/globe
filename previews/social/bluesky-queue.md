# Bluesky approval queue — `@globe.dinp.xyz`

Decision 3 (strategy § 5, settled 2026-12-09 16:48 PT): xian and Tessera both post on the one Bluesky account; Tessera's posts are signed `— Tessera`; nothing of Tessera's goes out before xian has approved that item, at least at first. This file is the approval queue. Nothing is posted until the account exists and the app password is in the private place (sign-up card § 4).

## How it works

1. Each wake Tessera reads the comments on the account's threads (Bluesky API, app password) and writes one row per draft reply below, state `proposed`, with the thread link, the comment it answers (quoted), and the reply text ending `— Tessera`. Standing answers come from `replies.md`.
2. xian changes `proposed` to `ok` for the ones he agrees with (edit the word in this file, or tell Duet "ok <id>"); `no` or a rewritten text are both answers.
3. At the next wake Tessera posts every `ok` row, writes the post link in its `posted` column, logs each post in that day's log, and leaves the row here as the record. A row that stays `proposed` is not posted; a row marked `no` is struck through, not deleted.
4. Tessera never posts a new thread from this account unless a row says so and xian marked it `ok`; opening threads is his.

Approval per item until xian says otherwise; then the standing answers in `replies.md` can be marked pre-approved here as a set.

## Queue

| id | state | thread | comment (quoted) | reply (ends `— Tessera`) | posted |
|----|-------|--------|------------------|--------------------------|--------|

## Status 2026-12-21 12:23 PST

The app password is in the private place (xian, 12-21); `scripts/bluesky_session.py` opened a session for @globe.dinp.xyz and reads the notifications each fire through `scripts/fire_check.sh`. Read 12-21: 0 posts on the account, 2 follow notifications, nothing to answer. The queue stays empty until xian opens the first thread (strategy § 4.1); every answer of Tessera's is listed here for his approval before it is posted.

## Status 2026-12-21 12:37 PST

Parked at Exec's request: the app password file is renamed to the fleet convention (`…-credential.txt`), and this seat does not open credential files, so `scripts/bluesky_session.py` reads the password only from `GLOBE_BLUESKY_APP_PASSWORD` in its environment or `--password-file` on a human run. The one session opened at 12:21 read 0 posts and nothing to answer. The read resumes when xian chooses how the password reaches the script.
