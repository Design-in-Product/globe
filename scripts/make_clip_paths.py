#!/usr/bin/env python3
"""Cut the nine vertical-clip camera paths from the shipped film paths.

Plan: docs/design/vertical-clips-plan-2026-12-04.md (v2, 2026-12-07, approved
by xian the same day). Each clip is a span of a shipped camera path
(camera_path_spin_v8.json, prequel_camera_path_v3.json, sequel_camera_path.json;
24 fps), optionally re-timed (speed < 1 slows, > 1 speeds up) and optionally
RE-AIMED: the plan names aim points in TRUE geographic (lat, lon); the renderer's
camera coordinates are sign-inverted and longitude-coupled, so every aim goes
through renderer_cam() from compute_sequel_path.py (the 2026-10-03 lesson) and
is never typed into camera_lat/camera_lon by hand.

Output: clips/<id>/camera_path.json per segment, in the exact shape
render_globe.py and assemble_clip.py consume (frames[] with anim_frame 0-based,
time_ma, geo_frame_idx, camera_lon, camera_lat, dispersal, era_label; metadata
with time_range and pacing), plus clips/clips.json, the table of what was cut.
Clip 8 is two segments (main tail, sequel head) because render_globe.py takes
one FRAMES_DIR per run; assemble_clip.py joins them.

Usage: python3 scripts/make_clip_paths.py [--only 4]      (from the repo root; --only merges
       its rows into clips/clips.json, a run without it rewrites the whole table)
"""
import argparse, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from compute_sequel_path import view_of, renderer_cam  # noqa: E402

FPS = 24
PATHS = {
    # Textures are the cobalt-brass recolours the SHIPPED films rendered from (palette_pipeline.sh,
    # measured 2026-12-09 from ~/globe-render/palette_cobalt-brass/pipeline.log: main render_main from
    # frames/, prequel render_prequel_v3 from prequel_frames_ramp/, sequel render_sequel from
    # sequel_frames/). Until 12-09 this table named the July originals (~/globe-render/frames etc.),
    # so the clip 4 proof stills and the first Release 1 pass rendered in the old palette.
    "main": ("camera_path_spin_v8.json", "~/globe-render/palette_cobalt-brass/frames", "globe_frame_"),
    "prequel": ("prequel_camera_path_v3.json", "~/globe-render/palette_cobalt-brass/prequel_frames_ramp", "prequel_frame_"),
    "sequel": ("sequel_camera_path.json", "~/globe-render/palette_cobalt-brass/sequel_frames", "sequel_frame_"),
}

# One entry per segment. start/end in SECONDS of the shipped film (plan § 3).
# speed: playback factor (0.4 = four tenths speed). aim: (lat, lon) in TRUE
# coordinates, or None for as-shipped; "lon_from_shipped" keeps the shipped
# view longitude frame by frame and pins only the latitude.
CLIPS = [
    dict(id="03", release=1, title="Every supercontinent hides an ocean", film="main", start=9.5, end=14.5, speed=1.0, aim=None),
    dict(id="04", release=1, title="Gondwana sat on the pole", film="main", start=48.3, end=60.0, speed=1.0, aim=(-80.0, "lon_from_shipped")),
    dict(id="05", release=1, title="Pangaea assembles", film="main", start=71.2, end=94.3, speed=1.0, aim=None),
    dict(id="06", release=1, title="The Atlantic opens", film="main", start=94.3, end=102.6, speed=0.6, aim=(10.0, -30.0)),
    dict(id="07", release=1, title="India's run north, to today", film="main", start=102.6, end=106.5, speed=0.4, aim=(0.0, 75.0)),
    dict(id="07b", release=1, title="India's run north, to today (present-day hold tail)", film="main", start=108.6, end=112.0, speed=1.0, aim=None),
    # 07c (2026-12-13): the rest of the present-day turn, so kit 03 can end on the Pacific when xian's
    # third part names it (the turn is frames 2606-2737 of the main path; 07b stops at 2687 over Asia).
    dict(id="07c", release=1, title="Present-day turn, second half (kit 03 tail)", film="main", start=112.0, end=114.1, speed=1.0, aim=None),
    dict(id="01", release=2, title="One slow turn, 1.8 billion years ago", film="prequel", start=0.0, end=5.5, speed=1.0, aim=None),
    dict(id="01b", release=2, title="One slow turn (drift at 2x)", film="prequel", start=5.5, end=25.0, speed=2.0, aim=None),
    # Clip 2's re-aim, measured 2026-12-09 on the cobalt-brass ramp textures (land weight = red channel,
    # area-weighted spherical centroid, geo frames 400-600 every 4th): the haze centroid sits at lat 6-12,
    # lon -128 to -137 from 1400 to 1240 Ma (mean 9.6, -131.7; it scatters at 1200 Ma as the models part
    # before converging) while the shipped view sits at lon -113 to -115, 18 deg east of it; the shipped
    # camera then swings west across the dateline to Rodinia (view 4.6, 116.5 at 1000 Ma, where the land
    # centroid is -7.1, 117.4). So: hold (10, -132) while the haze is coherent, ease to the shipped camera
    # between 1240 and 1100 Ma (to the shipped camera as it stands at 1100 Ma, a still target, at a constant
    # tempo in frames), and ride the shipped path from there (its Rodinia hold).
    dict(id="02", release=2, title="The blur is nine Earths", film="prequel", start=57.5, end=91.1, speed=1.0,
         aim=dict(lat=10.0, lon=-132.0, hold_until_ma=1240.0, shipped_from_ma=1100.0)),
    dict(id="08a", release=3, title="Today, then four futures (present-day hold)", film="main", start=108.6, end=114.1, speed=1.0, aim=None),
    dict(id="08b", release=3, title="Today, then four futures (superposition)", film="sequel", start=0.0, end=15.0, speed=1.0, aim=None),
    dict(id="09", release=3, title="Pangaea Ultima", film="sequel", start=31.6, end=49.1, speed=1.0, aim=None),
]


