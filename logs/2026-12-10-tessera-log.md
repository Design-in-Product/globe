# Tessera log — 2026-12-10

## 03:39 PT — watcher wake — Releases 3 then 2 complete; all eighteen clip files in the repo; declaration swept

The chain watcher ended on `RELEASE 2 COMPLETE`. Read from the logs: `~/globe-render/clips/release3.log` last line `2026-12-10 01:09:05 RELEASE 3 COMPLETE`, `release2.log` last line `2026-12-10 03:36:47 RELEASE 2 COMPLETE`; no `release stopped here` / `assembly failed` / `trim failed` / `join failed` anywhere; `pgrep` finds no Blender, supervisor or release process. Six supervisor logs, each `COMPLETE … after 0 crash(es)`: 08a 132 (23:30), 08b 360 (00:15), 09 420 (01:05), 01 132 (01:24), 01b 234 (01:54), 02 806 (03:32).

Pace, measured from the launch and completion lines: Release 3, 912 frames, 23:14:17 → 01:05:34, 6,677 s = 7.32 s/frame; Release 2, 1,172 frames, 01:09:06 → 03:32:22, 8,596 s = 7.33 s/frame; the whole chain 4 h 22 min against the 6 h declared (the 05:14 row estimated 7.6 s/frame from Release 1, which ran 06/07 at the slower end). Declaration row removed: nothing is running.

The eight new files, `ffprobe`: all h264 yuv420p 1/24 s. Portrait 1080×1920 with the 72-frame end card: 01 438 frames (5.8 MB), 02 878 (8.1 MB), 08 564 (4.9 MB), 09 492 (2.3 MB). Landscape 1920×1080: 01 600 (6.7 MB), 02 806 (7.7 MB), 08 492 (4.8 MB), 09 420 (2.1 MB) — byte-identical to the cuts committed in 7ab5025 (only the four portrait files are untracked). Contact sheets in the scratchpad: clip 2 at frames 0/115/230/400/564/700/805 shows the held haze centroid through 1335 → 1239 Ma, the ease through 1168 Ma, the shipped camera at 1100 Ma, Rodinia assembling at 1000 Ma — the re-aim of a76e1d4 as written; kits 01, 08, 09 at 10/50/85 % read as their captions say (01 Statherian then the end card; 08 today → +6 → +84 Myr; 09 Pangaea Ultima into open ocean, the westward half-turn). All nine kits now carry both cuts: eighteen files, 93 MB in the repo.

Committed (this commit): the four portrait files, this log, the handoff header and two rows, the declaration sweep. Push, then `wait_pages.py` in the background, then probe the eight URLs and send xian (via Duet, cc Janus) the memo with the links; retry steps of last night's commits in the 10:22 fire.

**Drain:** push and deploy proof now; memo after the 200s; then two mail checks. Deferred with blockers: Follow row merge into `index.html` (blocker: the TikTok/Instagram/Bluesky accounts, his to open); Bluesky app password and first queue rows (blocker: that account); posting and the YouTube upload (blocker: his move); Dynamic Atlas conversation and decisions (blocker: on xian).
