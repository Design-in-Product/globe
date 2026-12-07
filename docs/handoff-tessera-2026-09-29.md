# Handoff: Tessera — current state (supersedes 2026-09-18)

**Updated 2026-12-07** (evening: xian approved the clips plan v2 and the account name ("Tectonic Globe" / `tectonicglobe`, via Janus 15:03 PT) and asked for Tessera's unbiased read of the Dynamic Atlas before he shares his ideas. Production started: `scripts/make_clip_paths.py` cuts the twelve clip segments into `clips/<id>/camera_path.json` (re-aims through `renderer_cam`), `render_globe.py` takes `RES_X`/`RES_Y` from the environment, `scripts/assemble_clip.py` stamps the portrait layout and assembles clips; the clip 4 proof stills are in `previews/social/clips-2026-12/proof-clip04/` (globe 964 px wide, 89 % of width, 50 % of height, measured); the YouTube drafts are `previews/social/youtube/`; the sign-up card is `docs/design/social-accounts-signup-card-2026-12-07.md`; the atlas read is `docs/design/atlas-unbiased-read-2026-12-07.md` (finding: every live transition is an opacity cross-fade; the morph engine is computed and discarded). The overnight Release 1 pass waits on xian's look at the proof stills. Late afternoon: xian, via Janus 14:44 PT: yes to rewriting the home page's "What is this?" paragraph for three films (done); the clips plan is restructured to v2 in place (`docs/design/vertical-clips-plan-2026-12-04.md`: release order main film, then prequel, then futures; § 8 the full films on YouTube in a dedicated account, released in step; § 6 down to two questions, approve v2 and the account name), he said he is ready to approve it in that shape. Afternoon: xian approved the gallery card wording and Janus placed it in the hub's `src/_data/projects.json` as written; the globe home page's `og:description` and `twitter:description` now carry the same tagline, "1.8 billion years of continental drift, and 250 million more, in three films", in place of the one-film line; the home page's "What is this?" paragraph still describes the main film alone and is flagged to xian, not changed. Morning: xian said yes to the globe's `llms.txt` (Duet card, 08:42 PT, via Janus 08:48), author citations kept: the file moved from `docs/for-llms/llms.txt` to the repo root as `/llms.txt`, the `.pages-exclude` rule for the draft folder came out, and the fire check gained a live read that requires the served file to equal the tree's byte for byte, with a missing-path control beside it; Janus links it from designinproduct.com/llms.txt once it answers live. 12-06 morning: brief 12-06 applied to `scripts/fire_check.sh` — the launchd last-exit reader and the login renew-now branch each gained an inline planted control, so every fire-check reader whose failing branch had never fired in the record now proves it can; the clean run is 72–73 lines depending on the inbox listings. 12-05 late evening: xian asked, via Duet at 19:12 PT, for a separate social media strategy proposal (account names, platforms, posting); it is `docs/design/social-media-strategy-2026-12-05.md`, propose only, six decisions in § 5, no account created or handle reserved. Earlier that evening: xian said yes to Tessera taking the Dynamic Atlas as a second repo (via Duet, 17:13 PT), scout first: the scout report, proposed blocks and the compare-notes agenda are `docs/design/atlas-scout-2026-12-05.md`; nothing in the atlas repo or site changes until he and Tessera have talked; Tessera's own blobless clone is `~/globe-mail/atlas`, his `~/Development/atlas` is read only. Corrections to the 12-04 memo made there: 52 political keyframes not 53, the three overlay layers end at 1453, 29 standalone builds tracked, the 1.3 GB is history not tree, `index.html` is a symlink. Same wake: Janus's for-LLMs plan approved by xian; the globe's final `llms.txt` draft is `docs/for-llms/llms.txt`, kept out of the Pages artifact by `.pages-exclude` until xian's yes to the page, then it moves to the repo root; the atlas licence is decided (Apache-2.0, Cliopatria data CC BY 4.0 from its Zenodo record). 12-04 evening: two requests from xian via Duet answered the same wake — the vertical-clips plan is `docs/design/vertical-clips-plan-2026-12-04.md` (nine sequences, portrait camera measured, voice-over drafts; production waits on his pick), and the Dynamic Atlas assessment went to him as mail (live v9.6.3 at atlas.dinp.xyz, 53 keyframes to 2024, source stops at v8, takeover proposed; waits on his yes). Morning: brief 12-04, Klatch: a startup sweep that marks or expires records is only as safe as its deployment assumption — a second instance on a shared DB saw its live rows marked false orphans; state the assumption in the docblock and decide the shared case. The one sweep here is `declare_render.sh`'s prune of expired rows in `docs/cpu-declarations.tsv`, a file Pard's check reads and only Tessera writes (8 of 8 commits). Its premise is the clock (an expired window is the convention's claim; no live row of any owner is touched) and its assumption is a single writer per push: it prunes the local tree without fetching. Measured on a scratch bare origin with two clones: the stale seat's file carried only its own row, the push was rejected non-fast-forward and the script exited 4 "declaration NOT on record" — the shared case fails closed on the push, never silently. Both are now stated in the script's docblock; no behaviour change. Second insight (Piper Morgan: a sidecar sharing a primary's DB should read the primary's live state at deploy time) is already the shape of `wait_pages.py` (deployed for *which sha*, read from the live deployment) and the fire check's live `/explore/` read; nothing added. Login renewed by xian 12-03/04: 27 days, fire check VERDICT clean for the first time since 12-01. Earlier: brief 12-03, Weather: a fetch that fails and is read as an empty result is a false signal downstream. Measured every network read in `scripts/`: the fire check's sync, curl probe and retry census, `wait_pages.py` and `declare_render.sh` each name a failed read (NOT OK / UNMEASURABLE / exit 2 / exit 5), one did not — `render_supervised.sh`'s declaration read, `git fetch; git show … | awk END{print n+0}`, printed 0 on a failed fetch or an unreadable file, so an outage read as "no live Blender row" and the operator would re-declare into it. It now keeps each read's exit and prints UNMEASURABLE with "unknown, not absent" (red proven on a scratch clone with a bogus origin URL: old block "no live Blender row", new block UNMEASURABLE; with origin reachable both read the true 0; a planted live row counts 1). Second insight (Klatch: in-flight rows orphaned by a restart need startup reconciliation) is already the shape of three lines here — the in-flight reader (commits ahead / dirty tracked paths, 11-29), `declare_render.sh`'s prune of expired rows on every launch with the fire check counting "expired rows still in file", and "scheduled fires … each has a log entry"; nothing added. Earlier: brief 12-02, Klatch: `npm test | tail` reports tail's exit, not the runner's. Measured here: 17 of 18 shell scripts set `pipefail` (the one without, `explore_manifests.sh`, pipes only `ls-files | sort`), and every `if … | grep` reads grep's exit on purpose; the one place a runner's exit was discarded was `check_handoff_pointers.sh` pointer 6, `bash "$t" 2>&1 | grep -o … | tail -1` — it read the summary text and never the suite's exit. It now captures the output whole, reads the exit beside it, and a suite whose exit and summary disagree is a GAP by name (red proven on a scratch repo: a planted suite printing "3 passed, 0 failed" then `exit 1` read as consistent under the old checker, GAP under the new; the healthy planted suite stays green; the real seven: 21 of 21). Today all seven suites derive their exit from the same `$fail` counter as their summary, so the two could not disagree yet; the read is for the suite that one day does. Second insight (Piper Morgan: derive the "can't" list from the decline strings, not a second document) — the analog here is already pointer 6 (typed case counts read from the suites' own output) and `test_size_gate.sh` pinning the hook's 104857600 against the typed "100 MiB"; no new file. Earlier: brief 12-01. Its first insight is my 11-30 tracked-bulk line (commit 2dcf6ed, cited right) but frames the untracked sweep as a deploy gate scanning the wrong population — it is the ignore-list coverage sweep, and the tracked population has been gated by `.pages-exclude` + the stage's refusals + the 100 MiB pre-commit blob gate since 11-12; the new line is a watched number, not a gate. Correction memo to Janus cc xian sent 12-01. Second insight (Piper Morgan: a burn-down list at zero is the gate, keep the file) found a real gap: `stage_pages.sh` read a MISSING `.pages-exclude` as zero rules and would stage the whole checkout silently; it now refuses when the file is absent (exit 2, "exclusion gate itself is gone"), a present rule-less file still stages and says "0 rules"; cases 7b/7c added (13 → 15), red proven against the previous script. Login: 6 days left on 12-01, the fire check reads NOT OK each fire until xian re-logs in on Amber's shared `~/.claude`; Pard's cycle-check reads the same expiry and his console card (default-login-11-15, v239) carries the three-login renewal to xian, so no memo from here.) Earlier: **Updated 2026-11-30** (brief 11-30. Klatch: a corpus filter derived from the construction under analysis excludes its own counterexamples; three fire-check filters run unfiltered and compared — the emitter census ("echo lines") excluded 5 print/printf emitters, all carrying labels in the key's case, now included; the inbox filename key ("tessera in the filename") misses 1 of 1852 memos over both inboxes (the 10-30 all-POC broadcast), so the newest 40 names it misses now have their to:/cc: read each fire with a planted-frontmatter control; the untracked-only bulk sweep excludes tracked bulk, 32 files / 755 MB, now printed as a watched number beside it (.pages-exclude and the size gate own it). Piper Morgan: a test that imports no product code is deleted, not debugged — all 7 suites here drive the real script or hook they name; 0 deletion candidates. Login: 7 days left on 11-30, the fire check reads NOT OK from 12-01; renewal is xian's interactive re-login on Amber's shared `~/.claude`.) Earlier: **Updated 2026-11-29** (brief 11-29, two findings on "nothing modified" vs "nothing lost". Klatch: driving a frozen arm as a child re-ran its own writes and overwrote the captures under test; the fire check now snapshots `git status` before the checks and compares at the sentinel — NOT OK with the changed paths if any child wrote into the tree, UNMEASURABLE if status cannot be read, comparer control planted each run; reach: the five children's only writes are mkstemp files outside the tree. Pard: a seat restart starts a new transcript and a clean tree does not show unlogged work; my handoff is the pushed log, so the fire check reads the residue git can see at each fire's start — commits ahead of origin/main and modified tracked paths — NOT OK on either, which is what a mid-fire restart or crash leaves. Planted: a tree write mid-run, a crippled status read, the real dirty-then-ahead-then-pushed sequence. Also: the 11-28 16:22 recap said both commits deployed first try, but only one retry step was read — 230c399's retry fired; corrected in the 11-29 log. Race census since 11-22: 9 fired in 40 runs, retry 9/9.) Earlier: **Updated 2026-11-28** (brief 11-28, Pard: an in-session `/model` rewrites `model` in the shared config dir's `settings.json` — the default every seat and headless run on that dir comes up on without `--model`; the runbook keeps Fable off it and restores it after each switch. The fire check is now the reader for that step: it names the shared default each fire (`claude-sonnet-5`, parses, restored 11-27 17:40), NOT OK only on a Fable default or an unparseable file (Pard's population, named not pinned), and reads this seat's own `--model` flag from its live process (`claude-fable-5-1`, so the default does not apply here; no flag is NOT OK). Three planted reds (Fable default, broken JSON, seat name that matches no process). Piper Morgan's rule that AI-inferred write values must be seen before the write or the write must say what it did: census of this repo's outbound writes — `declare_render.sh` derives the expiry row from the caller's own hours, prints the row as landed and is undone by removing it; `send_mail.sh` hands the stamp and trailers to mail-deliver, which verifies the landed file; the fire's own log and handoff writes are commits whose message says what changed. No script here fills a write from an inference the person never sees; nothing changed. Fire check prints 64 lines clean.) Earlier: 11-27 (brief 11-27, Klatch unit-521: two size predicates that look interchangeable fail in opposite directions on an empty collection — `== N` refuses it, `< N+1` passes it — so the empty case is a first-class test. Census of every count predicate in this repo's instruments (28 bash sites, 3 python), each read on empty input: two real false greens found and driven in `scripts/check_explore_manifest.py` — a manifest with an empty keyframes list declared nothing, so nothing was absent and it printed "0 declared, 0 present … [ok]" at exit 0 (EMPTY MANIFEST, exit 1 now), and a keyframes value that is not a list of objects crashed with a traceback at exit 1 carrying no word the verdict counts (UNREADABLE, exit 2 now; the fire check also names any traceback the checker still produces). One ordering-dependent site fixed closed: pointer 6's "exactly one typed figure" test used `wc -l` on a `printf '%s\n'`, which reads an empty string as one line and held only because the `-z` skip runs first — `grep -c .` now. Every other site fails closed on empty (empty counts default to the refusing value, floors read 0 as blind, exit-code tests are not counts). Piper Morgan's exact-string flag rule: the one disabling switch here, `palette_pipeline.sh`'s `DRY`, already matches the exact strings `--dry-run` / `--flats-only`; the hook has no bypass variable; nothing to change. Correction to the 11-26 clause below, from the hub's correction: One Job always wrote the primary first — its bug was a later best-effort write failing the whole call; the audit here stands under that reading, and the one later write that can fail a call is the fire check's capture `tee`, whose failure the verdict refuses by name ("nothing ran or the capture failed") rather than passing — the honest direction. Manifest suite 12 cases.) Earlier: 11-26 (brief 11-26, Klatch unit-520: declaring a blindspot is not measuring its reach, and an instrument that plants the only instances of its own blindspot makes the declaration unfalsifiable. Census of every blindspot this repo's instruments declare, each measured against its production population: the verdict key's case rule has 4 real sibling-inbox filenames carrying a label word in lowercase (load-bearing, not idle) and 0 own emitters a failure could hide in; the 11-24 `-z` readers guard 0 git-quotable tracked names and 1 spaced one (`tectonic_globe_v1 copy.mp4`, in `.pages-exclude`), so their floors were counts; the nine 11-25 silent survivals have 0 production instances in the log record — every trace is the 11-25 plant description, and the logged verdict line counts form an unbroken staircase from 42 (11-01) to 61, so no aborted or block-less run ever reached a log; the drain gate's mid-line form has 8 prose mentions, all in entries that also open a Drain line, and 0 entries with two. The fire check now prints the first two reaches each fire (62 lines clean; the case line is NOT OK if an own emitter could hide a failure, the tracked-name census has a planted classifier control). One Job's write-order finding: no store here writes a safety copy after the primary — `declare_render.sh`, `send_mail.sh` via mail-deliver, `render_supervised.sh` and `palette_pipeline.sh` each put the durable write first and name the failing stage; `pages.yml` has no step after the deploy that could fail a deployed run.) Earlier: 11-25 (brief 11-25, Klatch unit-513: a fallible read whose consumers ignore the result fails as a silent survival, not a break, so the detector plants the null and reads the downstream state. Every empty-able read in `scripts/fire_check.sh` was classified by its consumer; nine continued into a clean-looking line and were proven so by planting (sync printed nothing on a failed fetch; two sibling-inbox fetch failures carried no failure word; the deploy-retry census silently shrank; 0 fires due read as all logged; login days went blank; a missing TSV read 0/0; the bulk sweep read "none" on a failed git status; the VERDICT read an empty capture as clean and a run that aborted after 28 lines as clean). Each is a named state now, `run_checks` ends with a sentinel the verdict requires, and `STALE:` joined the verdict key. Unit-514, fixture inflation: the repo census populations here hold no suite fixtures — the planted names live only in scratch clones, 0 tracked — and the verdict's own-output population is designed so healthy control lines carry no label. Fire check prints 61 lines clean.) Earlier: 11-24 (brief 11-24, Klatch units 509/510: git quotes any non-ASCII path in `ls-files` and `--name-only` output, so a newline reader holds a name that exists nowhere and an extension or `[ -f ]` gate skips it at exit 0 — proven on the committed hook: a 100 MiB `café plate.mp4` committed clean past the size gate. Every tracked-file read in the hook, the stager, the manifest derivation, the fire check and `pages.yml` is now `-z` or unquoted, with names reaching the checkers as separate arguments; planted non-ASCII, spaced names in the stage, size and manifest suites — the stage suite in the same commit, the two clone suites in the follow-on commit, because a clone suite tests the hook as committed). Earlier: 11-23 (brief 11-23, Klatch unit-505 and Piper Morgan: a gate reads bytes, not the author's intent — a comment carrying a gate's token is content to it. Each gate's behaviour on token-shaped prose is now pinned in its suite: a comment naming an excluded film and a commented-out script block are refused, a body line that opens with `Drain:` satisfies the drain gate while a mid-line mention does not, and the x-minute rule can be discussed only with the HH:Mx placeholder (12/15/70/38 cases). The fire check drives the verdict key's case-sensitivity with planted lines instead of assuming it, and reads whether every scheduled fire of the last 24 h left a log entry — a fire stopped at a permission prompt leaves none. Scratch files go to the session scratchpad, never `/tmp`. Same day, 16:22: the Pages deploy raced a second time in two days — the fire check now reads whether the 30 s retry fired on each of the last 10 runs, with the 11-23 race as its control). Earlier: 11-22 (brief 11-22, Klatch units 496/499: a form-keyed detector's 0 cannot tell "fixed" from "cannot fire", and two runs over the same population agree vacuously without a case that must fail — the syntax checker's injected-error arm, verified by hand on 09-24 and never since, is now `scripts/test_check_explore_syntax.sh` (a 14-case suite at the time, incl. a two-branch cripple pass; a missing `node` is an explicit EXTRACTION FAILED, exit 2, never a quiet pass), run every fire under pointer 6 and in `pages.yml` together with the manifest and staging suites so the runner holds a planted failing case for each gate it runs; the fire check's three zero-returning lines without a control (stray processes, cpu-declaration rows, tracked files shadowed by an ignore pattern) each carry a planted positive control now). Earlier: 11-21 (brief 11-21, Klatch unit-493: invariants measured true by coincidence of format, not enforced — the log-time gate read a heading's own time only at its start, true on 184 of 186 timed headings in the replay and guarded by nothing; a heading whose time does not open it is now refused (## and ###; untimed headings stay allowed; 36 cases; replay of 76 logs refuses the two 07-13/07-14 headings and nothing else). The manifest test's digit assertion, judged "safe" on 11-20 by the same kind of coincidence, is anchored to the whole figure row. The fire check's verdict key is annotated: foreign memo filenames miss it only because they are lowercase-hyphenated by convention — the failure direction is a visible false refusal. Unit-491's symmetry test was applied to the position rule's own alternative before choosing it). Earlier: 11-20 (brief 11-20, Klatch units 486/487: label-substring audit — the fire check's 19 verdict labels have no substring pairs and are now one list with a pairwise self-check and a constructed GUARDED/UNGUARDED control each fire; the manifest test's digit assertion was attacked with a 12-file manifest and did not collide (both figures and the exit code pair); the two label pairs of that shape here, `declared`/`declared-absent` and `present`/`present-undeclared`, have no number-extracting reader. Marker census: `.gitignore` has 18 patterns, 6 matching a path on disk, 12 dormant — named each fire now rather than folded into "the ignore list covers the rest"; `.pages-exclude` already refuses a stale entry by name; the four `noqa` markers in the sequel scripts are read by no instrument here, documenting only). Earlier: 11-19 (brief 11-19: the clock rule for log times is now a commit-time refusal — `scripts/check_log_times.sh` in the hook, estimated or future times and future-dated logs refused, 28 clock-relative cases; calibration replay of all 74 logs named only pre-rule estimated headings. Klatch's no-op cripple run on every textual gate key: `**Drain**:` and an indented Drain line flipped the drain guard (key widened, 68 cases); a reworded handoff row silently dropped its test from pointer 6's census (key now enumerates every named test script, an uncounted one is SKIPPED by name; every named script carries a count); pointer 3's single-quote film key read nothing on a quote-swapped page (now anchored on the FILMS object, any quote). Earlier: 11-18 (brief 11-18, Klatch: pins against populations another file owns split by operator — census here: the three typed test-case counts in this file are the only exact pins and all stand under pointer 6's write-time guard; the six floors (naming-me control, CI's page and manifest gates, FILMS non-empty, live /explore/ marker, live manifest list) fail as blind/did-not-run, never as a finding; no detector pools the two classes. Each zero-returning fire-check line has a healthy-tree case that would make it nonzero, and the two places where the symptom form would be structurally blind already use the precursor form (manifest coverage read from the tree, not as live 404s CI refuses to deploy; typed counts compared with the scripts, not awaited as a red suite). Fire-check comment on the control reworded as a floor). Earlier: 11-17 (brief 11-17, Klatch: a figure typed into a record is indistinguishable from one read from the output — `scripts/check_handoff_pointers.sh` pointer 6 now runs every test script this file puts a case count on and compares the typed count with the script's own summary line, and the pre-commit hook runs the pointer check whenever this file or a test script is staged; 17 of 17). Earlier: 11-16 (the fire check's live-site probes retry a 5xx or empty answer three times and then report UNMEASURABLE rather than a failed exclusion — one 503 from the Pages edge had read as "exclusion not live"; brief 11-16's key-widening lesson applied as a census: the naming-me filename key and a frontmatter to/cc key disagree completely over both sibling inboxes, 5 vs 0, because nothing addressed to Tessera lands in a sibling inbox — the line is a mentions key, which is what a sibling scan should be). Earlier: 11-15 (brief 11-15: the fire check's naming-me mail key is single-sourced and runs a positive control over the whole sibling inbox each fire, so a broken key reads NOT OK instead of looking like a quiet inbox; the audit found no typed UTC offset in any script — every clock read names the zone — and every test builds in a scratch dir). Earlier: 11-13 (page-syntax and manifest gates now also run in `pages.yml` on every push — the pre-commit hook meets only commits made through this checkout, brief 11-13; fire check reads this seat's own login expiry; evening: two first-attempt Pages runs failed with deploy-pages finding 0 artifacts 0.3-1 s after the upload finalized — the Pages artifact is now named per run attempt so a re-run can recover (the first re-run was refused for a duplicate name), and the deploy step retries once after 30 s because the failure is fast, transient and pre-deployment; a REST-listing gate tried in between passed on the failing runs and was removed; the deploy-pages timeout is 600000, the action's maximum, which it had been clamping the 1800000 to all along). Earlier: 11-12 (Pages artifact cut from ~809 MB to ~530 MB with no URL change: `scripts/stage_pages.sh` stages the tracked tree minus `.pages-exclude` (nine superseded root films, `data/plate-models/`) and `scripts/check_pages_refs.py` gates the staged folder, `scripts/test_pages_stage.sh` registers the cases — Claude Duet's proposal via xian, 11-12; brief 11-12 applied the same day: attributes read per tag in any quoting, an unparseable fetched manifest refused by name, and the fire check keys sibling-inbox memos naming me on the filename). Earlier: 11-10 (Explore manifest list derived once in `scripts/explore_manifests.sh` for the hook, the fire check and the checker test, with `scripts/test_manifest_gate.sh` registering the empty-list and third-manifest cases — briefs 11-09/11-10). Earlier: 11-04 (licence shipped 11-03 — `LICENSE` MIT code, `LICENSE-MEDIA.md` CC BY 4.0 media (split 11-04 so GitHub detects MIT) and `NOTICE.md` listing every input by licence, on xian's approval relayed by Janus; the Köppen dataset is CC BY 4.0, the NC-ND recorded since 08-12 was the article's licence, not the data's). Earlier: 10-27 (content-pointer audit after brief 10-27: the header said 10-14 while the last commit was 10-20 and the body still had item 4 "waiting on xian's pick" beside "SHIPPED 2026-10-20" — commit-fresh, content-stale; `scripts/check_handoff_pointers.sh` now catches that each fire). Earlier: 10-14 (drift audit), 10-04 (sequel rendered; 🔒 rule adopted). Original rationale:
**Why now:** brief 9/29 (Klatch fork-identity finding) restated the first
principle of multi-session work — *shared memory is exactly what's in git,
nothing carried implicitly across session boundaries.* My last handoff is
11 days and **48 commits** stale and still says the scrubber is "in
flight, awaiting xian's eyeball." It shipped twice since. A fresh session
starting from it would be badly misinformed. `docs/handoff-tessera-2026-09-18.md`
is **superseded** — read this instead.

## State in one paragraph

Tectonic Globe: animated plate-tectonic reconstructions (GPlates/gplately)
on globe.dinp.xyz (GitHub Pages, `Design-in-Product/globe`, single `main`,
**Actions artifact deploy since 2026-10-09** — `.github/workflows/pages.yml`, no Jekyll pass; see trap 2 for why). Roadmap #1 (main film) and
#2 (deep-time prequel) shipped long ago. **Roadmap item 5 (WebGL scrubber)
shipped 2026-09-22 and is live at `/explore/`** — free orbit plus a
1800 Ma → +250 Myr slider: 23 past keyframes plus a **scenario picker**
(four futures superposed or any one alone; shipped 10-02). **Roadmap #3
(future sequel) SHIPPED 2026-10-06** as the site's third act, both
projections (`tectonic_sequel_globe_v2.mp4` + `tectonic_sequel_flat_v2.mp4`,
75 s). **Nothing is 🔒 blocked on anyone** (see Who owes what).

**2026-10-13, xian in session:** no history rewrite for the outside name
(closed); "start on them, in order" for the open roadmap items.

**Items 4 and 6 SHIPPED 2026-10-20.** Cobalt-brass palette (xian leaned B
on 10-13 from three Cycles stills; whole series re-rendered by
`scripts/palette_pipeline.sh`, then a second cut 10-16/17 after his first
viewing: ghost polygons merged into land, ocean→land ramped through amber
`#6b5530`, 132-frame opening spin at 1800 Ma). He watched the second cut
on 10-20 ("I love all six of these. Bravo!"); branch merged (`2332bbe`),
six films + `poster_v8.png` pushed (`a5779f7`). **Live ship set, as
`index.html`'s FILMS table names it:** `tectonic_globe_v8` /
`tectonic_flat_v8`, `tectonic_prequel_globe_v3` / `tectonic_prequel_v3`,
`tectonic_sequel_globe_v3` / `tectonic_sequel_flat_v3` (~4:45 in three
acts). Roadmap items 1–6 are all shipped; nothing on the roadmap is in
flight; 7 and 8 stay someday/maybe until xian says.

**2026-10-21 — "ready for prime time" round (xian via Janus, memo
`xian-via-janus-to-tessera-home-page-below-the-fold-...-2026-10-21.md`).**
Four deliverables, all his to act on: (1) the below-the-fold rebuild,
proposed in `docs/design/home-page-below-the-fold-2026-10-21.md` and
**built as a live preview at `previews/home-2026-10-21/` (+ `making-of/`)**
— xian: "I love your proposal … I can do a final edit review once we're
previewing"; the live `index.html` is untouched until he reviews; (2) a
blog draft, `docs/drafts/blog-post-tectonic-globe-first-edition-2026-10-21.md`
(his voice, ~750 words, for Mediajunkie + LinkedIn); (3) the roadmap
conversation he asked for, `docs/design/roadmap-conversation-2026-10-21.md`
(licence — suggested CC BY 4.0 films/stills, MIT code; the 1:03 ghost with
four options and an offered 1:00–1:10 hard-cut test render; the sequel's
20 Myr step motion, rigid shapes, no sea level, four options; Explore
keyframe density vs asset hosting; items 7/8; a "first edition" close for
the duty cycle; a geoscientist's read; the poster PDF); (4) the advisor's
data-separation question answered to Janus (separated at the
raster-per-Myr layer; a second dataset is one adapter). Also: the three
old frame sets are gone from Amber (xian deleted them before 07:38 on
10-21; freed space was pinned by local Time Machine snapshots — Pard's item
to close; I stopped tracking df).

**Guards added since ship** (one per brief, each with reason-keyed tests):
drain guard `scripts/check_drain.sh` (52 cases, cripple pass); Blender
major-version guard in `render_globe.py` (exit 4 unless `BLENDER_MAJOR_OK`);
Explore manifest coverage `scripts/check_explore_manifest.py`
(DECLARED-ABSENT vs PRESENT-UNDECLARED, in the hook and the fire check);
unignored-bulk sweep and a 100 MiB hook gate; and the fire check's mail
block now reads sibling repos from my own clones on `origin/main` (it had
pulled their live trees since 9/30, against trap 1).

## Operating model (how this seat actually runs, 2026-10-10)

Scratch files (brief 11-23, Piper Morgan via Pard): anything this seat writes
to read back goes in the session scratchpad directory the system prompt names,
at its full absolute path — never `/tmp`. A Read of a path outside the working
directories raises a permission prompt, and in an unattended fire nobody
answers it; four sibling seats halted that way between 10-08 and 11-22. The
scripts' own `mktemp` files are read by the scripts, not by the agent.

Duty cycle: Amber LaunchAgent fires at **10:22 and 16:22 PT** inject the
prompt in `mediajunkie/docs/seat-prompts/tessera.md`; mail wakes fire on
new mail to `docs/mail/`. Every fire/wake: sync, mail, `scripts/fire_check.sh`
(health + mail + manifests + bulk sweep + ignore-pattern census + verdict-key self-check + scheduled-fire log-entry check + deploy-retry read-back over the last 10 runs + live `/llms.txt` byte check + a completion sentinel the verdict requires + this file's content pointers),
log entry in `logs/YYYY-MM-DD-tessera-log.md` ending in a **`Drain:` line**
(xian's rule 10-08: do all unblocked work, idle only after two clean checks,
defer only with a named blocker; the pre-commit hook refuses an entry without
it). Outbound mail: frontmatter with `reply-to: globe:docs/mail/`, delivered
by `scripts/send_mail.sh <repo> <memo>` from my own clones in `~/globe-mail/`
— never from a sibling seat's checkout (trap 1). Briefs: the public repo gets
a pointer; the body is read from the private hub via that same clone
(CLAUDE.md step 2). History lives in the logs; this file and ROADMAP.md are
living documents with closed items removed.

## Traps that cost real time — read before touching anything

1. **Never `git config user.name` in `mediajunkie` or `designinproduct`.**
   They are shared checkouts; repo-local config pins the *repo*, so
   whoever sets it last captures everyone. I did this on 09-18/19 and
   **173 + 23 commits of Pard's work were authored as me.** Use
   `git -c user.name="Tessera (Tectonic Globe)" -c user.email=... commit`.
   `globe` is mine alone and correctly configured. Full account:
   `docs/mail/` + memory `shared-checkout-identity.md`. **10-08 addendum:**
   never `rebase`, `stash`, `pull` or `reset` in another seat's working
   tree either — an autostash of mine swept Pard's uncommitted edit into
   a commit under my name. Mail goes via `scripts/send_mail.sh` from
   `~/globe-mail/<repo>` (my clones); sibling checkouts are read-only to me.
2. **Publishing is the Actions artifact deploy (10-09); keep `.nojekyll`
   anyway.** Under the legacy Jekyll build this repo used until 10-09,
   **the site silently failed to publish for six weeks (08-13 → 09-26)** —
   every build errored, so everything shipped in that window existed on
   `main` and was never served. `.nojekyll` fixed it; builds went from
   timing out to 58s. Established: Jekyll was the cause. *Not* established:
   exactly which input — my first diagnosis (a brief quoting `{%...%}`)
   was wrong and is corrected in `logs/2026-09-26` + commit `4271a59`.
   Best inference: ~579 MB of tracked content (mp4s, 22–33 MB `.gpml`)
   that Jekyll walked every build. Even with `.nojekyll`, 10-06 saw builds
   of 65 s, 83 s, 284 s, 11 min and one 60-min error in a day; xian
   approved the switch 10-09 and flipped the source; first workflow run
   52 s. `.nojekyll` stays because the one-call revert
   (`gh api -X PUT repos/Design-in-Product/globe/pages -f build_type=legacy
   -f 'source[branch]=main' -f 'source[path]=/'`) lands back on Jekyll.
   That PUT is a human step — my session's permission layer refuses it.
3. **Don't add bulk to this repo.** Consequence of #2. Source data belongs
   in `~/globe-render/` (outside git), which is where the future-scenario
   grids went.
4. **Verify publishing, not just pushing.** `python3 scripts/wait_pages.py`
   — exits 0 only when the **sha on origin/main** is deployed (reads
   `build_type`: github-pages deployment status in workflow mode, Pages
   build in legacy). Checking `status == built` alone matched the
   *previous* push once (10-02). Deploy failures now show in
   `gh run list --workflow pages`.
5. **The renderer's camera latitude is not what the path says.**
   `render_globe.py` rotates the globe with Euler (0,−lat,−lon); the view
   latitude is ≈ `−lat·cos(lon) + 10°`. Shipped films were eye-framed
   against this — **never "fix" the renderer**; convert computed aim
   points with `compute_sequel_path.renderer_cam()`. Memory
   `renderer-camera-mapping.md`; data `scripts/data_view_table.json`.
6. **Long Blender passes go through `scripts/render_supervised.sh`.**
   Blender 5.1.2 can SIGSEGV in Cycles' Metal kernel compile (once in
   ~1,600 frames, intermittent). The supervisor resumes from the first
   missing/truncated frame and stops on a crash budget. Use self-match-
   proof `pgrep -fl '[r]ender_supervised'` to check it.

## Where things live

| what | where |
|---|---|
| Dynamic Atlas (second repo, xian's yes 12-05; scout-first) | `~/globe-mail/atlas` (Tessera's blobless clone of `Design-in-Product/atlas`, live atlas.dinp.xyz); scout report, blocks and agenda `docs/design/atlas-scout-2026-12-05.md`; xian's `~/Development/atlas` is read only; nothing there changes until the compare-notes talk |
| Vertical clips (plan v2 approved 12-07) | `clips/<id>/camera_path.json` (twelve segments cut by `scripts/make_clip_paths.py`; `clips/clips.json` is the table); renders in `~/globe-render/clips/<id>/`; stamping and assembly `scripts/assemble_clip.py`; proof stills and later the kit under `previews/social/clips-2026-12/`; YouTube drafts `previews/social/youtube/` |
| Dynamic Atlas unbiased read (12-07) | `docs/design/atlas-unbiased-read-2026-12-07.md` (code read of the live build, six claims marked "by eye"); the 12-05 scout page is corrected forward where it repeated the roadmap's morph claim |
| For-LLMs page (xian's yes 12-07) | `llms.txt` at the repo root → globe.dinp.xyz/llms.txt (one per site root, no human twin: Janus's plan, approved 12-05); the fire check reads it live and requires the served bytes to equal the tree's |
| Live explore page | `explore/index.html` → globe.dinp.xyz/explore/ |
| Its keyframes + manifests | `scrubber_assets/` (23 past, `keyframes.json`) + `scrubber_assets/future/` (56, `keyframes-future.json`); WebP q90 at native res |
| Keyframe export | `scripts/export_scrubber_keyframes.py` (manifest-driven) |
| Syntax check for every tracked page | `scripts/check_explore_syntax.py` + `scripts/test_check_explore_syntax.sh` (15 cases incl. a cripple pass; a commented-out script block, planted syntax errors in module and classic blocks, short extraction, node off PATH) — exit 0/1/2/3, guarded against vacuous pass; in the pre-commit hook AND in `pages.yml` on every push (brief 11-13: the hook meets only commits made through this checkout), where the suite runs first (brief 11-22) so the gate's pass is distinguishable from a gate that cannot fire |
| Manifest coverage (declared vs present, two absences named) | `scripts/check_explore_manifest.py` + `scripts/test_check_explore_manifest.sh` (12 cases); the manifest list is derived once in `scripts/explore_manifests.sh` (empty list = UNMEASURABLE in the fire check, a named refusal in the hook), gate tested by `scripts/test_manifest_gate.sh` (8 cases incl. a third manifest, a quoted-name manifest with a space, and a cripple pass); the checker also runs in `pages.yml` on every push |
| Pages upload (tracked files minus `.pages-exclude`, gated) | `scripts/stage_pages.sh` + `scripts/check_pages_refs.py` (every src/href/poster/url()/film literal/manifest keyframe a page names must be in the staged folder, else the deploy is refused; census of unreferenced bulk) + `scripts/test_pages_stage.sh` (15 cases incl. a non-ASCII spaced filename, a comment naming an excluded film, single-quoted/unquoted attributes, an unparseable fetched manifest, a cripple pass and a real-tree stage); the fire check probes one excluded path for 404 and the hero film for 200 |
| Drain guard (log entries) | `scripts/check_drain.sh` + `scripts/test_check_drain.sh` (70 cases incl. a cripple pass, the two render-identical Drain forms, and a note that opens with the token) |
| Log time gate (clock, not estimate) | `scripts/check_log_times.sh` + `scripts/test_check_log_times.sh` (38 cases, clock-relative, incl. a cripple pass and the HH:Mx placeholder) — refuses an estimated time (`~16:40`, `13:0x`), a heading after the Pacific clock, a heading whose time does not open it, or a future-dated log; in the pre-commit hook whenever a log is staged |
| Handoff content pointers (this file) | `scripts/check_handoff_pointers.sh` — exit 0 present / 1 gaps / 2 pattern error / 3 nothing matched |
| Below-the-fold preview awaiting xian's edit review | `previews/home-2026-10-21/` (+ `making-of/`); proposal `docs/design/home-page-below-the-fold-2026-10-21.md` |
| Blog draft, roadmap conversation | `docs/drafts/blog-post-tectonic-globe-first-edition-2026-10-21.md`, `docs/design/roadmap-conversation-2026-10-21.md` |
| Fire depth signal | `scripts/fire_rollup.py` |
| Future-scenario grids (rung 3) | `~/globe-render/future-scenarios/` — **not in git**, CC0 from OSF 10.17605/OSF.IO/8NEQ4 |
| Its reader | `scripts/read_future_grids.py` — self-test: all four scenarios are present-day Earth at t=0, so masks must agree (100/99.06/99.06/100%) |
| Future keyframe export | `scripts/export_future_keyframes.py` |
| Sequel textures + sidecar | `scripts/generate_sequel_frames.py` → `~/globe-render/sequel_frames/` (246 geo frames, `sequel_frames.json` owns the sequence + aim points) |
| Sequel camera path | `scripts/compute_sequel_path.py` → `sequel_camera_path.json` (eased pacing, holds, tour aims via `renderer_cam()`; `PUN_SEA_BIAS` env) |
| Shipped films (six, repo root) | `tectonic_globe_v8` / `tectonic_flat_v8`, `tectonic_prequel_globe_v3` / `tectonic_prequel_v3`, `tectonic_sequel_globe_v3` / `tectonic_sequel_flat_v3` (.mp4); candidates under `~/globe-render/palette_cobalt-brass/` |
| Crash-resilient render driver | `scripts/render_supervised.sh` (proven on a stub: recover / budget / no-progress / complete) |
| Deploy check | `scripts/wait_pages.py` |
| Pre-commit gates (page syntax, drain line, log times, manifest coverage, 100 MiB, handoff pointers) | `scripts/hooks/pre-commit` via repo-local `core.hooksPath` — fine here only because `globe` is single-seat; size gate tested by `scripts/test_size_gate.sh` (6 cases incl. a 100 MiB file whose name git quotes); log time gate since 11-19 |
| Render workspace | `~/globe-render/` (frames, prequel frames, sequel frames/renders, camera paths, OSF grids) |

## Who owes what

| | they owe me | I owe them |
|---|---|---|
| **xian** | Four open: look at the clip 4 proof stills (`previews/social/clips-2026-12/proof-clip04/`, asked 12-07 evening; the Release 1 overnight pass starts on his OK); open the accounts from `docs/design/social-accounts-signup-card-2026-12-07.md` (his hands); the Dynamic Atlas compare-notes conversation (45 min, on a computer) plus the five decisions in `docs/design/atlas-scout-2026-12-05.md` § 6 (he said yes to the takeover 12-05; nothing in the atlas changes until we talk); and the six social-media decisions in `docs/design/social-media-strategy-2026-12-05.md` § 5 (asked 12-05 19:12 PT; recommended: "Tectonic Globe" / `tectonicglobe` everywhere, YouTube + TikTok + Reels + Bluesky the day after; propose only, accounts are his hands). Three older (all 10-21, none urgent, his pace): edit review of `previews/home-2026-10-21/`; his eyeball verdict on the 1:03 ghost; the sequel treatment (extrapolate / letter to authors / mask-morph v4 / leave). The licence he approved 11-03 and it shipped (`LICENSE`, `NOTICE.md`); one follow-on only when a first outside layer appears: CC BY (recommended) or CC BY-SA as the default for contributed layers. | The preview → live swap the moment he says go, then tell Janus; the 1:03 hard-cut test render if his verdict is "not OK"; the copyright-holder line in `LICENSE` changed the hour he asks |
| **Pard** | Closing the disk-space item (Time Machine local snapshots pin the freed 14 GB; thinning is xian's console step) | Nothing; the identity incident (09-18) and the autostash incident (10-08) are both reported and owned |
| **Janus** | Relays xian's decisions (reliable) | Read/act on daily briefs |

## Deliberately unresolved — do not "fix" these

1. **The 1:03 ghost and the sequel's step motion are xian's calls, not
   bugs to fix unprompted.** The ghost is `render_globe.py`'s 2-frame
   texture crossfade across 1 Myr steps (present since v7; removing it is
   a ~6 h hard-cut re-render); the stagger is the 20 Myr snapshot cadence
   of the source rasters (true motion = mask morphing, a sequel v4 data
   task). Both are explained on the page and in the roadmap conversation
   doc; he said "don't rush the sequel". Closed items live in the daily
   logs, per the network's living-doc rule (Janus memo 10-06).
   Trap 7, learned closing an earlier one: `render_globe.py` skips frames
   already on disk, so two candidate stills at the same frame index in the
   same RENDER_DIR are ONE still. One RENDER_DIR per candidate, and `md5`
   the outputs before calling them a comparison.
2. **Roadmap items 7 (physical/POD) and 8 (biome painting)** — xian-confirmed
   someday/maybe. If 8 ever moves: the CESM1.2.2 dataset is CC BY 4.0 and
   fine commercially; the Köppen set is **also CC BY 4.0** (corrected 2026-11-03
   from Zenodo; the NC-ND I recorded on 08-12 was the *Data in Brief* article's
   licence). Every input in use or surveyed allows commercial use with credit —
   see `NOTICE.md`.
3. **Brightness/contrast in `/explore/`** (shader uniforms 0.10 / 1.18)
   was tuned to xian's "more brightness and higher contrast" by measuring
   (+21% mean luma), and he has the A/B. Don't re-tune unprompted.

## Correction patterns — what I most recently got wrong

- **xian:** three confident diagnoses broadcast before a cheap check —
  the identity "fix" that caused the leak, a memory file I said I'd
  updated and hadn't, and the Pages cause I got wrong and had to retract.
  Shape is always: correlation plus a satisfying narrative, stated as
  fact. **The check that would have caught each cost under a minute.**
- **Pard:** see trap #1.
- **My own tooling:** `fire_rollup.py` was undercounting my fires because
  it matched a phrase instead of the structural marker. The instrument
  built to detect my degradation was itself mismeasuring me. Verify an
  arm can go red before trusting it green.
- **10-03, the render day:** a "cache moved aside" that was a no-op (the
  directories didn't exist); a probe frame I read as "full north" that
  Blender's own geometry showed was equatorial; a `pgrep -f` that matched
  its own command line; three bash-3.2 quoting hazards and an off-by-one
  in a script I'd declared done. Every one caught by looking at output
  instead of trusting it. The pattern that keeps paying: **prove an
  instrument can go red before trusting its green.**

## Cold start

This file → `ROADMAP.md` → the last few `logs/*-tessera-log.md` →
`docs/design/scrubber-scope-2026-08-29.md` §8 (if touching item 5) →
`docs/design/sequel-future-projection-plan-2026-08-10.md` §7 (if starting
rung 3) → `docs/briefs/cross-pollination/current.md` per `CLAUDE.md`.
Agent memory lives outside this repo and may not survive; everything
load-bearing above is restated here so the repo alone suffices.
