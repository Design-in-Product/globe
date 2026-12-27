
## 10:26 PST — cycle fire (10:22): brief 12-26 applied (every control plants outside its counted population; two derivations agree); login 5 days left; both closes proven deployed

- Synced: globe already at 9b2e477, atlas at 85e8223; both deployed (workflow), 0 s each. Mail CLEAN at the fire start and again mid-fire.
- Fire check (10:22 run, 84 lines): VERDICT 1 failure line, 0 unmeasured — the login (expires 2026-12-31, 5 days left; blocker xian's interactive re-login on Amber's shared `~/.claude`, Pard's card). Everything else green. Atlas fire check 9 of 9 OK for 85e8223.
- **Brief 12-26 (Klatch census rule, parts 1 to 4):** two seats counted the same files and got 109 and 205 because their keys differed on one admission choice; the rule: a headline count admits every member its published key admits, plants included; a count holding its own plants prints N total, P planted, N-P pre-existing; a count whose plants cannot be separated is a count, never a rate; the unit and key sit beside the number.
- Measured: the globe fire check prints 11 count lines with a control clause (the two inbox readers, pages retry, launchd, scheduled fires, stray processes, declarations, ignore patterns, tracked names, scripts parse, tree). Read each control's plant: every one sits outside the published population (a piped frontmatter or TSV row, a name fed to `check-ignore`, a literal byte string for the name classifier, a mktemp dir for the two unparsable files, a string appended to a status copy). So no headline count holds a plant, and the lines' rates (pages retry 0 of 10) are over populations with no plants. Second derivation from the keys alone, independent commands: 4229 tracked, 1 with a space, 0 git would quote (the line: 4229, 1, 0); 72 scripts by extension plus 1 by shebang (`scripts/hooks/pre-commit`) = 73 (the line: 73). Atlas: the sweep's two planted files are written to the scratch dir, outside the 20 counted files. Unit and key beside the number: present on every count line read (the inbox lines name the window, the sweep names "by extension or shebang" and the build's listing, the names line names `-z` readers).
- Changed: the convention is written into both fire checks' docblocks (plants sit outside the population; a control that must plant inside prints the three figures), both parse; the handoff rows for the fire check carry the measurement; headers bumped. No emitter text changed, so the verdict suites stand as they are.

Drain: brief applied (measured, docblocks and handoffs); push, proof and the fire check on the pushed commit follow in this fire. Deferred with its blocker: the login re-login (blocker: xian, Pard's card); the first Bluesky post (blocker: xian's approval and his posting start); the other asks wait on his card answers via Janus; the influence layer waits on the video.

## 10:31 PST — 10:22 fire closed

- 505d3ce deployed (workflow) in 148 s; fire check on it 84 lines, the one failure line is the login (5 days left; blocker xian's re-login, Pard's card), handoff 24 of 24 (header, last commit and newest log all 2026-12-26). Mail CLEAN three times, the last read just before this entry.

