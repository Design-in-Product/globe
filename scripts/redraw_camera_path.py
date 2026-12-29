#!/usr/bin/env python3
"""Write the per-frame-texture camera path for a film (the coastline redraw, xian's
pick 2026-12-27: one texture per frame, drawn at the frame's exact age, no crossfade).

Reads a shipped camera path whose frames carry integer ages in runs (2 to 3 frames
per Myr, holds of 132). Age rule (the 12-27 test): a run of n frames at whole age T
gets ages T - k/n for k = 0..n-1; a run longer than HOLD_MIN frames is a hold and
keeps T on every frame. Frame k = 0 of a run keeps the shipped whole-age texture
(geo_frame_idx unchanged); every other moving frame gets a new texture index
appended after the shipped set (first_new_idx, then +1 per new texture), so one
frames dir of shipped + new textures serves render_globe.py and render_flat.py
unchanged. time_ma stays the integer the labels show; age_ma is the exact age drawn.

Usage: redraw_camera_path.py IN_PATH.json OUT_PATH.json OUT_AGES.tsv [--prefix globe_frame_] [--hold-min 6]
       [--first-new N] [--reuse-tsv AGES.tsv ...]

Clips (2026-12-29, xian: redraw clips 04 to 07): a clip path is a slice of a film path, so
max(geo_frame_idx) + 1 would collide with shipped textures; --first-new sets the first new
index explicitly (one frames dir can serve several clips when each gets its own range or the
next clip starts where the last ended). --reuse-tsv names earlier ages TSVs (the main film's
redraw, an earlier clip): a frame whose exact age already has a texture there takes that index
(kind "reused") instead of a new one, so a 1.0x clip of the main film draws nothing new.
"""
import argparse, itertools, json, subprocess
ap = argparse.ArgumentParser()
ap.add_argument("inp"); ap.add_argument("out"); ap.add_argument("tsv")
ap.add_argument("--prefix", default="globe_frame_")
ap.add_argument("--hold-min", type=int, default=6, help="a run longer than this many frames is a hold")
ap.add_argument("--first-new", type=int, default=None, help="first new texture index (default max(geo_frame_idx)+1)")
ap.add_argument("--reuse-tsv", nargs="*", default=[], help="ages TSVs whose textures a matching age reuses")
a = ap.parse_args()
import csv
reuse = {}
for t in a.reuse_tsv:
    for r in csv.DictReader(open(t), delimiter="\t"):
        reuse.setdefault(round(float(r["age_ma"]), 6), int(r["geo_frame_idx"]))
doc = json.load(open(a.inp)); frames = doc["frames"]
first_new = a.first_new if a.first_new is not None else max(f["geo_frame_idx"] for f in frames) + 1
nxt = first_new; rows = []
for key, grp in itertools.groupby(range(len(frames)), key=lambda i: frames[i]["geo_frame_idx"]):
    idx = list(grp); n = len(idx); T = float(frames[idx[0]]["time_ma"])
    for k, i in enumerate(idx):
        f = frames[i]
        if n > a.hold_min or k == 0:
            age, g = T, f["geo_frame_idx"]
        else:
            age = T - k / n
            if round(age, 6) in reuse: g = reuse[round(age, 6)]; kind = "reused"
            else: g = nxt; nxt += 1; kind = "new"
        if n > a.hold_min or k == 0: kind = "shipped"
        f["age_ma"] = round(age, 6); f["geo_frame_idx"] = g
        rows.append((f["anim_frame"], age, int(T), g, f"{a.prefix}{g:04d}.png", kind))
doc.setdefault("metadata", {})["redraw"] = {
    "rule": f"one texture per frame at its exact age; a run of n frames at whole age T gets T - k/n; runs longer than {a.hold_min} frames are holds and keep T; new textures indexed from {first_new}",
    "source_path": a.inp, "new_textures": nxt - first_new, "first_new_idx": first_new,
    "written": subprocess.run(["date", "+%F %T %Z"], env={"TZ": "America/Los_Angeles"}, capture_output=True, text=True).stdout.strip()}
json.dump(doc, open(a.out, "w"), indent=1)
with open(a.tsv, "w") as fh:
    fh.write("anim_frame\tage_ma\ttime_ma\tgeo_frame_idx\ttexture\tkind\n")
    for r in rows: fh.write(f"{r[0]}\t{r[1]:.6f}\t{r[2]}\t{r[3]}\t{r[4]}\t{r[5]}\n")
print(f"{len(frames)} frames; {nxt - first_new} new textures (idx {first_new}..{nxt-1}); {sum(1 for r in rows if r[5]=='shipped')} frames on shipped textures; {sum(1 for r in rows if r[5]=='reused')} reused; next free idx {nxt}")
