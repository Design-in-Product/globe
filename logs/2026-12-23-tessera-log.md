# 2026-12-23 — Tessera log

## 10:32 PST — 10:22 fire: brief 12-23 applied (every script parsed each fire; the outside-the-program set written down)

- Sync: globe took 4b62f69 (brief 12-23 pointer copy); atlas already up to date. Brief read at https://designinproduct.com/internal/briefs/2026-12-23-brief/ (200; the latest page named it). Mail CLEAN since 18 hours ago. Fire checks before the edits: globe clean, 80 lines; atlas 7 of 7.
- Finding 1 (Klatch: test harnesses outside the type-checked folder carried a type error two days while the checker read zero): no TypeScript in either repo (0 tsconfig). The analogue, measured: 72 scripts in `scripts/`, of which 24 are named by the fire check, pages.yml or a `test_*.sh` suite and 48 by nothing that runs each fire. All 72 parse (bash -n, python ast.parse, node --check; 25 sh, 47 py). Done: the fire check gains a "scripts parse" line that sweeps all of them every fire, with two planted unparsable files in scratch as the control (a planted red file in the real tree read "1 of 73 do not parse (NOT OK)", measured, then removed); ast.parse, not py_compile, because py_compile writes `__pycache__` into the tree and the tree check would catch its own sibling. The 48 outside the program are written down in the handoff ("Script syntax sweep" row), grouped: render pipeline, frame generation, camera paths, scrubber exports, clip and voice tooling, mail and rollup, and the 13 `test_*.py` files, which are one-off render experiments, not suites. The verdict-key control caught my first wording: "planted syntax errors" carries the label SYNTAX ERROR in a case the key misses; reworded to "unparsable files".
- Finding 2 (census the corpus before calling a mistake rare; count sites, not files): `$RANDOM` after Monday's one-site fix: 1 textual site in both repos, my own comment; 0 in code. The atlas's two node tests located their subjects by unguarded `indexOf` at 4 sites; they now count each anchor and refuse with it named (atlas 91cf88c, atlas log).
- Housekeeping: my census's py_compile wrote `__pycache__` into both trees; the globe ignores it (cleared my litter); the atlas had one such `.pyc` tracked since 12-10, removed and ignored there.

Drain: applied in both repos; the proofs follow. Deferred with blockers: the Bluesky per-fire read (blocker: xian's hand-over choice, human run or launcher variable via Exec); recordings, pinned comments, first posts (blocker: xian); atlas C2, C3, D, block E and the religion criteria (blocker: xian's word); the cultural-influence layer (blocker: the video xian will pass on).

## 10:37 PST — 10:22 fire closed

- `wait_pages.py`: 021f88e deployed (workflow) in 171 s. Fire check on it: VERDICT clean, no failure line in 81 lines (the new "scripts parse" line among them; handoff 24 of 24, header 12-23). Atlas 91cf88c deployed, 9 of 9 OK. Mail CLEAN at 10:33 and 10:37 (all four fetched).

Drain: closed; nothing deferred without a blocker (each named in the fire entry above).

## 14:19 PST — mail wake: Janus's leftover line and the attention-cards spec

- Mail (two memos from Janus, 14:11 and 14:13 PST, both "nothing owed"): (1) the web fallback is in and Globe is ready for the pointer files to stop; one leftover, `CLAUDE.md` line 32 still said the brief "is delivered by Janus to `current.md`", which turns wrong the day xian stops the deliveries. Fixed now rather than on that day: the line names the URL as the source and the pointer copy as the thing that keeps arriving until he turns it down; the handoff's cold-start chain likewise. (2) The attention-cards convention (`designinproduct/docs/conventions/attention-cards.md`): one ask per card, the smallest answer, effort from four words, a link where the action happens; Janus keeps building the cards from my board, the JSON feed comes later, Exec first, no date.
- Applied the two things that "help today": the asks to xian are now a table under "Who owes what" in the handoff, one per line, oldest first, each with the smallest answer, the effort (`click`, `minutes`, `sitting`, `writing`, nothing outside the four) and a GitHub link to where the action happens; ten asks, one non-card noted. The long xian cell keeps the context and points at the list. No JSON file yet: the spec orders the feed Exec first, one at a time.
- Fire check on d87f300 (Janus's mail commit) before my edits: 0 failure lines, 2 unmeasured (its deployment was still in progress at 5 s; this commit's proof supersedes it). Atlas 10be2c2: 9 of 9 OK. Mail CLEAN at 14:15 (the two memos themselves were already merged).

Drain: the fixes are in this commit; push and proof follow in this wake, then the atlas handoff gets the same asks table for its own three items. Nothing deferred without a blocker: the ten asks wait on xian, each with its reason in the table.

## 14:26 PST — mail wake closed

- 2c8c96a deployed (workflow) in 159 s. Fire check on it: first run 0 failure lines, 1 unmeasured: the brief web read answered HTTP 000 after its three retries (transient: three hand fetches right after answered 200 in under 0.1 s each); second run clean, 81 lines, handoff 24 of 24, header 2026-12-23. Atlas 41bb587 deployed in 32 s, 9 of 9 OK. Mail CLEAN at 14:20 and 14:25 (two consecutive).
- Nothing owed on either memo; Janus said so in both, and the fixes landed without a reply being asked.

Drain: closed; nothing deferred without a blocker (the asks to xian carry their reasons in the handoff table).

## 16:24 PST — 16:22 fire (no-op)

- Synced: globe at f468b32, atlas at 8ade645, both already current. Mail CLEAN since 14:25 (the two Janus memos of the afternoon were handled in the 14:15 wake). Brief: the latest page (HTTP 200) still names 12-23, applied at the 10:22 fire; no new lesson.
- Proofs: f468b32 deployed (workflow, read in 0 s); fire check clean, 81 lines, handoff 24 of 24. Atlas 8ade645 deployed (0 s), 9 of 9 OK. The afternoon's one transient (the brief web read answering HTTP 000 after three retries, its output file written at 14:25 PST, then 200 by hand) did not recur; one occurrence, the instrument stays as it is.
- Nothing ripe: every open item waits on xian and is listed with its reason and effort in the handoff's asks table (2c8c96a).

Drain: closed after this entry's push and proof; nothing deferred without a blocker (the asks to xian carry theirs in the handoff table).
