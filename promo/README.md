# Grow Awareness — Urdu promo video ("ہر چھوٹا قدم، ایک بڑی کامیابی")

Editable Remotion (React + TypeScript) project for the 2 min 41 s campaign video, in two separately
composed layouts: vertical 9:16 (1080×1920) and landscape 16:9 (1920×1080), 30 fps, H.264.

## Layout
- `src/Main.tsx` — scene order and audio; `src/data/timeline.ts` — scene times (narration seconds) and the 1.5 s lead-in.
- `src/data/captions.ts` — Urdu subtitle cues (Whisper large-v3 transcript, corrected by hand, snapped to pauses).
- `src/scenes/Scenes.tsx` — the 12 scenes + end card; each one lays out differently for vertical and landscape.
- `src/components/` — phone mockup (real app captures, 3D tilt, scrolling), callouts, captions, backgrounds, original SVG figures.
- `src/Stills.tsx` — video cover, YouTube thumbnail, end card stills.
- `public/` — fonts (OFL), app screens, illustrations, audio.
- `capture/` — Flutter tests that render the real app screens and report with anonymised demo data.
- `audio-src/` — `compose.py` (original score + SFX), `mix.py` (final mix).
- `LICENSING.md` — licensing register and claims check. `QA.md` — what was checked.

## Rebuild
```bash
npm install
python3 audio-src/compose.py public/audio   # needs numpy + scipy
python3 audio-src/mix.py
node tools/make_srt.mjs
npm run render:vertical
npm run render:landscape
npx remotion still src/index.ts CoverVertical out/cover_9x16.png
npx remotion still src/index.ts Thumbnail out/youtube_thumbnail.png
npx remotion still src/index.ts EndCardLandscape out/end_card_16x9.png
npx remotion studio                          # edit / preview
```
Compositions `VerticalNoCaptions` / `LandscapeNoCaptions` render clean versions (use with the SRT).
`remotion.config.ts` points Remotion at the Chromium at `/opt/pw-browsers/chromium`; change it for another machine.

To re-capture app screens: copy `capture/*.dart` into `app/screenshot_test/` and run
`flutter test screenshot_test/promo_screens_test.dart --update-goldens`.
