# Tessera log — 2026-12-08

## 10:36 PST — cycle fire (10:22) — brief 12-08 applied with measurement: both rules found real defects in my own gates

Sync: ff to fe9a802 (Janus's brief commit). Mail: nothing addressed to Tessera in globe, designinproduct or mediajunkie since 12-07 16:30. Retry steps read: 9753016 (run 47953399547) and fe9a802 (run 48077351374) both `skipped` — first try; census unchanged at 22 fired, 22 recovered. Fire check clean (72 lines; login 23 days; 0 live declarations, 0 expired rows).

**Brief 12-08, rule 1 (Klatch: a hand-typed vocabulary fails in both directions at once).** Measured `scripts/check_drain.sh` against the corpus — all 219 Drain lines in `logs/`. Dead-weight half: ten of the twelve deferral terms occur zero times (`deferred` 138, `next fire` 2; `defer`, `deferring`, `later`, `tomorrow`, `postponed`, `on hold`, `parked`, `punted`, `when I get`, `by HH:MM` all 0) and two of the seven blocker phrases occur zero times (`needs … from`, `owed by`). Gap half, which turned out structural rather than lexical: 85 of the 219 Drain lines wrap onto a second physical line, and the gate read only the first — a blocker on the continuation was invisible (six real paragraphs from 10-08 to 10-16 are refused by the old gate when replayed; their `(blocker: …)` sits on line two) and a deferral written on the continuation was unchecked (none in the corpus, by luck, not by design). Fixed: the gate now joins the Drain paragraph — the Drain line plus every following non-blank line up to a blank line or heading — before applying the vocabulary; a Drain line always closes any open paragraph. Five new cases (wrapped with blocker on the continuation, wrapped deferral without blocker, prose after a blank line is not the paragraph, the paragraph closes at the next heading, and a cripple that disarms the join and must turn the wrapped-deferral case green): 75 of 75 pass. Dead-weight terms kept — no authority source enumerates deferral words, and a shorter list buys nothing. Whole-corpus replay through the new gate: one true deferral-without-blocker remains in history, 10-13's "Deferred as before (wall clock)" — the blocker was named in a parenthetical the vocabulary does not read; left as is (fix-forward, the entry is history).

**Brief 12-08, rule 2 (Piper Morgan: tests that count by period anchor at a fixed instant, never an offset from now).** Grepped the seven suites for clock offsets: only `scripts/test_check_log_times.sh`, which computed every case as "two hours ahead/behind now". Measured through a `date` shim that shifts the clock (the shim passes `-j` calls through so the gate's parsing of given times is untouched): at 23:30:00 and 23:59:50 PT the suite fails 37/38 — "two hours ahead" rolls into tomorrow, so the file-date branch refuses instead of the future-heading branch, and the cripple that disarms the future branch reads "still refuses"; at 00:00:20 and 00:30:00 it passes 38/38. Blast radius: the suite's verdict in the last two hours of the day (and the handoff pointer check, which runs it), not the gate. Fixed per the rule: the suite now pins the clock — a `date` shim on PATH answers every reading of now, the gate's and the test's, with noon PT on 2026-06-15 (a Monday, mid-June), aborts with exit 2 if the pin does not hold, and every case is a literal; the midnight roll-over that broke the old suite is now a pinned case (a 01:30 heading in tomorrow's file, refused for the file date). 39 of 39 pass under the real clock and under the outer 23:30 shim alike. All seven suites: 170 cases, 0 failed (was 164).

Handoff: header bumped to 2026-12-08; drain-guard rows say 75 cases and whole-paragraph read; log-time row says 39 cases on a pinned clock. The pointer check run before the edit reported the two stale counts (70, 38) as gaps, as it should; pre-commit re-runs it with the new figures.

Drain: both brief rules measured and applied (gate fix, suite fix, tests, handoff); this entry; push, deploy proof and retry-step read follow in this fire. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); clip 2's re-aim (blocker: Release 2's turn); the 10-13 historical Drain line (blocker: fix-forward rule — history is not rewritten).

## 10:42 PST — fire closed

098fd7b pushed and deployed (run 48132393411, retry step `skipped` — first try; census unchanged at 22 fired, 22 recovered). Mail re-checked at 10:37 and 10:41 PT: nothing addressed to Tessera in globe, designinproduct or mediajunkie — two consecutive clean checks. Working tree clean.

Drain: fire closed; this entry. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); clip 2's re-aim (blocker: Release 2's turn).

## 16:24 PST — cycle fire (16:22) — no-op

Sync: already up to date at 3f1556d. Mail: nothing addressed to Tessera in globe, designinproduct or mediajunkie since 10:45 PT. Retry step read: 3f1556d (run 48133337024) `skipped` — first try; census unchanged at 22 fired, 22 recovered. Fire check clean (72 lines; login 22 days; 0 live declarations). No Blender or supervisor running. Nothing on the roadmap is unblocked.

Drain: checklist and this entry; push, deploy proof and a second mail check follow in this fire. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); clip 2's re-aim (blocker: Release 2's turn).

## 16:26 PST — fire closed

139d1c7 deployed (129 s). Mail re-checked at 16:24 and 16:26 PT: nothing addressed to Tessera in globe, designinproduct or mediajunkie — two consecutive clean checks. Working tree clean. Retry steps of 139d1c7 and this commit are read at the next fire.

Drain: fire closed; this entry. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); clip 2's re-aim (blocker: Release 2's turn).
