# Evidence: captions

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check captions`.

## Checks

```yaml
checks:
  - name: cut-aware-srt
    run: "python3 code/captions.py outcome/fixtures/words.json outcome/fixtures/cuts.txt /tmp/lp_caps.srt && python3 -c \"import re;t=open('/tmp/lp_caps.srt').read();print('blocks',len(re.findall('-->',t)))\""
    expect_regex: "blocks [3-9]"
rubric:
  - "Captions never change size."
  - "Inside safe zone in every shot."
  - "Whisper on the final mix matches the script."
```

## Version 1.0.0: 8 of 8 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:42 | whisper-local | default | darwin-a8f040c2 | PASS | 0.05 |
| 2026-12-04T00:19:39 | whisper-local | default | darwin-a8f040c2 | PASS | 0.06 |
| 2026-12-04T18:02:14 | whisper-local | default | darwin-a8f040c2 | PASS | 0.17 |
| 2026-12-04T18:02:14 | whisper-local | default | darwin-a8f040c2 | PASS | 0.12 |
| 2026-12-04T18:02:14 | whisper-local | default | darwin-a8f040c2 | PASS | 0.1 |
| 2026-12-04T18:19:10 | whisper-local | default | darwin-a8f040c2 | PASS | 0.07 |
| 2026-12-04T18:19:10 | whisper-local | default | darwin-a8f040c2 | PASS | 0.07 |
| 2026-12-04T18:19:10 | whisper-local | default | darwin-a8f040c2 | PASS | 0.09 |

## Inputs (fixtures)

- `outcome/fixtures/cuts.txt`
- `outcome/fixtures/words.json`

