# Evidence: vertical-crop-9x16

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check vertical-crop-9x16`.

## Checks

```yaml
checks:
  - name: crop-dims
    run: "sh code/make_fixture.sh /tmp/lp_c.mp4 && sh code/crop916.sh /tmp/lp_c.mp4 /tmp/lp_c916.mp4"
    timeout: 120
    expect_stdout: "1080,1920"
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:55 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 2.67 |
| 2026-12-04T00:19:55 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 3.26 |
| 2026-12-04T18:02:52 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 19.11 |
| 2026-12-04T18:03:11 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 19.09 |
| 2026-12-04T18:03:28 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 16.82 |
| 2026-12-04T18:14:30 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 17.01 |
| 2026-12-04T18:14:51 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 20.71 |
| 2026-12-04T18:15:10 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 19.14 |

