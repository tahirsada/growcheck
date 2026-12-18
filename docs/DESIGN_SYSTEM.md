# Grow Awareness design system

Everything visual lives in `app/lib/src/design/`, and screens only compose it.

| File | What it holds |
|---|---|
| `tokens.dart` | `AppColors`, `Space`, `Radii`, `Elevations`, `IconSizes`, `Motion`, `kTouchTarget` |
| `theme.dart` | `buildTheme(language)` (Material 3 theme) and `context.type` (named text roles) |
| `components.dart` | Shared widgets (below) |

## Colour

| Token | Hex | Use |
|---|---|---|
| `primary` | #176D60 | Primary buttons, selected states, progress |
| `deep` | #174E48 | Headings, hero text |
| `sage` | #82B69A | Secondary accents, bullets |
| `mint` / `mintSoft` | #DCEFE8 / #EAF5F0 | Hero panels, icon badges, info banners |
| `background` | #F3F8F6 | Screen background |
| `surface` | #FFFFFF | Cards |
| `accent` / `accentSoft` | #E3AD64 / #FBF1E2 | Warm highlights, disclaimers, learn teaser |
| `text` / `textMuted` | #203E39 / #647D76 | Body and secondary text |

Result zones (`zones.dart`: Green #3F7F5A, Grey #66717C, Orange #A9622A, Red #A6463F) are **clinical colours**. They appear only where a result is shown: the result card's top band, zone badges, the zone scale, history tiles and progress points. They are never used for decoration.

## Type roles (`context.type`)

`hero`, `title` (screen title), `section`, `cardTitle`, `question`, `body`, `bodyStrong`, `button`, `label`, `caption` and `disclaimer`.

- English uses **DM Serif Display** for `hero` and `title`, and Noto Sans for everything else.
- Urdu and Punjabi (Nastaliq), Arabic, Pashto and Sindhi (Naskh), and Hindi (Devanagari) use their own fonts and line heights for every role. There is no Latin serif in those scripts.

## Spacing, radius and motion

- Spacing: 4, 8, 12, 16, 24, 32, 48. Page padding is 20.
- Radius: 10, 14 (buttons, inputs, answers), 20 (cards), 28 (hero panels, dialogs, sheets).
- Motion: 150 ms for selection, 260 ms for page transitions (fade plus a 3% rise), 420 ms for onboarding paging. With **reduce motion** on, every duration is zero.
- Touch targets are at least 52 dp tall.

## Components

`SurfaceCard`, `IconBadge`, `SectionHeader`, `InfoBanner` (info / warm / caution), `Pill`, `AnswerTile`, `SegmentedProgress`, `StepDots`, `Illustration`, `EmptyState`, `ListRow`, `RowGroup`, `SourceLink`, `BulletRow`, `BottomActionBar`.

App-level pieces in `screens_main.dart`: `LanguageList`, `LanguagePill`, `ExpertCredit`, `RecordTile`.

## Motion widgets

All of these skip straight to the end state when reduce motion is on.

| Widget | What it does |
| --- | --- |
| `FadeSlideIn` / `stagger()` | Fades and lifts list items in, 70 ms apart (capped at 6 steps) |
| `FloatingArt` | Slow 3.2 s float for hero and onboarding illustrations |
| `AnimatedBar` | Score and progress bars fill from zero |
| `CountUp` | Numbers count up to their value |
| `PopOnSelect` | Small spring when an answer is chosen |

`SegmentedProgress` glides between values, and the progress chart draws itself in.

## Brand assets

- `app/design/brand/icon_source.png` is the icon artwork: a child growing from crawling to walking to a raised-arms stand, under a warm arc, with a sprout and a check badge, on cream (#FEFAF3).
- `app/tool/make_icons.py` cuts the artwork out of its background and writes `assets/branding/`: `icon_1024.png` (iOS and legacy Android), `adaptive_fg.png`, `adaptive_bg.png`, `adaptive_mono.png` (Android 13 themed icons) and `logo_full.png` (in-app logo and PDF).
- `app/design/illustrations/*.svg` are the flat illustrations (faceless figures, brand palette).

```bash
cd app && python3 tool/make_icons.py design/brand/icon_source.png assets/branding && dart run flutter_launcher_icons
```

Render illustrations to PNG:

```bash
cd app && node tool/svg2png.js design/illustrations/hero.svg assets/illustrations/hero.png 1200 900
```

The font licence is in `app/design/fonts/`.
