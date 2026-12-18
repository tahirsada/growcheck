# QA summary — Grow Awareness Urdu promo

| Check | Result |
|---|---|
| Output | `GrowAwareness_Urdu_9x16.mp4` 1080×1920 and `GrowAwareness_Urdu_16x9.mp4` 1920×1080, H.264 yuv420p (CRF 18), 30 fps, AAC 48 kHz stereo, 161.5 s |
| Narration | Supplied file used as-is: not cut, stretched or replaced, no other voice added. It starts after a 1.5 s music lead-in. |
| End card | Starts at 149.4 s and holds 5.4 s past the last word (154.6 s narration + 1.5 s lead-in) |
| Loudness | Integrated −13.9 LUFS, LRA 4.5 LU, true peak −1.2 dBTP (EBU R128 measurement of the rendered MP4). No clipping. |
| Music under voice | Sidechain-compressed (ratio 6:1, 900 ms release) so the voice stays on top |
| Subtitles | 48 cues. Burned in with Noto Nastaliq Urdu, also in `GrowAwareness_Urdu.srt` (UTF-8 BOM, video timing). Text comes from a Whisper large-v3 transcript, corrected by hand. Cue edges are snapped to pauses (ffmpeg silencedetect). Burned captions are hidden only where the same words are set full-screen (disclaimer card, closing tagline and end card); the SRT covers everything. |
| Urdu rendering | Every Urdu string is set in Noto Nastaliq Urdu with real shaping (Chromium HarfBuzz). Arabic, Pashto and Sindhi chips use Noto Naskh Arabic; Hindi uses Noto Sans Devanagari. No tofu found in the frames checked. |
| App screens | All renders of the real v1.3.0 UI with anonymised demo data (Sana / Ayaan). The donor name from the sample data does not appear anywhere in the video or the report page. |
| Caption flicker (fixed in v2) | Reported after the first delivery. Two causes: (1) between almost every pair of lines (43 of 47 gaps under 1 s) the caption box faded out and back in and changed width; (2) with 4 parallel render tabs, Chromium's software raster fell behind, so some frames were captured with unpainted tiles (box or text blank or half-drawn). Fixes: the box now stays fixed in place through a run of lines and only the words cross-fade; fonts are registered once; rendering uses 1 tab (`remotion.config.ts`). Checked by a script that measures the caption box and text in every frame where a caption should be fully visible: vertical 3467 frames, 0 bad (the old render: most frames failed). |
| Visual review | Contact sheets checked every 4 s for both layouts, plus close-ups of captions, titles and the end card. Fixed during review: black phone screens (GPU memory from huge textures; screens are now pre-scaled and the 3D compositing removed), Nastaliq lines colliding, landscape phones cropped, report page off-frame, hearts over a face, the "7+" bidi glitch, a caption-safe area for the feature cards, and the phone missing from the cover and thumbnail. |
| Claims | See LICENSING.md, "Claims checked against the app". The disclaimer is full-screen for about 12 s and repeated on the end card. Offline screening is kept separate from online videos. |
| Known limits | No live-action or stock footage was available, so scenes are motion graphics with original illustrations. Music is synthesised (piano, pads, strings), not recorded by musicians. App screens are renders from the test renderer, not device screen recordings. No store badges or QR codes, because the listings are not public. Clinical review of the content is still pending. |
| Minor | In the library scene, the tall Nastaliq stroke of "سیکھیں" just touches the language pills above it. |
