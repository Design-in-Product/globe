#!/usr/bin/env python3
"""Stamp and assemble a vertical (1080x1920) clip from Blender frames.

Plan v2 (docs/design/vertical-clips-plan-2026-12-04.md, § 2 layout): the globe
sits in the middle half of the portrait frame; the TOP band carries the era
label and the clock, large (in the landscape films they are a small corner
stamp; here they are the title); the BOTTOM band carries the one-line pointer
for the whole clip; a 3 s end card closes every clip.

  stills  RENDER_DIR CAMERA_PATH OUT_DIR     stamp every rendered frame to JPEG (proof stills for xian)
  film    OUT_MP4 SEGMENT [SEGMENT ...]      SEGMENT = RENDER_DIR:CAMERA_PATH[:FIRST-LAST]; joins segments, adds the end card
                                             FIRST-LAST is an inclusive row range of the camera path (0-based), so one
                                             rendered segment can lend a hold to another kit (clip 03's 20 s version
                                             borrows clip 05's Pangaea spin and clip 07b's present-day hold, plan v2 § 3)

Env: POINTER (default 'globe.dinp.xyz · three films · 1.8 billion years'),
     END_CARD (image for the end card; default: last frame dimmed) , END_SEC (3),
     HOLD_SEC (0): hold the last footage frame this long before the end card,
     AUDIO (none): a voice-over file to mux (xian's recording, plan v2 § 4). The clip is
       fitted to it: when the recording outlasts footage + end card, the hold grows to
       cover it (plus HOLD_PAD, 0.5 s); the audio is loudness-normalised to -16 LUFS
       and padded with silence to the clip's length. Nothing is re-rendered.
Fonts: Helvetica from the system, like assemble_globe.py.
"""
import json, os, shutil, subprocess, sys, tempfile
from PIL import Image, ImageDraw, ImageFont

FPS = 24
W, H = 1080, 1920
POINTER = os.environ.get("POINTER", "globe.dinp.xyz · three films · 1.8 billion years")
END_SEC = float(os.environ.get("END_SEC", "3"))
_FONT = "/System/Library/Fonts/Helvetica.ttc"
F_CLOCK = ImageFont.truetype(_FONT, 92)
F_ERA = ImageFont.truetype(_FONT, 60)
F_POINTER = ImageFont.truetype(_FONT, 44)
F_CARD = ImageFont.truetype(_FONT, 64)


def time_label(time_ma):
    t = int(round(time_ma))
    if t == 0: return "today"
    return f"+{-t} million years" if t < 0 else f"{t} million years ago"


def centered(d, y, text, font, fill, stroke=4):
    w = d.textlength(text, font=font)
    d.text(((W - w) / 2, y), text, font=font, fill=fill, stroke_width=stroke, stroke_fill=(0, 0, 0))


def stamp(im, time_ma, era, pointer=POINTER):
    if im.size != (W, H):
        raise SystemExit(f"frame is {im.size}, expected {(W, H)} — render with RES_X=1080 RES_Y=1920")
    d = ImageDraw.Draw(im)
    centered(d, 150, time_label(time_ma), F_CLOCK, (255, 255, 255))
    if era:
        centered(d, 290, era, F_ERA, (204, 204, 204), stroke=3)
    centered(d, H - 150, pointer, F_POINTER, (230, 230, 230), stroke=3)
    return im


def rows(camera_path):
    p = json.load(open(camera_path))
    return p["frames"]


def frame_path(render_dir, anim_frame0):
    return os.path.join(render_dir, f"render_{anim_frame0 + 1:04d}.png")  # render_globe writes 1-indexed


