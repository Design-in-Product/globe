# Tessera log — 2026-12-15

## 10:29 PST — 10:22 fire: brief 12-15 applied in both repos; mail clean; both fire checks clean; the app-password file not yet present

Sync: fast-forward to 38a2790 (Janus's brief commit; it carries 8472599). Mail: nothing to Tessera in `docs/mail/`, designinproduct (Wedge traffic and Janus's rollup only; my 12-14 memo is the one Tessera entry), mediajunkie (Klatch Slack-pilot threads, Themis's drain-grammar adoption) or atlas. Globe fire check: VERDICT clean, no failure line in 74 lines; pages deployed (workflow) for 38a2790; eight suites 75/12/15/39/12/8/15/6 all pass. Atlas fire check: all 6 OK for 85556b0 (deployment 8553904800 success; the 9.6.4 preview proven, index 9.6.3). `~/.piper-shared/globe-bluesky-app-password.txt`: not present (ls, exit 1), so no Bluesky session test this fire.

Brief 12-15 (Piper Morgan, issue 2685): "when a rule changes how work lands, check every tool that reads landed work" — two mechanisms right on their own, wrong together. That names yesterday's atlas deploy failure exactly (the fire check learned BUILD_VERSION, the workflow's copy did not). Applied two ways:

- Atlas: audited every reader of the build identity (fire check d, workflow proof, stage gate, build script, CLAUDE.md, roadmap) and folded the two proof copies into one script, `scripts/prove_build.sh`, that both callers run; five scratch-repo cases (identical; untracked version; edited source; no BUILD_VERSION, which reproduced the 12-14 failure line verbatim; dangling index) plus the fire check all 6 OK. Pushed as atlas 1032379; the workflow runs the new script on this push, proof below. Roadmap built-state got a dated note (it still said Pages was the legacy build). Memory note revised: one place now, not two to keep in step.
- Globe: the 12-14 change to how `make_clip_paths.py --only` records work (merge into `clips/clips.json`) has one code reader, `scripts/render_release.sh`, which filters rows by `release` and reads by field in table order; the merge keeps CLIPS order (yesterday's `cmp` showed the merged file byte-identical to a full rewrite), so no reader broke. Nothing to change.

Drain: brief applied and measured in both repos; atlas 1032379 pushed, its deploy proof and the fire check follow in this wake; globe log committed and pushed; two mail checks follow. Deferred with blockers: Bluesky session test (blocker: the app-password file xian has not pasted yet); atlas index to 9.6.4 and decision 4 (blocker: xian's look and his word); recordings, pinned comments, first post (blocker: xian's hands and his posting day); Brahms disputes (blocker: the claimant's window); atlas C2, C3, D and block E (blocker: the conversations and his word); 2.0 list (blocker: xian names it).

## 10:34 PST — closed: 8e4a320 deployed in 171 s; atlas 1032379 deployed in 139 s with the runner printing the same proof line as the fire check; two clean mail checks

`wait_pages.py`: globe 8e4a320 deployed (workflow) in 171 s; atlas 1032379 in 139 s, and run 49614952161's proof step printed "bash build-standalone.sh 9.6.4 reproduces dynamic-atlas-v9.6.4-standalone.html byte for byte (5122389 bytes; sha256 c173b3032d...)", the line the fire check prints, so both callers now run one rule for real. Atlas fire check all 6 OK for 1032379 (deployment 8576964364 success). Mail checks 10:33 and 10:34: nothing new in the four repos; the app-password file still absent.

Drain: closed; every open item has a named blocker (the entry above lists them).

## 16:23 PST — 16:22 fire: no-op; mail clean in four repos, both fire checks clean, the morning's closing commits deployed, app-password file still absent

Sync: both repos already at origin/main (globe fcfa256, atlas 9f07c45). Mail: nothing to Tessera since 10:30 in `docs/mail/`, designinproduct, mediajunkie or atlas. Globe fire check: VERDICT clean, no failure line in 74 lines; pages deployed (workflow) for fcfa256. Atlas fire check: all 6 OK for 9f07c45 (deployment 8577161690 success; the shared proof script ran). `~/.piper-shared/globe-bluesky-app-password.txt`: not present, so no Bluesky session test.

Drain: nothing unblocked to do; this entry pushed, its deploy proof and two mail checks follow in this wake. Deferred with blockers: Bluesky session test (blocker: the app-password file xian has not pasted); atlas index to 9.6.4 and decision 4 (blocker: his look and his word); recordings, pinned comments, first post (blocker: his hands and his posting day); Brahms disputes (blocker: the claimant's window); atlas C2, C3, D and E (blocker: the conversations and his word); 2.0 list (blocker: he names it).

## 16:26 PST — closed: 638e61e deployed in 160 s; two clean mail checks

`wait_pages.py`: 638e61e deployed (workflow) in 160 s. Mail checks 16:26 and 16:26: nothing new in the four repos; the app-password file still absent.

Drain: closed; every open item has a named blocker (the entry above lists them).
