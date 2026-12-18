# Grow Awareness: Child Development Check (Flutter)

A parent-filled developmental and autism-signs **screening aid** (not a diagnostic tool) for children aged 12 months to 7+ years. It works fully offline, and all data stays on the device.

- Package / bundle ID: `com.sadacode.growawareness` (Android and iOS). Display name: **Grow Awareness**.
- Built with Flutter 3.38.10 (Dart 3.10.9), Material 3.

## Content
- `assets/questionnaire/questionnaire.json` is generated from `/workspace/autism-app/questionnaire-v1.json` with `python3 tool/build_questionnaire.py`. Changes are listed in `/workspace/autism-app/questionnaire-changes-v2.md`.
- Content translations live in `assets/questionnaire/i18n/<lang>.json`, keyed by the English text. Urdu is merged from `tool/ur_parts/*.json` and `tool/ur_extra.json` with `python3 tool/merge_ur.py`. Re-run that script after the questionnaire changes, then add any strings it reports as missing.
- UI strings are in `lib/l10n/app_<lang>.arb` (gen-l10n).

## Languages
| Language | UI | Questions | Quality |
|---|---|---|---|
| English | yes | yes | source |
| Urdu (اردو) | yes | yes, all | hand-written, simple parent Urdu. Still needs review by a native-speaking clinician |
| Arabic | complete (MT) | yes | **machine translation: needs native review** |
| Hindi, Pashto, Sindhi, Punjabi (Shahmukhi) | complete (MT) — all 132 UI strings + 289 content strings | yes (ps, sd, pa) | **machine translation: needs native review** |

The language picker only lists languages that have a UI ARB file, so a screen never mixes languages. Machine translations were produced by `tool/machine_translate.py`.

## Design, logo and illustrations
Tokens, theme and shared widgets are in `lib/src/design/` (see `../docs/DESIGN_SYSTEM.md`).
The mark, icon and illustrations are SVG sources in `design/`. To change them, edit the SVG, render it with
`node tool/svg2png.js <in.svg> <out.png> <width> <height>` (Playwright/Chromium) into `assets/`, then run
`dart run flutter_launcher_icons` to regenerate the Android and iOS icons.

## Scoring
See `lib/src/scoring.dart` (pure Dart, driven by the JSON `scoring` block and the per-group bands). Tests are in `test/scoring_test.dart`.

## Tests and screenshots
```
flutter test                                    # scoring, storage, PDF (en + ur; writes ../sample-reports)
flutter test --update-goldens screenshot_test/  # renders screens to screenshot_test/goldens/
# all languages: --dart-define=SHOT_LANGS=en,ur,ar,hi,ps,pa,sd   iPad size: --dart-define=SHOT_DEVICE=tablet
```

## PDF reports
`lib/src/report_pdf.dart`. English uses vector text. Other languages are typeset with Flutter's own text engine (correct Nastaliq, Naskh and Devanagari shaping) and embedded as high-resolution images.
- Android: the report is saved to `Download/GrowAwareness/` through MediaStore (no permission needed).
- iOS: the report is saved to the app's Documents folder, which shows in the Files app.

## v1.0.1: text spacing and smaller APK

- **Line heights per script** (AppLanguage.lineHeight, applied to the whole theme and the PDF): Nastaliq (Urdu, Punjabi) 2.7, Naskh (Arabic, Pashto, Sindhi) 1.85, Devanagari 1.6, Latin 1.35, with even leading.
- **Nastaliq font metrics:** tool/subset_fonts.py changes the bundled NotoNastaliqUrdu to 1.6 em above and 1.2 em below the baseline. The original font reserves only 0.6 em below the line, but its glyphs reach 1.38 em, which made lines overlap.
- **Font subsetting:** originals are in /workspace/autism-app/fonts-src. Run python3 tool/subset_fonts.py to subset them to the Unicode ranges each language needs; all OpenType layout features are kept so shaping still works. Amiri Bold was unused and is removed.
- **Build:** flutter build apk --release --split-per-abi. The arm64-v8a APK is about 21.8 MB and the armeabi-v7a APK about 19.9 MB.
- **Screenshots for other languages:** flutter test --update-goldens screenshot_test/ --dart-define=SHOT_LANGS=en,ur,ar,hi,ps,pa,sd
