# contact-sheets-thumbnails

Review cuts without watching: contact sheets, cut strips, and per-reel cover thumbnails (own hero visual, never the same photo twice).

## Goal

Give the reviewer (person or agent) a one-image view of a cut, and make a distinct cover for every reel.

## Steps

1. Contact sheet: `code/sheet.sh in.mp4 sheet.jpg [cut_time]` (1 fps, 10x6; plus a 5-frame strip around a cut).
2. Cover thumbnail: mono kicker + thin serif title + one real hero visual from the reel + its own colour.
3. For face-led channels: the creator's own photo edited for effect (props, exaggerated reaction), never reused across covers.

## Edge cases

- Homebrew ffmpeg may lack drawtext: put title text in the design tool, not ffmpeg.

## Don'ts

- Don't reuse the same photo on every cover.
