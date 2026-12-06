# Evidence: loudness-master

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check loudness-master`.

## Checks

```yaml
checks:
  - name: master-hits-target
    run: "sh code/make_fixture.sh /tmp/lp_fx.mp4 && sh code/master.sh /tmp/lp_fx.mp4 /tmp/lp_fx_m.mp4 && sh code/measure.sh /tmp/lp_fx_m.mp4 | python3 -c \"import sys; v=float(sys.stdin.read()); print('OK' if abs(v+14)<=1.0 else 'BAD %s'%v)\""
    timeout: 120
    expect_stdout: "OK"
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:51 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 2.14 |
| 2026-12-04T00:19:50 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 2.93 |
| 2026-12-04T18:02:52 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 20.21 |
| 2026-12-04T18:03:10 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 18.29 |
| 2026-12-04T18:03:27 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 17.52 |
| 2026-12-04T18:19:23 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 3.99 |
| 2026-12-04T18:19:28 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 5.25 |
| 2026-12-04T18:19:33 | ffmpeg-local | default | darwin-a8f040c2 | PASS | 4.63 |

