# delivery-variants

Make the standard delivery files from a master: a <3 MB Upwork preview (540x960 two-pass) and a <=16 MB WhatsApp copy, with size checks.

## Goal

Produce link-friendly and chat-friendly variants that respect each channel's size limit.

## Steps

1. Upwork rooms: send a link plus at most a <=3 MB preview (`-u3`).
2. WhatsApp: `-wa` file <= 16 MB (ideally <= 14.5 MB); grain/rain footage needs CRF 27.
3. Run `code/variants.sh master.mp4 outdir` and confirm sizes.
4. Full masters stay local unless hosted on our delivery domain.

## Edge cases

- Real Upwork attachment limit is ~3 MB, not 7.
- Re-check TP after low-bitrate AAC.

## Don'ts

- Don't send raw project files to clients; only finished deliverables.
- Don't host client work on personal domains.
