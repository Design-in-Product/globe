#!/usr/bin/env python3
"""Re-time an assembled clip's footage sections to a voice-over, keeping the recording's own rhythm.

The voice-over scripts (plan v2 § 4) are read in parts separated by a pause, one part per
piece of footage. When a part runs longer than its footage, the footage is slowed (frames
repeated, setpts) until the next part begins; the recording is never cut or sped up. The
last section is slowed or held so the words end 0.5 s before the end card.

Usage:
  fit_clip_to_voice.py IN_MP4 OUT_MP4 VOICE SPEECH_START SPEECH_END \
      SECTION [SECTION ...] [--end-card FIRST-LAST]
  SECTION = FIRST-LAST@START   inclusive frame range of IN_MP4, and the second of the
                               voice file at which that section's words begin (the first
                               section's START is the speech start)
  SPEECH_START / SPEECH_END    seconds in VOICE: the voice is trimmed to 0.3 s before the
                               first word and 0.5 s after the last
  --end-card FIRST-LAST        frames of IN_MP4 appended unchanged after the fitted footage
                               (the portrait cut has a 3 s end card; the landscape cut none)
Audio: loudnorm to -16 LUFS / -1.5 dBTP, padded with silence to the picture.
Used first 2026-12-13 for clip 03, take 2 (three parts on Rodinia, Pangaea, today).
"""
import subprocess, sys

FPS = 24
LEAD, TAIL = 0.3, 0.5


def main(argv):
    end_card = None
    if "--end-card" in argv:
        i = argv.index("--end-card"); end_card = argv[i + 1]; argv = argv[:i] + argv[i + 2:]
    inp, out, voice, s0, s1, *sections = argv
    s0, s1 = float(s0), float(s1)
    secs = []
    for sec in sections:
        rng, start = sec.split("@"); a, b = (int(x) for x in rng.split("-")); secs.append((a, b, float(start)))
    # timeline: voice trimmed from s0-LEAD; a section's words begin at (start - s0 + LEAD) on the clip
    begins = [st - s0 + LEAD for _, _, st in secs]
    ends = begins[1:] + [s1 - s0 + LEAD + TAIL]
    parts, labels = [], []
    for i, (a, b, _) in enumerate(secs):
        n = b - a + 1; natural = n / FPS; target = ends[i] - begins[i]
        k = max(1.0, target / natural)
        parts.append(f"[0:v]trim=start_frame={a}:end_frame={b + 1},setpts=(PTS-STARTPTS)*{k:.6f},fps={FPS}[v{i}]")
        labels.append(f"[v{i}]")
        print(f"section {i}: frames {a}-{b} ({natural:.2f} s) → {target:.2f} s, slowed x{k:.2f}; words at {begins[i]:.2f}-{ends[i]:.2f} s")
    if end_card:
        a, b = (int(x) for x in end_card.split("-"))
        parts.append(f"[0:v]trim=start_frame={a}:end_frame={b + 1},setpts=PTS-STARTPTS[vc]"); labels.append("[vc]")
    fc = ";".join(parts) + f";{''.join(labels)}concat=n={len(labels)}:v=1:a=0[v];" \
         f"[1:a]atrim=start={s0 - LEAD:.3f}:end={s1 + TAIL:.3f},asetpts=PTS-STARTPTS,loudnorm=I=-16:TP=-1.5:LRA=11,apad[a]"
    cmd = ["ffmpeg", "-v", "error", "-y", "-i", inp, "-i", voice, "-filter_complex", fc, "-map", "[v]", "-map", "[a]",
           "-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "18", "-c:a", "aac", "-b:a", "160k", "-shortest",
           "-movflags", "+faststart", out]
    subprocess.run(cmd, check=True)
    d = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", out],
                       capture_output=True, text=True).stdout.strip()
    print(f"wrote {out}: {d} s")


if __name__ == "__main__":
    main(sys.argv[1:])
