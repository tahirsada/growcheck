# Questionnaire changes v2 (app build "Grow Check")

Source: `/workspace/autism-app/questionnaire-v1.json`. The app asset `app/assets/questionnaire/questionnaire.json` is generated from it by `app/tool/build_questionnaire.py`, so re-running that script re-applies every change below. Use this list to update the Word document.

Status: all scoring changes are **proposed and need pediatrician review**. Score bands are not clinically validated.

## 1. Wording (neurodiversity-affirming, kind, non-blaming)
- Disclaimer rewritten: a screening and awareness aid, not a diagnostic test; only a qualified professional can diagnose; talk to a doctor if worried.
- Zone titles: Green "On track"; Grey "Keep an eye & re-check in 3 months"; Orange "Talk to a doctor soon"; Red "Please see a specialist soon". Meanings and parent messages rewritten in gentle language ("signs that may need a closer look", "differences in development"). They never say the child has autism. Orange and Red say "not a diagnosis" and recommend hearing and vision checks.
- New `orange_red_notice` (shown on Orange/Red results and in the PDF): "This result is not a diagnosis. Please ask your doctor for a hearing test and an eye (vision) check."
- Section titles shortened and softened: A "Birth, health & daily life", B "Developmental milestones" ("Critical Section" removed), C "Social connection & shared attention", D "Language & communication", E "Behaviour, senses & routines".
- Each section has a parent-facing intro (`parent_intro`). The original scoring instructions stay in the JSON but are not shown to parents.
- Final recommendations rewritten. "Delay is harmful" became "If you are worried, it is always okay to ask for help early. You do not need to wait." The Section A health line now says these items are not autism signs.
- The `risk_notes` were removed with the risk-bump rule (see 3).

## 2. Questions added or changed (every age group)
- **New A1, parent worry (all groups):** "Are you, or anyone close to your child, worried about how your child talks, plays or gets along with others?" Unscored. "Yes" lifts Green to at least Grey. (NICE 1.2.2)
- **New A2, home languages (all groups):** "Which languages are spoken with your child at home? (Choose all that apply.)" Multi-choice: Urdu, Punjabi, Pashto, Sindhi, Saraiki, Balochi, Hindko, English, Other. Unscored.
- **"Not sure" option (0 points)** added to the Section A questions in the Birth & newborn, Family history and Medical subgroups (preterm, NICU, birth cry, cyanosis, jaundice, emergency C-section, low birth weight, other newborn problem, family autism (close), family development, seizures, hearing, vision).
- **New loss-of-skills question at the end of Section B (all groups), red flag, labelled "proposed":** "Has your child stopped using words, babbling, gestures or social skills they used to have?" Example: "a child who used to say a few words or wave bye-bye stops doing so, or stops responding to their name." "Yes" always sets the zone to **Red** and shows a referral message. Under 3 years: see a doctor now and ask for a referral to a child development or autism specialist. 3 years and over: a pediatrician or pediatric neurologist should check it first. It adds no points.
- **Eye contact, 3–4, 4–5, 5–6, 6–7 years:** "during feeding or play" became "during conversation or play". (7+ already said "during conversations or play".)
- **Language note** on Section B/D questions about words, sentences or speaking: "Count words in any language your child uses (Urdu, Punjabi, Pashto, English or any other)."
- **Gentle examples** (`example` field) added under harder questions: pointing (two versions), looking between you and an object, imitation, pretend play (two versions), two-way vocal interaction, engaging socially (two versions), "in their own world" (two versions), hand flapping/rocking (two versions), inspecting objects closely, interest in people over objects, gaining attention, following a familiar adult, social cues, different sounds for different needs, and loss of skills.
- Question numbers were renumbered 1..N within each age group. `original_number` is kept.
- The client's 7 age groups are unchanged (12–18 months, 2–3, 3–4, 4–5, 5–6, 6–7, 7+ years). Ages between groups (for example 19–23 months) use the nearest lower group automatically. Under 12 months: the app shows "This check starts at 12 months".

## 3. Section A split and scoring (research brief v1)
- Each Section A item now has a `category`:
  - **background** (evidence-based): preterm, NICU, did not cry / needed help to breathe, low birth weight, parent or sibling with autism, wider family autism or development, seizures, hearing concern, vision concern.
  - **general_health**: labelled "General health — not autism-specific". Covers cyanosis, jaundice, emergency C-section, other newborn problem, growth, iron, B12, vitamin D, breastfeeding, weaning/solids, limited diet, packaged snacks, sleep pattern, sleep hours, screen time, lethargy, water, tummy problems. Each has its own `health_advice` (for example a blood test for deficiencies, boiled or filtered water, WHO sleep and screen guidance for ages 1–2). These **never change the zone**. They are shown as a separate Health check count.
