#!/usr/bin/env bash
# The duty-cycle fire's health + mail block, as a script instead of a retyped
# one-liner (brief 9/30: a discipline you must remember is not structural).
#
# Adds the one check the hand version never had (brief 10/05, finding 2): the
# AGE of the newest dated cross-pollination brief, against a threshold derived
# from the delivery record itself — not a clock time, which would false-alarm
# whenever Janus runs an hour late. Presence of a brief proves the pipeline
# ever ran; age measures whether it is running.
#
# Every check prints a verdict. A check that cannot be measured says so rather
# than printing a pass (UNMEASURABLE is a state, silence is not).
#
# Brief 11-25 (Klatch unit-513): a fallible read whose consumers IGNORE the
# result fails as a silent survival, not a break — so the detector must plant
# the null and read the downstream state, not wait for an error. Every read
# in this script that can come back empty was classified 2026-11-25 by what
# its consumer does; nine continued into a clean-looking line (planted and
# read: the sync printed nothing, two inboxes read stale, the deploy-retry
# census shrank, 0 fires due read as all logged, login days went blank, a
# missing TSV read 0/0, the bulk sweep read "none", and the VERDICT read an
# empty capture — and a part-run abort — as clean). Each is named now, and
# run_checks ends with a sentinel the verdict requires.
#
# Brief 12-26 (Klatch census rule, parts 1-4): a published count carries its
# unit and key beside the number, and a count that holds its own planted
# examples prints N total, P planted, N-P pre-existing, else it is a count and
# never a rate. Measured 2026-12-26 over the 11 control clauses this script
# prints: every control plants OUTSIDE the published population (a piped
# string, a name fed to check-ignore, a literal byte string, a mktemp dir), so
# no headline count here contains a plant; each count line names its unit and
# key. A second derivation from the keys alone agreed (4229 tracked, 1 with a
# space, 0 quoted; 72 by extension + 1 by shebang = 73 scripts). A new control
# that must plant inside its population prints the three figures.
set -uo pipefail
ts() { TZ=America/Los_Angeles date "+%F %T %Z"; }
# The repo is the one this script lives in, not the caller's cwd (the atlas twin, run from this
# checkout on 2026-12-13, read this tree and reported 4 NOT OK for a globe sha).
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && git rev-parse --show-toplevel)"
# The failure labels the VERDICT counts, one per line (brief 11-20, Klatch
# unit-486: a label that is a substring of another — GUARDED inside UNGUARDED —
# lets a stable reader pick up the wrong row). Kept as a list so the pairwise
# self-check below can read it and so both greps share one key.
# MEASURED TRUE, by coincidence (brief 11-21, Klatch unit-493): no healthy line
# contains a label — but the key is applied to every printed line, including
# sibling-inbox memo FILENAMES copied verbatim, and those miss the key only
# because they are lowercase-hyphenated by convention ("not-a-pass" is not
# "not a pass"). Nothing enforces that. The failure direction is a visible
# false NOT-clean verdict on a strangely named memo, which a reader dismisses;
# the silent direction (a real failure printed in a form the key misses) is
# the one the 11-18 positive controls guard.
FAIL_LABELS='NOT OK
GAP:
UNMEASURABLE
did not run
not a pass
NO RECORD
SYNTAX ERROR
GUARD TRIPPED
EXTRACTION FAILED
DECLARED-ABSENT
PRESENT-UNDECLARED
DECLARED-TWICE
UNREADABLE
UNIGNORED BULK
TIMEOUT
ERRORED
STALE:
deployment failure
deployment error
deployment inactive'
FAILKEY=$(printf '%s\n' "$FAIL_LABELS" | paste -sd'|' -)
# Brief 12-13 (Klatch, Calliope: an interrupted experiment records VOID, not
# FAIL; the two findings have opposite meanings, and folding voids into the
# failure count inflates the evidence). These labels say the INSTRUMENT could
# not measure — a read that did not run, a ceiling reached, a source
# unreachable — which is no evidence about the site or repo either way. The
# verdict counts them apart from the failure lines, which ARE evidence; both
# still refuse "clean" and both are listed, so nothing is read less, only
# classified. Every void label must also be a failure label (subset control in
# run_checks; tested by scripts/test_fire_verdict.sh).
VOID_LABELS='UNMEASURABLE
did not run
not a pass
TIMEOUT'
VOIDKEY=$(printf '%s\n' "$VOID_LABELS" | paste -sd'|' -)
echo "fire check $(ts)"
# Brief 11-01 (Piper Morgan CIO, methodology-57 "an alarm needs a reader"): a
# check is unfinished until a named reader reads it at a named time through a
# named step. This script's reader is Tessera, twice a day, through the fire's
# first command — but that reader views the output through a grep -v and a
# tail, and a failure line that happened to match the filter would never be
# seen. So every check's output is captured and the LAST line is a verdict
# that counts the failure words, whatever filter sits in front of it.
run_checks() {
# Brief 11-29 (Klatch, Theseus unit-530 addendum): driving a frozen arm as a
# child process to verify its output re-ran that arm's own writeFileSync calls
# and overwrote the captures under test; the discipline and the hazard were one
# action, and only a session-wrap git status saw it. This script drives five
# children (two python checkers, the manifest derivation, the pointer check,
# wait_pages) plus its own tee. The brief's assert runs here in-flight: the
# tree's status before the checks must equal its status after them, read at
# the sentinel below. Reach on 11-29: every open() in the children is a read or
# an mkstemp outside the tree, and a real run's status matched before/after.
st0=$(git status --porcelain -uall 2>/dev/null) || st0=$'\x01unmeasurable'

echo "--- sync ---"
# A fetch failure printed NOTHING here (planted 11-25: && skipped the merge
# line, and the mail and brief blocks below read a stale origin/main as now).
if git fetch -q origin 2>/dev/null; then git merge --ff-only origin/main 2>&1 | tail -1
else echo "  sync: git fetch origin failed — the mail and brief blocks below read a stale origin/main (NOT OK)"; fi
# Brief 11-29 (Pard, the Wedge restart): a seat restart starts a new transcript,
# and a clean working tree says nothing about work the agent has not yet
# written down — Wedge lost three sends and five edits behind a clean tree.
# My handoff is the pushed log, so the residue a mid-fire restart or crash
# leaves is exactly what git CAN see at the next fire's start: commits ahead
# of origin/main and modified tracked paths. Either non-zero means the last
# session ended before it pushed what it logged; read that before new work.
# The same status line is this check's provenance (brief 12-27, Klatch
# unit-691): the pages line below names HEAD's sha and the llms.txt, handoff
# and sweep lines read the disk; `git status --porcelain -uno` compares each
# tracked file's disk bytes with HEAD's blob, so 0 modified tracked paths is
# the measurement that the disk read here IS HEAD, and the OK line names the
# sha as that comparison's result, never from a separate rev-parse.
ahead=$(git rev-list origin/main..HEAD --count 2>/dev/null) || ahead=""
if dl=$(git status --porcelain -uno 2>/dev/null); then dirty=$(printf '%s\n' "$dl" | grep -c . || true); else dirty=""; fi
if [ -z "$ahead" ] || [ -z "$dirty" ]; then echo "  in-flight: ahead count or tracked-path status could not be read — UNMEASURABLE (NOT OK)"
elif [ "$ahead" -eq 0 ] && [ "$dirty" -eq 0 ]; then echo "  in-flight: 0 commits ahead of origin/main, 0 modified tracked paths — the last session pushed what it logged (a restart now loses transcript, not work); provenance: the tracked disk the checks read equals HEAD $(git rev-parse --short HEAD 2>/dev/null || echo unknown) byte for byte"
else
  if [ "$dirty" -eq 0 ]; then prov="provenance: the tracked disk equals HEAD $(git rev-parse --short HEAD 2>/dev/null || echo unknown), which origin/main does not yet hold"; else prov="provenance: the disk read below is not HEAD's bytes in $dirty path(s)"; fi
  echo "  in-flight: $ahead commit(s) ahead of origin/main, $dirty modified tracked path(s) — work the last session left unpushed (restart or crash mid-fire); read and push it before new work; $prov (NOT OK)"; fi

echo "--- mail (newest 3 per repo, read from origin/main) ---"
# Sibling repos are read from Tessera's OWN clones in ~/globe-mail (fetch +
# ls-tree on origin/main), never by pulling ../mediajunkie or
# ../designinproduct: those are other seats' live working trees and a pull
# there can autostash their edits into a commit under my name (Pard's rule,
# 2026-10-08). Until 2026-10-26 this block pulled them every fire.
echo "  globe:"; ls -t docs/mail 2>/dev/null | head -3 | sed "s/^/    /"
# The one key both the live line and its positive control use, shared with
# mail_check.sh since 12-21 (scripts/mail_keys.sh; brief 12-21: count the key's
# sites by the hazard, not the fix — three hand-typed copies were found).
. scripts/mail_keys.sh
lcase=0   # real inbox filenames carrying a verdict label in lowercase (reach of the key's case rule; read below)
for r in mediajunkie designinproduct atlas; do   # atlas added 2026-12-16 (brief 12-16): its inbox was read only by hand
  c="$HOME/globe-mail/$r"
  [ -d "$c/.git" ] || { echo "  $r: UNMEASURABLE (no clone at $c)"; continue; }
  git -C "$c" fetch -q origin 2>/dev/null || echo "  $r: fetch failed — this fire's read of the inbox is stale (NOT OK)"
  echo "  $r (origin/main $(git -C "$c" log origin/main -1 --format=%h -- docs/mail | grep . || echo 'no commit touches docs/mail')):"
  # One git log with --name-only replaces the 40 `git show` spawns per repo this
  # line ran until 2026-11-05 (brief 11-05, Mediajunkie: a subprocess per item
  # is a silent O(n) bottleneck). Same output byte for byte; 0.68 s -> 0.05 s.
  git -C "$c" log origin/main --name-only --format= --diff-filter=A -n 40 -- docs/mail | awk 'NF && !seen[$0]++' | head -3 | sed "s|^docs/mail/|    |"
  # Window (brief 12-12, Piper Morgan CIO, 279 wrong claims: a typed bound is a
  # plausible value, not a read one). The newest 40 names was pinned 11-30 when
  # the busiest sibling day was far below it; measured 12-12, designinproduct
  # added 56 memos on 12-10 alone, so an 18-hour gap between fires could push a
  # memo past the newest 40 before any fire read it. The window is now the UNION
  # of the newest 40 and every name added in the last 72 h (three days covers a
  # weekend of missed fires), and its size prints below each fire, so the bound
  # is read from the inbox, not typed here.
  recent_names() { { git -C "$c" log origin/main --name-only --format= --diff-filter=A -n 40 -- docs/mail; git -C "$c" log origin/main --name-only --format= --diff-filter=A --since='72 hours ago' -- docs/mail; } | awk 'NF && !seen[$0]++'; }
  nwin=$(recent_names | wc -l | tr -d ' ')
  # Memos in a SIBLING inbox that name me (to- or cc-) in that window,
  # keyed on the FILENAME, not the commit subject: brief 11-12 (Klatch) — a key
  # over optional metadata returns a plausible, too-small count; commit
  # subjects name the recipient only when the sender's tool does, filenames
  # always do (dispatch convention). My own outbound (tessera-to-) is excluded.
  # Every match prints, none cut by head: this line IS the verdict (brief 12-12
  # names head-truncated inbox listings as a wrong-claim surface).
  recent_names | naming_me_key | sed "s|^docs/mail/|    naming me: |"
  # Brief 11-30 (Klatch units 542-544): the filename key is a filter derived
  # from the dispatch convention it measures — a memo addressed to me whose
  # FILENAME does not carry my name is excluded by construction. Full-corpus
  # read on 11-30: 1 of 1852 memos over both inboxes (the 10-30 xian-via-janus
  # broadcast "to all points of contact", acted on then via the brief). So the
  # complement is read each fire: the newest 40 added names the filename key
  # misses have their frontmatter to:/cc: read for my name (n pinned at 40, so
  # the per-item show is bounded by the inflow rate, not O(inbox)). Control: planted frontmatter.
  tcctl=$(printf -- '---\nfrom: x\nto: tessera\n---\nbody tessera\n' | addressed_to_me_fm | grep -c . || true)
  hid=""; nmiss=0
  while IFS= read -r f; do
    [ -n "$f" ] || continue; nmiss=$((nmiss+1))
    git -C "$c" show "origin/main:$f" 2>/dev/null | addressed_to_me_fm >/dev/null && hid="$hid ${f#docs/mail/}"
  done < <(recent_names | naming_me_complement)
  if [ "${tcctl:-0}" != 1 ]; then echo "    to:/cc: reader: control read $tcctl for a planted 'to: tessera' frontmatter, expected 1 — the reader is blind (NOT OK)"
  elif [ -n "$hid" ]; then echo "    naming me in to:/cc: only (filename key misses these):$hid"
  else echo "    to:/cc: reader: 0 of the $nmiss names the filename key misses carry my name in to:/cc: (window read: $nwin names, newest 40 ∪ added in 72 h; control: planted frontmatter read, 1)"; fi
  # Positive control (brief 11-15, Klatch via Pard: a matcher that reported 0 of
  # 105 fires published as ok for 13 days because nothing read the match count).
  # The line above is silent when nothing names me — and equally silent when the
  # key is broken. So the SAME key runs over the whole inbox, which is known to
  # hold memos whose FILENAME mentions me (at least one per inbox — 4 and 1 when
  # the control was written on 2026-11-15, all to Pard or Janus; nothing addressed
  # to me lands here). The control is a FLOOR (>= 1), not an exact count (brief
  # 11-18, Klatch: an exact pin on a population another repo owns goes false on
  # any drift; a floor only breaks if that population shrinks). The live count
  # prints below each fire, so the typed figures here never stand in for it.
  # 0 there means the key is blind, not the inbox quiet.
  # An EMPTY inbox is a measured state, not a blind key (brief 12-16, Weather:
  # a source with its own gaps needs its own gap policy): the atlas inbox had 0
  # memos on 2026-12-16 and the control below read that as blindness.
  total=$(git -C "$c" ls-tree -r --name-only origin/main -- docs/mail | wc -l | tr -d ' ')
  known=$(git -C "$c" ls-tree -r --name-only origin/main -- docs/mail | naming_me_key | wc -l | tr -d ' ')
  if [ "${total:-0}" -eq 0 ]; then echo "    naming-me key control: inbox holds 0 memos (measured), so the control has nothing to match and the lines above read an empty inbox, not a blind key"
  elif [ "${known:-0}" -eq 0 ]; then echo "    naming-me key: NOT OK — matched 0 over the whole inbox ($total memos), which is known to name me; the line above is blind"
  else echo "    naming-me key control: $known known memo(s) over the whole inbox match"; fi
  lc=$(git -C "$c" ls-tree -r --name-only origin/main -- docs/mail | grep -ciE "$FAILKEY" || true); lcase=$((lcase+${lc:-0}))
done
echo "  addressed to tessera (shared key: to-/cc-tessera or to-all), newest 2:"; ls -t docs/mail | naming_me_key | head -2 | sed "s/^/    /"
# Second arm (brief 2027-01-01, Klatch/Iris): the SINCE windows above cannot see
# a memo older than their checkpoint; this reads the whole inbox against the
# logs and the frozen pre-2027 closed list, with its own planted control.
bash scripts/mail_backlog.sh 2>&1 | sed 's/^/  /'

echo "--- brief age (threshold derived from the delivery record; newest of disk and the hub's latest page) ---"
# Inline here until 12-21; now scripts/brief_age.sh, which a 12-case suite
# drives (brief 12-21: the inline block had no test reaching it). The pointer
# copies on disk stop a few days after every POC switched to reading the brief
# by URL (xian, 12-21), so the script also reads the latest page's dated
# address and measures from the newer source; a failed web read is its own line.
bash scripts/brief_age.sh docs/briefs/cross-pollination

echo "--- site ---"
# every tracked page, derived from git — not a hardcoded list (brief 10/06 finding 2)
git ls-files -z -- '*.html' | xargs -0 python3 scripts/check_explore_syntax.py | sed "s/^/  /"
# Explore manifest coverage (brief 10-26, Klatch round 457): the two kinds of
# absence named separately — DECLARED-ABSENT (page 404s) vs PRESENT-UNDECLARED
# (dead weight shipped). One "missing" word would hide one behind the other.
# The manifest list is derived from git, not typed (brief 11-09, Klatch: census
# the cross-references before changing one — this list was hardcoded in three
# places until 2026-11-09, so a third manifest would have gone unchecked in all
# of them). The derivation is scripts/explore_manifests.sh, shared with the
# hook (brief 11-10: two hand-typed copies of the rule are the defect again).
# An empty derived list is UNMEASURABLE, never a pass: the checker's usage
# message carries no failure word and would otherwise read as clean.
manifests=$(bash scripts/explore_manifests.sh)
if [ -z "$manifests" ]; then echo "  explore manifests: UNMEASURABLE (no scrubber_assets/*.json tracked)"
# shellcheck disable=SC2086
else
  mo=$(printf '%s\n' "$manifests" | tr '\n' '\0' | xargs -0 python3 scripts/check_explore_manifest.py 2>&1); printf '%s\n' "$mo"
  # Brief 11-27: until 11-27 a malformed keyframes value crashed the checker with
  # a traceback — exit 1 like a named refusal, and no word the verdict counts.
  # The checker names those cases now; this catches any crash it still has.
  grep -q '^Traceback' <<< "$mo" && echo "  explore manifests: the checker crashed (traceback above) — no verdict for that manifest (NOT OK)"
fi
# Brief 10-31 (Piper Morgan CIO, methodology-48): name the question, then run
# the check against the case that should fail. Until 10-31 the dns line asked
# "is there a CNAME" (any target passed), the live line asked "did something
# return 200" (any page passed), the hook line printed a path and a mode bit
# without saying whether they were the right path or a script that parses.
# Each now compares against the thing the question is actually about.
dns_want="design-in-product.github.io."
dns=$(dig +short @8.8.8.8 globe.dinp.xyz CNAME 2>/dev/null | head -1)
if [ -z "$dns" ]; then echo "  dns globe.dinp.xyz: NO RECORD at 8.8.8.8 (NXDOMAIN?) (NOT OK)"
elif [ "$dns" = "$dns_want" ]; then echo "  dns globe.dinp.xyz: CNAME $dns"
else echo "  dns globe.dinp.xyz: CNAME $dns — expected $dns_want (NOT OK)"; fi
# One HTTP status read, retried up to 3x (3 s apart) while the edge answers
# 5xx or nothing (2026-11-16: a single 503 from the Pages edge read as "the
# exclusion is not live" — a transport failure is UNMEASURABLE, not a
# wrong answer). Args: URL, body file (/dev/null to discard), extra curl flags.
http_code() { local url=$1 out=$2; shift 2; local c try=0
  while :; do c=$(curl -s -o "$out" -w "%{http_code}" "$@" "$url"); try=$((try+1))
    case "$c" in 5*|000) [ "$try" -ge 3 ] && break; sleep 3;; *) break;; esac; done
  echo "$c"; }
