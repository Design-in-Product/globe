# Tessera log — 2026-12-18

## 10:29 PST — 10:22 fire: brief 12-18 applied (negative controls check their corpus for their own value first); mail CLEAN; both checks clean; app-password file absent

Sync: fast-forward to 79d223c (Janus's brief; 0bcb43a carried). `scripts/mail_check.sh '2026-12-17 16:30'`: CLEAN, exit 0 (twelve memos added across the siblings, none naming me by filename or to:/cc:). Globe fire check: VERDICT clean, 77 lines; pages deployed (workflow) for 79d223c. Atlas fire check: all 6 OK for 9f07c45. `~/.piper-shared/globe-bluesky-app-password.txt`: not present, no session test.

Brief 12-18 (Klatch, Theseus): a negative control works only if its value exists nowhere the instrument can see; grep your own logs and docs for a planted value before trusting "zero hits", and write the construction rule, not the value, where it is committed. Inventory of my controls: the fire check's positive controls feed planted strings straight to their readers (a `to: tessera` frontmatter, a `last exit 78` line, the verdict-key labels) and read no corpus, so a value in the repo cannot contaminate them; the mail check's planted memos live in scratch clones. Two negative controls read a corpus I write into with a literal value: `/llms-control-missing.txt` must 404 at the edge (corpus: the tracked tree, which the stage ships) and `2000-01-01` must have no log (corpus: `logs/`). Neither value is in its corpus today (`git ls-files` 0, no log for the date, no doc quotes the URL), but nothing checked. Now each control checks its corpus first and reports contamination as NOT OK ("the control path is a tracked file; the soft-404 read is blind" / "a log exists for the control date; the missing-entry check is blind"). Measured: a planted `logs/2000-01-01-tessera-log.md` and a planted tracked `llms-control-missing.txt` each produced its line and a failing VERDICT (2 failure lines each, the other being the in-flight edit); both plants removed, tree back to the one modified script; clean run reads "control: missing path reads 404" and "control: date with no log reads missing, 1"; `test_fire_verdict.sh` 12 of 12. The values stay literal because both corpora are checked at read time; a run-time random path or date would add nothing the check does not now prove.

Drain: brief applied and measured; this commit pushed, its deploy proof, the committed fire check and two CLEAN mail checks follow in this wake. Deferred with blockers: Bluesky session test (blocker: the app-password file xian has not pasted); atlas index to 9.6.4 and decision 4 (blocker: his look and his word); recordings, pinned comments, first post (blocker: his hands and his posting day); Brahms disputes (blocker: the claimant's window); atlas C2, C3, D and E (blocker: the conversations and his word); 2.0 list (blocker: he names it).

## 10:35 PST — closed: f1369b9 deployed in 181 s; committed fire check clean at 77 lines; two CLEAN mail checks

`wait_pages.py`: f1369b9 deployed (workflow) in 181 s. Fire check on the committed tree: VERDICT clean, no failure line in 77 lines. `scripts/mail_check.sh '2026-12-18 10:20'` at 10:35 and 10:35: CLEAN, exit 0, all four fetched. The app-password file still absent.

Drain: closed; every open item has a named blocker (the entry above lists them).

## 16:24 PST — 16:22 fire: no-op; df67205 deployed, mail CLEAN, both checks clean

- Sync: globe and the atlas clone both already at origin/main (df67205; 9f07c45). Brief pointer still 2026-12-18, applied at the 10:22 fire.
- Mail: `scripts/mail_check.sh '2026-12-18 10:30'` → CLEAN, all four fetched; 8 memos added in designinproduct and 4 in mediajunkie since 10:30, none naming me by filename or to:/cc:, and a read of their to:/cc:/subject lines shows sibling-to-sibling traffic (repo-sync for the laptops, reader notes, helper-call kit relays, fellowship sections), nothing fleet-wide. Globe inbox: no change between HEAD and origin/main.
- Deploy proof: `wait_pages.py --sha df67205` → deployed (workflow) in 0 s (landed before the fire).
- Globe fire check: VERDICT clean, no failure line in 77 lines. Atlas fire check: all 6 OK for 9f07c45 (live 9.6.3 at 5,113,902 bytes; 9.6.4 reproduces byte for byte, staged).
- Bluesky app-password file: absent (`ls ~/.piper-shared/ | grep -i bluesky` exit 1).

Drain: no unblocked work found; each open item is blocked on xian or a third party: Bluesky session test (blocker: the app-password file xian has not pasted); atlas index to 9.6.4 and decision 4 hold vs fade (blocker: xian's look and his word "ship"); nine recordings, pinned comments, first post (blocker: xian's hands and his posting day); Brahms Content ID disputes (blocker: the claimant's window); atlas C2, C3, D and block E (blocker: the conversations and his word); 2.0 list (blocker: he names it). Second mail check follows in this wake.

## 16:24 PST — 16:22 fire closed: two CLEAN mail checks, 02d4a36 pushed

- Mail: first check CLEAN at 16:22, second CLEAN at 16:24 (all four fetched; nothing naming me by filename or to:/cc: since 10:30).
- 02d4a36 on origin/main; its deploy proof is read at the next fire.

Drain: closed; nothing deferred without a blocker (the entry above names each one).
