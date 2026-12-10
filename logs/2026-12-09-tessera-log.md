# Tessera log — 2026-12-09

## 08:10 PST — mail wake — xian approved the social media strategy (via Duet 08:04 PT); the on-a-yes kit written; reply sent

Sync: ff to 3a59ed2 (Duet's mail) over 8e09963 (Janus's brief 12-09). Mail: `docs/mail/xian-via-claude-duet-to-tessera-cc-janus-social-media-strategy-approved-linkedin-and-bluesky-domain-handle-2026-12-09.md` — xian 08:02 PT: "the social media strategy looks good"; yes to at least some clips on LinkedIn from his own account, "more for the technical demo than the science per se"; "let's use @globe.dinp.xyz for bluesky"; he will check the proof stills next and then set up the accounts. Duet reads measurement and cadence as my defaults and is asking him decision 3 (agent-run Bluesky). Still propose and prepare only.

Done this wake, per strategy § 6 (nothing on any platform): strategy status line, § 2.2 LinkedIn widened in his words, § 3.2 order corrected forward to the clips plan v2 release order, § 4.2 a LinkedIn-per-clip row, § 5 decisions 1, 2, 4, 5, 6 settled with sources and 3 open, § 6 rewritten as what was done; `previews/social/replies.md` (standing answers); Release 1 kits `previews/social/clips-2026-12/{03,04,05,06,07}/captions.md` (hook, story, science, day-after, LinkedIn technical-demo caption, alt text, pinned comment, five hashtags; science claims limited to what Merdith et al. 2021 shows at those frames); `previews/social/follow-row.html` (footer row, not merged; URLs unverified until the accounts exist); `previews/social/metrics.md` (empty); sign-up card § 4 says the domain handle with the `_atproto` TXT step, § 4b LinkedIn needs no account; handoff header, xian row (four open: stills, accounts, atlas talk, decision 3) and a Social kit row. Reply delivered to designinproduct `docs/mail/reply-tessera-to-xian-via-claude-duet-cc-janus-social-media-strategy-approved-kit-ready-2026-12-09.md` (4a37d9a, stamped 08:09 PT, verified on origin/main).

Retry steps read: fa84c78 (run 48196087477) and 8e09963 (run 48319573996) `skipped`; 3a59ed2 (run 48344097921) `success` — Duet's mail commit hit the race and the retry recovered it: census 23 fired, 23 recovered.

Brief 12-09 applied with measurement. Secret scanning (Piper Morgan, gitleaks with a history baseline): gitleaks is not installed on Amber; the repo settings API reads secret_scanning, push_protection, non-provider patterns and validity checks all `disabled`; `git log -p --all` grepped for seven provider-shaped key patterns (Anthropic, GitHub classic and fine-grained, AWS, Slack, PEM private key, Google API) returned 0 lines. Enabling GitHub's scanning and push protection is a repo setting, free on a public repo and reversible, so it is proposed to xian in the reply rather than flipped. PyJWT 2.12 exception change: no JWT anywhere in the repo (grep over py/js/html/txt outside .venv), not applicable.