live_body=$(mktemp "${TMPDIR:-/tmp}/fire_live.XXXXXX")
code=$(http_code https://globe.dinp.xyz/explore/ "$live_body")
marker=$(grep -c "scrubber_assets/" "$live_body" 2>/dev/null || true); rm -f "$live_body"
if [ "$code" != 200 ]; then echo "  live /explore/: $code (NOT OK)"
elif [ "${marker:-0}" -eq 0 ]; then echo "  live /explore/: 200 but the body has no scrubber_assets/ reference — some other page is answering (NOT OK)"
else echo "  live /explore/: 200, atlas page ($marker scrubber_assets refs)"; fi
# /llms.txt (xian's yes via Janus, 2026-12-07 08:42 PT; for-LLMs plan approved 12-05):
# the served file must be THIS tree's llms.txt byte for byte, not merely a 200 —
# a 200 for every path is what a soft-404 edge does, so a path that does not
# exist is read beside it as the control.
llms_body=$(mktemp "${TMPDIR:-/tmp}/fire_llms.XXXXXX")
lcode=$(http_code https://globe.dinp.xyz/llms.txt "$llms_body")
lsum_live=$(shasum -a 256 < "$llms_body" | cut -c1-12); rm -f "$llms_body"
lsum_tree=$(shasum -a 256 < llms.txt 2>/dev/null | cut -c1-12)
# The control's value is a literal here, so the corpus it is read against is
# checked for it first (brief 12-18, Klatch: a negative control works only if
# its value exists nowhere the instrument can see): a tracked file at that path
# would make the 200 a true answer and the soft-404 read blind.
lctl_path=llms-control-missing.txt
lctl=$(http_code "https://globe.dinp.xyz/$lctl_path" /dev/null)
if git ls-files --error-unmatch "$lctl_path" >/dev/null 2>&1; then echo "  live /llms.txt: the control path $lctl_path is a tracked file — the negative control is contaminated and the soft-404 read is blind (NOT OK)"
elif [ "$lctl" = 200 ]; then echo "  live /llms.txt: control path that does not exist answered 200 — the edge soft-404s, this read is blind (NOT OK)"
elif [ ! -f llms.txt ]; then echo "  live /llms.txt: no llms.txt in the tree — moved or deleted without this check following (NOT OK)"
elif [ "$lcode" != 200 ]; then echo "  live /llms.txt: $lcode (NOT OK)"
elif [ "$lsum_live" != "$lsum_tree" ]; then echo "  live /llms.txt: 200 but sha $lsum_live differs from the tree's $lsum_tree — a deploy in flight, or a stale edge (NOT OK)"
else echo "  live /llms.txt: 200, sha $lsum_live = tree (control: missing path reads $lctl)"; fi
python3 scripts/wait_pages.py --timeout 5 2>&1 | sed "s/^/  /"; pw=${PIPESTATUS[0]}
[ "$pw" -ge 2 ] && echo "  pages: did not run (exit $pw) — not a pass"
# Pages exclusion took effect (11-12): the first plain-file entry of
# .pages-exclude must 404 on the live site and the hero film must still 200.
# Reads the list, so a renamed entry is probed by its new name; no entry at
# all is "unmeasured", not a pass.
ex=$(grep -vE '^[[:space:]]*(#|$)' .pages-exclude 2>/dev/null | grep -v '/$' | grep -v ' ' | head -1)
if [ -z "$ex" ]; then echo "  pages exclude: no plain-file entry in .pages-exclude — exclusion unmeasured (NOT OK)"
else
  exc=$(http_code "https://globe.dinp.xyz/$ex" /dev/null)
  hero=$(http_code "https://globe.dinp.xyz/tectonic_globe_v9.mp4" /dev/null -I)
  if [ "$exc" = 404 ] && [ "$hero" = 200 ]; then echo "  pages exclude: /$ex 404, hero film 200 (exclusion live)"
  elif case "$exc$hero" in *5[0-9][0-9]*|*000*) true;; *) false;; esac; then echo "  pages exclude: edge answered /$ex $exc, hero film $hero after 3 tries — UNMEASURABLE this fire (NOT OK)"
  else echo "  pages exclude: /$ex returned $exc (want 404), hero film $hero (want 200) (NOT OK)"; fi
