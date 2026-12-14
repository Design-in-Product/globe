#!/bin/bash
# Clean a voice memo for the clip voice-overs: usage  scripts/clean_voice.sh IN OUT
# Written 2026-12-13 after xian's clip 03 take 2 read "murky": measured, its energy sat in
# 80-300 Hz (proximity bass from a close phone mic) with the 1-6 kHz presence band 15-20 dB
# under it, a 32 dB noise floor and no reverb tail. The chain: high-pass 90 Hz, mild noise
# reduction, -5 dB around 200 Hz, +4 dB around 3 kHz, +2 dB above 6 kHz, gentle 2.5:1
# compression. Timing is untouched, so part placements from the raw take still hold.
set -euo pipefail
ffmpeg -v error -y -i "$1" -af "highpass=f=90:poles=2,afftdn=nr=10:nf=-45,equalizer=f=200:t=q:w=1.0:g=-5,equalizer=f=3000:t=q:w=1.2:g=4,highshelf=f=6000:g=2,acompressor=threshold=-22dB:ratio=2.5:attack=8:release=120:makeup=2" -c:a aac -b:a 192k "$2"
