#!/bin/sh
# Contact sheet (1 frame/s, 10x6 grid) and a 5-frame strip around a cut time.
# usage: sheet.sh in.mp4 out.jpg [cut_time_s]
set -e
N=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$1" | python3 -c "import sys,math; print(max(1,min(60,math.ceil(float(sys.stdin.read())))))")
C=$(( N < 10 ? N : 10 )); R=$(( (N + C - 1) / C ))
ffmpeg -hide_banner -v error -y -i "$1" -vf "fps=1,scale=270:-1,tile=${C}x${R}" -frames:v 1 -update 1 "$2"
if [ -n "$3" ]; then ffmpeg -hide_banner -v error -y -ss "$(python3 -c "print(max(0,$3-0.07))")" -i "$1" -vf "select='lt(n\\,5)',scale=270:-1,tile=5x1" -frames:v 1 -update 1 "${2%.jpg}-cut.jpg"; fi
echo done