fi
# 2026-11-23: the deploy retry (added 11-13) recovers an artifact race silently —
# wait_pages above reads "deployed" either way, and whether the retry fired was
# read by hand from the run's steps each fire (runs 45055648358 on 11-22 and
# 45296844062 on 11-23 both raced: upload finalized, deploy-pages looked <1 s
# later and found 0). Read here instead: for the last 10 completed runs on main,
# the "wait 30 s" step's conclusion is "skipped" (first try) or "success" (the
# retry fired). Informational, not a failure — the retry working is the design;
# a rising count is the thing to notice. Control: run 45296844062, a known race,
# must read as a retry; a reader that cannot see it is named UNMEASURABLE.
if command -v gh >/dev/null 2>&1; then
  retry_of() { gh run view "$1" --json jobs -q '.jobs[] | .steps[] | select(.name | test("wait 30")) | .conclusion' 2>/dev/null | head -1; }
  rids=$(gh run list --workflow pages.yml --branch main --status completed --limit 10 --json databaseId -q '.[].databaseId' 2>/dev/null)
  rn=0; rr=0; ru=0; rl=""
  # Brief 11-25: a run whose read failed was dropped from both counts and the
  # census quietly shrank (planted: 9 unreadable runs read "fired on 1 of the
  # last 1 runs", no failure word). An unreadable run is counted and named.
  # 2026-12-20: a run the workflow's concurrency rule cancelled before any job
  # started (a newer push a minute later) has no steps at all, so the step read
  # is empty for a known reason. Read the run's own conclusion before calling it
  # unreadable: "cancelled" is counted and named as such; only an empty read of a
  # run that was NOT cancelled is a reader failure (UNMEASURABLE).
  conclusion_of() { gh run view "$1" --json conclusion -q '.conclusion' 2>/dev/null; }
  rc=0
  for id in $rids; do c=$(retry_of "$id"); if [ -z "$c" ]; then if [ "$(conclusion_of "$id")" = cancelled ]; then rc=$((rc+1)); else ru=$((ru+1)); fi; continue; fi; rn=$((rn+1)); [ "$c" = success ] && { rr=$((rr+1)); rl="$rl $id"; }; done
  rctl=$(retry_of 45296844062)
  if [ "$rctl" != success ]; then echo "  pages retry: control run 45296844062 (a known race) read '${rctl:-nothing}', expected success — the retry reader is blind (UNMEASURABLE) (NOT OK)"
  elif [ "$rn" -eq 0 ]; then echo "  pages retry: no completed run readable — UNMEASURABLE (NOT OK)"
  elif [ "$ru" -gt 0 ]; then echo "  pages retry: fired on $rr of $rn readable runs, but $ru of the last $((rn+ru+rc)) could not be read — census incomplete (UNMEASURABLE) (NOT OK)"
  else echo "  pages retry: fired on $rr of the last $rn runs${rl:+ (runs$rl)}$([ "$rc" -gt 0 ] && printf '; %s cancelled by a newer push before any job ran, not read' "$rc") (control: known race reads as a retry, 1)"; fi
