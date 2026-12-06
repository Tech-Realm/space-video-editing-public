# Evidence: broll-and-licensing

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check broll-and-licensing`.

## Checks

```yaml
checks:
  - name: licence-log
    run: "python3 code/licence_log.py /tmp/lp_notes.md https://example.com/clip 'Pexels License' /tmp/snap.png"
    expect_stdout: "logged"
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:42 | manual | default | darwin-a8f040c2 | PASS | 0.03 |
| 2026-12-04T00:19:39 | manual | default | darwin-a8f040c2 | PASS | 0.04 |
| 2026-12-04T18:02:14 | manual | default | darwin-a8f040c2 | PASS | 0.1 |
| 2026-12-04T18:02:14 | manual | default | darwin-a8f040c2 | PASS | 0.05 |
| 2026-12-04T18:02:14 | manual | default | darwin-a8f040c2 | PASS | 0.06 |
| 2026-12-04T18:19:10 | manual | default | darwin-a8f040c2 | PASS | 0.03 |
| 2026-12-04T18:19:10 | manual | default | darwin-a8f040c2 | PASS | 0.03 |
| 2026-12-04T18:19:10 | manual | default | darwin-a8f040c2 | PASS | 0.03 |

