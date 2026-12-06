# Evidence: delivery-variants

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check delivery-variants`.

## Checks

```yaml
checks:
  - name: variants-sizes
    run: "sh code/make_fixture.sh /tmp/lp_v.mp4 && ffmpeg -v error -y -i /tmp/lp_v.mp4 -vf scale=1080:1920 -c:a copy /tmp/lp_v916.mp4 && sh code/variants.sh /tmp/lp_v916.mp4 /tmp | python3 -c \"import sys; s=[int(l.split()[0]) for l in sys.stdin]; print('OK' if s[0]<3e6 and s[1]<16e6 else 'BAD')\""
    timeout: 180
    expect_stdout: "OK"
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:49 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 5.11 |
| 2026-12-04T00:19:47 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 6.03 |
| 2026-12-04T18:02:37 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 22.47 |
| 2026-12-04T18:03:11 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 33.82 |
| 2026-12-04T18:03:33 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 22.19 |
| 2026-12-04T18:19:20 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 7.57 |
| 2026-12-04T18:19:28 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 8.4 |
| 2026-12-04T18:19:37 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 8.55 |