else echo "  pages retry: gh not on PATH — UNMEASURABLE (NOT OK)"; fi

echo "--- repo + host ---"
hp=$(git config core.hooksPath); hv=""
[ "$hp" = "scripts/hooks" ] || hv="hooksPath is '${hp:-unset}', not scripts/hooks"
[ -x scripts/hooks/pre-commit ] || hv="${hv:+$hv; }pre-commit not executable"
bash -n scripts/hooks/pre-commit 2>/dev/null || hv="${hv:+$hv; }pre-commit does not parse"
[ -z "$hv" ] && echo "  hook: scripts/hooks, pre-commit executable and parses" || echo "  hook: $hv (NOT OK — commits will not be gated)"
# Identity outcome (brief 12-31, Pard: when a rule forbids the setting a guard
# demanded, measure what the guard protected). Protected property, one line: no
# commit of mine lands under another name, and no commit that is not mail lands
# under mine on a repo other agents commit from. Measured as outcomes, not
# settings: (a) `git var GIT_AUTHOR_IDENT` in each of my four checkouts, the
# identity a commit made there now would carry (local, env or global, whichever
# git resolves); (b) on the two shared repos' origin/main (fetched by the mail
# block above), commits authored by me in the last 30 days that touch any path
# outside docs/mail/. Controls: the ident reader must see a `-c user.name`
# override, and the author filter must match at least one of my mail commits.
want_id='Tessera (Tectonic Globe) <tessera@tectonicglobe.local>'
idbad=""; for c in "$PWD" "$HOME/globe-mail/atlas" "$HOME/globe-mail/designinproduct" "$HOME/globe-mail/mediajunkie"; do
  got=$(git -C "$c" var GIT_AUTHOR_IDENT 2>/dev/null | sed 's/ [0-9][0-9]* [-+][0-9]*$//')
  [ "$got" = "$want_id" ] || idbad="${idbad:+$idbad; }${c##*/} would commit as '${got:-nothing}'"
done
idctl=$(git -c user.name='planted-control' var GIT_AUTHOR_IDENT 2>/dev/null | sed 's/ <.*//')
stray=0; mailn=0
for r in designinproduct mediajunkie; do
  s=$(git -C "$HOME/globe-mail/$r" log origin/main --author='Tessera (Tectonic Globe)' --since='30 days ago' --format='%h' --name-only 2>/dev/null | grep -v '^$' | grep -v '^[0-9a-f]\{7,\}$' | grep -vc '^docs/mail/')
  m=$(git -C "$HOME/globe-mail/$r" log origin/main --author='Tessera (Tectonic Globe)' --since='120 days ago' --format='%h' -- docs/mail 2>/dev/null | wc -l | tr -d ' ')
  stray=$((stray + ${s:-0})); mailn=$((mailn + ${m:-0}))
done
if [ "$idctl" != "planted-control" ]; then echo "  identity: ident reader control read '${idctl:-nothing}' for a planted -c user.name, expected planted-control — the reader is blind (NOT OK)"
elif [ "$mailn" -eq 0 ]; then echo "  identity: author filter matched 0 of my mail commits on the shared repos in 120 days — the stray-commit read is blind (UNMEASURABLE) (NOT OK)"
elif [ -n "$idbad" ]; then echo "  identity: $idbad — expected $want_id (NOT OK)"
elif [ "$stray" -gt 0 ]; then echo "  identity: $stray commit(s) under my name outside docs/mail/ on designinproduct or mediajunkie origin/main in 30 days — a repo-local identity in someone else's checkout, or a commit of mine in the wrong tree (NOT OK)"
else echo "  identity: all 4 checkouts would commit as Tessera (Tectonic Globe); 0 commits under my name outside docs/mail/ on the shared repos in 30 days (controls: planted name read back, $mailn mail commits matched)"; fi
# The scheduler that wakes this seat (brief 11-01: a check needs a reader; the
# LaunchAgent's own launchd logs are empty by design, so its state is read here,
# by me, each fire). Fields from `launchctl list`: PID (or -), last exit, label.
# Control (brief 12-06, Piper Morgan ADR-086: a gate whose trigger is never
# reached is a facade — prove the failing branch is reachable, not just that the
# logic is right): the same awk/parse is fed a planted "last exit 78" line and
# must read 78, or the real reading is declared blind.
la=$(launchctl list 2>/dev/null | awk '$3=="com.xian.tessera-cycle"{print $1" "$2}')
lac=$(printf -- '- 78 com.xian.tessera-cycle\n' | awk '$3=="com.xian.tessera-cycle"{print $1" "$2}')
if [ "${lac#* }" != 78 ]; then echo "  launchd: parse control read '${lac}' for a planted last-exit-78 line, expected 78 — the exit-code reader is blind (NOT OK)"
elif [ -z "$la" ]; then echo "  launchd: com.xian.tessera-cycle NOT LOADED — no fire will come (NOT OK)"
elif [ "${la#* }" != 0 ]; then echo "  launchd: com.xian.tessera-cycle loaded, last exit ${la#* } (NOT OK)"
else echo "  launchd: com.xian.tessera-cycle loaded, last exit 0 (10:22 + 16:22 PT) (control: planted last-exit-78 line reads 78, 1)"; fi
# Bluesky (strategy decision 3, shared account): the session script reads the
# notification counts, read-only, nothing posted. The password reaches it only
# through GLOBE_BLUESKY_APP_PASSWORD or a human --password-file run (12-21: the
# file in the private place is a credential file by fleet convention, which
# this seat does not open). xian chose the hand run on 12-25 (by voice, relayed
# by Janus): a person runs the script when replies need checking, nothing
# unattended. Unarmed is therefore the chosen state, printed without a label:
# not an instrument failure. An armed run (the variable set by a launcher he
# asks for later) still reads and reports as before.
bo=$(python3 scripts/bluesky_session.py 2>&1); brc=$?
case $brc in
  0) printf '%s\n' "$bo" | grep -E '^bluesky: (session OK|[0-9]+ notification)' | sed "s/^/  /";;
  2) echo "  bluesky: $(printf '%s\n' "$bo" | head -1 | sed 's/^bluesky: //') (NOT OK)";;
  3) echo "  bluesky: not read by the fire — xian chose the hand run (12-25, by voice via Janus): a person runs scripts/bluesky_session.py when replies need checking, nothing unattended; the credential file stays closed to this seat (handoff, Bluesky session row)";;
  1) echo "  bluesky: $(printf '%s\n' "$bo" | head -1 | sed 's/^bluesky: //') (NOT OK)";;
  *) echo "  bluesky: session script did not run (exit $brc) — not a pass";;
