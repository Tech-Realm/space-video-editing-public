#!/usr/bin/env python3
"""Word timings (faster-whisper/Groq verbose_json words) -> cut-aware SRT with 2-5 words per line.
usage: captions.py words.json cuts.txt out.srt [max_words]
words.json: [{"word": "Hi", "start": 0.1, "end": 0.3}, ...]; cuts.txt: picture-cut times in seconds, one per line."""
import json, sys
words = json.load(open(sys.argv[1])); cuts = [float(x) for x in open(sys.argv[2]).read().split()]
out = sys.argv[3]; mx = int(sys.argv[4]) if len(sys.argv) > 4 else 5
def ts(t):
    ms = int(round(t * 1000)); return "%02d:%02d:%02d,%03d" % (ms // 3600000, ms // 60000 % 60, ms // 1000 % 60, ms % 1000)
groups, cur = [], []
for w in words:
    crosses = cur and any(cur[0]["start"] < c <= w["start"] for c in cuts)
    if cur and (len(cur) >= mx or crosses or w["word"][:1].isupper() and cur[-1]["word"][-1:] in ".?!"):
        groups.append(cur); cur = []
    cur.append(w)
if cur: groups.append(cur)
blocks = []
for g in groups:
    s, e = g[0]["start"], g[-1]["end"]
    for c in cuts:
        if s < c < e: e = c  # a line ending just after a cut ends at the cut
    if blocks and e - s < 0.5:  # no block shorter than 0.5 s: merge into previous
        ps, pe, pt = blocks[-1]; blocks[-1] = (ps, e, pt + " " + " ".join(x["word"] for x in g)); continue
    blocks.append((s, e, " ".join(x["word"] for x in g)))
with open(out, "w") as f:
    for i, (s, e, t) in enumerate(blocks, 1):
        f.write("%d\n%s --> %s\n%s\n\n" % (i, ts(s), ts(e), t))
print("OK %d blocks" % len(blocks))
