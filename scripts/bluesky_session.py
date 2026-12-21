#!/usr/bin/env python3
"""scripts/bluesky_session.py [--list] [--password-file PATH]

Open an AT Protocol session for the shared Bluesky account (@globe.dinp.xyz,
strategy decision 3) with the app password xian put in the private place
(2026-12-21: ~/.piper-shared/globe-bluesky-app-password.txt), and read the
account's notifications. Prints "session OK" with the handle and DID, the
notification counts, and with --list one line per notification (reason, time,
author handle, the first 80 characters). It never prints the password, never
writes anything to disk, and never posts: posting is the approval queue's
job (previews/social/bluesky-queue.md), each item approved by xian first.
Stdlib only. Exit 0 on a session, 1 on a refusal, 2 when the file is missing.
"""
import json, os, sys, urllib.request, urllib.error

HANDLE = "globe.dinp.xyz"
PDS = "https://bsky.social"
DEFAULT_FILE = os.path.expanduser("~/.piper-shared/globe-bluesky-app-password.txt")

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
    path = DEFAULT_FILE
    if "--password-file" in argv:
        path = argv[argv.index("--password-file") + 1]
    if not os.path.exists(path):
        print(f"bluesky: no app-password file at {path}"); return 2
    mode = os.stat(path).st_mode & 0o777
    if mode & 0o077:
        print(f"bluesky: {path} is mode {oct(mode)}; it should be 0600 (chmod 600) — reading anyway")
    with open(path) as f:
        secret = f.read().strip()
    if not secret:
        print("bluesky: the app-password file is empty"); return 2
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