- **Removed:** the generic rule "risk score ≥ 6 bumps Grey→Orange / Orange→Red".
- **Scores shown separately:** Social & communication signs (Sections C–E), Milestones (Section B), Background factors (count), Health check (count), plus the overall zone.
- **Zone algorithm (data-driven in `scoring`):**
  1. Base zone from the developmental score (B + C + D + E) using the age group's **proposed** bands (unchanged from v1).
  2. 3 or more "No" answers to Section B milestones → at least Orange (unchanged).
  3. Parent worry "Yes" → Green becomes Grey.
  4. 2 or more background factors → Grey becomes Orange (never higher, never from Green).
  5. Loss of skills "Yes" → Red.
  6. Red-flag items (seizures, hearing, vision, loss of skills) always show their own message and do not change the zone (loss of skills is the exception: Red).
- Score maxima per group are now milestones 7, social & communication signs 18 (developmental total 25, as in v1), background 9, health 16–17.

## 4. Support content added (`support_content`)
- "What you can do at home" tips in 5 domains, shown for the areas that had answers needing a closer look: Communication (Section D), Social play (Section C, plus E items about games and "own world"), Senses & comfort (E sensory items), Routines & changes (E items about changes, lining up, repeating), Everyday skills & play (Section B).
- A "Preparing for your doctor visit" checklist with 8 items (shown for Grey, Orange and Red).
- An "About autism & neurodiversity" page: what autism is (a spectrum); every child develops differently; neurodiversity; signs that may need a closer look; why early support helps; vaccines do not cause autism (WHO GACVS Dec 2025); girls and masking; homes with more than one language; play-based support led by parents (PASS trial, WHO Caregiver Skills Training). Source links come from research-brief-v1. The page ends with: "About this app: developmental check-in and screening aid, not a validated diagnostic tool; score bands not clinically validated, to be reviewed by a pediatrician before public release."
- No statistics were invented. The only dated claim (WHO GACVS, December 2025) is taken from the brief, with its link.

## 5. Not changed (on purpose)
- Question wording was not rewritten for licensing (M-CHAT-R/F decision pending). No M-CHAT items or bands were added.


## v2c (app v1.0.2, 14 Dec 2026)

**1. Hearing: `A_hearing` reworded (in all 7 groups already; still a background item with Yes = 1 point, Not sure = 0; red-flag message unchanged)**
- Old: "Does your child not respond to loud sounds or familiar voices?"
- New: "Does your child have any hearing problems, or do you worry about their hearing?"
- New example: "Things to notice: does your child turn when you call their name, or look towards sounds such as a door, a phone or a familiar voice? If not, or if you are not sure, mention it to your doctor."
- Urdu: «کیا آپ کے بچے کو سننے میں کوئی مسئلہ ہے، یا آپ کو اس کی سماعت کے بارے میں کوئی فکر ہے؟»

**2. Pointing: two new Section C items in all 7 groups.** They are worded originally, not taken from M-CHAT. Like the other C items they are autism-signs items: Yes = 0, No = 1 (concern).
- `C_follow_point`: "Does your child follow your pointing finger to look at what you are showing them?"
  - Example: "you point at a cat or a toy on the other side of the room and say “look!”, and your child looks at the cat or toy, not just at your hand."
- `C_point_share`: "Does your child point at things to share them with you, not only to ask for them?"
  - Example: "your child points at an aeroplane or a dog and then looks at you, just so you can enjoy it together."
- Already there: B_13 pointing to objects (12–18 months and 2–3 years: wanting or interest), D_25 "point to pictures in a book when named" (2–3 years) and D_23 communicating "using sounds, gestures, or pointing" (12–18 months). None of these covered following a point, or pointing just to share, for ages 3 and up.
- **Score change:** the autism-signs maximum goes from 18 to 20, and the developmental (B–E) maximum from 25 to 27, in every group. Question counts go from 51 to 53 (g1, g2) and from 50 to 52 (g3–g7).
- **Bands not changed:** two extra 1-point items barely change the score range. The proposed bands still need pediatrician review.

**3. Section names:** each section has a separate `name` field. The app builds localized headings from it, using Arabic-script letters (الف ب ج د ہ / أ ب ج د هـ) and Devanagari letters for Hindi (क ख ग घ ङ).
