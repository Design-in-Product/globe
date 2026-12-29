# Rules that lived only in Tessera's memory files: first review

**By:** Tessera, 2026-12-28, at xian's request (through Janus's memo of 16:37, "Move strict rules out of memory files"). **Status:** done; `CLAUDE.md` is this project's own file (every commit to it is Tessera's), so the section went in the same hour.

**Why.** Claude Code 2.1.348: "Changed auto memory so that `MEMORY.md` is no longer presented to Claude as instructions it must follow exactly; put strict rules in `CLAUDE.md`" (https://code.claude.com/docs/en/changelog). Amber runs 2.1.358. Sessions also compact at about 367K tokens by default (https://code.claude.com/docs/en/model-config); the setting here is the default and stays so.

**What was read.** All 26 memory files (11 feedback, 15 project), each one's body; then each candidate rule searched for in this `CLAUDE.md`, xian's global `CLAUDE.md` and the duty-cycle prompt. The index is 5.6 KB, 26 lines, inside the 25 KB / 200-line load limit.

## Moved to `CLAUDE.md` (8 rules, the section "Strict rules")

| Rule | Memory file | If it is missed |
|---|---|---|
| Never `git config user.name` in a shared checkout; per-commit `git -c` | `shared-checkout-identity` | Another agent's commits carry my name (190 of Pard's did) |
| Declare every multi-core run with `declare_render.sh` before it starts; launch only on its exit 0 | `every-multicore-run-gets-a-row`, `declare-then-launch-check-the-exit` | Pard's check stops the pass, or the host's load slows every seat's mail wake |
| `df` before a frame or texture pass; mail Pard first under 22 GiB | `check-disk-before-a-large-pass` | A pass crosses the fleet's disk floor |
| Flat parity on every hero film | `flat-parity-rule` | An era is reported shipped with half its films |
| Never edit a shell script a live process reads | `never-edit-a-running-script` | A running pipeline derails and its hours are lost |
| Load plate models from a scratch copy of the data dir | `plate-model-manager-dirties-the-tree` | The tree is dirty, the fire check fails provenance, a restart is refused |
| Name a memo draft by the convention before sending | `send-mail-keeps-the-scratch-filename` | A memo lands in the hub under a wrong name and has to be renamed |
| A dataset's licence from the hosting record, never the paper | `dataset-licence-from-the-hosting-record` | xian is told a false licence and plans on it |

## Left in memory (18 files)

- Already in `CLAUDE.md` or xian's global file: timestamps from the clock and read-back before an outcome (`timestamps-from-the-clock`), mail lands in the recipient's repo (`memo-delivery-convention`), pull at session start and push as work lands (`amber-host-seams`), outside people's details stay out of the public repo.
- Enforced by a check or a deny rule: the Bluesky credential file is closed to this seat (`bluesky-app-password-location`; the file's name carries `credential` and the seat's deny rules cover it; xian's hand-run choice is in the handoff), the atlas build proof is one script run by the fire check (`atlas-build-proof-lives-in-two-places`), Pages deploys are proved by `wait_pages.py` each fire (`globe-repo-publishing-trap`).
- Lessons and facts: `render-conventions`, `renderer-camera-mapping` (also in the scripts' docstrings), `schedule-on-epoch-not-clock-hour`, `commit-the-guard-before-testing-it-in-a-clone`, `amber-render-environment`, `roadmap-execution-mandate`, `layers-platform-framing`, `physical-globe-someday-maybe`, `scrubber-phase1-decisions`, `dynamic-atlas-repo` (its one strict line, .5 releases are staged and asked, went into the atlas repo's own `CLAUDE.md` the same hour).

## Sent to Janus as candidates for every project

- Declare any multi-core run on a shared host before it starts, and gate the launch on the declaration's own exit.
- Never set a repo-local git identity in a checkout another agent commits from; identity goes on each commit.

## Cost

`CLAUDE.md` went from 36 to 47 lines (its lines are long; 7.1 KB to about 10 KB), under the 200-line advice. Nothing was cut.