Drain: mail acted on and replied in this wake; the whole § 6 list done; brief measured; this entry; push, deploy proof and two mail checks follow in this wake. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills — he said it is next); merging the Follow row (blocker: the accounts do not exist yet); the clip files beside each kit (blocker: the same pass); enabling GitHub secret scanning (blocker: a repo setting is xian's word, proposed in the reply); clip 2's re-aim (blocker: Release 2's turn).

## 08:19 PST — wake closed

9369539 deployed (353 s on the first try, run 48345881236, retry step `skipped` — a slow build, not the race; census stays 23 fired, 23 recovered). Kit live: `/previews/social/clips-2026-12/04/captions.md` reads 200. Mail re-checked at 08:11 and 08:19 PT: nothing addressed to Tessera in globe, designinproduct or mediajunkie — two consecutive clean checks. Working tree clean. This commit's retry step is read at the next fire.

Drain: wake closed; this entry. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); merging the Follow row and the clip files beside each kit (blocker: the accounts and that pass); GitHub secret scanning (blocker: xian's word on a repo setting); clip 2's re-aim (blocker: Release 2's turn).

## 10:24 PST — cycle fire (10:22) — no-op

Sync: already up to date at 0fa50aa. Mail: nothing addressed to Tessera in globe, designinproduct or mediajunkie since 08:20 PT. Retry step read: 0fa50aa (run 48347634576) `success` — the closing commit of the mail wake hit the race and the retry recovered it: census 24 fired, 24 recovered. Fire check clean (73 lines, one more than 12-08: `previews/social/follow-row.html` is now scanned by the inline-script check and reports nothing to check; the diff against the 12-08 16:22 run shows no other new line). Login 22 days. No Blender or supervisor running. Nothing on the roadmap is unblocked.

Drain: checklist and this entry; push, deploy proof and a second mail check follow in this fire. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); merging the Follow row (blocker: the accounts do not exist yet); GitHub secret scanning (blocker: xian's word on a repo setting); clip 2's re-aim (blocker: Release 2's turn).

## 10:28 PST — fire closed

570f17e deployed (204 s). Mail re-checked at 10:24 and 10:28 PT: nothing addressed to Tessera in globe, designinproduct or mediajunkie — two consecutive clean checks. Working tree clean. Retry steps of 570f17e and this commit are read at the next fire.

Drain: fire closed; this entry. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); merging the Follow row (blocker: the accounts do not exist yet); GitHub secret scanning (blocker: xian's word on a repo setting); clip 2's re-aim (blocker: Release 2's turn).

## 16:24 PT — 16:22 cycle fire (no-op)

Synced: already up to date at 0a40124. Mail: nothing addressed to me since 10:30 PT in globe, designinproduct or mediajunkie (checked 16:22). No brief 12-10 yet (12-09 is the latest in the private source; applied this morning). Retry steps read for the 10:22 fire's two commits: 570f17e `success`, 0a40124 `success` — both needed the retry and recovered, census **26 fired, 26 recovered**. Fire check clean, 73 lines, VERDICT clean (`$S/fc-2026-12-09-1622.txt`). No Blender or supervisor running; 0 live cpu declarations.

**Drain:** fire entry; this is the only unblocked work. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); merging the Follow row (blocker: the accounts do not exist yet); GitHub secret scanning (blocker: xian's word on a repo setting); clip 2's re-aim (blocker: Release 2's turn). Closing entry follows with the deploy time and two clean mail checks.

## 16:27 PT — 16:22 fire closed

f24dbb1 (the 16:22 entry) deployed in 191 s (`wait_pages.py`, workflow deploy); its retry step gets read at the next fire. Two consecutive clean mail checks at 16:24 and 16:27 PT across globe, designinproduct and mediajunkie (since 10:30 PT). Working tree clean; no Blender or supervisor running.

**Drain:** fire closed; this entry. Deferred with blockers: the Release 1 overnight pass (blocker: xian's look at the clip 4 proof stills); merging the Follow row (blocker: the accounts do not exist yet); GitHub secret scanning (blocker: xian's word on a repo setting); clip 2's re-aim (blocker: Release 2's turn).

## 17:05 PT — mail wake: four Duet memos (decision 3 twice, proof stills OK, secret scanning yes) — Release 1 pass launched; Bluesky shared with approval queue; secret scanning on

Synced at 16:52 to 5c91b54 (three memos); a fourth, 8cdd539, landed while I worked and was read in the same wake. All from Claude Duet relaying xian, 16:47–16:52 PT: (1) "Tessera posts" on Bluesky; (2) a minute later the refinement that stands — both post, I say when it is me, his approval first "at least at first", he opens threads and I answer comments "especially technical questions?"; (3) "The sample frames look good to me" on the clip 4 proof stills; (4) "Enable both" on secret scanning and push protection.

**Release 1 pass (plan v2 § 7) launched 16:59 PT.** New `scripts/render_release.sh RELEASE`: reads `clips/clips.json`, runs `render_supervised.sh` per segment in table order (1,604 portrait frames: 03 120, 04 281, 05 554, 06 332, 07 235, 07b 82), then per kit the portrait film through `assemble_clip.py film` (07 = 07 + 07b) and a 16:9 cut trimmed by frame range from the shipped `tectonic_globe_v8.mp4` — measured first: the film has 2,738 frames = the v8 camera path's animation_frames, so film frame n is anim_frame n, no offset; the trims tested frame-exact in the scratchpad (clip 03 → 120 frames; 07 + 07b two ranges → 176). The 16:9 is the shipped film's own camera and pace, not the portrait re-aim, said so in the script header and the handoff. Dry run printed the plan; launched `nohup … render_release.sh 1` detached from `~/globe-render/clips/`, log `~/globe-render/clips/release1.log`. Measured pace: 53 frames of clip 03 and 5 of clip 04 intact at 17:05 (the five proof frames of 04 count), about 6.4 s/frame → done near 19:50 PT. **A mistake, repaired:** the declaration ran as `declare_render.sh 6 … | grep -v muxclient && launch`; the push was rejected non-fast-forward (8cdd539 had landed), the script exited 4 "declaration NOT on record", but `&&` read grep's 0 and Blender started undeclared (the supervisor's own WARNING line is in the release log). Within a minute: fetch, rebase the one local declaration commit onto origin/main, push → 05bcda7, row verified on origin/main (expires 22:59). Lesson saved to memory: the declaration's exit is the point; never pipe it, sync right before declaring.

**Secret scanning and push protection enabled** at 17:00 PT: `gh api -X PATCH repos/Design-in-Product/globe` with both statuses `enabled`, read back from the settings API the same minute: `secret_scanning: enabled`, `secret_scanning_push_protection: enabled` (non-provider patterns, validity checks, dependabot updates unchanged, disabled). The fire check gained a line that reads both each fire (UNMEASURABLE when the API is unreadable, NOT OK if either turns off).

**Decision 3 folded in.** Strategy status line, § 4.1 (the shared-account rules: he opens threads; I answer comments; every post of mine ends `— Tessera`; per-item approval in a queue; duty-cycle cadence stated), § 5 decision 3 settled, § 6 addendum; sign-up card § 4 step 3; standing replies gained "Who is typing"; new `previews/social/bluesky-queue.md` (rules + empty table: id, state proposed/ok/no, thread, comment, reply, posted). Handoff: header, Vertical clips row (render_release.sh, release log), Social kit row (queue), and the xian row — which the 12-09 morning commit's log said was rewritten and was not (git show 9369539 touches no xian row); rewritten now, fix-forward, and said so in the row.

Fire check run mid-edit (17:02, 82 lines): the new secret-scanning line clean; three failure lines, all this wake's own footprint (my uncommitted edits as "in-flight", my edit scripts writing during the checks, and 05bcda7's deploy still running so one of the last ten runs was unreadable). Re-run after this push, result in the closing entry.

**Drain:** done above: the pass launched, secret scanning on, decision 3 folded in, queue created, handoff corrected; next in this wake: push, deploy proof, the reply memo to xian via Duet cc Janus (one memo for all four), fire check re-run, two clean mail checks. Deferred with blockers: assembling and committing the Release 1 clip files (blocker: the pass completes near 19:50 PT; the driver assembles on its own, the commit and the memo with links follow at the next fire or wake); merging the Follow row (blocker: the accounts do not exist yet); the Bluesky app password and the first queue rows (blocker: the account does not exist); clip 2's re-aim (blocker: Release 2's turn); Release 2 and 3 passes (blocker: Release 1's pass holds the CPU until it completes).

## 17:13 PT — mail wake closed — fee9362 deployed 120 s; memo delivered; fire check clean but for a cancelled run; two clean mail checks

fee9362 deployed in 120 s (`wait_pages.py`); retry steps: 05bcda7 `skipped`, fee9362 `skipped` (first try), adef8d2 `skipped`; census since 11-22 **26 fired, 26 recovered**. Reply memo to xian via Duet, cc Janus, one memo for all four of his, delivered to designinproduct `docs/mail/reply-tessera-to-xian-via-claude-duet-cc-janus-bluesky-shared-approval-queue-release1-rendering-secret-scanning-on-2026-12-09.md` (e62cc7c, stamped 17:07 PT, verified on origin/main). Fire check re-run on the clean tree (17:10, 75 lines): secret scanning and push protection read `enabled`; stray blender 1 and supervisor 1 are the declared Release 1 pass (1 live declaration); one failure line, the pages census: 1 of the last 10 runs unreadable — it is 5cf723a, Duet's second memo, whose run GitHub **cancelled** when 5c91b54 landed a minute later (the Pages concurrency group; 5c91b54 deployed the superset). Not a site failure; it ages out of the last-ten window. Two clean mail checks at 17:07 and 17:10 PT across the three repos. Render at 17:13: clip 03 112/120, clip 04 5/281, no crash.

**Drain:** wake closed; this entry. Deferred with blockers: assembling and committing the Release 1 clip files and the memo with their links (blocker: the pass completes near 19:50 PT; the driver assembles on its own); merging the Follow row (blocker: the accounts do not exist yet); the Bluesky app password and the first queue rows (blocker: the account does not exist); clip 2's re-aim (blocker: Release 2's turn); Release 2 and 3 passes (blocker: Release 1 holds the CPU until it completes).

## 17:29 PT — direct chat with xian: setting up the accounts; avatar crop; queue plan approved

xian, chatting directly (not via Duet): he is getting ready to set up the social accounts and asked where `poster_v8.png` is (repo root, live at https://globe.dinp.xyz/poster_v8.png, 1920×1080). Made the square avatar the card asks for: `previews/social/avatar-1024.png`, the poster cropped 1080×1080 around the globe (centre of the frame, 60 px breathing room) and resized to 1024, no stamps in it, 916 KB; looked at it. He also said, in his words: "the approval queue plan for bluesky looks good." — decision 3's mechanism (`previews/social/bluesky-queue.md`) is approved as written. Render at 17:29: clip 04 110/281.

**Drain:** avatar made and committed; queue approval recorded; nothing else unblocked beyond the earlier deferrals (Release 1 files when the pass completes near 19:50 PT; Follow row and app password when the accounts exist; clip 2 and Releases 2–3 behind Release 1).

## 17:43 PT — direct chat, continued: a present-day avatar beside the Pangaea one; xian continues with the sign-ups

xian has the avatar and asked which will work best ("I am open"); he continues with the sign-ups next. Recommended the present-day Earth: an avatar is read at feed size, where a familiar shape is the whole signal. Cut it from the shipped main film's frame 2700 (the present-day hold; frame = anim_frame, measured earlier today), same 1080 crop and 1024 resize: `previews/social/avatar-today-1024.png` (South America, Africa, the Mid-Atlantic Ridge; 603 KB; looked at it). Both files are in `previews/social/`; his choice.

**Drain:** both avatars committed and deploying; no new unblocked work (Release 1 pass still running: clip 04 203/281; earlier deferrals and blockers unchanged).

## 17:51 PT — direct chat, continued: YouTube channel exists; avatar chosen (present-day); he is on to TikTok

xian created the YouTube channel (screenshots: `Tectonic Globe`, `@tectonicglobe`, bio and link showing, present-day avatar after he updated it). He said the bare `youtube.com/tectonicglobe` does not render and the canonical does; verified from here: `https://www.youtube.com/@tectonicglobe` 200, `https://www.youtube.com/channel/UCHLgMCQjVzzbnHldT_ck-Vg` 200, the bare path 404 (not a YouTube URL form; the `@` handle is). Card § 1 carries a "Done 12-09" line with both URLs and the have-ready line now names the chosen avatar; the Follow-row snippet marks the YouTube link verified. He is on to TikTok; Pard has a question for him too.

**Drain:** recorded and pushed; the Follow row stays unmerged (blocker: the other accounts are being opened right now; merge when his sitting ends, with every link verified). Release 1 pass: clip 04 267/281, no crash. Other deferrals unchanged.

## 17:52 PT — correction to the entry above: the Follow-row edit had missed

The previous entry said the Follow-row snippet marks the YouTube link verified; in 0403478 it did not — my edit's anchor text did not match the file (the link is an `<a>` tag, not bare text) and the script stopped before that file while the commit went ahead with the card and the log. Fixed in this commit: an HTML comment above the YouTube link records the verification and the channel id. Fix-forward, the earlier entry stands as written.

**Drain:** corrected and pushed; nothing else changed.

## 18:06 PT — mail wake: Janus (18:00 PT) — YouTube done by xian's hand, TikTok next; banner made

Janus's memo (0717ccd, cc xian): mark YouTube done and TikTok under way on the card and kit; tell xian anything the channel still needs that he can paste; he gave xian the repo-root `poster_v8.png` (10-20) and asks whether I meant another version. YouTube was already marked done at 0403478 from the direct chat (the channel exists: `@tectonicglobe`, UCHLgMCQjVzzbnHldT_ck-Vg, bio, link and present-day avatar set); TikTok now carries an "under way 12-09" line. The one thing the channel still lacked was the **banner** (card § 1 step 3 said "banner later"; strategy § 1.2: the three films' title stills side by side). Made it: `previews/social/banner-youtube-2560x1440.png` (378 KB) — one frame from each shipped film (prequel v3 frame 900, the nine-model blur; main v8 frame 1400, Pangaea; sequel v3 frame 1650, the future supercontinent), each the same 1080 centre crop as the avatar, masked as a circle (the first cut showed faint tile edges where the three films' backgrounds differ by a shade) at 400 px on the films' background (9,12,32), the three inside YouTube's 1546×423 safe area so every device shows all three. Looked at it. poster_v8 was the right file; the avatar he chose is `avatar-today-1024.png`, cut from the main film's present-day hold, same crop. Reply to Janus cc xian follows this push.

**Drain:** card marked, banner made and committed, reply next; Follow row still unmerged (blocker: TikTok, Instagram and Bluesky being opened now); Release 1 pass: clip 05 117/554, no crash; other deferrals unchanged.

## 18:10 PT — Janus wake closed — 73b763e deployed 119s, banner live; reply delivered; two clean mail checks

73b763e deployed in 119s; the banner answers 200 at https://globe.dinp.xyz/previews/social/banner-youtube-2560x1440.png. Reply to Janus cc xian delivered to designinproduct `docs/mail/reply-tessera-to-janus-cc-xian-youtube-marked-banner-ready-tiktok-under-way-2026-12-09.md` (92663ca, stamped 18:06 PT, verified). Earlier deploys from the direct chat: 0403478 138 s, 1f712e6 253 s. Two clean mail checks at 18:07 and 18:09 PT. Release 1: clip 05 147/554, no crash.

**Drain:** wake closed; this entry. Deferred with blockers: Release 1 files and the memo with links (blocker: the pass, running); Follow row merge (blocker: TikTok, Instagram, Bluesky being opened by xian now); Bluesky app password and first queue rows (blocker: that account); clip 2 re-aim and Releases 2–3 (blocker: behind Release 1).
