# loudness-master

Master a cut to -14 LUFS / -1.5 dBTP (Reels/TikTok) with a limiter + two-pass linear loudnorm, and prove it by measurement.

## Goal

Every delivered video measures -14 +/- 0.5 LUFS integrated and true peak <= -1.5 dBTP.

## Steps

1. Measure the mix: `code/measure.sh in.mp4`.
2. Master: `code/master.sh in.mp4 out.mp4` (limiter first, then two-pass linear loudnorm).
3. Re-measure; if loudnorm fell into dynamic mode (sparse music), raise the limiter input or master per section.
4. Cinematic pieces may sit at -15 to -17 LUFS by taste; state it in the handover.
5. Write LUFS and TP in the delivery note, plus 'not listened to; play once on a phone' if no human listened.

## Edge cases

- Low-bitrate AAC previews can push TP above -1 dBTP: re-run the limiter after encoding.
- Video is stream-copied; only audio is re-encoded.

## Don'ts

- Don't normalize per clip and call it mastered; master the final mix.
- Don't claim it was auditioned if nobody listened.
