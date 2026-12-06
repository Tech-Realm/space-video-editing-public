# vertical-crop-9x16

Reframe 16:9 footage to 1080x1920 for Reels/TikTok: crop the real picture first, centre or offset crop, note any upscale.

## Goal

Get clean 9:16 shots from landscape sources without letterbox or soft upscales going unnoticed.

## Steps

1. Find the real picture area (letterboxed sources, e.g. 1920x896 starting 92 px down) and crop it first.
2. Centre (or subject-offset) crop to ih*9/16 then scale to 1080x1920: `code/crop916.sh in out [x]`.
3. Note when the crop is upscaled (x1.78 from 1080p) in NOTES.md; prefer 4K sources for vertical.
4. Keep text inside the Meta safe zone (x 65-1015, y 269-1248).

## Edge cases

- Faces near the frame edge need a manual x offset per shot.

## Don'ts

- Don't stretch; always crop.