esac
# Brief 11-23 (Piper Morgan via Pard): a fire that stops at a permission prompt
# nobody is there to answer writes nothing — and launchd still reads "last exit
# 0" above, because the injector exited, not the fire. The only trace a blocked
# fire leaves is a MISSING log entry. So every scheduled fire of the last 24 h
# that is more than an hour old must have a "## HH:MM" heading in its day's log
# within three hours of the fire (a fire folded into running work lands late,
# never early). Control: the same reader against a date with no log must
# report the fire missing (1) — a reader that cannot see a gap is not a reader.
fire_logged() {  # fire_logged <YYYY-MM-DD> <HH:MM> -> 0 heading in [fire, fire+3h] / 1 none / 2 unparsable
  local d=$1 hm=$2 f="logs/$1-tessera-log.md" fe he
  fe=$(date -j -f '%Y-%m-%d %H:%M' "$d $hm" +%s 2>/dev/null) || return 2
  [ -f "$f" ] || return 1
  while read -r h; do
    he=$(date -j -f '%Y-%m-%d %H:%M' "$d $h" +%s 2>/dev/null) || continue
    [ "$he" -ge "$fe" ] && [ "$he" -le $((fe + 10800)) ] && return 0
  done < <(grep -oE '^## *[0-9]{1,2}:[0-9]{2}' "$f" | grep -oE '[0-9]{1,2}:[0-9]{2}$')
  return 1
}
now_e=$(date +%s); due=0; missing=""
for d in "$(date -v-1d +%F)" "$(date +%F)"; do for hm in 10:22 16:22; do
  fe=$(date -j -f '%Y-%m-%d %H:%M' "$d $hm" +%s 2>/dev/null) || continue
  [ "$fe" -le $((now_e - 3600)) ] && [ "$fe" -ge $((now_e - 86400)) ] || continue
  due=$((due+1)); fire_logged "$d" "$hm" || missing="$missing $d $hm;"
done; done
# The control date is a literal; the corpus (logs/) is checked for it first
# (brief 12-18): a log file for that date would make "missing" a false read.
fctl_date=2000-01-01
fire_logged "$fctl_date" 10:22; fctl=$?
if [ -e "logs/$fctl_date-tessera-log.md" ]; then echo "  scheduled fires: a log exists for the control date $fctl_date — the negative control is contaminated and the missing-entry check is blind (NOT OK)"
elif [ "$fctl" != 1 ]; then echo "  scheduled fires: reader control returned $fctl for a date with no log, expected 1 — the missing-entry check is blind (NOT OK)"
elif [ "$due" -eq 0 ]; then echo "  scheduled fires: 0 due in the last 24 h — with two fires a day at least one is always due, so the schedule reader is blind (NOT OK)"
elif [ -n "$missing" ]; then echo "  scheduled fires: $due due in the last 24 h, no log entry within 3 h of:$missing — a fire that writes nothing may be stopped at a prompt (NOT OK)"
else echo "  scheduled fires: $due due in the last 24 h, each has a log entry within 3 h (control: date with no log reads missing, 1)"; fi
# Login expiry for THIS seat's config dir (brief 11-13, Pard: credentials are
# stored per config dir and expire independently; a renewal elsewhere shows no
# warning here). Pard's cycle-check reads all three Amber entries; this line is
# the seat's own reading of its own entry, four-state like the rest.
cfg=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
if ! command -v claude >/dev/null 2>&1; then echo "  login ($cfg): claude not on PATH — UNMEASURABLE (NOT OK)"
else
  exp=$(CLAUDE_CONFIG_DIR="$cfg" perl -e 'alarm 20; exec @ARGV' claude auth status 2>/dev/null | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("loginExpiresAt","") if d.get("loggedIn") else "")' 2>/dev/null || true)
  if [ -z "$exp" ]; then echo "  login ($cfg): not logged in or status unreadable — UNMEASURABLE (NOT OK)"
  else
    days=$(python3 -c 'import sys,datetime as d; e=d.datetime.fromisoformat(sys.argv[1].replace("Z","+00:00")); print((e-d.datetime.now(d.timezone.utc)).days)' "$exp" 2>/dev/null) || days=""
    # Control (brief 12-06): the same days computation on a planted expiry 3 days
    # ahead must come out under the 7-day threshold, or the renew branch is a facade.
    pexp=$(python3 -c 'import datetime as d; print((d.datetime.now(d.timezone.utc)+d.timedelta(days=3)).strftime("%Y-%m-%dT%H:%M:%SZ"))')
    pdays=$(python3 -c 'import sys,datetime as d; e=d.datetime.fromisoformat(sys.argv[1].replace("Z","+00:00")); print((e-d.datetime.now(d.timezone.utc)).days)' "$pexp" 2>/dev/null) || pdays=""
    if [ -z "$days" ]; then echo "  login ($cfg): expiry '$exp' did not parse — UNMEASURABLE (NOT OK)"
    elif [ -z "$pdays" ] || [ "$pdays" -ge 7 ]; then echo "  login ($cfg): control read '$pdays' days for a planted expiry 3 d ahead, expected under 7 — the renew branch is blind (NOT OK)"
    elif [ "$days" -lt 7 ]; then echo "  login ($cfg): expires $exp — $days days left, renew now (NOT OK)"
    else echo "  login ($cfg): expires ${exp%T*}, $days days left (control: planted expiry 3 d ahead reads $pdays, under 7)"; fi
  fi
fi
# Shared config default + this seat's own model flag (brief 11-28, Pard: an
# in-session /model rewrites "model" in the config dir's settings.json — the
# default every seat and headless claude -p on that dir comes up on when
# launched without --model. Pard's runbook keeps Fable off that default (xian's
# policy) and puts the line back after each switch; this is the reader for
# that step, each fire). The default is Pard's population, so it is named, not
# pinned — only a Fable default or an unparseable file is NOT OK. The seat's
# own flag is read from its live process (no flag = the default applies to it).
sj="$cfg/settings.json"
if [ ! -f "$sj" ]; then echo "  config default ($sj): no settings.json — UNMEASURABLE (NOT OK)"
else
  dm=$(python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); print(d.get("model") or "(unset)")' "$sj" 2>/dev/null) || dm=""
  if [ -z "$dm" ]; then echo "  config default ($sj): does not parse as JSON — every seat launched from it is affected — UNMEASURABLE (NOT OK)"
  elif [[ "$dm" == *fable* ]]; then echo "  config default ($sj): model $dm — Fable on the shared default, against the runbook; a relaunched seat without --model comes up on it (NOT OK)"
  else echo "  config default ($sj): model $dm (parses; shared by every seat launched from this dir without --model)"; fi
