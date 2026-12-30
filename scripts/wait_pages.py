#!/usr/bin/env python3
"""Block until GitHub Pages is SERVING the commit that is on origin/main.

Why this exists (2026-10-02): polling builds/latest for status == "built"
and breaking on the first hit passed vacuously — the "built" belonged to
the PREVIOUS push, the new push's build hadn't registered yet, and the
live-site checks that followed ran against the old deploy. Same shape as
brief 10/01 finding 1: an assertion that passes because the thing never
ran. The fix is to assert the build's COMMIT, not its status.

2026-10-09: Pages switched to the Actions artifact deploy
(build_type=workflow). In that mode pages/builds no longer records
anything; the truth is the `github-pages` environment's deployment for the
commit, and its latest status. This script reads the repo's build_type
once and asks the right API, so a one-call revert to legacy needs no
script change. Prints which mode it checked so the log can quote it.

Exit 0 only when the target commit is built/deployed successfully. 1 on
errored/failure, 2 on timeout.

Usage: python3 scripts/wait_pages.py [--sha <full sha>] [--timeout 480]
Default timeout 720 s (2026-12-10; was 480 from 12-07, 300 before): the retry
path of pages.yml is a failed first deploy-pages, a 30 s wait, then a second
deploy-pages with its own 600 s ceiling. Natural completions on that path
measured 354 s (12-07), 313, 441 and 525 s (12-10); the 525 s run outlived the
480 s default, which then reported TIMEOUT for a deploy that succeeded. 720 s
is the path's own ceiling (gates ~90 s + 30 s + 600 s); a timeout is a
right-censored read, never a measurement (brief 12-10, Klatch unit-602).
"""
import argparse, json, re, subprocess, sys, time

REPO = "Design-in-Product/globe"


def sh(*a):
    return subprocess.run(a, capture_output=True, text=True).stdout.strip()


def api(path):
    """One API read. None means the call itself failed (gh down, api.github.com
    unreachable, auth) — a state the caller must name, never a value to .get()
    on. 10-30: an outage made this return {} and main() read build_type off
    it, silently falling to LEGACY mode and reporting a stale 2025 build as
    the verdict for today's sha. An error is never a finding (brief 10-27)."""
    r = subprocess.run(["gh", "api", path], capture_output=True, text=True)
    if r.returncode != 0 or not r.stdout.strip():
        api.last_error = (r.stderr.strip().splitlines() or ["no output"])[0]
        return None
    try:
        return json.loads(r.stdout)
    except json.JSONDecodeError:
        api.last_error = "non-JSON reply"
        return None
api.last_error = ""


def legacy(want):
    b = api(f"repos/{REPO}/pages/builds/latest")
    if b is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    st, c = b.get("status"), b.get("commit", "")
    if c == want and st == "built":
        return "ok", "built (legacy)"
    if c == want and st == "errored":
        return "err", f"ERRORED (legacy): {b.get('error', {}).get('message')}"
    return "wait", f"latest build is {st} for {c[:7]}"


def workflow(want):
    deps = api(f"repos/{REPO}/deployments?environment=github-pages&sha={want}&per_page=5")
    if deps is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    if not isinstance(deps, list) or not deps:
        return never_registered(want)
    d = deps[0]
    sts = api(f"repos/{REPO}/deployments/{d['id']}/statuses?per_page=1")
    if sts is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    state = sts[0]["state"] if isinstance(sts, list) and sts else "pending"
    if state == "success":
        return "ok", "deployed (workflow)"
    if state == "inactive":
        return superseded(want)
    if state in ("failure", "error"):
        return "err", f"deployment {state} (workflow) — see gh run list --workflow pages"
    return "wait", f"deployment {state}"


def is_ancestor(want, live):
    """0 yes, 1 no, 2 unknown locally (after one fetch)."""
    for attempt in (0, 1):
        r = subprocess.run(["git", "merge-base", "--is-ancestor", want, live], capture_output=True)
        if r.returncode in (0, 1):
            return r.returncode
        if attempt == 0:
            subprocess.run(["git", "fetch", "-q", "origin"], capture_output=True)
    return 2


def never_registered(want):
    """2026-12-21: a push superseded by the next one within a minute has its
    workflow run CANCELLED by the concurrency rule before any job runs, so no
    github-pages deployment is ever registered for that sha (d741f7f: run
    cancelled 20:44:39Z, ced3529 deployed 20:48). The poll above waited the
    whole ceiling on "no deployment registered yet" and reported TIMEOUT for a
    commit whose content was live. Same answer as superseded(): the live
    successful deployment descending from the wanted commit publishes it.
    Anything short of that keeps waiting (the sha's own deployment may still
    register); nothing here turns into a pass without the ancestry read."""
    deps = api(f"repos/{REPO}/deployments?environment=github-pages&per_page=1")
    if deps is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    if not isinstance(deps, list) or not deps:
        return "wait", "no github-pages deployment registered yet"
    d = deps[0]
    live = d.get("sha", "")
    if live == want or is_ancestor(want, live) != 0:
        return "wait", "no github-pages deployment registered yet"
    sts = api(f"repos/{REPO}/deployments/{d['id']}/statuses?per_page=1")
    if sts is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    state = sts[0]["state"] if isinstance(sts, list) and sts else "pending"
    if state == "success":
        return "ok", f"deployed (workflow; no deployment of its own, its run was superseded before one registered; descendant {live[:7]} is live)"
    return "wait", f"no deployment of its own yet; descendant {live[:7]} is {state}"