def stills(render_dir, camera_path, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    n = 0
    for r in rows(camera_path):
        src = frame_path(render_dir, r["anim_frame"])
        if not os.path.exists(src): continue
        im = stamp(Image.open(src).convert("RGB"), r["time_ma"], r.get("era_label", ""))
        out = os.path.join(out_dir, f"clip_frame_{r['anim_frame']:04d}_{int(round(r['time_ma']))}Ma.jpg")
        im.save(out, quality=85, optimize=True); n += 1
        print(f"  {out} ({os.path.getsize(out)//1024} KB)")
    print(f"{n} stills stamped")


def end_card(last_im):
    im = Image.eval(last_im, lambda v: int(v * 0.35))
    d = ImageDraw.Draw(im)
    centered(d, H / 2 - 120, "globe.dinp.xyz", F_CLOCK, (255, 255, 255))
    centered(d, H / 2 + 20, "Explore 1.8 billion years yourself", F_CARD, (230, 230, 230), stroke=3)
    return im


def audio_seconds(path):
    r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", path],
                       capture_output=True, text=True)
    if r.returncode or not r.stdout.strip(): raise SystemExit(f"ffprobe could not read {path}: {r.stderr[-300:]}")
    return float(r.stdout.strip())


def film(out_mp4, segments):
    # Pard, 2026-12-10: twelve assemblies had left their frame folders in $TMPDIR,
    # 7.7 GB, because nothing removed them. The folder lives exactly as long as
    # the assembly, failed runs included.
    tmp = tempfile.mkdtemp(prefix="clip_assembly_")
    try:
        _film(out_mp4, segments, tmp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def _film(out_mp4, segments, tmp):
    audio = os.environ.get("AUDIO") or None
    hold_sec = float(os.environ.get("HOLD_SEC", "0"))
    k = 0; last = None
    for seg in segments:
        parts = seg.split(":")
        render_dir, camera_path = parts[0], parts[1]
        sel = rows(camera_path)
        if len(parts) > 2:
            a, b = (int(x) for x in parts[2].split("-")); sel = sel[a:b + 1]
            if not sel: raise SystemExit(f"{seg}: rows {a}-{b} select nothing")
        for r in sel:
            src = frame_path(render_dir, r["anim_frame"])
            if not os.path.exists(src):
                raise SystemExit(f"missing {src} — refusing to assemble a gappy clip")
            last = stamp(Image.open(src).convert("RGB"), r["time_ma"], r.get("era_label", ""))
            last.save(os.path.join(tmp, f"f_{k:05d}.png")); k += 1
    footage = k
    if audio:
        need = audio_seconds(audio) + float(os.environ.get("HOLD_PAD", "0.5")) - footage / FPS - END_SEC
        if need > hold_sec: hold_sec = need
    for _ in range(int(round(hold_sec * FPS))):
        last.save(os.path.join(tmp, f"f_{k:05d}.png")); k += 1
    card = end_card(last)
    for _ in range(int(END_SEC * FPS)):
        card.save(os.path.join(tmp, f"f_{k:05d}.png")); k += 1
    cmd = ["ffmpeg", "-y", "-loglevel", "error", "-framerate", str(FPS), "-i", os.path.join(tmp, "f_%05d.png")]
    if audio:
        cmd += ["-i", audio, "-af", "loudnorm=I=-16:TP=-1.5:LRA=11,apad", "-c:a", "aac", "-b:a", "160k", "-shortest"]
    cmd += ["-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "18", "-movflags", "+faststart", out_mp4]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode: raise SystemExit(f"ffmpeg failed: {r.stderr[-600:]}")
    held = f", {hold_sec:.1f} s hold" if hold_sec else ""
    voiced = f", voice-over {os.path.basename(audio)} ({audio_seconds(audio):.1f} s)" if audio else ""
    print(f"{out_mp4}: {k} frames ({k/FPS:.1f} s) = {footage} footage{held}, {END_SEC:g} s end card{voiced}")


if __name__ == "__main__":
    if len(sys.argv) >= 5 and sys.argv[1] == "stills": stills(*sys.argv[2:5])
    elif len(sys.argv) >= 4 and sys.argv[1] == "film": film(sys.argv[2], sys.argv[3:])
    else: raise SystemExit(__doc__)