fi
own=$(ps -axo args | grep -E '^[^ ]*claude .*--remote-control tessera( |$)' | grep -oE -- '--model [^ ]+' | head -1 | cut -d' ' -f2)
if [ -z "$own" ]; then echo "  this seat: no claude process with --remote-control tessera and a --model flag — it runs on the shared default or is not where this reader looks (NOT OK)"
else echo "  this seat: launched with --model $own (the shared default does not apply to it)"; fi
# Brief 11-22 (Klatch unit-496): a 0 from a form-keyed detector cannot tell
# "none running" from "pgrep cannot see processes". The control counts this
# very script by the same pipeline (a floor: >= 1; a parent shell can add one).
seen=$(pgrep -fl "[f]ire_check" | wc -l | tr -d " ")
if [ "${seen:-0}" -ge 1 ]; then ctl="control: this script seen by pgrep, $seen"
else ctl="control: pgrep did not see this script — the 0s are blind (NOT OK)"; fi
echo "  stray blender: $(pgrep -fl "[B]lender" | wc -l | tr -d " ")   supervisor: $(pgrep -fl "[r]ender_supervised" | wc -l | tr -d " ")   ($ctl)"
# Brief 11-25: with the file absent both counts read 0 and the line looked
# clean (planted); the planted-row control below proves awk, not the read.
tsv=docs/cpu-declarations.tsv
if [ ! -f "$tsv" ]; then echo "  cpu declarations: $tsv is missing — both counts would read 0 (UNMEASURABLE) (NOT OK)"
else
live=$(grep -v "^#" "$tsv" 2>/dev/null | awk -F"\t" -v now="$(TZ=America/Los_Angeles date +%Y-%m-%dT%H:%M)" '$2 > now {n++} END{print n+0}')
expired=$(grep -v "^#" "$tsv" 2>/dev/null | awk -F"\t" -v now="$(TZ=America/Los_Angeles date +%Y-%m-%dT%H:%M)" '$2 != "" && $2 <= now {n++} END{print n+0}')
# Same brief: the two counts above read a TSV through awk; a planted row dated
# 2000 must count as expired, or the 0s are the reader failing, not the file.
pl=$(printf 'planted\t2000-01-01T00:00\n' | awk -F"\t" -v now="$(TZ=America/Los_Angeles date +%Y-%m-%dT%H:%M)" '$2 != "" && $2 <= now {n++} END{print n+0}')
[ "${pl:-0}" = 1 ] && pctl="control: planted expired row counted, 1" || pctl="control: planted expired row counted ${pl:-0}, expected 1 — the reader is blind (NOT OK)"
echo "  live cpu declarations: $live   expired rows still in file: $expired$( [ "$expired" -gt 0 ] && echo "  <-- remove (Pard 10-28: noise that hides a real stale case)")   ($pctl)"
fi
# Repo secret scanning + push protection (brief 12-09; xian "Enable both" 12-09
# 16:52 PT, flipped 17:00 PT and read back from the settings API). A setting is
# only as on as its last read: read both statuses each fire, name an unreadable
# API as UNMEASURABLE (brief 12-03: outage must not read as "disabled" or "ok").
sec=$(perl -e 'alarm 25; exec @ARGV' gh api repos/Design-in-Product/globe --jq '.security_and_analysis | "\(.secret_scanning.status) \(.secret_scanning_push_protection.status)"' 2>/dev/null || true)
if [ -z "$sec" ]; then echo "  secret scanning: settings API unreadable — UNMEASURABLE (NOT OK)"
elif [ "$sec" = "enabled enabled" ]; then echo "  secret scanning: enabled   push protection: enabled   (read from the settings API)"
else echo "  secret scanning / push protection read '$sec', expected 'enabled enabled' — turned off since 12-09 (NOT OK)"; fi
# Disk (brief 10-28, Piper Morgan CIO re-run: a duty kept as a log habit lapses
# within days). On 10-21 I wrote "will log when df actually moves" after local
# Time Machine snapshots pinned the 14 GB the frame-set delete freed; df moved
# 96 -> 118 GB and the log never said so. A printed line each fire replaces the
# habit: free space, the render tree, and the snapshot count that can pin it.
echo "  disk: $(df -h / | awk 'NR==2{print $4}') free on /   render tree: $(du -sh ~/globe-render 2>/dev/null | cut -f1 || echo absent)   local TM snapshots: $(tmutil listlocalsnapshots / 2>/dev/null | grep -c . )"
# Living-doc content pointers (brief 10-27, Piper Morgan CIO): a commit date
# cannot see content staleness. Four states: present / gaps / error / nothing.
scripts/check_handoff_pointers.sh; hrc=$?
[ "$hrc" -le 1 ] || echo "  handoff check did not run (exit $hrc) — that is not a pass (NOT OK)"
# Ignore-list coverage sweep (brief 10-26, Piper Morgan whats-armed): .gitignore
# denies bulk by NAME (test_spin_*/, check_*/, render_frames_v7/ ...). A frame
# set that lands under a name no pattern anticipates is one `git add .` from
# the publishing trap (memory: globe-repo-publishing-trap). So each fire lists
# every untracked, non-ignored path and flags any that is big: a file over
# 5 MB or a directory holding over 50 files. "none" is the only clean verdict.
# Brief 11-25: a failed git status fed the sweep nothing and it printed "none"
# (planted) — no paths seen is not the same as no bulk. Status goes to a file
# first so its exit can be read (a NUL-separated list cannot sit in a variable).
st=$(mktemp "${TMPDIR:-/tmp}/fire_status.XXXXXX")
if ! git status --porcelain -z -uall > "$st" 2>/dev/null; then bulk="UNMEASURABLE: git status failed — the sweep saw no paths, which is not none"
else
bulk=$(tr '\0' '\n' < "$st" | grep '^??' | cut -c4- | python3 -c '
import os,sys
big=[]; dirs={}
for l in sys.stdin:
    f=l.rstrip("\n")
    if not os.path.isfile(f): continue
    if os.path.getsize(f) > 5*1024*1024: big.append(f"{f} ({os.path.getsize(f)//1048576} MB)")
    top=f.split("/")[0]
    if "/" in f: dirs[top]=dirs.get(top,0)+1
big += [f"{d}/ ({n} files)" for d,n in dirs.items() if n > 50]
print("\n".join(big))')
fi; rm -f "$st"
if [ -z "$bulk" ]; then echo "  unignored bulk: none (every untracked path is small; the ignore list covers the rest)"
elif [ "${bulk#UNMEASURABLE}" != "$bulk" ]; then echo "  unignored bulk: $bulk (NOT OK)"
else echo "  UNIGNORED BULK (no .gitignore pattern covers these; add one before any git add .) (NOT OK):"; echo "$bulk" | sed 's/^/    /'; fi
# Brief 11-30 (Klatch): the sweep above reads UNTRACKED paths only — tracked
# bulk is excluded by construction, and tracked bulk is the publishing trap's
# actual population (memory: globe-repo-publishing-trap). Read here, not
# judged: .pages-exclude and the pre-commit size gate own it (32 files over
# 5 MB, 755 MB, on 11-30 — films and .gpml). Growth is what to watch.
# The awk prints the number of sizes it READ as well as the two totals: with
# ls-files or stat producing nothing it printed "0 files, 0 MB" (planted
# 11-30, crippled copy) — a null read continuing into a clean line (brief
# 11-25). A tracked tree has files, so 0 sizes read is UNMEASURABLE, not 0.
tbk=$(git ls-files -z 2>/dev/null | xargs -0 stat -f '%z' 2>/dev/null | awk '$1>5*1024*1024{n++; s+=$1} END{printf "%d %d %d", NR, n+0, s/1048576}')
read -r tbr tbn tbm <<< "${tbk:-}"
if [ -z "$tbk" ] || [ "${tbr:-0}" -eq 0 ]; then echo "  tracked bulk: ls-files or stat produced no sizes (read ${tbr:-0}) — UNMEASURABLE (NOT OK)"
else echo "  tracked bulk: $tbn of $tbr tracked file(s) over 5 MB, $tbm MB — the published population the untracked sweep cannot see (.pages-exclude + size gate own it; 32 files, 755 MB on 11-30)"; fi
# Verdict-key self-check (brief 11-20, Klatch unit-486). Every label in
# FAIL_LABELS is compared with every other: one inside another would let a new
# label double-count or shadow a line. The control constructs the collision
# directly (GUARDED/UNGUARDED -> 1 pair) each run, so a broken comparer shows.
FAIL_LABELS="$FAIL_LABELS" python3 -c '
import os
def pairs(ls): return [(a,b) for a in ls for b in ls if a!=b and a in b]
ls=[l for l in os.environ["FAIL_LABELS"].split("\n") if l]
got=pairs(ls); ctl=pairs(["GUARDED","UNGUARDED"])
if len(ctl)!=1: print(f"  verdict key: comparer control returned {len(ctl)} pair(s) for GUARDED/UNGUARDED, expected 1 — self-check did not run (NOT OK)")
elif got: print(f"  verdict key: {len(ls)} labels, {len(got)} substring pair(s) {got} — a label inside another (NOT OK)")
else: print(f"  verdict key: {len(ls)} labels, 0 substring pairs (control GUARDED/UNGUARDED: 1 pair)")
' || echo "  verdict key: self-check did not run (NOT OK)"
# Brief 11-23 (Klatch unit-505): a gate reads bytes, not intent. What keeps a
# sibling memo filename carrying "timeout" or "errored" from reading as a
# failure line above is that the key is case-sensitive and filenames are
# lowercase by convention (annotated 11-21, never driven). Driven here: a
# planted lowercase filename must miss the key and the uppercase label must hit.
lo=$(printf '    memo-x-to-pard-timeout-errored-unreadable-2026-11-23.md\n' | grep -cE "$FAILKEY" || true)
hi=$(printf '  something TIMEOUT here\n' | grep -cE "$FAILKEY" || true)
# Brief 11-26 (Klatch unit-520): a declared blindspot whose only instances are
# the ones the declaring instrument planted is unfalsifiable, and its reach in
# production is a separate measurement. Both directions of this one are
# measured here, not just driven. Visible direction: real sibling-inbox
# filenames that carry a label word in lowercase (4 over both inboxes on
# 11-26) — the case rule is load-bearing for them, so it is not an idle guard.
# Silent direction: this script's own emitters (non-comment echo lines, the key
# definition excluded) that carry a label word in a case the key misses — on
# 11-26 exactly one, the healthy "unignored bulk: none" line; a failure emitter
# in that set would be a real failure the verdict cannot see, hence NOT OK.
# Brief 11-30 (Klatch units 542-544): "emitters are echo lines" was a filter
# derived from the construction it measures, and it excluded this script's
# python print() and printf emitters by definition. Run unfiltered on 11-30:
# 5 such lines, all carrying their label in the key's case (0 hidden); the
# census now reads them too, so the 0 is a measurement and not a filter.
miss=$(grep -nE '^[^#]*(echo|print\(|printf )' "$0" | grep -vE 'FAIL_LABELS|FAILKEY|unignored bulk: none' | grep -iE "$FAILKEY" | grep -vE "$FAILKEY" | cut -d: -f1 | paste -sd, -)
if [ "${lo:-9}" -eq 0 ] && [ "${hi:-0}" -eq 1 ] && [ -z "$miss" ]; then echo "  verdict key: case-sensitive — planted lowercase memo filename misses (0), uppercase label hits (1); reach: $lcase real inbox filename(s) carry a label word in lowercase, 0 own emitters (echo, print, printf lines) a failure could hide in (1 healthy emitter excluded by name)"
elif [ "${lo:-9}" -eq 0 ] && [ "${hi:-0}" -eq 1 ]; then echo "  verdict key: case-sensitive (planted: 0/1 as expected) but own emitter line(s) $miss carry a label word in a case the key misses — a failure printed there is invisible to the verdict (NOT OK)"
else echo "  verdict key: planted lowercase filename matched $lo time(s), uppercase label $hi — the mail block could forge or hide a verdict (NOT OK)"; fi
# Void labels are a subset of the failure labels (brief 12-13): a void label
# outside the failure list would let an unmeasured line read as clean. Pattern
# match, not a grep pipe (grep -q under pipefail can SIGPIPE the producer).
vsub=0; nvoid=0
while IFS= read -r v; do
  [ -n "$v" ] || continue; nvoid=$((nvoid+1))
  case $'\n'"$FAIL_LABELS"$'\n' in *$'\n'"$v"$'\n'*) ;; *) vsub=$((vsub+1));; esac