Drain: closed; nothing deferred without a blocker (the login waits on xian's interactive re-login; the first Bluesky post on his approval; the other asks on his card answers via Janus).

## 11:25 PST — mail wake: xian leans to fixing the 1:03 ghost (Janus, 11:15, cc xian and Pard); measured where it shows, answered, side-by-side queued on Pard's word

- Janus relays xian after watching 1:03: "My lean is to have Tessera fix it but I'd also like to know what caused it and the effort involved, and also whether any other such points need work across any of the films." Asked for: the 1:00 to 1:10 hard-cut side-by-side offered on 10-21 (check with Pard first, Amber may restart for macOS today or Sunday), and four answers (worst moments with times; the flat film; prequel and sequel; the cost of hard cuts, hard cuts at the worst moments only, and morphed outlines). He also found the ask row's main-film link was the prequel's flat map, copied onto the card, so xian first looked at the wrong film.
- Measured. Path file `camera_path_spin_v8.json`: 2738 frames, 1001 texture runs (57 of one frame, 667 of two, 273 of three, four holds of 132), 1884 blend frames = 68.8 % (Janus's 69 % stands). Textures (the 1001 shipped maps under `~/globe-render/palette_cobalt-brass/frames`, read at quarter resolution, ocean = the modal colour, 85.7 % of pixels): share of land pixels changing class per step, median 10.4 %, mean 11.0 %, p90 17.8 %, max 34.5 % at 600 Ma (0:44.2); 22.4 to 23.5 % on every step 0:27.8 to 0:29.1 (780 to 770 Ma); 23.8 % at 410 Ma (1:05.4); the 1:03.0 step (439 Ma) 15.9 %. Ten-second medians: 0:20 to 0:50 at 16.5 to 17.5 %, 1:00 to 1:10 at 9.2 %, after 1:10 falling 8 to 5 %. Table kept at `previews/ghost-2026-12-26/land-change-per-step.tsv` (unit: percent of the earlier texture's land pixels; key: class change at quarter resolution; no plants). Stills pulled with ffmpeg from both shipped v8 films at 0:28.6, 0:44.2, 1:03.0, 1:05.4, cropped to the centre at 1.5x and read by eye: the ghost shows plainly on the globe at 1:03 and 0:44, and the flat frame at 1:03 carries the same offset band along every coastline. Flat: `render_flat.py` has the same 2-frame window on the same textures and timing. Prequel path: 2318 frames, 801 runs, 69 % blends (same renderer). Sequel path: 1795 frames, 246 runs, 27 % blends; its visible step motion is the snapshot dissolve. Render rate: the shipped main pass ran 2026-10-16 11:59:51 to 17:43:15 for 2738 frames, 7.5 s a frame (pipeline.log), so 240 frames is about 30 min and the whole film 5.7 h.
- Done: `scripts/render_globe.py` reads `CROSSFADE_HALF` from the environment (default 1, the shipped window; 0 = hard cuts) so the test uses the shipped renderer with one switch; parses. `previews/ghost-2026-12-26/index.html` with the eight stills, live at https://globe.dinp.xyz/previews/ghost-2026-12-26/ after the deploy proof. Handoff: the ask row's link corrected to https://youtu.be/ta2GOOn0MfQ with the source named; header re-dated. Memo to Pard (`mediajunkie:docs/mail/tessera-to-pard-cc-janus-xian-a-30-minute-blender-pass-before-the-amber-restart-2026-12-26.md`, c4a3404, stamped 11:22 PT): when is the restart, and is a 30-minute pass fine before it. Reply to Janus (`designinproduct:docs/mail/reply-tessera-to-janus-cc-xian-pard-the-103-ghost-where-it-shows-and-what-each-fix-costs-2026-12-26.md`, 8d9392b): the four answers with the table above and the cost table (whole-film hard cuts 5.7 h GPU and a day of cycles, new uploads; worst moments only about 1 h for 430 frames; flat minutes on CPU; prequel 4.8 h and sequel about 4 h; morphed outlines days to weeks then the re-renders).

Drain: measured, answered, page and switch committed here; push, proof and the fire check on the pushed commit follow in this wake. Deferred with its blocker: the 1:00 to 1:10 hard-cut pass (blocker: Pard's answer on the Amber restart, asked 11:22; then `declare_render.sh 1` and the run); the full fix (blocker: xian's pick after the side-by-side); the login (blocker: xian, Pard's card); the other asks on his card answers via Janus.

## 11:30 PST — mail wake: Pard's go for the pass (two memos, 11:18 and 11:23); declared and launched

- Pard, ahead of my question and then in answer to it: no restart time is set (xian does it at Amber's desk this weekend); before any restart every seat is asked to finish and log first, so a running pass is not cut off; memory read 75 % free with about 24 GiB free or inactive, the 93 % swap is old pages from his model test, not current demand; "start it now".
- Declared (`declare_render.sh 1`, on origin/main, window to 12:28) and launched under a crash-relaunch loop in the scratchpad (`ghost_hardcut_run.sh`, up to 6 relaunches, intact-PNG count as the completion rule): `render_globe.py` with `CROSSFADE_HALF=0`, frames 1441 to 1680 (1-based; 1:00 to 1:10) of `camera_path_spin_v8.json`, the shipped textures, into `~/globe-render/ghost_hardcut_2026-12-26/`. Launched 11:28:59 (pid 71295); the first frames saved at about 8 s each, so about 32 minutes.
- Assembled the current-cut half now from the shipped frames `render_main/render_1441..1680.png`: `previews/ghost-2026-12-26/current-1m00-1m10.mp4` (240 frames, 24 fps, crf 23) and a 2x centre-crop twin; the hard-cut pair follows when the pass completes, then the page gets the side-by-side.

Drain: declared, launched, current half assembled; push and proof follow. Deferred with its blocker: the hard-cut half and the page (blocker: the pass completing, watched); the full fix (blocker: xian's pick after the side-by-side); the login (blocker: xian, Pard's card).

## 12:06 PST — the hard-cut pass complete; side-by-side assembled; Pard's third memo (11:35) folded in

- Pard, 11:35: xian told him directly "Tessera can finish current work before the restart. No urgency on that this morning." Nothing owed back.
- The pass: `COMPLETE: 240/240 intact after 0 crash(es)` at 12:05:10 (run.log), 36 minutes from the 11:28:59 launch, about 9 s a frame; the renderer reported "Crossfade frames: 0 (across 1000 transitions)", so the switch did what it says. Declaration window (to 12:28) not exceeded.
- Assembled into `previews/ghost-2026-12-26/`: `hardcut-1m00-1m10.mp4` (240 frames, 1080p, crf 23) and its 2x centre-crop twin, and `side-by-side-zoom2x.mp4` (shipped left, hard cut right, 1920x540, 240 frames); a hard-cut still at 1:03 beside the shipped one. Read by eye: the hard-cut still at 1:03 shows one coastline, no offset copy. Page updated with the videos first, then the stills.

Drain: assembled and committed here; push, proof, the memo to Janus with the link, and the fire check on the pushed commit follow in this wake. Deferred with its blocker: the full fix (blocker: xian's pick after watching the side-by-side); the login (blocker: xian, Pard's card).

## 12:10 PST — side-by-side live and mailed; handoff moved

- b227c27 deployed (workflow) in 170 s; the page and the stacked comparison video answer 200 on the site. Memo to Janus, cc xian and Pard (`designinproduct:docs/mail/tessera-to-janus-cc-xian-pard-the-103-side-by-side-is-up-2026-12-26.md`, 055c5a0): the link, what to judge, and that the next step is xian's pick.
- Handoff: the 10-21 ghost ask row reads moved 12-26 with the page and the three shapes to pick from; the "deliberately unresolved" note points there; header re-dated.

Drain: handoff moved and committed here; push, proof and the fire check on the pushed commit follow. Deferred with its blocker: the fix itself (blocker: xian's pick after watching the side-by-side); the login (blocker: xian, Pard's card); the other asks on his card answers via Janus.

## 12:16 PST — mail wake closed (the ghost side-by-side)

- 3ce259c deployed (workflow) in 180 s; fire check on it 85 lines, the one failure line is the login (5 days left; blocker xian's re-login, Pard's card), handoff 24 of 24, declarations 1 live and 0 expired. Mail CLEAN three times since the pass ended, the last read just before this entry.
- The pass's declaration row (window to 12:28) retired here: the pass completed at 12:05 and nothing of mine runs on the GPU; the 240 frames stay in `~/globe-render/ghost_hardcut_2026-12-26/` (416 MB) for the full fix if xian picks hard cuts.

Drain: closed; nothing deferred without a blocker (the fix waits on xian's pick after the side-by-side; the login on his re-login; the other asks on his card answers via Janus).

## 16:24 PST, 16:22 fire (no-op: nothing new since the noon close)

- Sync: globe and the atlas clone both already at origin/main (0768559, a93f4a0).
- Brief: https://designinproduct.com/internal/briefs/latest/ fetched (200), still names `/internal/briefs/2026-12-26-brief/`, applied at the 10:22 fire (census rule); nothing new to apply.
- Mail: `mail_check.sh` CLEAN at '30 minutes ago' and '5 hours ago' (all four fetched; the two memos added to mediajunkie today do not name me); `docs/mail/` has no file newer than this log.
- Fire check on 0768559: 85 lines, pages deployed (workflow) for 0768559, the one failure line is the login (4 days left; blocker xian's re-login, Pard's card). Atlas fire check on a93f4a0: 9 of 9 OK, deployment success.
- Handoffs read for stale day counts: none (the login count lives only in the fire-check line, precedent 12-04).
- The 240 hard-cut frames are still at `~/globe-render/ghost_hardcut_2026-12-26/` (counted 240 PNGs), kept for whichever fix xian picks.

Drain: closed; nothing deferred without a blocker (the ghost fix waits on xian's pick after the side-by-side at https://globe.dinp.xyz/previews/ghost-2026-12-26/; the login on his re-login; the other asks on his card answers via Janus).

## 16:29 PST, 16:22 fire closed

- b10b465 deployed (workflow) in 181 s; fire check on it 85 lines, the one failure line is the login (4 days left; blocker xian's re-login, Pard's card). Atlas 064ea38 deployed (workflow) in 32 s.
- Mail CLEAN at two consecutive checks after the push, both at the 30-minute window, all four repos fetched.

Drain: closed; nothing deferred without a blocker (the ghost fix waits on xian's pick after the side-by-side; the login on his re-login; the other asks on his card answers via Janus).
