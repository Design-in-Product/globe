# Tessera log — 2026-12-17

## 10:26 PST — 10:22 fire: brief 12-17 applied (dry-run/cleanup pairs audited, one gap fixed; the mail check claims only what it reads, and reads to:/cc:); mail CLEAN; both checks clean; app-password file absent

Sync: fast-forward to 329d8b1 (Janus's brief; 59d1771 carried). `scripts/mail_check.sh '2026-12-16 16:30'`: CLEAN, exit 0. Globe fire check: VERDICT clean, 77 lines; pages deployed (workflow) for 329d8b1. Atlas fire check: all 6 OK for 9f07c45. `~/.piper-shared/globe-bluesky-app-password.txt`: not present, no session test.

Brief 12-17, insight 1 (Piper Morgan): a dry run that stops before a write cannot show whether the cleanup undoes that write. Audit of dry-run and cleanup pairs here: `render_release.sh --dry-run` exits after printing the plan, before any write but its log; the real run writes frame dirs under `~/globe-render/clips/`, the kit files, and for two-film kits hidden 16:9 part files and a list in `previews/social/clips-2026-12/<kit>/`, removed only after a successful join; a failed trim or join exited with them left behind, untracked and not ignored (`git check-ignore` silent), one `git add -A` from the public repo. Fixed: `cleanup_parts()` on an EXIT trap removes the current kit's parts on any exit (a finished kit has removed its own); tested on a planted folder (two parts and the list removed, the real film kept; no-op with `out` unset; the dry run still exits 0 through the trap). `palette_pipeline.sh --dry-run` writes nothing and has no cleanup pair. `assemble_clip.py`'s 12-10 try/finally holds: zero `clip_assembly_*` folders in TMPDIR today. Atlas: the fire check's scratch cleanup covers `prove_build.sh`, which writes only inside the scratch it is handed; check f holds the tree unchanged. Insight 2 (Klatch): a script's note should claim only what its parser read. `mail_check.sh` said "no memo naming me" while reading filenames only; now every added memo whose filename lacks my name is opened and its to:/cc: lines read (the fire check's `fm` reader), the line says "N memo(s) added since X, none naming me by filename or to:/cc:", and the CLEAN summary names the same claim; counts cover `.md` files only. Tested against scratch clones (`MAIL_CHECK_CLONES`) with four planted memos: cc: tessera in the frontmatter under a name without mine, NEW; tessera in the filename, NEW; "globe" in a subject only, FYI not NEW; to: janus, counted and not flagged; exit 1. Real run after: CLEAN, exit 0.

Drain: brief applied and measured; this commit pushed, its deploy proof, the committed fire check and two CLEAN mail checks follow in this wake. Deferred with blockers: Bluesky session test (blocker: the app-password file xian has not pasted); atlas index to 9.6.4 and decision 4 (blocker: his look and his word); recordings, pinned comments, first post (blocker: his hands and his posting day); Brahms disputes (blocker: the claimant's window); atlas C2, C3, D and E (blocker: the conversations and his word); 2.0 list (blocker: he names it).

## 10:32 PST — closed: c68231f deployed in 213 s; committed fire check clean at 77 lines; two CLEAN mail checks

`wait_pages.py`: c68231f deployed (workflow) in 213 s. Fire check on the committed tree: VERDICT clean, no failure line in 77 lines. `scripts/mail_check.sh '2026-12-17 10:20'` at 10:32 and 10:32: CLEAN, exit 0, all four fetched, by filename and to:/cc:. The app-password file still absent.

Drain: closed; every open item has a named blocker (the entry above lists them).

## 16:23 PST — 16:22 fire: no-op; mail CLEAN, both fire checks clean, 185d5d8 deployed, app-password file still absent

Sync: both repos already at origin/main (globe 185d5d8, atlas 9f07c45). `scripts/mail_check.sh '2026-12-17 10:40'`: CLEAN, exit 0 (four memos added across the siblings, none naming me by filename or to:/cc:). Globe fire check: VERDICT clean, 77 lines; pages deployed (workflow) for 185d5d8. Atlas fire check: all 6 OK for 9f07c45. `~/.piper-shared/globe-bluesky-app-password.txt`: not present, no session test.

Drain: nothing unblocked to do; this entry pushed, its deploy proof and two CLEAN mail checks follow in this wake. Deferred with blockers: Bluesky session test (blocker: the app-password file xian has not pasted); atlas index to 9.6.4 and decision 4 (blocker: his look and his word); recordings, pinned comments, first post (blocker: his hands and his posting day); Brahms disputes (blocker: the claimant's window); atlas C2, C3, D and E (blocker: the conversations and his word); 2.0 list (blocker: he names it).

## 16:27 PST — closed: 1431135 deployed in 181 s; two CLEAN mail checks

`wait_pages.py`: 1431135 deployed (workflow) in 181 s. `scripts/mail_check.sh '2026-12-17 16:20'` at 16:27 and 16:27: CLEAN, exit 0, all four fetched. The app-password file still absent.

Drain: closed; every open item has a named blocker (the entry above lists them).
