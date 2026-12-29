#!/usr/bin/env bash
# Render one release of the vertical clips (plan v2, docs/design/vertical-clips-plan-2026-12-04.md § 7)
# end to end: every segment of the release through scripts/render_supervised.sh in table order,
# then each kit's portrait film through scripts/assemble_clip.py (segments joined, end card), then
# the 16:9 cut of the same frame range trimmed from the SHIPPED landscape film.
#
# Usage: scripts/render_release.sh RELEASE [--dry-run] [--landscape-only]
#   RELEASE   the `release` number in clips/clips.json (1, 2 or 3)
#   --dry-run print the plan (segments, frame counts, outputs) and exit 0 without rendering
#   --landscape-only  cut only the 16:9 files from the shipped films: no render, no portrait assembly
#             (they need no rendered frame, so they can be cut and checked before a pass)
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
# Kit 03 is the exception (2026-12-10): its shipped files are the 20 s version assembled by hand
# (03 + clip 05 rows 299-430 + 07b; see the kit's captions.md) so the voice-over fits. A re-run of
# release 1 would overwrite them with the 5 s Rodinia-only cuts, which are kept as clip03_5s_*.mp4.
# The 16:9 cut is the shipped film's own camera and pace (its corner clock and era stamp already
# burned in), NOT the portrait re-aim or re-timing: at 0.6x / 0.4x clips the portrait runs longer.
# Measured 2026-12-09: each shipped globe film has exactly its camera path's frame count
# (tectonic_globe_v9.mp4 2738 = camera_path_spin_v8.json, v8 until 12-28; tectonic_prequel_globe_v4.mp4 2318 =
# prequel_camera_path_v3.json, v3 until 12-28; tectonic_sequel_globe_v3.mp4 1795 = sequel_camera_path.json), and the
# burned-in time at every clip boundary frame reads the path's time_ma there (1335 and 1000 Ma;
# 0, +90, +200, +250 Myr), so film frame n IS anim_frame n in all three. A kit whose segments come
# from two films (08: 08a main, 08b sequel) is trimmed per film and joined by stream copy; a source
# path not mapped below is logged by name and its kit gets no 16:9 cut.
#
# Exit: 0 complete; 1 usage; 2 a segment's supervisor stopped short (its exit code is in the log);
# 3 assembly or trim failed. A failed step stops the release: nothing after it runs.
set -uo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
GR="${GLOBE_RENDER:-$HOME/globe-render}"
REL="${1:-}"; DRY=0; LAND=0
for arg in "${@:2}"; do case "$arg" in --dry-run) DRY=1;; --landscape-only) LAND=1;; *) echo "render_release: unknown option $arg" >&2; exit 1;; esac; done
# The 16:9 join writes hidden part files and a list into $out and removes them
# only after a successful join; a failed trim or join exited with them left in
# previews/social/ (untracked, not ignored, one `git add -A` from the public
# repo). Brief 12-17 (Piper Morgan): the dry run stops before these writes, so
# no dry run could show them. The trap removes the current kit's parts on ANY
# exit; a completed kit has already removed its own.
cleanup_parts() { [ -n "${out:-}" ] && rm -f "$out"/.clip*_16x9_part*.mp4 "$out"/.clip*_16x9_parts.txt; return 0; }
trap cleanup_parts EXIT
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
    camera_path_spin_v8.json) echo "$repo/tectonic_globe_v9.mp4";;  # v9 since 12-28: the coastline redraw, same path, one texture per frame
    prequel_camera_path_v3.json) echo "$repo/tectonic_prequel_globe_v4.mp4";;  # v4 since 12-28: the coastline redraw, same path
    sequel_camera_path.json) echo "$repo/tectonic_sequel_globe_v3.mp4";;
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

if [ "$LAND" = 1 ]; then log "=== release $REL: landscape only (no render, no portrait assembly) ==="; else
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
fi

log "=== release $REL: assemble ==="
for k in $kits; do
  out="$repo/previews/social/clips-2026-12/$k"; mkdir -p "$out"
  segs=(); films=(); sels=(); unmapped=""
  while IFS=$'\t' read -r clip fdir fpre n rx ry src a b; do
    [ "${clip%%[a-z]*}" = "$k" ] || continue
    segs+=("$GR/clips/$clip:$repo/clips/$clip/camera_path.json")
    f=$(film_for "$src"); [ -n "$f" ] || unmapped="$unmapped $src"
    # consecutive segments from the same film share one select (kit 07); a film change starts a new part (kit 08)
    last=$(( ${#films[@]} - 1 ))
    if [ "$last" -ge 0 ] && [ "${films[$last]}" = "$f" ]; then sels[$last]="${sels[$last]}+between(n\,$a\,$b)"
    else films+=("$f"); sels+=("between(n\,$a\,$b)"); fi
  done <<< "$plan"
  if [ "$LAND" != 1 ]; then
    log "kit $k: portrait film from ${#segs[@]} segment(s)"
    python3 "$repo/scripts/assemble_clip.py" film "$out/clip${k}_9x16.mp4" "${segs[@]}" >> "$LOG" 2>&1 || { log "kit $k: assembly failed"; exit 3; }
  fi
  if [ -n "$unmapped" ]; then
    log "kit $k: no measured landscape film for$unmapped — 16:9 not cut"
  else
    parts=()
    for i in "${!films[@]}"; do
      part="$out/clip${k}_16x9.mp4"; [ "${#films[@]}" -gt 1 ] && part="$out/.clip${k}_16x9_part$i.mp4"
      log "kit $k: 16:9 trim of $(basename "${films[$i]}") select=${sels[$i]}"
      ffmpeg -y -loglevel error -i "${films[$i]}" -vf "select='${sels[$i]}',setpts=N/FRAME_RATE/TB" -an \
        -c:v libx264 -pix_fmt yuv420p -crf 18 -movflags +faststart "$part" >> "$LOG" 2>&1 \
        || { log "kit $k: 16:9 trim failed"; exit 3; }
      parts+=("$part")
    done
    if [ "${#parts[@]}" -gt 1 ]; then
      lst="$out/.clip${k}_16x9_parts.txt"; : > "$lst"; for part in "${parts[@]}"; do printf "file '%s'\n" "$part" >> "$lst"; done
      log "kit $k: 16:9 join of ${#parts[@]} parts (two films, same encode, stream copy)"
      ffmpeg -y -loglevel error -f concat -safe 0 -i "$lst" -c copy -movflags +faststart "$out/clip${k}_16x9.mp4" >> "$LOG" 2>&1 \
        || { log "kit $k: 16:9 join failed"; exit 3; }
      rm -f "${parts[@]}" "$lst"
    fi
  fi
  for v in 9x16 16x9; do
    f="$out/clip${k}_$v.mp4"; [ -f "$f" ] || continue
    log "kit $k: $(basename "$f") $(ffprobe -v error -select_streams v:0 -show_entries stream=width,height,nb_frames -of csv=p=0 "$f") $(stat -f %z "$f") bytes"
  done
done
[ "$LAND" = 1 ] && log "RELEASE $REL LANDSCAPE CUTS COMPLETE" || log "RELEASE $REL COMPLETE"
exit 0
