#!/usr/bin/env bash
# Render one release of the vertical clips (plan v2, docs/design/vertical-clips-plan-2026-12-04.md § 7)
# end to end: every segment of the release through scripts/render_supervised.sh in table order,
# then each kit's portrait film through scripts/assemble_clip.py (segments joined, end card), then
# the 16:9 cut of the same frame range trimmed from the SHIPPED landscape film.
#
# Usage: scripts/render_release.sh RELEASE [--dry-run]
#   RELEASE   the `release` number in clips/clips.json (1, 2 or 3)
#   --dry-run print the plan (segments, frame counts, outputs) and exit 0 without rendering
# Env: GLOBE_RENDER (default ~/globe-render), BLENDER (passed through), MAX_CRASHES (passed through).
# Log: $GLOBE_RENDER/clips/release<R>.log (every step stamped from the clock; read it, not the session).
#
# Launch detached — never as a harness background task (render-conventions memory, 07-14 lesson):
#   nohup scripts/render_release.sh 1 > ~/globe-render/clips/release1.launch.log 2>&1 &
# Declare first: scripts/declare_render.sh HOURS "reason" (render_supervised.sh warns if no live row).
#
# Kits and segments: a kit is the clip's leading digits ("07" for segments 07 and 07b, "08" for 08a
# and 08b); segments join in table order. Outputs land beside the kit's captions.md:
#   previews/social/clips-2026-12/<kit>/clip<kit>_9x16.mp4   (assemble_clip.py film: stamps, end card)
#   previews/social/clips-2026-12/<kit>/clip<kit>_16x9.mp4   (frame-range trim of the shipped film)
# The 16:9 cut is the shipped film's own camera and pace (its corner clock and era stamp already
# burned in), NOT the portrait re-aim or re-timing: at 0.6x / 0.4x clips the portrait runs longer.
# Measured 2026-12-09: tectonic_globe_v8.mp4 has 2738 frames = camera_path_spin_v8.json's
# animation_frames, so film frame n IS anim_frame n (no opening-spin offset). Only the main film is
# mapped below; a release sourced from another film fails loudly until that film is measured too.
#
# Exit: 0 complete; 1 usage; 2 a segment's supervisor stopped short (its exit code is in the log);
# 3 assembly or trim failed. A failed step stops the release: nothing after it runs.
set -uo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
GR="${GLOBE_RENDER:-$HOME/globe-render}"
REL="${1:-}"; DRY=0; [ "${2:-}" = "--dry-run" ] && DRY=1
[[ "$REL" =~ ^[0-9]+$ ]] || { sed -n 2,12p "$0" | sed 's/^# \{0,1\}//' >&2; exit 1; }
mkdir -p "$GR/clips"
LOG="$GR/clips/release$REL.log"
ts() { date "+%F %T"; }
log() { echo "$(ts) $*" | tee -a "$LOG"; }

# One line per segment, in table order: clip<TAB>frames_dir<TAB>frame_prefix<TAB>anim_frames<TAB>res_x<TAB>res_y<TAB>source_path<TAB>a<TAB>b
plan=$(python3 - "$repo/clips/clips.json" "$REL" <<'PY'
import json, sys
rel = int(sys.argv[2])
for c in json.load(open(sys.argv[1])):
    if int(c["release"]) != rel: continue
    a, b = c["source_anim_frames"]
    print("\t".join(str(x) for x in (c["clip"], c["frames_dir"], c["frame_prefix"], c["anim_frames"],
                                    c["portrait"][0], c["portrait"][1], c["source_path"], a, b)))
PY
)
[ -n "$plan" ] || { echo "render_release: no clips with release=$REL in clips/clips.json" >&2; exit 1; }

film_for() {  # shipped landscape film for a source camera path; only what has been measured
  case "$1" in
    camera_path_spin_v8.json) echo "$repo/tectonic_globe_v8.mp4";;
    *) echo "";;
  esac
}

log "=== release $REL: plan ==="
total=0
while IFS=$'\t' read -r clip fdir fpre n rx ry src a b; do
  total=$((total+n)); log "segment $clip: $n frames ${rx}x${ry}, source $src frames $a-$b, render dir $GR/clips/$clip"
done <<< "$plan"
log "total frames this release: $total"
kits=$(printf '%s\n' "$plan" | cut -f1 | sed -E 's/[a-z]+$//' | awk '!s[$0]++')
for k in $kits; do log "kit $k -> previews/social/clips-2026-12/$k/clip${k}_9x16.mp4 + clip${k}_16x9.mp4"; done
[ "$DRY" = 1 ] && { log "dry run: nothing rendered"; exit 0; }

log "=== release $REL: render ==="
while IFS=$'\t' read -r clip fdir fpre n rx ry src a b; do
  rd="$GR/clips/$clip"; mkdir -p "$rd"
  log "segment $clip: supervisor start ($n frames)"
  RENDER_DIR="$rd" CAMERA_PATH_FILE="$repo/clips/$clip/camera_path.json" FRAMES_DIR="${fdir/#\~/$HOME}" \
    FRAME_PREFIX="$fpre" TOTAL_FRAMES="$n" RES_X="$rx" RES_Y="$ry" \
    "$repo/scripts/render_supervised.sh" >> "$LOG" 2>&1; rc=$?
  if [ "$rc" != 0 ]; then log "segment $clip: supervisor exit $rc — release stopped here"; exit 2; fi
  log "segment $clip: complete"
done <<< "$plan"

log "=== release $REL: assemble ==="
for k in $kits; do
  out="$repo/previews/social/clips-2026-12/$k"; mkdir -p "$out"
  segs=(); film=""; sel=""
  while IFS=$'\t' read -r clip fdir fpre n rx ry src a b; do
    [ "${clip%%[a-z]*}" = "$k" ] || continue
    segs+=("$GR/clips/$clip:$repo/clips/$clip/camera_path.json")
    f=$(film_for "$src"); [ -n "$film" ] && [ "$f" != "$film" ] && { log "kit $k: segments from two films — not trimming"; f=""; }
    film="$f"; sel="${sel:+$sel+}between(n\,$a\,$b)"
  done <<< "$plan"
  log "kit $k: portrait film from ${#segs[@]} segment(s)"
  python3 "$repo/scripts/assemble_clip.py" film "$out/clip${k}_9x16.mp4" "${segs[@]}" >> "$LOG" 2>&1 || { log "kit $k: assembly failed"; exit 3; }
  if [ -n "$film" ] && [ -f "$film" ]; then
    log "kit $k: 16:9 trim of $(basename "$film") select=$sel"
    ffmpeg -y -loglevel error -i "$film" -vf "select='$sel',setpts=N/FRAME_RATE/TB" -an \
      -c:v libx264 -pix_fmt yuv420p -crf 18 -movflags +faststart "$out/clip${k}_16x9.mp4" >> "$LOG" 2>&1 \
      || { log "kit $k: 16:9 trim failed"; exit 3; }
  else
    log "kit $k: no measured landscape film for its source — 16:9 not cut"
  fi
  for v in 9x16 16x9; do
    f="$out/clip${k}_$v.mp4"; [ -f "$f" ] || continue
    log "kit $k: $(basename "$f") $(ffprobe -v error -select_streams v:0 -show_entries stream=width,height,nb_frames -of csv=p=0 "$f") $(stat -f %z "$f") bytes"
  done
done
log "RELEASE $REL COMPLETE"
exit 0
