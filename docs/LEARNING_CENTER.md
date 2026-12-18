# Grow Together — Therapy & Learning

Grow Together is the parent learning centre in Grow Awareness (from version 1.3.0). It replaces the Learn tab. The original autism and neurodiversity articles are still there, under **About autism & neurodiversity**, and the credits stay at the bottom of the tab.

> **Release dependency.** No lesson has been reviewed by a clinician yet. Every lesson carries `review.status: pending_clinical_review`, and the app shows "Not yet reviewed by a clinician" on every lesson. Do not describe this content as clinically approved in the store listing, in marketing or in the app until the review in [Approvals still needed](#approvals-still-needed) is done.

## What parents get

| Area | Interface name | Clinical name | Content |
| --- | --- | --- | --- |
| BT | Behaviour & connection | Behaviour therapy (BT) | 6 guides, 12 videos (4 in Urdu) |
| OT | Everyday skills & play | Occupational therapy (OT) | 5 guides, 11 videos (1 Hindi/Urdu) |
| ST | Communication & language | Speech & language therapy (ST) | 6 guides, 11 videos (1 Urdu, 1 Urdu/Hindi, 1 language not confirmed) |

- **Hub (Learn tab).** Search, "What would you like help with?" (six concerns written the way parents say them), the three areas, an optional age group for suggestions, continue watching, recently viewed, saved and progress, the autism articles, the lesson text language switch, the disclaimer and the credits.
- **Area screen.** Header with the area's illustration and colour, quick filters (all, guides, videos, Urdu videos, English videos), lessons grouped by topic, written guides first.
- **Lesson screen.**
  - Video lessons: a local poster with a Play button, our own summary, the review notice, an "About this video" card (organisation, credential, YouTube's original title and channel, spoken language and how sure we are of it), related lessons, sources and attribution, and **Open in YouTube** and **Mark as done** buttons.
  - Activity guides: What you will learn, What you need, How to try it (numbered), What to notice, Helpful changes, When to ask a professional, a safety note, the "Parents can try this at home" label, sources and attribution.
- **Search and filters.** Free text across English and Urdu titles, summaries, topics, skills, organisations and channels. Filters: area, concern, age, type (guide or video), saved only, and video language.
- **Saved and My learning.** Saved lessons, progress per area, continue watching (resumes where the video stopped), finished lessons and recently viewed. Everything is stored on the device with no account.

## Safety and clinical framing

- **Neurodiversity-affirming.** No punishment, smacking, shaming, time-outs used as punishment, aversives, restraint, forced eye contact or forced touch. Where these come up, it is only to advise against them. A test (`content never promises cures…`) fails the build if the catalog says "cure", "guaranteed" or "ilaj", or mentions punishment outside a warning.
- **Home activities only.** Every guide is marked `supervision: home`. Techniques that need a trained professional, such as weighted vests or blankets, brushing protocols, tight wrapping, structured ABA programmes and feeding therapy, are named only as "do not use without a qualified therapist".
- **Not prescribed from screening.** The age group is chosen by the parent and labelled "not taken from screening results". Screening results never pick or rank lessons.
- **When to seek help.** Each guide ends with signs that mean "talk to a professional". Several videos are about early assessment.
- **Disclaimer.** It appears on the hub and on each area screen, and every lesson repeats the review notice.

## Video playback and privacy

- Videos use YouTube's **official IFrame player** (`youtube_player_iframe` 6.0.2 on `webview_flutter`) in **privacy-enhanced mode** (`youtube-nocookie.com`), with related videos limited to the same channel, annotations off and inline playback.
- **Nothing is requested from YouTube until the parent presses Play.** Lists and posters use the app's own illustrations, not YouTube thumbnails.
- Before the player starts, the app looks up the YouTube host. If the lookup fails, the parent sees "You seem to be offline" and **Try again**. If YouTube reports that a video cannot be embedded or was removed, the parent sees "This video can't play here" and can use **Open in YouTube**, which opens the YouTube app or a browser through `url_launcher`.
- Position is saved about every 5 seconds. A finished video is marked done and its position is cleared.
- Android declares `INTERNET` and a `<queries>` entry for https VIEW intents. iOS needs no extra keys: https links need no `LSApplicationQueriesSchemes`.
- Screening still uses no network. `PRIVACY.md` and the Play listing's data-safety section were updated to cover the video embed.

## Languages

- **Interface:** all 7 languages. The 96 Grow Together strings are in `app/tool/learning/ui_strings.py`, which merges them into the ARB files. English and Urdu were written for the app. **Arabic, Hindi, Pashto, Punjabi and Sindhi are draft translations that need review by native speakers.**
- **Lesson text:** English and Urdu only. The parent switches between them with **Lesson text**. The default is Urdu for the Urdu interface and English for the others; the hub explains this to users of the other five languages. Lesson text is drawn in its own font and direction (`ContentScope`), so Urdu stays right-to-left and in Nastaliq inside an English interface, and English stays left-to-right inside an RTL one.
- **Video audio** is a separate fact, shown on every video and filterable, so the interface language never claims what a video's audio is.
- The Urdu lesson text was written by the app team and **has not been reviewed by a second Urdu speaker or a clinician**.

## Content pipeline

The catalog is a versioned local JSON asset. No URL is written in a widget.

```
app/tool/learning/
  base.py           references, areas, topics, concerns, ages
  guides_bt.py      written guides (English + Urdu)
  guides_ot.py
  guides_st.py
  videos.py         chosen videos: our titles, summaries, audio language, why chosen
  verified.json     YouTube oEmbed results (title, channel, status), 2026-12-18
  build.py          validates everything and writes assets/learning/catalog.json
  register.py       writes docs/CONTENT_REGISTER.md
  ui_strings.py     interface strings for the 7 languages
```

From `app/`:

```bash
python3 tool/learning/build.py assets/learning/catalog.json
```

```bash
python3 tool/learning/register.py
```

```bash
python3 tool/learning/ui_strings.py && flutter gen-l10n
```

`build.py` refuses to write the catalog if an id repeats, a topic, concern, age, skill or related lesson does not exist, a source is not https, a video id is malformed, a video failed its oEmbed check, or English or Urdu text is missing. `schemaVersion` is 1, and the app refuses a newer schema instead of misreading it. `contentVersion` (now `2026.12.1`) is shown at the bottom of the hub.

**To add a video:** check it with oEmbed (`https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v=<id>&format=json`: 200 means it exists and can be embedded), add the result to `verified.json`, add an entry to `videos.py` with a conservative summary in your own words, then rebuild, regenerate the register and run the tests.

**To remove a video** (for example, if it is taken down or a reviewer rejects it): delete it from `videos.py` and any `related` lists, rebuild and release. Until the new release ships, the app falls back to "This video can't play here" and Open in YouTube.

## Code

| File | What it holds |
| --- | --- |
| `lib/src/learning/catalog.dart` | Models, loader, `LessonFilter`, search |
| `lib/src/learning/progress.dart` | `LearningProgress`: saved, done, recent, positions, age group, lesson text language (SharedPreferences keys `learn.*`) |
| `lib/src/learning/services.dart` | `LearnServices`: online check, external links, player builder (all replaceable in tests), and the YouTube player wrapper |
| `lib/src/learning/screens_learn.dart` | Hub, area, lesson, video panel, browse, saved, My learning, autism articles, area colours and icons |

`AppState.loadCatalog()` loads the catalog on first use, so screening never waits for it. If loading fails, the hub shows an error with **Try again**. **Settings → Delete all saved data** also clears learning progress.

Area colours (BT violet `#65529E`, OT amber `#8A5A1C`, ST blue `#276A8A`) are separate from the result-zone colours and are never used to signal a result.

## Tests

`app/test/learning_test.dart` has 25 tests:

- **Catalog integrity:** unique ids, references, English and Urdu text, video id format, official URLs, coverage per area, the safety wording check, schema refusal.
- **Filters and search.**
- **Progress store:** including corrupt data.
- **Screens:**
  - Learn tab and credits; home card.
  - Area → guide → save and mark done.
  - Video: no load before play, offline then retry and resume, not embeddable then Open in YouTube, ending marks done.
  - Search and filters; concern tiles; saved and My learning, including empty states.
- **Layout and accessibility:** Urdu RTL with switching lesson language, Arabic interface with English text, large text without overflow, semantics labels and tap targets.

Goldens for the new screens are in `app/screenshot_test/goldens/*_1[2-9]_gt_*.png` (phone, 7 languages) and `goldens/tablet/`.

## Approvals still needed

| # | What | Who | Status |
| --- | --- | --- | --- |
| 1 | Clinical review of all 17 guides and 34 video selections, including safety notes and "when to seek help" (a paediatric OT, SLT and a developmental paediatrician or psychologist) | Clinical reviewer(s), for example under Dr. Azra's supervision | **Not done** |
| 2 | Watch each video end to end: content, duration, captions, ads or calls to action, and audio language (for example 13ZOxy8dbQA, whose spoken language is not confirmed) | Content reviewer | **Not done** |
| 3 | Review of the Urdu lesson text by a second Urdu speaker | Urdu reviewer | **Not done** |
| 4 | Native-speaker review of the Arabic, Hindi, Pashto, Punjabi and Sindhi interface strings | Translators | **Not done** |
| 5 | YouTube API Services Terms of Service and Developer Policies: confirm that embedding in this app is acceptable and keep the player unmodified (no overlays, no blocking ads) | Developer / app owner | **Not done** |
| 6 | Permission to feature organisations' videos where their own terms ask for it (for example NHS trusts, Hanen, Child Mind Institute); the app links and attributes but does not copy | App owner | **Not checked** |
| 7 | Play Console data-safety answer for the YouTube embed (see `store/PLAY_STORE_LISTING.md`) | App owner | **To decide at submission** |
| 8 | Recheck every video before each release (the oEmbed check is repeatable with the script described above) | Developer | Last done 2026-12-18 |

## Product maturity audit (v1.3.0)

| Area | Finding | Action in 1.3.0 | Still open |
| --- | --- | --- | --- |
| Clinical safety | Screening scoring still needs paediatric sign-off (unchanged). The new learning content is unreviewed. | Review notice on every lesson, disclaimer on the hub and area screens, safety notes on every guide, a wording test against "cure" and punishment | Approvals 1–3 above |
| Privacy | Adding video meant adding the network for the first time | Network used only after Play or a link tap; privacy-enhanced embed; no thumbnails; screening still offline; PRIVACY.md and data safety updated | Approval 7 |
| Reliability | External videos can disappear or block embedding | Offline and "can't play here" states with Open in YouTube; catalog rebuild drops removed videos; the catalog loads lazily and failures are recoverable | Re-check videos each release (approval 8) |
| Content operations | No way to update content without code changes | Versioned JSON catalog, build-time validation, generated content register | Remote content updates are not planned; content ships with app releases |
| Localisation | Five interface languages are machine/draft translations | Lesson text limited to English and Urdu and labelled as such; the lesson language can be chosen | Approvals 3–4 |
| Accessibility | — | Semantics labels on play and save, 48 dp targets (tested), large-text test, RTL and Nastaliq tested | Manual screen-reader pass on a device |
| UI regressions | Earlier answer-button layout bug | Fixed in 1.2.x; goldens now cover 14 new screens in 7 languages and on tablet | — |
| Builds | iOS cannot be built on the Linux CI used here | Android release APK built and permissions checked (INTERNET added; no media or storage permissions) | Build and test on macOS/Xcode (deployment target 13.0 matches the new plugins) |