done <<< "$VOID_LABELS"
if [ "$nvoid" -eq 0 ]; then echo "  verdict key: void label list is empty — unmeasured lines cannot be told from failures (NOT OK)"
elif [ "$vsub" -eq 0 ]; then echo "  verdict key: $nvoid void labels, each also a failure label (an unmeasured line refuses clean and is counted apart)"
else echo "  verdict key: $vsub void label(s) missing from the failure list — an unmeasured line could read as clean (NOT OK)"; fi
# Ignore-pattern census (brief 11-20, Klatch unit-487): a count of markers is
# an upper bound on markers doing work. The bulk sweep above trusts the ignore
# list by name; this line says which .gitignore patterns match a path on disk
# this fire and names the dormant ones (prophylactic names such as test_spin_*/
# that nothing on disk exercises today). Dormant is not stale — the names
# anticipate render output — but a dormant pattern is unproven, so it is named
# rather than folded into "covers the rest". Matching is whole-line (a pattern
# is not "used" because its text sits inside another pattern's text). A
# tracked file that an ignore pattern would match means the pattern is not
# load-bearing for it (added before the pattern, or forced): named as a smell.
pats=$(grep -vE '^[[:space:]]*(#|$)' .gitignore 2>/dev/null || true)
npats=$(printf '%s\n' "$pats" | grep -c . || true)
if [ "${npats:-0}" -eq 0 ]; then echo "  ignore patterns: .gitignore missing or empty — UNMEASURABLE (NOT OK)"
else
  used=$(git ls-files -o -i --exclude-standard --directory -z | xargs -0 git check-ignore -v --no-index -- 2>/dev/null | grep '^\.gitignore:' | cut -f1 | cut -d: -f3- | sort -u)
  nused=$(printf '%s\n' "$used" | grep -c . || true)
  dormant=""
  while IFS= read -r p; do
    [ -n "$p" ] || continue
    case $'\n'"$used"$'\n' in *$'\n'"$p"$'\n'*) ;; *) dormant="$dormant$p " ;; esac
  done <<< "$pats"
  shadow=$(git ls-files -z | xargs -0 git check-ignore -v --no-index -- 2>/dev/null | grep -c '^\.gitignore:' || true)
  echo "  ignore patterns: $npats in .gitignore, $nused matching a path on disk now, $((npats-nused)) dormant: ${dormant:-none}"
  # Brief 11-22: the shadow count's 0 needs a control that proves the pipeline
  # (check-ignore + the .gitignore filter) can fire — a planted name that a
  # dormant pattern matches must count 1.
  sctl=$(printf 'render_v7.log\n' | git check-ignore -v --no-index --stdin 2>/dev/null | grep -c '^\.gitignore:' || true)
  if [ "${sctl:-0}" = 1 ]; then
    [ "${shadow:-0}" -eq 0 ] && echo "  ignore patterns: 0 tracked files shadowed (control: planted render_v7.log counted, 1)" \
      || echo "  ignore patterns: $shadow tracked file(s) match an ignore pattern — not load-bearing for them (inspect) (control: planted render_v7.log counted, 1)"
  else echo "  ignore patterns: shadow control counted ${sctl:-0} for planted render_v7.log, expected 1 — the shadow count is blind (NOT OK)"; fi
