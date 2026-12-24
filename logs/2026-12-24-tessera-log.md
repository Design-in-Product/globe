# Tessera log — 2026-12-24

## 10:30 PST — 10:22 fire: brief 12-24 applied (the sweep's population, and what it leaves out)

- Synced: globe at 2af010b (Janus's brief pointer), atlas at c63c4a6. Mail CLEAN since 16:25 yesterday. Proofs of yesterday's closes were read last evening (4588144 in 170 s, atlas c63c4a6 in 21 s). Fire check on 2af010b before edits: clean, 81 lines. Atlas 9 of 9.
- Brief 12-24 (HTTP 200; Klatch units 676-677): a coverage gate that picks its population by file name cannot see the files named differently; the repair that mattered was printing the excluded set, not a longer name list; count the skipped files with a second, independent rule, read the biggest group by hand, and price a widening before deciding.
- Measured here, globe: yesterday's sweep picks `scripts/*.{sh,py,js}` (72). Independent rule, any tracked file with a script extension, a shebang or the executable bit: 73, one missed, `scripts/hooks/pre-commit` (no extension, shebang, executable), the hook that runs every commit gate. It is parsed by the hooks check, but the sweep's line did not say so, and nothing said what else was left out. Second rule for "test-like": files whose text holds both "passed" and "failed": 15 against the 10 `test_*.sh`; the 5 extra read by hand are comments in guards and render tooling, no suite missed. Second rule for "outside the program" (48): referenced by basename from another script or workflow: 23 are called by another script (the pipeline chain), 25 by nothing.
- Measured, atlas: the sweep's population was 8 files; 42 tracked `.js` files sat outside it, all parse under node --check (cost of the widening: 0 red). The biggest group is the live program itself, the source `build-standalone.sh` concatenates (12 of the 17 files in `dynamic-atlas-v8/`); the 5 `*-entities.js` there are stale merge inputs the build does not read (roadmap, "Source and build"); 25 sit in retired folders (`dynamic`, `dynamic-atlas-v6`, `dynamic-atlas-v7`).
- Changed, globe `scripts/fire_check.sh`: the population is every file under `scripts/`, recursive, with a script extension OR a shebang, parsed by its shebang's interpreter (73 now); the line prints what it leaves out with the reason (`data_view_model.json(data) data_view_table.json(data)`), and splits the outside set: 26 called by another script, 22 run by hand only, named. Fixture (scratch): a broken shebang-only `hooks/pre-commit` and a broken shebang-only `tool` read red (2 of 5), the json left out as data, the called/by-hand split right. Live run: all 73 parse, control 2.
- Changed, atlas `scripts/fire_check.sh`: the population adds the source files the build reads (its own listing, by `cat "$DIR/…js"` lines): 20 files parse; the line names the 30 left out and why; a build that lists no source file is NOT OK. Fixture: a broken file in the build read red (1 of 4), a file beside it not in the build and a retired folder named as left out, an empty build listing read `0` on the build count. Live run 9 of 9.
- Handoff: the sweep row rewritten (population, exclusions, split; 48 of 73 outside with the hook in the program), header re-dated.

Drain: edits committed here; push, proof and the fire check on the pushed commit follow in this fire, then the atlas commit. Nothing deferred without a blocker: the asks to xian carry theirs in the handoff table.

## 10:36 PST — 10:22 fire closed

- 2ec0d4d deployed (workflow) in 180 s; fire check on it clean, 81 lines, handoff 24 of 24, header 2026-12-24. Atlas 4f41837 deployed in 32 s, 9 of 9 OK. Mail CLEAN at 10:33 and 10:38 (two consecutive).

Drain: closed; nothing deferred without a blocker (the asks to xian carry theirs in the handoff table).
