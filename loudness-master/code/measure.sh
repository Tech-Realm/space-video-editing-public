#!/bin/sh
# Print integrated loudness (LUFS) of a file.
ffmpeg -hide_banner -nostats -i "$1" -af ebur128=peak=true -f null - 2>&1 | awk '/I:/{v=$2} END{print v}'
