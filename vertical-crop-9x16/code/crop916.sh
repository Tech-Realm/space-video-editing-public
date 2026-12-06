#!/bin/sh
# 9:16 from 16:9: crop the real picture area first (optional y offset/height for letterboxed sources), then centre crop + scale.
# usage: crop916.sh in.mp4 out.mp4 [x_offset_px]
set -e
X="${3:-(iw-ih*9/16)/2}"
ffmpeg -hide_banner -v error -y -i "$1" -vf "crop=ih*9/16:ih:$X:0,scale=1080:1920:flags=lanczos" -c:a copy "$2"
ffprobe -v error -select_streams v -show_entries stream=width,height -of csv=p=0 "$2"
