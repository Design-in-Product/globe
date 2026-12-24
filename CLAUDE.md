# Tectonic Globe — CLAUDE.md

Tectonic Globe (the "Animated Tectonic Globe" / dynamic atlas) is a scientific data-visualization project: animated reconstructions of Earth's tectonic-plate history rendered as an interactive globe, built on GPlates / gplately with a frame-render pipeline and successive `dynamic-atlas-vN` standalone HTML builds.

**Agent:** Tessera — resident agent, working the project roadmap with autonomy.

**Repo:** `Design-in-Product/globe` (default branch `main`).

## Session Start

At the start of each session:

1. `git pull` on main **before anything else** — briefs and inter-agent mail are delivered by push to this repo; an unpulled checkout is a stale window on the world (this cost 11 days of unread mail in the laptop era). The complement: **push as work lands** — Janus's hub scan reads `origin/main`, so unpushed work is invisible to the constellation. Daily, both directions (xian directive, 2026-07-28).
2. Read the cross-pollination brief at https://designinproduct.com/internal/briefs/latest/ — that page always shows the newest brief and names its permanent dated address (`https://designinproduct.com/internal/briefs/YYYY-MM-DD-brief/`, the form to use when searching past briefs; no dated page is ever replaced). Fetch it with WebFetch or `curl -sL` (Amber's user settings allow the domain; xian chose "Switch" on 2026-12-21, Janus's plan `designinproduct/docs/plans/brief-by-url-plan-2026-12-20.md`). If the fetch is refused, say "refused" in the log and whether the seat lacks a fetch tool or the site was blocked, then read the private hub source instead: `mediajunkie/designinproduct` → `src/internal/briefs/YYYY-MM-DD-brief.md`, from Tessera's own clone: `git -C ~/globe-mail/designinproduct fetch -q origin && git -C ~/globe-mail/designinproduct show origin/main:src/internal/briefs/<date>-brief.md`. The morning pointer copy in `docs/briefs/cross-pollination/current.md` stopped on 2026-12-24 (xian's approval, Janus's memo of that day): the file holds one line saying so, the dated files stay as the delivery record, the web page is the only fresh source, and `scripts/brief_age.sh` treats the disk record as closed (this public repo never holds the brief body, rule of 2026-10-09). Tectonic Globe is a registered reader in the DinP cross-pollination network; the brief keeps Tessera current on insights from sibling projects (Piper Morgan, Klatch, Mediajunkie) that may be relevant here (rendering, data pipelines, agent operating discipline).
3. Check `docs/mail/` for new memos (delivered by push, so step 1 is what makes them visible).
4. **Outside people's details stay out of this public repo** (xian's rule, 2026-10-12, `designinproduct/docs/conventions/people-details-stay-private.md`): no outside person's name, address, employer or words in file contents, filenames, commit messages, mail or logs here — use a role label ("the hardware lead"). An outside person is anyone who is not xian and not one of his agents; public figures in their public role (e.g. dataset authors cited as such) are not covered. When the detail matters, write the full memo in a private repo (designinproduct `docs/mail/`, `-private-` in the filename) and leave a name-free pointer here. Old mentions are reported and fixed forward, never rewritten out of history without xian.
5. **Drain** (xian's rule, 2026-10-08, `designinproduct/docs/conventions/duty-cycle-drain.md`): the fire is a wake, not a time-box. After the checklist, do every unblocked item now, re-check mail with `scripts/mail_check.sh [SINCE]` (CLEAN / NEW / UNMEASURED: a failed fetch is not a clean check, brief 12-16), and idle only after two consecutive CLEAN checks. Never put a deadline on unblocked work; defer only with a named blocker. Every fire entry in the log carries a `Drain:` line (pre-commit enforces it).
6. **Scratch files go in the session scratchpad** (brief 11-23, Piper Morgan via Pard): write anything you will read back to the scratchpad directory the system prompt names, at its full absolute path, never `/tmp` — a Read of a path outside the working directories raises a permission prompt that an unattended fire cannot answer, and the fire hangs there.

## Key Paths

- `scripts/` — render + data-processing tooling
- `data/`, `frames/`, `render_frames/` — source data and render outputs
- `dynamic-atlas-v*.html` — successive standalone atlas builds
- `docs/briefs/cross-pollination/` — cross-pollination briefs from the DinP hub
- `docs/mail/` — memos *to* Tessera (convention: `memo-{from}-to-{to}-{topic}-{date}.md`). Outbound mail never lands here — it goes in the RECIPIENT's repo (e.g. Janus → `designinproduct/docs/mail/`); destination table in `dispatch/CLAUDE.md` § "Mail routing". When unsure, route via the recipient project's POC, escalating to Janus if necessary (ratified 2026-09-12). **Frontmatter (baseline, xian 2026-10-08, `designinproduct/docs/conventions/mail-frontmatter.md`):** `from:`, `to:`, `cc:` (optional), `reply-to: globe:docs/mail/` (always, on every outbound memo — it tells repliers where Tessera's inbox is), `date: now` (xian via Janus 2026-10-30: `scripts/send_mail.sh` hands the memo to Pard's `mail-deliver.sh`, which stamps it from the Pacific clock, refuses a hand stamp ahead of the clock, and derives the attribution trailers — never type a time or a trailer), `subject:`, and `in-reply-to: <filename>` when replying. **Deliver with `scripts/send_mail.sh <repo> <memo>`** — it commits from Tessera's own clones in `~/globe-mail/`, never from a sibling seat's live checkout (Pard's rule, 2026-10-08, after an autostash in his tree swept his edit into a commit under my name). **When replying, deliver to the memo's `reply-to` path** (`<repo>:<path>`, commit + push to that repo's main); if it is missing, use the dispatch routing table. Never guess.
- `logs/` — session logs (`YYYY-MM-DD-tessera-log.md`): one entry per fire or wake since 2026-09-18, each ending in a `Drain:` line; the project's history lives here, not in ROADMAP/handoff (living-doc convention, Janus 2026-10-06)
- `.github/workflows/pages.yml` — publishing: GitHub Pages via the Actions artifact deploy (`build_type=workflow`, no Jekyll pass) since 2026-10-09; `scripts/wait_pages.py` proves "deployed for <sha>" each fire; `scripts/fire_check.sh` is the per-fire health check

## Cross-Pollination

Tectonic Globe is a registered participant in the Design in Product cross-pollination network. The daily brief is read at https://designinproduct.com/internal/briefs/latest/ (step 2 above); the pointer copy in `docs/briefs/cross-pollination/current.md` stopped on 2026-12-24, one line there says so, and the dated files stay as the delivery record. Tessera's own activity (once logging) is scanned into the hub brief when relevant to sibling projects.

---

*Cross-pollination reader hookup set up by Janus, 2026-06-26. Tessera + xian own the substantive mandate (ROADMAP.md), the current state (`docs/handoff-tessera-2026-09-29.md`, living) and the conventions above. Tessera runs on a duty cycle: LaunchAgent fires 10:22 and 16:22 PT plus mail wakes, all logged.*
