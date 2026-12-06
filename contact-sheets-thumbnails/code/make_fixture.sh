#!/bin/sh
# Make a 6 s 1920x1080 test clip with a -30 dBFS-ish tone (no real media needed).
ffmpeg -hide_banner -v error -y -f lavfi -i testsrc2=s=1920x1080:r=30:d=6 -f lavfi -i "sine=f=440:d=6,volume=0.05" -shortest -c:v libx264 -pix_fmt yuv420p -c:a aac "${1:-/tmp/lp_fixture.mp4}"
