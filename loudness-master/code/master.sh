#!/bin/sh
# Two-pass loudness master for Reels/TikTok: limiter first, then linear loudnorm to -14 LUFS / -1.5 dBTP.
# usage: master.sh in.mp4 out.mp4 [I] [TP]
set -e
IN="$1"; OUT="$2"; I="${3:--14}"; TP="${4:--1.5}"
LIM="alimiter=limit=0.82:attack=3:release=60:level=disabled"
J=$(ffmpeg -hide_banner -nostats -i "$IN" -af "$LIM,loudnorm=I=$I:TP=$TP:LRA=9:print_format=json" -f null - 2>&1 | sed -n '/^{/,/^}/p')
g() { echo "$J" | python3 -c "import sys,json; print(json.load(sys.stdin)['$1'])"; }
ffmpeg -hide_banner -v error -y -i "$IN" -map 0:v? -map 0:a -c:v copy \
  -af "$LIM,loudnorm=I=$I:TP=$TP:LRA=9:measured_I=$(g input_i):measured_TP=$(g input_tp):measured_LRA=$(g input_lra):measured_thresh=$(g input_thresh):offset=$(g target_offset):linear=true" \
  -c:a aac -b:a 256k -ar 48000 -movflags +faststart "$OUT"
