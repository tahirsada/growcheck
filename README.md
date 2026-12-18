# Grow Awareness

**Grow Awareness** is a Flutter app (Android and iOS) that helps parents check their child's development and spot early signs of autism. Parents answer a short, age-based questionnaire and get a colour-coded result and a PDF report they can take to a doctor.

> **Grow Awareness is a screening aid, not a diagnostic tool.** A result is a prompt to talk to a paediatrician, never a diagnosis. The scoring still needs sign-off from a paediatrician or developmental paediatrician before public release.

## Features

- **Age-based questionnaires** for 7 age groups, from 12 months to 7+ years, with 5 sections each (background, general health, milestones, autism signs and parent concerns).
- **Colour-coded result**: Green, Grey, Orange or Red, plus red-flag messages (for example, loss of skills).
- **PDF report** that parents can save and share. Android saves it to `Download/GrowAwareness/`; iOS saves it to the app's Documents folder (visible in the Files app).
- **7 languages**: English, Urdu, Arabic, Hindi, Pashto, Sindhi and Punjabi (Shahmukhi), with fonts that shape Nastaliq, Naskh and Devanagari correctly.
- **Grow Together — Therapy & Learning**: a parent learning centre for Behaviour & connection (BT), Everyday skills & play (OT) and Communication & language (ST). It has 17 written home-activity guides in English and Urdu and 34 verified educational videos from organisations such as the NHS, the Hanen Centre, Aga Khan University and the Child Mind Institute. It also has search, filters, saved lessons and progress, all kept on the device. See [`docs/LEARNING_CENTER.md`](docs/LEARNING_CENTER.md) and the [content register](docs/CONTENT_REGISTER.md). **Clinical review of this content is still pending.**
- **Private**: no account; screening works offline and all data stays on the phone. The only network use is a Grow Together video, which plays from YouTube's privacy-enhanced player when the parent presses play.
- **History**: saved screenings per child, and unfinished drafts that can be resumed.
- **Calm, accessible design**: a one-time onboarding, bottom navigation (Home, History, Learn, Settings), large answer targets, text size, reduce motion and one-question-at-a-time modes. See [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md).

## Repository layout

| Folder | What is in it |
|---|---|
| [`app/`](app/) | The Flutter app: source code (`lib/`), assets, Android and iOS projects, tests and helper scripts (`tool/`). See [`app/README.md`](app/README.md) for details. |
| [`docs/`](docs/) | The research brief, questionnaire changes (v2), the UI/UX audit, the design system, the Grow Together learning centre and its content register. |
| [`build-scripts/`](build-scripts/) | Python scripts that turned the original questionnaire text into JSON and a Word document. |

## Getting started

You need **Flutter 3.38.10** (Dart 3.10.9).

```bash
cd app
flutter pub get
flutter run
```

### Tests

```bash
cd app
flutter test                    # scoring, storage, PDF report and Grow Together tests
flutter test screenshot_test/   # golden screenshot tests (English and Urdu)
```

To render screenshots for every language:

```bash
flutter test --update-goldens screenshot_test/ --dart-define=SHOT_LANGS=en,ur,ar,hi,ps,pa,sd
```

### Release build (Android)

```bash
flutter build apk --release --split-per-abi
```

For Google Play, build a signed bundle with `flutter build appbundle --release`. Release builds use your upload key when `app/android/key.properties` exists, and fall back to the debug key otherwise. The steps are in [`store/PLAY_STORE_LISTING.md`](store/PLAY_STORE_LISTING.md#6-release). Privacy policy: [`PRIVACY.md`](PRIVACY.md).

## Translations

- English is the source text. Urdu was written by hand.
- Arabic, Hindi, Pashto, Sindhi and Punjabi are **machine translations** and need review by native speakers before release.
- Grow Together lesson text is in English and Urdu only. Its interface strings are in all 7 languages (draft translations except English and Urdu).

## Project details

- App ID: `com.sadacode.growawareness` (Android and iOS)
- Version: 1.3.0 (build 8)
