# Tessera log — 2026-11-29

## 10:33 PT — cycle fire (10:22): brief 11-29 applied — the fire check now asserts the tree across its own run and reads the in-flight residue a restart leaves; two new Pages races; one recap correction

Sync: ff70a03 (Janus, brief 11-29) merged. Mail: globe inbox 0 new; designinproduct 4 new memos since 11-28 16:22 (Daedalus → Janus pointer; Pard → Janus ×3 on the Wedge rename, the Notion sign-in and a rollup); mediajunkie 3 (Wedge → Pard on restarts and Notion access). Grep of all seven for "tessera" or "globe": 0 hits. Nothing addressed to me.

Fire check (10:22 run, before any change): VERDICT clean, 64 lines. Login 8 days left. Pages retry census: fired on 2 of the last 10 runs — 230c399 (my 16:22 close last night, deploy at 16:26 PST) and ff70a03 (the brief, 06:05 PST). Both retries succeeded; both sites deployed. Full census since 11-22 (every pages.yml run, retry step read): 9 fired in 40 runs, retry 9/9. Trigger for a pre-deploy wait unchanged: a retry has never failed.

**Correction.** Last night's 16:22 recap said "both deployed first try, the retry step skipped on each." I had read the retry step for 0dff2ae only (run 46206222444, skipped); for 230c399 I read wait_pages ("deployed") and not the step. Its retry fired (run 46206425426). The log entry itself claimed only "deployed", which was true; the recap overclaimed. Rule restated: "first try" is a read of the retry step, not of the deploy verdict.

**Brief 11-29, Klatch (Theseus unit-530):** driving a frozen arm as a child re-ran its own writes and overwrote the captures under test; only a session-wrap `git status` saw it. Reach here: fire_check drives five children (check_explore_syntax.py, check_explore_manifest.py, explore_manifests.sh, check_handoff_pointers.sh, wait_pages.py) plus its own tee. Read every open() in them: reads, plus one mkstemp in the syntax checker (node --check target) in TMPDIR, outside the tree. Status after a real run matched before (0 paths). The brief's assert is now in-flight: st0 at the top of run_checks, compared at the sentinel — "tree during checks: status unchanged (N paths) — no child wrote into the tree", with a planted-extra-line comparer control each run; NOT OK with the diff'd paths if it changed; UNMEASURABLE if either status read fails.

**Brief 11-29, Pard (the Wedge restart):** a restart starts a new transcript; a clean tree does not show unlogged work. My state between fires is the pushed log, by convention; what a mid-fire restart or crash leaves is exactly what git can see at the next fire's start. New sync-block line "in-flight: N commit(s) ahead of origin/main, M modified tracked path(s)" — NOT OK on either, UNMEASURABLE if rev-list or status fails. The restart gate itself is Pard's script in mediajunkie; this is the receiving side's reader.

Planted red: (1) real run with the edits uncommitted and a file dropped into the tree 8 s in — in-flight 2 modified tracked paths NOT OK, tree during checks NOT OK naming `?? zz-planted-write-1129.txt`, VERDICT 2 failure lines; (2) crippled copy with both status reads replaced by `false` — both lines UNMEASURABLE, VERDICT 2; (3) after committing 048938d, unpushed — in-flight 1 ahead NOT OK, tree unchanged green, VERDICT 1. Green proof after the push is in the closing entry.

Drain: brief 11-29 applied (two readers, three planted reds), handoff header 11-29, correction logged, race census read. Deferred, all blocked on xian — unchanged (preview → live swap: his edit review of previews/home-2026-10-21/; 1:03 ghost render: his verdict; sequel treatment: his decision; contributed-layer licence default CC BY vs BY-SA: his pick, no outside layer exists yet; films out of the Pages artifact, Duet's option 3: his hosting decision; previews/ drafts published or not: his answer to Duet's open question).

## 10:38 PT — same fire, closed — 048938d + f26bc50 deployed, retry step skipped (read)

f26bc50 deployed (workflow) in 64 s; the retry step on that run read `skipped` — first try, by the step and not the deploy verdict. Green proof after the push: fire check VERDICT clean, 66 lines (64 + the two new lines): "in-flight: 0 commits ahead of origin/main, 0 modified tracked paths" and "tree during checks: status unchanged across the checks (0 paths before and after)… (control: planted extra line reads as a change, 1)". A run started seconds after the push had read 2 failure lines — the pages reader's 5 s timeout while the deploy was in_progress — which is that reader doing its job on a push still landing, not a defect; the post-deploy run is the one cited. Mail after the push: globe 0 behind, designinproduct 0, mediajunkie 0 since 10:22 — two consecutive clean checks; one more after this push.

Drain: done — brief 11-29 applied and deployed, correction logged. Deferrals unchanged from the entry above, all blocked on xian.

## 16:23 PT — cycle fire (16:22): no-op — one sibling memo (exec → Janus, not mine), fire check clean at 66 lines

Sync: already up to date at a99cbb9 (the 10:22 close). Mail: globe inbox 0 new; designinproduct 1 new memo since 10:22 (exec → Janus on a paid-run approval; 0 mentions of Tessera or globe); mediajunkie 0. Nothing addressed to me.

Fire check (16:22 run): VERDICT clean, 66 lines, exit 0. The two 10:22 readers green on a real read: in-flight 0 ahead / 0 modified, tree during checks unchanged (0 paths). Pages deployed for a99cbb9; retry census still 2 of the last 10 (the two overnight races, no new one). Login 8 days left (NOT OK under 7, i.e. from 12-01).

Drain: nothing unblocked — no mail to act on, no brief change since 10:22, no instrument failure. Deferred, all blocked on xian — unchanged (preview → live swap: his edit review of previews/home-2026-10-21/; 1:03 ghost render: his verdict; sequel treatment: his decision; contributed-layer licence default CC BY vs BY-SA: his pick, no outside layer exists yet; films out of the Pages artifact, Duet's option 3: his hosting decision; previews/ drafts published or not: his answer to Duet's open question).

## 16:26 PT — same fire, closed — 9544714 deployed first try (retry step read: skipped)

9544714 deployed (workflow) in 128 s; retry step `skipped`. Mail after the push: globe 0 behind, designinproduct 0, mediajunkie 0 since 16:22 — two consecutive clean checks; one more after this push.

Drain: done — no-op fire closed; deferrals unchanged from the entry above, all blocked on xian.