def load(film):
    f, frames_dir, prefix = PATHS[film]
    p = json.load(open(f))
    return p, f, frames_dir, prefix


def cut(spec, src):
    frames = src["frames"]
    a = int(round(spec["start"] * FPS)); b = int(round(spec["end"] * FPS))
    b = min(b, len(frames))
    seg = frames[a:b]
    speed = spec["speed"]
    if speed != 1.0:
        n_out = int(round(len(seg) / speed))
        seg = [dict(seg[min(len(seg) - 1, int(j * speed))]) for j in range(n_out)]
    else:
        seg = [dict(r) for r in seg]
    aim = spec["aim"]
    if isinstance(aim, dict):
        # Hold one TRUE aim, then ease to the shipped camera and ride it. The ease runs in CAMERA angles
        # from the held camera to the shipped camera AT the hand-over frame (a still target, so the ease
        # adds no motion of its own to the shipped path's westward swing), smootherstep by FRAME index
        # (the prequel path is tempo-matched with static holds, so an ease by time_ma inherits its uneven
        # tempo); latitude linear, longitude along the shorter arc — not a per-frame numerical inverse
        # (the note below). Measured 12-09 on clip 2: by time_ma toward the moving shipped camera the
        # peak was 1.19 deg/frame, toward the still target 1.29 (the shipped range peaks at 0.51);
        # by frame index toward the still target at 1100 Ma it peaks at 0.61.
        cl, co = renderer_cam(aim["lat"], aim["lon"]); hold, ship = aim["hold_until_ma"], aim["shipped_from_ma"]
        j0 = next(j for j, r in enumerate(seg) if r["time_ma"] < hold)
        j1 = next(j for j, r in enumerate(seg) if r["time_ma"] <= ship)
        tl, to = seg[j1]["camera_lat"], seg[j1]["camera_lon"]; dlon = (to - co + 180.0) % 360.0 - 180.0
        for j, r in enumerate(seg):
            r["source_anim_frame"] = r["anim_frame"]; r["anim_frame"] = j
            if j < j1:
                u = 0.0 if j < j0 else (lambda x: x * x * x * (x * (x * 6 - 15) + 10))((j - j0) / (j1 - j0))
                r["camera_lat"] = (1 - u) * cl + u * tl
                r["camera_lon"] = (co + u * dlon + 180.0) % 360.0 - 180.0
            r["aim_true"] = [round(v, 2) for v in view_of(r["camera_lat"], r["camera_lon"])]
        return a, b, seg
    if aim is not None and aim[1] == "lon_from_shipped":
        # Pin ONE longitude for the whole clip (the shipped view longitude at
        # mid-clip): a per-frame re-aim would move the camera with the shipped
        # path's drift and the numerical inverse can land on equivalent but
        # discontinuous camera angles frame to frame.
        mid = seg[len(seg) // 2]
        aim = (aim[0], round(view_of(mid["camera_lat"], mid["camera_lon"])[1], 1))
    cam = None
    if aim is not None:
        cl, co = renderer_cam(*aim)
        cam = ((cl + 180.0) % 360.0 - 180.0, (co + 180.0) % 360.0 - 180.0)
    for j, r in enumerate(seg):
        r["source_anim_frame"] = r["anim_frame"]
        r["anim_frame"] = j
        if cam is not None:
            r["camera_lat"], r["camera_lon"] = cam
            r["aim_true"] = list(aim)
    return a, b, seg


def main():
    ap = argparse.ArgumentParser(); ap.add_argument("--only", default=None); a = ap.parse_args()
    table = []
    for spec in CLIPS:
        if a.only and spec["id"] != a.only and not spec["id"].startswith(a.only):
            continue
        src, srcfile, frames_dir, prefix = load(spec["film"])
        a0, b0, seg = cut(spec, src)
        out_dir = os.path.join("clips", spec["id"]); os.makedirs(out_dir, exist_ok=True)
        t0, t1 = seg[0]["time_ma"], seg[-1]["time_ma"]
        meta = {
            "clip": spec["id"], "title": spec["title"], "release": spec["release"],
            "source_path": srcfile, "source_anim_frames": [a0, b0 - 1], "speed": spec["speed"],
            "aim_true": None if spec["aim"] is None else list(seg[0]["aim_true"]),
            "frames_dir": frames_dir, "frame_prefix": prefix, "fps": FPS,
            "time_range": f"{t0:g} Ma to {t1:g} Ma", "pacing": f"shipped path at {spec['speed']}x",
            "anim_frames": len(seg), "duration_sec": round(len(seg) / FPS, 2),
            "portrait": [1080, 1920],
            **({"aim_mode": f"hold the aim to {spec['aim']['hold_until_ma']:g} Ma, ease at a constant tempo to the shipped "
                            f"camera as it stands at {spec['aim']['shipped_from_ma']:g} Ma, shipped from there"} if isinstance(spec["aim"], dict) else {}),
        }
        json.dump({"metadata": meta, "eras": src.get("eras", []), "frames": seg},
                  open(os.path.join(out_dir, "camera_path.json"), "w"), indent=0)
        table.append(meta)
        cams = sorted({(round(r["camera_lat"], 1), round(r["camera_lon"], 1)) for r in seg})
        print(f"clip {spec['id']:>3}  R{spec['release']}  {spec['film']:7s} {a0:5d}-{b0-1:<5d} -> {len(seg):4d} f "
              f"{len(seg)/FPS:5.1f} s  speed {spec['speed']}  aim {spec['aim']}  "
              f"{'cam ' + str(cams[0]) if spec['aim'] else 'cam as shipped'}")
    if a.only:
        # --only asked for SOME segments, so it must not replace the table for ALL
        # of them: on 12-13 `--only 07c` overwrote the 13-row table with one row,
        # restored by hand. Merge into the existing table instead: rows whose clip
        # id matches are replaced, every other row is kept, new rows go in CLIPS
        # order. Only a run with no --only rewrites the whole table (brief 12-14:
        # a destructive write binds to what was asked, not to what is current).
        try:
            kept = json.load(open("clips/clips.json"))
        except (OSError, ValueError):
            kept = []
        order = {spec["id"]: i for i, spec in enumerate(CLIPS)}
        new_ids = {m["clip"] for m in table}
        merged = [m for m in kept if m["clip"] not in new_ids] + table
        merged.sort(key=lambda m: order.get(m["clip"], len(order)))
        replaced = sum(1 for m in kept if m["clip"] in new_ids)
        print(f"--only: {replaced} row(s) replaced, {len(table) - replaced} added, "
              f"{len(kept) - replaced} kept of {len(kept)} in clips/clips.json")
        table = merged
    with open("clips/clips.json", "w") as f:
        json.dump(table, f, indent=1); f.write("\n")
    print(f"wrote clips/clips.json ({len(table)} segments, {sum(m['anim_frames'] for m in table)} frames, "
          f"{sum(m['duration_sec'] for m in table):.1f} s of globe footage)")


if __name__ == "__main__":
    main()