fi
# Brief 11-26 (Klatch unit-520), second reach measurement: the 11-24 readers
# (-z / unquoted ls-files, names as separate arguments) guard against git's
# quoting of non-ASCII, control, '"' and '\' bytes in paths — and every proof
# of them so far used planted names in scratch clones. The production reach is
# the tracked tree itself: how many tracked names git would quote, and how many
# carry a space (git does not quote a space; a word-splitting reader would
# still break it). On 11-26: 0 quotable, 1 spaced (tectonic_globe_v1 copy.mp4,
# tracked since 02-28, in .pages-exclude). A 0 here says the floors were
# counts; the control classifies a planted non-ASCII, spaced name as both.
census=$(git ls-files -z | python3 -I -c '
import sys
ns=[n for n in sys.stdin.buffer.read().split(b"\0") if n]
q=[n for n in ns if any(c>127 or c<32 or c in b"\"\\" for c in n)]
sp=[n for n in ns if b" " in n]
ctl=b"caf\xc3\xa9 plate.mp4"
cq=int(any(c>127 or c<32 or c in b"\"\\" for c in ctl)); cs=int(b" " in ctl)
print(len(ns),len(q),len(sp),cq+cs," ".join(x.decode("utf-8","replace") for x in sp[:3]))' 2>/dev/null)
read -r tn tq tsp tctl tnames <<< "${census:-}"
if [ -z "$census" ]; then echo "  tracked names: census did not run — UNMEASURABLE (NOT OK)"
elif [ "${tctl:-0}" != 2 ]; then echo "  tracked names: classifier control read $tctl for a planted non-ASCII spaced name, expected 2 — the census is blind (NOT OK)"
else echo "  tracked names: $tn tracked, $tq git would quote, $tsp with a space${tnames:+ ($tnames)} — the -z readers' live population (control: planted non-ASCII spaced name classified both, 2)"; fi
# Brief 12-23 (Klatch units 669-671): test-like code outside the type-checked
# program carried a type error for two days while the checker reported zero.
# No TypeScript here; the analogue is every script in scripts/ that nothing
# runs each fire. Of 72 scripts on 12-23, 24 are named by this check, pages.yml
# or a test suite; the other 48 are render and pipeline tooling run by hand
# (grouped in the handoff, "Script syntax sweep" row). This sweep parses ALL
# of them every fire: bash -n, python ast.parse (NOT py_compile, which writes
# __pycache__ into the tree and would trip the tree check), node --check.
# Control: a planted file with a syntax error in scratch must read red, or the
# sweep is blind. Red files are named; a red count is NOT OK.
# Brief 12-24 (Klatch units 676-677): a gate that picks its population by file
# name cannot see the files named differently, and the repair that mattered
# was printing the excluded set. Measured 12-24 with an independent rule
# (shebang or executable bit anywhere in the tree): the name rule missed one
# file, scripts/hooks/pre-commit (no extension), the hook that runs every
# commit gate. So the population is now every file under scripts/ (recursive)
# with a script extension OR a shebang, parsed by its shebang's interpreter;
# what is still left out is printed with its reason, and so is the split of
# the outside set: called by another script, or run by hand only (named).
sweep=$(python3 -I - <<'PYS' 2>/dev/null
import ast,os,subprocess,sys,tempfile,re
def shebang(p):
    try:
        with open(p,'rb') as h: b=h.readline()
        return b.decode('ascii','replace') if b.startswith(b'#!') else ''
    except OSError: return ''
allfiles=sorted(os.path.relpath(os.path.join(r,f),'scripts') for r,_,fs in os.walk('scripts') for f in fs if not f.endswith('.pyc') and '__pycache__' not in r)
def kind(rel):
    p=os.path.join('scripts',rel)
    if rel.endswith('.sh'): return 'sh'
    if rel.endswith('.py'): return 'py'
    if rel.endswith('.js'): return 'js'
    sb=shebang(p)
    if 'bash' in sb or sb.strip().endswith('/sh') or ' sh' in sb: return 'sh'
    if 'python' in sb: return 'py'
    if 'node' in sb: return 'js'
    return ''
kinds={f:kind(f) for f in allfiles}
files=[f for f in allfiles if kinds[f]]
left=[f for f in allfiles if not kinds[f]]
def reason(f):
    if f.endswith('.json'): return 'data'
    return 'no script extension and no shebang' if not shebang(os.path.join('scripts',f)) else 'shebang of an interpreter this sweep has no parser for'
leftout=' '.join(f+'('+reason(f).replace(' ','_')+')' for f in left) or '-'
def parses(path,k):
    if k=='sh': return subprocess.run(['bash','-n',path],capture_output=True).returncode==0
    if k=='js': return subprocess.run(['node','--check',path],capture_output=True).returncode==0
    try: ast.parse(open(path,encoding='utf-8',errors='replace').read(),filename=path); return True
    except SyntaxError: return False
red=[f for f in files if not parses(os.path.join('scripts',f),kinds[f])]
prog=set()
for src in ['scripts/fire_check.sh','.github/workflows/pages.yml']+[os.path.join('scripts',f) for f in files if f.startswith('test_') and f.endswith('.sh')]:
    try: prog|=set(m.split('scripts/',1)[1] for m in re.findall(r'scripts/[A-Za-z0-9_./-]+\.(?:sh|py|js)',open(src).read()))
    except OSError: pass
prog|={f for f in files if f.startswith('hooks/')}  # the hook runs on every commit; the hooks check above reads it
outside=[f for f in files if f not in prog]
texts={}
for r,_,fs in list(os.walk('scripts'))+list(os.walk('.github')):
    for f in fs:
        q=os.path.join(r,f)
        try: texts[q]=open(q,encoding='utf-8',errors='replace').read()
        except OSError: pass
def called(f):
    b=os.path.basename(f); pat=re.compile(r'(?<![A-Za-z0-9_.-])'+re.escape(b)+r'(?![A-Za-z0-9_-])')
    return any(q!=os.path.join('scripts',f) and pat.search(t) for q,t in texts.items())
by_hand=[f for f in outside if not called(f)]
d=tempfile.mkdtemp(dir=os.environ.get('FIRE_CHECK_SCRATCH') or None)
bad=os.path.join(d,'planted.py'); open(bad,'w').write('def (:\n')
badsh=os.path.join(d,'planted.sh'); open(badsh,'w').write('if then fi (\n')
ctl=int(not parses(bad,'py'))+int(not parses(badsh,'sh'))
print(len(files),sum(k=='sh' for k in kinds.values()),sum(k=='py' for k in kinds.values()),sum(k=='js' for k in kinds.values()),len(red),len(outside),len(outside)-len(by_hand),len(by_hand),ctl,len(left))
print(leftout)
print(' '.join(by_hand) or '-')
print(' '.join(red[:5]) or '-')
PYS
)
read -r sn ssh spy sjs sred sout scalled shand sctl sleft <<< "$(printf '%s\n' "${sweep:-}" | sed -n 1p)"
sleftout=$(printf '%s\n' "${sweep:-}" | sed -n 2p); shandnames=$(printf '%s\n' "${sweep:-}" | sed -n 3p); srednames=$(printf '%s\n' "${sweep:-}" | sed -n 4p)
if [ -z "$sweep" ]; then echo "  scripts parse: sweep did not run — UNMEASURABLE (NOT OK)"
elif [ "${sctl:-0}" != 2 ]; then echo "  scripts parse: control read $sctl of 2 planted unparsable files as red — the sweep is blind (NOT OK)"
elif [ "${sred:-0}" != 0 ]; then echo "  scripts parse: $sred of $sn scripts do not parse ($srednames) (NOT OK)"
else echo "  scripts parse: all $sn scripts under scripts/ parse ($ssh sh, $spy py, $sjs js, by extension or shebang); left out of the sweep: $sleft ($sleftout); $sout of $sn are outside the fire check's, the workflow's and the suites' program: $scalled called by another script, $shand run by hand only ($shandnames) (control: 2 planted unparsable files read red, 2)"; fi
# Brief 11-29 (Klatch): the status-after read, compared with st0 taken before
# the sync. The comparer's control plants one extra status line and must see a
# difference, so a 0-change verdict is not a broken compare.
st1=$(git status --porcelain -uall 2>/dev/null) || st1=$'\x01unmeasurable'
if [ "$st0" = "$st0"$'\n'"?? planted" ]; then echo "  tree during checks: comparer control read a planted extra status line as equal — the compare is blind (NOT OK)"
elif [ "$st0" = $'\x01unmeasurable' ] || [ "$st1" = $'\x01unmeasurable' ]; then echo "  tree during checks: git status could not be read before or after the checks — UNMEASURABLE (NOT OK)"
elif [ "$st0" = "$st1" ]; then echo "  tree during checks: status unchanged across the checks ($(printf '%s\n' "$st0" | grep -c .) path(s) before and after) — no child wrote into the tree (control: planted extra line reads as a change, 1)"
else echo "  tree during checks: status changed while the checks ran — a child wrote into the tree (NOT OK):"; diff <(printf '%s\n' "$st0") <(printf '%s\n' "$st1") | grep '^[<>]' | head -5 | sed 's/^/    /'; fi
# Completion sentinel: the verdict below requires this as the capture's last
# line, so a check that aborts the function part-way cannot read as clean.
echo "--- end of checks ---"
}
out=$(mktemp "${TMPDIR:-/tmp}/fire_check.XXXXXX")
run_checks 2>&1 | tee "$out"
# Brief 11-25 (Klatch unit-513): the verdict is the consumer every other line
# depends on, and it read an EMPTY capture as "clean — no failure line in 0
# lines" and a run that aborted after 28 lines as clean (both planted 11-25).
# Clean now needs a non-empty capture ending in run_checks' sentinel.
nl=$(wc -l < "$out" | tr -d ' ')
fails=$(grep -cE "$FAILKEY" "$out" || true)
if [ ! -s "$out" ]; then echo "VERDICT: the checks' output is empty — nothing ran or the capture failed (did not run — not a pass)"
elif [ "$(tail -1 "$out")" != "--- end of checks ---" ]; then echo "VERDICT: checks did not run to completion — output ends at line $nl: '$(tail -1 "$out" | cut -c1-120)' (not a pass)"; [ "${fails:-0}" -gt 0 ] && grep -nE "$FAILKEY" "$out" | head -8 | sed 's/^/  /'
elif [ "${fails:-0}" -eq 0 ]; then echo "VERDICT: clean — no failure line in $nl lines"
else
  # Brief 12-13: voids (the instrument could not read) counted apart from
  # failures (evidence). Neither is clean; both are listed.
  voids=$(grep -E "$FAILKEY" "$out" | grep -cE "$VOIDKEY" || true); evid=$((fails-${voids:-0}))
  echo "VERDICT: $fails LINE(S) TO READ above — $evid failure line(s), evidence the site or repo is wrong; ${voids:-0} unmeasured line(s), the instrument could not read and nothing is known either way (re-arm the read or fix the reader):"
  grep -nE "$FAILKEY" "$out" | head -8 | sed 's/^/  /'
fi
rm -f "$out"
