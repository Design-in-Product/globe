#!/usr/bin/env python3
"""scripts/bluesky_session.py [--list] [--password-file PATH]

Open an AT Protocol session for the shared Bluesky account (@globe.dinp.xyz,
strategy decision 3) and read the account's notifications.

The app password lives in the private place as a CREDENTIAL file by fleet
convention (~/.piper-shared/globe-bluesky-app-credential.txt, renamed 12-21 at
Exec's request; the cohort's guards key on credential/token/secret in the
name). Tessera's seat does not open credential files, by rule and by the
fleet's classifier (the web seat was refused one on 2026-10-07 even on xian's
direct go), so this script never reads that file. It takes the password from
GLOBE_BLUESKY_APP_PASSWORD in the environment (set by whoever launches it:
xian's shell, a LaunchAgent, or a host-side helper), or from --password-file
on a human run. With neither it says so and exits 3: xian chose the hand run
(12-25, by voice via Janus), so a person runs this when replies need checking and
nothing runs unattended. Prints "session OK" with the handle and DID, the
notification counts, and with --list one line per notification (reason, time,
author handle, the first 80 characters). It never prints the password, never
writes anything to disk, and never posts: posting is the approval queue's
job (previews/social/bluesky-queue.md), each item approved by xian first.
Stdlib only. Exit 0 on a session, 1 on a refusal, 2 when a named file is missing, 3 when no hand-over path is armed.
"""
import json, os, sys, urllib.request, urllib.error

HANDLE = "globe.dinp.xyz"
PDS = "https://bsky.social"

def call(method, path, body=None, token=None, params=None):
    url = PDS + "/xrpc/" + path
    if params:
        url += "?" + "&".join(f"{k}={v}" for k, v in params.items())
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(url, data=data, method=method)
    req.add_header("Content-Type", "application/json")
    if token:
        req.add_header("Authorization", "Bearer " + token)
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)

def main(argv):
    listing = "--list" in argv
    secret = os.environ.get("GLOBE_BLUESKY_APP_PASSWORD", "").strip()
    if "--password-file" in argv:
        path = argv[argv.index("--password-file") + 1]
        if not os.path.exists(path):
            print(f"bluesky: no file at {path}"); return 2
        with open(path) as f:
            secret = f.read().strip()
    if not secret:
        print("bluesky: not armed — xian chose the hand run (12-25): run with --password-file by hand when replies need checking, "
              "or set GLOBE_BLUESKY_APP_PASSWORD if a launcher is ever asked for; the credential file stays unread; session not read"); return 3
    try:
        s = call("POST", "com.atproto.server.createSession", {"identifier": HANDLE, "password": secret})
    except urllib.error.HTTPError as e:
        try: msg = json.load(e)
        except Exception: msg = {"error": str(e)}
        print(f"bluesky: session refused ({e.code}): {msg.get('error')} — {msg.get('message','')}"); return 1
    finally:
        secret = None
    token = s["accessJwt"]
    print(f"bluesky: session OK for @{s.get('handle')} ({s.get('did')})")
    n = call("GET", "app.bsky.notification.listNotifications", token=token, params={"limit": 50})
    items = n.get("notifications", [])
    unread = sum(1 for i in items if not i.get("isRead"))
    reasons = {}
    for i in items:
        reasons[i.get("reason")] = reasons.get(i.get("reason"), 0) + 1
    print(f"bluesky: {len(items)} notification(s) in the newest 50, {unread} unread; by reason: " + (", ".join(f"{k} {v}" for k, v in sorted(reasons.items())) or "none"))
    if listing:
        for i in items:
            text = (i.get("record") or {}).get("text", "")
            print(f"  {i.get('indexedAt','')[:16]} {i.get('reason','?'):10} @{i.get('author',{}).get('handle','?')}: {text[:80]!r}")
    prof = call("GET", "app.bsky.actor.getProfile", token=token, params={"actor": HANDLE})
    print(f"bluesky: profile @{prof.get('handle')}: {prof.get('followersCount',0)} followers, {prof.get('followsCount',0)} following, {prof.get('postsCount',0)} posts")
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
