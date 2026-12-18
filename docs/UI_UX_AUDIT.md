# Grow Awareness — UI/UX audit (v1.0.4, before redesign)

Scope: every screen in `app/lib/src/screens_main.dart` and `screens_flow.dart`, the theme in `app/lib/main.dart`,
zones (`zones.dart`), PDF (`report_pdf.dart`), state (`app_state.dart`), strings (`lib/l10n`), fonts and assets.
Evidence: golden screenshots of 11 screens in all 7 languages (en, ur, ar, hi, ps, pa, sd) rendered at 1080×2340 before any change.

Severity: **S1** blocks trust or use · **S2** clearly hurts the experience · **S3** polish.

## 1. What already works (keep)

- Screening logic is separate from UI (`questionnaire.dart`, `scoring.dart`); zone meaning and colours are calm and pass white-text contrast.
- Script-aware typography: correct fonts and line heights per script (Nastaliq 2.7, Naskh 1.85, Devanagari 1.6); RTL mirroring works across all screens.
- Accessibility settings exist: text size, reduce motion (respected by navigation), one-question focus mode.
- Privacy is local-only, and drafts autosave.
- The PDF report is complete and multilingual.

## 2. Cross-cutting findings

| # | Finding | Sev | Opportunity |
|---|---|---|---|
| X1 | No design system. Colours are hard-coded in each file (`_teal`, `_deep`, 20+ hex values), and radii/spacing vary (12/14/18/24). | S2 | Central tokens (colour, space, radius, elevation, type, motion) plus shared components. |
| X2 | Brand teal #2A8C82 with a teal→blue gradient hero reads as a generic template; the blue does not belong to the brand. | S2 | Owner palette: deep teal #176D60 / #174E48, sage, mint and a warm accent #E3AD64. No rainbow gradients. |
| X3 | Every screen is a vertical stack of identical white bordered cards, so nothing has priority. | S2 | Editorial hierarchy: hero, then key action, then supporting content; cards only where grouping helps. |
| X4 | Navigation is a hidden drawer plus a history icon. Settings and Learn are two taps deep and hard to find. | S2 | Persistent bottom navigation: Home · History · Learn · Settings. |
| X5 | No illustrations anywhere. The product feels clinical and lacks warmth. | S2 | Original, calm line-and-shape illustrations (parent and child, milestones, guidance). |
| X6 | No onboarding or first-run explanation of what screening is and isn't. The disclaimer sits at the bottom of Home. | S1 | 3-step onboarding with a clear disclaimer, shown once. |
| X7 | Typography has no defined scale: sizes are ad-hoc (22/17/15/13/12/11); there is no display style for hero text. | S2 | Named roles: hero, screen title, section, body, question, button, label, caption, disclaimer. |
| X8 | Icons mix outlined and filled Material styles (`check_circle` vs `_outline`) and different sizes. | S3 | One outlined, rounded set at 20/24/28. |
| X9 | Empty state is plain text only (History), and there is no shared loading or error pattern. | S2 | Shared EmptyState with illustration and CTA; consistent inline loaders. |
| X10 | The 2.2 s artificial splash delay runs on every launch. | S2 | Short brand moment (≈1.2 s total, skipped with reduce motion). |

## 3. Screen-by-screen

### Splash
- S3: the logo has a teal→blue gradient on the old palette, and the mark gets muddy at small sizes.
- S2: fixed 2200 ms wait. The Bismillah is well rendered (Amiri) and **must be kept**.

### Language
- S2: a large logo plus a heading uses a third of the screen, so only 6 of 7 languages fit and Sindhi is cut off.
- S2: the selected state is just a small check icon. Tapping navigates immediately, so you can't preview or confirm.
- S3: chevrons suggest more navigation, which is wrong for a choice. No national flags (good); keep that.

### Home
- S2: the gradient hero with two buttons looks template-like; the "Learn more" outline button on the gradient has weak contrast.
- S2: "How it works" uses four equal cards; the privacy and disclaimer cards push the page long.
- S3: the app bar repeats logo, name and subtitle; with Nastaliq the toolbar grows to 96 px.
- Opportunity: editorial hero with an illustration, "Every milestone matters.", one primary CTA, a continue-draft card, a "last screening" summary when history exists, a compact 3-step strip and a learn teaser.

