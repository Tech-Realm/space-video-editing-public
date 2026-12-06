<!-- lp:generated:start -->
# Video editing (public packs): pack index

Space `video-editing-public` · category video-media · visibility public-approved · owner waleed

## video-media

### broll-and-licensing 1.0.0

Source b-roll and music legally: Pexels video, Pixabay music (skip AI-tagged), licence snapshot recorded in NOTES.md, own-footage library first.

Goal: Fill b-roll and music with assets whose licence is recorded and safe for client ads.

- path: `broll-and-licensing/`
- keys: none
- tools: none
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via manual · reliability 8/8

### captions 1.0.0

Captions that pass client review: word-timed, cut-aware, one position/style/size, 2-5 words per line, inside the 9:16 safe zone; SRT from Whisper word timings.

Goal: Deliver captions that are word-for-word, never cross a picture cut, never flash (<0.5 s), and sit in one fixed safe position.

- path: `captions/`
- keys: GROQ_API_KEY
- tools: python3
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via whisper-local · reliability 8/8

### contact-sheets-thumbnails 1.0.0

Review cuts without watching: contact sheets, cut strips, and per-reel cover thumbnails (own hero visual, never the same photo twice).

Goal: Give the reviewer (person or agent) a one-image view of a cut, and make a distinct cover for every reel.

- path: `contact-sheets-thumbnails/`
- keys: none
- tools: ffmpeg, python3
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via ffmpeg-local · reliability 8/8

### delivery-variants 1.0.0

Make the standard delivery files from a master: a <3 MB Upwork preview (540x960 two-pass) and a <=16 MB WhatsApp copy, with size checks.

Goal: Produce link-friendly and chat-friendly variants that respect each channel's size limit.

- path: `delivery-variants/`
- keys: none
- tools: ffmpeg
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via ffmpeg-local · reliability 8/8

### loudness-master 1.0.0

Master a cut to -14 LUFS / -1.5 dBTP (Reels/TikTok) with a limiter + two-pass linear loudnorm, and prove it by measurement.

Goal: Every delivered video measures -14 +/- 0.5 LUFS integrated and true peak <= -1.5 dBTP.

- path: `loudness-master/`
- keys: none
- tools: ffmpeg, python3
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via ffmpeg-local · reliability 8/8

### vertical-crop-9x16 1.0.0

Reframe 16:9 footage to 1080x1920 for Reels/TikTok: crop the real picture first, centre or offset crop, note any upscale.

Goal: Get clean 9:16 shots from landscape sources without letterbox or soft upscales going unnoticed.

- path: `vertical-crop-9x16/`
- keys: none
- tools: ffmpeg
- tested with: claude-opus-4, gpt-5
- checks: L2 test-verified · 1/1 via ffmpeg-local · reliability 8/8
<!-- lp:generated:end -->