def superseded(want):
    """Brief 12-13 (Piper Morgan CIO, red-main: a point check on a moving trunk
    cannot converge; an ancestry check is true once and true forever). GitHub
    marks every superseded github-pages deployment "inactive" once a newer one
    succeeds (read 12-13: the three deployments before the live one all read
    inactive). So a poll for X that starts, or reads, after a push on top of X
    has deployed saw X inactive and returned err — a FAIL for a deploy that
    succeeded and was then superseded. The condition is now: X deployed, or the
    live successful deployment is a DESCENDANT of X. Checked once."""
    deps = api(f"repos/{REPO}/deployments?environment=github-pages&per_page=1")
    if deps is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    if not isinstance(deps, list) or not deps:
        return "err", "deployment inactive (workflow) and no newer deployment registered — see gh run list --workflow pages"
    d = deps[0]
    live = d.get("sha", "")
    sts = api(f"repos/{REPO}/deployments/{d['id']}/statuses?per_page=1")
    if sts is None:
        return "wait", f"gh api unreachable ({api.last_error})"
    state = sts[0]["state"] if isinstance(sts, list) and sts else "pending"
    if live == want:
        return "err", "deployment inactive (workflow) yet newest for the environment — see gh run list --workflow pages"
    anc = is_ancestor(want, live)
    if anc == 2:
        return "err", f"deployment inactive (workflow); live deployment {live[:7]} is unknown locally after a fetch — cannot tell whether it descends from the wanted commit"
    if anc == 1:
        return "err", f"deployment inactive (workflow); live deployment {live[:7]} does not descend from the wanted commit — see gh run list --workflow pages"
    if state == "success":
        return "ok", f"deployed (workflow; superseded by descendant {live[:7]}, now live)"
    if state in ("failure", "error", "inactive"):
        return "err", f"deployment inactive (workflow); its descendant {live[:7]} reads {state} — see gh run list --workflow pages"
    return "wait", f"deployment inactive (workflow); descendant {live[:7]} is {state}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--sha", default=None, help="default: origin/main")
    ap.add_argument("--timeout", type=int, default=720)
    ap.add_argument("--every", type=int, default=10)
    a = ap.parse_args()
    # the deployments API matches the full sha only; expand a short one.
    # 12-30: the expansion runs in the CURRENT checkout. Run from another repo's
    # tree, an unknown short sha expanded to "" and the loop waited the whole
    # ceiling on a deploy that had been live for 9 minutes (atlas d9da458, proved
    # from the globe tree). Judge both before waiting: the checkout must be the
    # repo this copy asks about, and the sha must resolve to a commit in it.
    origin = sh("git", "remote", "get-url", "origin")
    if REPO.lower() not in origin.lower().replace(".git", ""):
        print(f"pages: UNMEASURABLE — this checkout's origin is {origin or 'unset'}, not {REPO}; run the proof from the {REPO} clone", file=sys.stderr)
        return 2
    want = sh("git", "rev-parse", "--verify", "--quiet", f"{a.sha or 'origin/main'}^{{commit}}")
    if not re.fullmatch(r"[0-9a-f]{40}", want):
        print(f"pages: UNMEASURABLE — {a.sha or 'origin/main'} is not a commit in this checkout (git fetch origin, or check the sha)", file=sys.stderr)
        return 2
    pages = api(f"repos/{REPO}/pages")
    if pages is None:
        # Cannot even learn which API to ask: say so and exit 2 (UNMEASURABLE),
        # distinct from 0 deployed and 1 failed. Never guess a mode.
        print(f"pages: UNMEASURABLE — gh api unreachable ({api.last_error}); wanted {want[:7]}", file=sys.stderr)
        return 2
    mode = pages.get("build_type", "legacy")
    probe = workflow if mode == "workflow" else legacy
    t0 = time.time()
    while True:
        state, msg = probe(want)
        if state == "ok":
            print(f"pages: {msg} for {want[:7]} ({int(time.time()-t0)}s)"); return 0
        if state == "err":
            print(f"pages: {msg} for {want[:7]}", file=sys.stderr); return 1
        if time.time() - t0 > a.timeout:
            # brief 12-10 (Klatch unit-602): this number is a ceiling, not a duration.
            # The deploy may still finish; re-arm and read the run, never derive a budget from it.
            print(f"pages: TIMEOUT — still {msg} at {a.timeout}s [{mode}] (a ceiling, not a measurement), wanted {want[:7]}",
                  file=sys.stderr); return 2
        time.sleep(a.every)


if __name__ == "__main__":
    sys.exit(main())
