#!/bin/sh
# Delivery variants from a 1080x1920 master: -u3 (<3 MB preview, 540x960 two-pass) and -wa (<=16 MB WhatsApp copy).
# usage: variants.sh master.mp4 outdir
set -e
M="$1"; D="${2:-.}"; B=$(basename "$M" .mp4)
cd "$D"
ffmpeg -hide_banner -v error -y -i "$M" -vf scale=540:960 -c:v libx264 -b:v 350k -pass 1 -passlogfile /tmp/lp2p -an -f mp4 /dev/null
ffmpeg -hide_banner -v error -y -i "$M" -vf scale=540:960 -c:v libx264 -b:v 350k -pass 2 -passlogfile /tmp/lp2p -c:a aac -b:a 64k -movflags +faststart "${B}-u3.mp4"
ffmpeg -hide_banner -v error -y -i "$M" -c:v libx264 -crf 26 -preset medium -c:a aac -b:a 128k -movflags +faststart "${B}-wa.mp4"
ls -l "${B}-u3.mp4" "${B}-wa.mp4" | awk '{print $5, $NF}'
