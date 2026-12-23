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
