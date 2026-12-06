# Evidence: contact-sheets-thumbnails

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check contact-sheets-thumbnails`.

## Checks

```yaml
checks:
  - name: sheet-made
    run: "sh code/make_fixture.sh /tmp/lp_s.mp4 && sh code/sheet.sh /tmp/lp_s.mp4 /tmp/lp_sheet.jpg 2.0 && test -s /tmp/lp_sheet-cut.jpg && echo ok"
    timeout: 120
    expect_stdout: "ok"
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:44 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 1.91 |
| 2026-12-04T00:19:41 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 1.82 |
| 2026-12-04T18:02:23 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 8.59 |
| 2026-12-04T18:02:31 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 8.16 |
| 2026-12-04T18:02:45 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 13.57 |
| 2026-12-04T18:19:13 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 2.05 |
| 2026-12-04T18:19:16 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 3.14 |
| 2026-12-04T18:19:19 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 2.96 |