### About your child (form)
- S2: no explanation of why the data is needed or that it stays on the phone.
- S3: the age-group override hides behind a "tune" icon. The three DOB dropdowns are fine but look heavy.
- S3: there is no visual grouping between child details and date of birth.

### Questionnaire
- S2: the section header uses five letter circles plus a bar and text, which is noisy, and the letter circles are hard to read in RTL scripts.
- S3: question cards use a 1.6 px teal border when answered, so the whole list turns green and loses rhythm.
- S3: answer chips are compact pills. Bigger, full-width-friendly answer tiles would be easier for tired parents to tap (48 dp+).
- S3: the example box uses a blue tint (#EEF4FA) that is off-brand.

### Result
- S1 (tone): the large saturated orange or red panel carries long text. It is very alarming for parents, who should feel guided, not shocked.
- S2: actions (Download/Share/Print) come before the explanation; the order should be summary → what it means → next steps → report.
- S3: score tiles and section bars are good data, but visually they're the same weight as everything else.
- Keep: zone meaning, colours, notices and the doctor checklist content; they are clinical requirements.

### History
- S3: dense three-line ListTiles; the zone shows as a coloured circle, which works, but the text is crowded.
- S2: the empty state is a single line of text.

### Progress
- S3: the chart has no axis labels and no dates under the points.

### About / Learn
- S3: long text cards with raw URLs as sources; no visual entry point.
- Keep: the credits footer text exactly as is (English, LTR).

### Settings
- S3: a slider with no preview; the destructive action isn't visually separated.

## 4. RTL and language review

- Mirroring is correct in ur/ar/ps/pa/sd. Section letters (ا ب ج د ه) read fine.
- Nastaliq makes headings tall, so heroes must not fix heights, and text must wrap.
- The English brand name inside RTL text must stay LTR.
- Hindi strings are long, so buttons need to wrap or flex.

## 5. Priorities (implemented in this pass)

1. Design system: tokens and components (X1, X2, X7, X8).
2. Brand: new mark and icon on the owner palette; short splash with the Bismillah kept (X10).
3. Onboarding (3 pages, shown once) and redesigned language selection (X6).
4. Editorial home with an illustration plus bottom navigation (X3, X4, X5).
5. Calm result hierarchy using the same zone colours, as a tinted card with a coloured band (Result S1).
6. Restyle the questionnaire, form, history, progress, learn and settings; add shared empty states (X9).
7. Verify: analyzer, unit tests, golden screenshots in 7 languages, store screenshots.

Out of scope here: scoring, question content, zone thresholds and PDF layout logic (those changes belong in `questionnaire-changes-*.md`).

## 6. What changed (v1.1.0)

| Area | Before | After |
|---|---|---|
| Brand | Teal→blue gradient icon, rainbow infinity | Deep-teal icon; sprout and amber infinity mark that stays legible at 48 px |
| Splash | 2.2 s fixed wait | ~1.3 s brand moment (0.7 s with reduce motion); Bismillah kept |
| First run | Language → Home | Language (instant switch, Continue) → 3-page onboarding with disclaimer and expert credit → Home; shown once, never to existing installs |
| Language | Logo-heavy list, check icon, tap navigates | Native script plus English name, radio state, no flags, applies instantly incl. RTL |
| Navigation | Drawer + history icon | Bottom bar: Home · History · Learn · Settings |
| Home | Gradient hero + stacked cards | Illustrated editorial hero, one CTA, facts, draft progress, latest result, timeline, learn teaser, trust strip |
| Questionnaire | Letter circles, chips | Segmented progress, numbered cards with check state, large answer tiles |
| Result | Full-colour zone panel | White card with zone band, badge and a 4-step zone scale; report card; same zones and logic |
| History / Progress | Dense list tiles, unlabeled chart | Zone-banded tiles, empty state, chart with axis and dates |
| Learn / Settings | Plain cards | Illustrated header, article cards with source links; grouped settings with text preview |

See `DESIGN_SYSTEM.md` for the tokens and components.
