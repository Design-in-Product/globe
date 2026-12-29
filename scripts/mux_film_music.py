#!/usr/bin/env python3
"""Mux a public-domain music bed into the three full films for the YouTube uploads.

Settled 2026-12-13 (xian): Borodin for the main film, Suk for the prequel, Brahms for
the sequel, the same excerpt on the globe and flat cuts of a film. The recordings are
Musopen's 2012 Kickstarter set, released CC0, held on Wikimedia Commons (each file page
says Public domain); the compositions are out of copyright everywhere (composers died
before 1955). The video stream is copied untouched; only an AAC track is added.

Excerpt choice: scripts/film_music_envelope.py lists the quiet points (phrase ends) of a
recording; each START below was chosen so a phrase ends inside the last five seconds of
the film, where the 5 s fade-out lands, and the excerpt begins at the piece's opening or
at a phrase boundary. Loudness: linear gain to -16 LUFS integrated, capped so the true
peak stays at or under -1.5 dBTP (a quiet quartet therefore lands lower, the Suk at -19).

Usage: scripts/mux_film_music.py [CACHE_DIR]
  Downloads the recordings into CACHE_DIR (default: ./music-cache, ignored by git) and
  verifies each against the SHA-1 Commons publishes, then writes the six files into
  previews/social/youtube/music/ (listed in .pages-exclude: not served on the site).
  FILMS_DIR=dir reads the silent films from dir instead of the repo root (a render
  folder before the films are staged); FILMS_ONLY=main,prequel limits the run to the
  films named. A film whose file is not there yet is reported and skipped, so the
  flat cut can be muxed while the globe cut is still rendering (12-28 redraw).
"""
import hashlib, json, os, subprocess, sys, urllib.parse, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "previews/social/youtube/music")
CACHE = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "music-cache")
UA = "tectonic-globe-mux/1.0"
TARGET_LUFS, CEILING_DBTP = -16.0, -1.5

PIECES = {
    "borodin": "Borodin - In the Steppes of Central Asia (Musopen Symphony).flac",
    "suk": "Suk - Meditation on the Old Czech Chorale Saint Wenceslas, Op. 35a (Musopen String Quartet).flac",
    "brahms": "Brahms - Symphony No. 1 in C minor, Op. 68 - II. Andante sostenuto (Musopen Symphony).flac",
}
FILMS_DIR = os.environ.get("FILMS_DIR", ROOT)
FILMS_ONLY = [f for f in os.environ.get("FILMS_ONLY", "").split(",") if f]
FILMS = {  # film: (duration s by the camera path, videos in FILMS_DIR, the repo root by default)
    "main": (114.083, ["tectonic_globe_v9.mp4", "tectonic_flat_v9.mp4"]),  # v9: the coastline redraw, 12-28
    "prequel": (96.583, ["tectonic_prequel_globe_v4.mp4", "tectonic_prequel_v4.mp4"]),  # v4: the coastline redraw, 12-28
    "sequel": (74.792, ["tectonic_sequel_globe_v3.mp4", "tectonic_sequel_flat_v3.mp4"]),
}
PLAN = [("main", "borodin", 0.0), ("prequel", "suk", 65.8), ("sequel", "brahms", 167.5)]


def run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, check=True, **kw)


def commons_info():
    q = urllib.parse.urlencode({"action": "query", "prop": "imageinfo", "iiprop": "url|sha1",
                                "titles": "|".join("File:" + f for f in PIECES.values()), "format": "json"})
    req = urllib.request.Request("https://commons.wikimedia.org/w/api.php?" + q, headers={"User-Agent": UA})
    d = json.load(urllib.request.urlopen(req, timeout=60))
    return {p["title"][5:]: (p["imageinfo"][0]["url"], p["imageinfo"][0]["sha1"]) for p in d["query"]["pages"].values()}


def fetch(key, url, sha):
    os.makedirs(CACHE, exist_ok=True)
    path = os.path.join(CACHE, key + ".flac")
    if not os.path.exists(path):
        run(["curl", "-sL", "-A", UA, "-o", path, url])
    got = hashlib.sha1(open(path, "rb").read()).hexdigest()
    if got != sha:
        sys.exit(f"{key}: SHA-1 {got} does not match Commons {sha}")
    return path


def loudness(path):
    m = subprocess.run(["ffmpeg", "-i", path, "-af", "loudnorm=print_format=json", "-f", "null", "-"],
                       capture_output=True, text=True)
    j = json.loads(m.stderr[m.stderr.rfind("{"):m.stderr.rfind("}") + 1])
    return float(j["input_i"]), float(j["input_tp"])


def main():
    info = commons_info()
    os.makedirs(OUT, exist_ok=True)
    for film, piece, start in PLAN:
        if FILMS_ONLY and film not in FILMS_ONLY:
            continue
        D, videos = FILMS[film]
        flac = fetch(piece, *info[PIECES[piece]])
        ex = os.path.join(CACHE, f"excerpt_{film}_{piece}.wav")
        fade_in = 1.0 if start == 0 else 2.0
        run(["ffmpeg", "-v", "error", "-y", "-ss", f"{start}", "-t", f"{D}", "-i", flac,
             "-af", f"afade=t=in:d={fade_in},afade=t=out:st={D - 5}:d=5", "-ar", "48000", ex])
        I, tp = loudness(ex)
        gain = min(TARGET_LUFS - I, CEILING_DBTP - tp)
        norm = os.path.join(CACHE, f"excerpt_{film}_{piece}_norm.wav")
        run(["ffmpeg", "-v", "error", "-y", "-i", ex, "-af", f"volume={gain:.2f}dB,alimiter=limit=0.84:level=false", norm])
        I2, tp2 = loudness(norm)
        print(f"{film:8s} {piece:8s} start {start:6.1f} s, {D:.1f} s: {I:.1f} LUFS → gain {gain:+.1f} dB → {I2:.1f} LUFS, peak {tp2:.1f} dBTP")
        for v in videos:
            out = os.path.join(OUT, v[:-4] + "-music.mp4")
            if not os.path.exists(os.path.join(FILMS_DIR, v)):
                print("   ", v, "is not in", FILMS_DIR, "yet: skipped")
                continue
            run(["ffmpeg", "-v", "error", "-y", "-i", os.path.join(FILMS_DIR, v), "-i", norm, "-map", "0:v:0", "-map", "1:a:0",
                 "-c:v", "copy", "-c:a", "aac", "-b:a", "160k", "-shortest", "-movflags", "+faststart", out])
            print("   ", os.path.relpath(out, ROOT), os.path.getsize(out), "bytes")


if __name__ == "__main__":
    main()
