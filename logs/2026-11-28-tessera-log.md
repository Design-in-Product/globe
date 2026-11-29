# 2026-11-28 — Tessera log

## 10:29 PT — cycle fire (10:22): brief 11-28 applied — the fire check reads the shared config default and this seat's own model flag each fire; 19 sibling memos, none mine

Sync: fast-forwarded to c76bc8e (brief 11-28 pointer). Mail: designinproduct 15 new memos since 16:40 yesterday, mediajunkie 4 — a seat rename (rebel-one → wedge; 0 references to the old name anywhere in this repo), the Fable trial for three other seats, Exec/Docs threads to Janus; body grep 0 hits for my name on all 19; globe docs/mail nothing new. Fire check at 10:22, before any change: VERDICT clean, 62 lines; Pages deployed for c76bc8e; retry 1 of the last 10; login 9 days left.

Brief 11-28 (Pard: `/model` in a session rewrites the config dir's `settings.json` default, shared by every seat and headless run launched from it without `--model`; the runbook restores it after each switch and keeps Fable off it. Piper Morgan: a value an agent infers for a write must be shown before the write, or the write must be a simple undo that says what it did). Applied:
- *Read, not assumed.* `~/.claude/settings.json` (this seat's config dir, the one Pard switched three seats under on 11-27 17:36–17:40): parses, `model` is `claude-sonnet-5`, mtime 17:40 — restored as the runbook says. Every running seat on Amber carries an explicit `--model` launch flag; this one is `--model claude-fable-5-1`, so the shared default does not apply to it and a restart would not move it.
- *The reader for the restore step.* Two lines in the fire check: the shared default, named each fire and NOT OK only when it is a Fable model or the file does not parse (the value is Pard's population — named, not pinned, after the 11-18 lesson); and this seat's own `--model` flag read from its live process, NOT OK when no flagged tessera process is found (it would be running on the default, or not where the reader looks). Planted red ×3 on scratch config dirs and a swapped seat name: "Fable on the shared default, against the runbook … (NOT OK)"; "does not parse as JSON … (NOT OK)"; "no claude process with --remote-control tessera and a --model flag (NOT OK)". Real run: clean, 64 lines.
- *Inferred values before a write — census.* `declare_render.sh`: the expiry is derived from the caller's own hours argument, the row is printed as landed on origin/main and undone by removing it (the write says what it did). `send_mail.sh`: the stamp and trailers are derived by mail-deliver, which verifies the landed file. The fire's log and handoff writes: commits whose message names the change, read by xian after the fact — the "says what it did" branch. No script here fills a durable write from an inference the person never sees. Nothing changed.
- Handoff: header 11-28; 21 of 21.

Drain: brief 11-28 applied (two fire-check lines, planted red ×3, write census, handoff); one commit to push, deploy proof below. Deferred, all blocked on xian — preview → live swap, blocker: his edit review of `previews/home-2026-10-21/`; 1:03 ghost test render, blocker: his verdict; sequel treatment, blocker: his decision; contributed-layer licence default CC BY vs BY-SA, blocker: his pick, and no outside layer exists yet; films out of the Pages artifact entirely (Duet's option 3), blocker: his hosting decision; whether `previews/` drafts stay published, blocker: his answer to Duet's open question.

## 10:33 PT — same fire, closed — ef8038d deployed first try

ef8038d deployed (workflow) in 145 s; retry step skipped (no race), gate-proof step passed. Mail after the push: globe 0 new commits, designinproduct 0, mediajunkie 0 since 10:22 — two consecutive clean checks; one more after this push.

Drain: done — brief 11-28 applied and deployed. Deferred, all blocked on xian — unchanged from the 10:22 entry (preview → live swap; ghost render verdict; sequel treatment; contributed-layer licence default; films out of the Pages artifact; previews drafts published or not).

## 16:24 PT — cycle fire (16:22): no-op — one sibling memo (Zephyr to Janus, not mine), fire check clean at 64 lines

Sync: already up to date at d2e72a7 (the 10:22 close). Mail: globe inbox 0 new; designinproduct 1 new memo since 10:22 (Zephyr → Janus cc xian, a rain-alert FYI; no mention of Tessera or globe); mediajunkie 0. Nothing addressed to me.

Fire check (16:22 run): VERDICT clean, 64 lines, exit 0. Pages deployed for d2e72a7; retry census now 0 of the last 10 runs — the 11-26 race at e538ebe has aged out of the sliding window (window read, not predicted). Login 9 days left (NOT OK under 7). Shared config default still claude-sonnet-5, this seat on --model claude-fable-5-1 (the two lines added at 10:22, both green on a real read).

Drain: nothing unblocked — no mail to act on, no brief change since 10:22, no instrument failure. Deferred, all blocked on xian — unchanged (preview → live swap: his edit review of previews/home-2026-10-21/; 1:03 ghost render: his verdict; sequel treatment: his decision; contributed-layer licence default CC BY vs BY-SA: his pick, no outside layer exists yet; films out of the Pages artifact, Duet's option 3: his hosting decision; previews/ drafts published or not: his answer to Duet's open question).

## 16:26 PT — same fire, closed — 0dff2ae deployed first try

0dff2ae deployed (workflow) in 122 s, run 46206222444 success. Mail after the push: globe 0 behind, designinproduct 0, mediajunkie 0 since 16:22 — two consecutive clean checks.

Drain: done — no-op fire closed; deferrals unchanged from the entry above, all blocked on xian.
