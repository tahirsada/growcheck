# Research brief v1: an evidence base for the autism and developmental screening app

**Prepared:** 13 Dec 2026, PKT · **For:** the autism-awareness app (questionnaire v1, \`/workspace/autism-app/questionnaire-v1.json\`)
**Scope:** web research only. The app code was not touched.

**How links were checked:** I opened every link below with the research fetch tool on 13 Dec 2026 and confirmed the title or abstract matches. Many publisher and government sites (cdc.gov, publications.aap.org, jamanetwork.com, thelancet.com, acpjournals.org) return a bot check or a 403 to plain scripted HTTP requests, but they loaded through the fetch tool. Where a publisher page timed out, I cite the PubMed record instead. Numbers are quoted from the abstract or page I read. Where I could not confirm something, the text says so.

> **Important caveat.** This brief summarises the research. It is not clinical sign-off. The scoring changes below still need review by a Pakistani paediatrician or developmental paediatrician before public release.

---

## 1. Recommended screening ages and validated parent-report tools

### Guidance
- **AAP (2020 clinical report, Hyman et al.):** "Standardized screening for ASD at 18 and 24 months of age with ongoing developmental surveillance continues to be recommended in primary care." The report also says "more accurate and culturally sensitive screening approaches are needed." It lists common co-occurring conditions: sleep and feeding problems, GI symptoms, seizures, ADHD, anxiety and wandering. Source: [PubMed 31843864](https://pubmed.ncbi.nlm.nih.gov/31843864/) · [DOI](https://doi.org/10.1542/peds.2019-3447)
- **USPSTF (2016):** gave an "I" statement (insufficient evidence) for screening children aged 18–30 months whose parents and clinicians have **no** concerns. It is not a recommendation against screening. Source: [USPSTF](https://www.uspreventiveservicestaskforce.org/uspstf/recommendation/autism-spectrum-disorder-in-young-children-screening)
- **NICE CG128 (UK; last updated 2017):** take parents' concerns seriously even when others don't share them. Do not rule out autism because of good eye contact, smiling, affection, reported pretend play or normal language milestones. Refer children under 3 with regression in language or social skills straight to the autism team. Source: [NICE recommendations](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)
- **CDC "Learn the Signs. Act Early.":** milestone checklists "should not be used as screening or diagnostic tools." They are communication tools that prompt formal screening. Source: [CDC key points](https://www.cdc.gov/act-early/milestones/key-points.html)

### Validated parent-report tools by age

| Tool | Ages | What it is | Licensing for an app |
|---|---|---|---|
| **M-CHAT-R/F** | 16–30 months | 20 yes/no items plus a structured Follow-Up interview. Scoring: 0–2 low; 3–7 medium (do the Follow-Up; refer if the Follow-Up score is ≥2); 8–20 high (refer straight away). [Robins 2014](https://pmc.ncbi.nlm.nih.gov/articles/PMC3876182/), [scoring page](https://www.mchatscreen.com/mchat-rf/scoring/) | Copyrighted. "To create an app, a web-based screening tool, or any other electronic version that you would allow others to use, please contact Diana Robins … to discuss a license agreement." Items, order and wording may not be changed. [M-CHAT FAQ](https://www.mchatscreen.com/contact-2/), [permissions](https://www.mchatscreen.com/mchat-rf/) |
| **M-CHAT-R/F Urdu** | 16–30 months | Official Urdu translation hosted by the authors. [Urdu PDF](https://www.mchatscreen.com/wp-content/uploads/2018/01/M-CHAT-R_F_Urdu.pdf), [translations list](https://www.mchatscreen.com/mchat-rf/translations/) | Same licence as above |
| **ASQ-3 / ASQ:SE-2** | 1–66 months (general development and social-emotional) | Parent questionnaires | Needs written permission from Brookes Publishing, which may charge a fee and typically takes 6–8 weeks. [ASQ support](https://support.agesandstages.com/kb/article/278-can-i-use-some-of-the-questions-from-asq3-or-asqse2-in-a-tool-that-i-am-creating/) |
| **SCQ** | Over 4 years (mental age over 2) | 40-item parent questionnaire | Commercial (WPS), Level C qualification needed to purchase. Not suitable for a free consumer app without a licence. [WPS](https://www.wpspublish.com/scq-social-communication-questionnaire.html) |
| **CAST** | 4–11 years | 37-item parent questionnaire | Free download from Cambridge ARC for **non-commercial research use** with acknowledgement. App use needs permission. [ARC](https://www.autismresearchcentre.com/tests/childhood-autism-spectrum-test-cast/) |

### Real-world accuracy, which matters for our cut-offs
- In a CHOP primary-care network (N = 25,999), the M-CHAT/F had **sensitivity 38.8%** and **PPV 14.6%**. Sensitivity was higher in older toddlers and with repeated screening. PPV was lower in girls and in lower-income families and children of color. Source: [Guthrie 2019, PubMed 31562252](https://pubmed.ncbi.nlm.nih.gov/31562252/)
- **Takeaway:** a "low" result never rules autism out. The app should say this and encourage **repeat screening** at the next age band.

---

## 2. Evidence-based early red flags and the CDC 2022 milestone revision

### Classic "act now" milestones
**AAN/Child Neurology Society practice parameter (Filipek et al., 2000).** Immediate evaluation is needed for: no babbling by 12 months; no gesturing (pointing, waving bye-bye) by 12 months; no single words by 16 months; no 2-word spontaneous (not just echolalic) phrases by 24 months; any loss of any language or social skills at any age. Siblings should be carefully monitored. Source: [APA-hosted PDF of the parameter](https://www.apa.org/about/policy/autism-screening-diagnosis-archived.pdf). The earlier 1999 review is [PubMed 10638459](https://pubmed.ncbi.nlm.nih.gov/10638459/).

### CDC age-anchored autism signs
CDC lists these social-communication signs: does not respond to name by 9 months; no facial expressions by 9 months; no simple interactive games (pat-a-cake) by 12 months; few or no gestures by 12 months; does not share interests (showing objects) by 15 months; does not point to show something interesting by 18 months; does not notice when others are hurt by 24 months; does not join other children in play by 36 months; no pretend play by 48 months; does not sing, dance or act for you by 60 months.

The restricted and repetitive signs CDC lists include: lining up toys, echolalia, focus on parts of objects, getting upset by minor changes, rigid routines, flapping, rocking or spinning, and unusual sensory reactions. Source: [CDC signs & symptoms](https://www.cdc.gov/autism/signs-symptoms/)

### NICE preschool features
NICE also lists: fewer than 10 words by age 2; regression in speech; absent or delayed response to name *despite normal hearing*; reduced joint attention (gaze switching, following a point, pointing or showing to share); reduced imitation; reduced pretend play; demand avoidance; and extreme food selectivity. NICE says these signs are meant to help spot a **pattern**, and no single sign means autism on its own. Source: [NICE CG128 appendix](https://www.nice.org.uk/guidance/cg128/chapter/Appendix-Features-suggesting-possible-autism)

### Regression
- About **30%** of autistic children have skill loss (95% CI 27–32%), with a weighted average onset of **19.8 months**. Language and social loss is most common, and motor skills are usually unaffected. Source: [Tan 2021, PubMed 33491292](https://pubmed.ncbi.nlm.nih.gov/33491292/)
- NICE: regression in motor skills at any age, or language regression after age 3, should go first to a paediatrician or paediatric neurologist. Source: [NICE 1.3.2](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)

### How the CDC 2022 revision changed milestones
Milestones are now placed at the age by which **at least 75%** of children are expected to reach them. Before, the placement was effectively around the 50% mark. The goal is that missing even one milestone prompts action rather than "wait and see."

The revision also added 15- and 30-month checklists and removed vague words like "may" and "begins." Overall there was a 26.4% reduction in milestones and 40.9% were replaced. Source: [Zubler et al. 2022, Pediatrics](https://pmc.ncbi.nlm.nih.gov/articles/PMC9680195/) · [CDC key points](https://www.cdc.gov/act-early/milestones/key-points.html)

Examples now in the checklists:
- **18 months:** points to show something interesting; tries to say 3 or more words besides "mama/dada"; follows one-step directions without gestures; copies chores. Source: [CDC 18 mo](https://www.cdc.gov/ncbddd/actearly/milestones/milestones-18mo.html)
- **2 years:** says at least two words together ("More milk"); points to things in a book when asked; points to at least two body parts; uses gestures beyond waving and pointing; notices when others are hurt or upset. Source: [CDC 2 yr](https://www.cdc.gov/ncbddd/actearly/milestones/milestones-2yr.html)

Every CDC checklist also asks "Has your child lost any skills he/she once had?" and "was he/she born prematurely?" Because the bar is now set at 75%, **one missed milestone is already a reason to talk to a doctor**.

---

## 3. Risk factors: what is solid and what is weak or unsupported

### Solid evidence (keep, shown as "background information that helps your doctor")
- **Older sibling with autism:** **20.2%** recurrence in 1,605 infant siblings. The rate is higher for boys, if more than one older sibling is autistic, or if the autistic sibling is a girl. Source: [Baby Siblings Research Consortium 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC11291960/)
- **NICE "factors associated with increased prevalence"** (Box 1, 2017): sibling with autism; CNS birth defects or cerebral palsy; gestational age <35 weeks; parental schizophrenia-like psychosis or affective disorder; maternal valproate or topiramate in pregnancy; intellectual disability; ADHD; neonatal or epileptic encephalopathy (including infantile spasms); Down's syndrome, fragile X, muscular dystrophy, neurofibromatosis, tuberous sclerosis. Source: [NICE CG128 recommendations](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)
- **Preterm birth:** pooled ASD prevalence of **7%** (95% CI 4–9%) in preterm cohorts (median 28 weeks, about 1,055 g). The authors note a lack of low- and middle-income country data. Source: [Agrawal 2018, PubMed 30076190](https://pubmed.ncbi.nlm.nih.gov/30076190/)
- **Parental age:** in an umbrella review, evidence was "convincing" for maternal age ≥35 (RR 1.31), maternal chronic and gestational hypertension, overweight and pre-eclampsia. Source: [Kim 2019, Lancet Psychiatry, PubMed 31230684](https://pubmed.ncbi.nlm.nih.gov/31230684/). A 2024 meta-analysis found advanced maternal and paternal age each associated, with highest-category adjusted ORs of about 1.5. Source: [BMC Psychology 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC11583425/). These are modest, observational associations.
- **NICU and birth complications:** these overlap with prematurity and encephalopathy (above). They are reasonable as background, but I found no source saying NICU stay on its own is an independent factor, so don't present it as one.

### Weak, mixed or not supported (must not be presented as autism causes)
- **Vaccines:** no association. See [Taylor 2014 meta-analysis](https://pubmed.ncbi.nlm.nih.gov/24814559/) and [Hviid 2019 Danish cohort, MMR HR 0.93 (0.85–1.02)](https://www.acpjournals.org/doi/10.7326/M18-2101). In December 2025, WHO's vaccine safety committee (GACVS) reaffirmed "no evidence of a causal relationship between vaccines and ASD." Source: [WHO GACVS 2025](https://www.who.int/news/item/11-12-2025-statement-gacvs-vaccines-autism). The app should never ask about vaccines as a risk factor. A short "Vaccines do not cause autism" myth-buster on the info page is reasonable.
- **Vitamin D:** observational links with **maternal pregnancy** vitamin D levels exist, but causality is not established. See [IJMS 2023 review](https://www.mdpi.com/1422-0067/24/1/63). An RCT of high-dose D3 in pregnancy found it "had no effect on risk of autism." Source: [COPSAC RCT, PubMed 38072183](https://pubmed.ncbi.nlm.nih.gov/38072183/). A **child's** own vitamin D, B12 or iron deficiency is not an established autism risk factor.
- **Iron:** WHO links iron deficiency in infancy with poorer cognitive, motor and behavioural development. That makes it a valid **general development and health** question, not an autism question. Source: [WHO nutritional anaemias](https://iris.who.int/server/api/core/bitstreams/ae38e750-b1ff-457c-ba04-0a4ad1d9783a/content) (I relied on the search summary for this document and did not read it in full.)
- **Raw vs filtered water:** I found no evidence linking water type to autism. Unsafe water does matter for diarrhoeal illness and, where lead is present, for brain development. Source: [WHO lead fact sheet](https://www.who.int/news-room/fact-sheets/detail/lead-poisoning-and-health). Keep it as a **general health** item only.
- **Junk food, breastfeeding duration, late weaning:** I found no reputable source showing these cause autism. Picky or restricted eating can be a *sign* (NICE lists extreme food fads) rather than a cause. Keep diet as a general health and nutrition item.
- **Gut problems:** they are more common in autistic children (constipation OR 3.86, diarrhoea OR 3.63, abdominal pain OR 2.45), but this is **co-occurrence, not a cause**. Source: [McElhanon 2014 meta-analysis, PubMed 24777214](https://pubmed.ncbi.nlm.nih.gov/24777214/). Ask about it as a health or wellbeing item that the doctor should treat.
- **Sleep problems:** listed by AAP as a co-occurring condition, not a cause. Source: [AAP 2020](https://pubmed.ncbi.nlm.nih.gov/31843864/).
- **Jaundice, cyanosis, C-section, "did not cry":** these are better covered by "prematurity / NICU / neonatal encephalopathy / needed resuscitation." Do not label them autism risk factors on their own. **This is my reading:** I did not find a guideline that names them individually.

### Suggested framing
Split the current Section A into two parts:
1. **"Background the doctor will want to know" (not scored into the autism result):** sibling or parent autism, preterm <35 weeks or very low birth weight, NICU or resuscitation, seizures, known genetic conditions, valproate in pregnancy.
2. **"General health check" (never scored toward autism):** growth, iron, B12 and vitamin D, diet, sleep, screen time, water, tummy problems. Each answer gives practical health advice ("ask your doctor about an iron test," "boil or filter water").

---

## 4. Sex differences, Pakistan and Urdu context, and screen time

### Girls
- The true male-to-female ratio is about **3:1** rather than 4:1, and girls are at disproportionate risk of not being diagnosed. Source: [Loomes 2017, PubMed 28545751](https://pubmed.ncbi.nlm.nih.gov/28545751/)
- With the M-CHAT-R/F (n = 28,088), sensitivity was similar for girls and boys, but girls were less likely to screen high and so less likely to be referred. Source: [Sex differences in M-CHAT-R/F](https://pmc.ncbi.nlm.nih.gov/articles/PMC10423742/)
- Camouflaging and masking can delay recognition in girls. Source: [Narrative review 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC10926859/). NICE: "autism may be under-recognised in girls." Source: [NICE 1.2.5](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)
- **App implication:** ask about quiet or "too good" behaviour, copying peers, and meltdowns after school in older girls. Never lower the concern level because the child is a girl.

### Pakistan and Urdu
- **Official Urdu M-CHAT-R/F** exists on the authors' site. [Urdu PDF](https://www.mchatscreen.com/wp-content/uploads/2018/01/M-CHAT-R_F_Urdu.pdf)
- **Rawalpindi (Military Hospital, 2017–18):** 163 children aged 16–30 months were screened with the Urdu M-CHAT-R/F. 33 screened positive and 5 were diagnosed (about 3%). Source: [Farooq & Ahmed 2020, Life and Science](https://lifenscience.org/index.php/life-and-science/article/view/74)
- **Multan Urdu M-CHAT validation (2025):** 450 toddlers; α 0.84; sensitivity 87%, specificity 83%. Source: [tpmap.org](https://tpmap.org/submission/index.php/tpm/article/view/447). **Caution:** I could not confirm this journal's indexing or standing, so treat the figures as unconfirmed.
- **Gujrat community CAST study:** 1,000 children aged 4–11; 11% screened positive (CAST ≥15). These are screen-positive rates, not diagnoses. Source: [Inverge J Soc Sci](https://invergejournals.com/index.php/ijss/article/view/277)
- **Intervention evidence in Pakistan:** the PASS trial (Rawalpindi and Goa) tested a parent-mediated intervention delivered by non-specialists. It improved parent synchrony and child-initiated communication. Source: [Rahman 2016, Lancet Psychiatry, PubMed 26704571](https://pubmed.ncbi.nlm.nih.gov/26704571/). WHO runs a Caregiver Skills Training programme. Source: [WHO CST](https://www.who.int/teams/mental-health-and-substance-use/treatment-care/who-caregivers-skills-training-for-families-of-children-with-developmental-delays-and-disorders)
- **Bilingual homes** (Urdu, Punjabi, Pashto, English and others): a systematic review found no evidence of a negative effect of bilingualism on language development in autistic children. Source: [PubMed 38065434](https://pubmed.ncbi.nlm.nih.gov/38065434/). NICE says to take account of cultural variation "but do not assume that language delay is accounted for" by the family's language. Source: [NICE 1.2.5](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)
- **App implication:** language items should count words and phrases in **any** language the child uses.
- **Cultural fit:** pretend-play and greeting examples should use local items (roti, chai cup, salaam, phone call to Nani). Eye contact norms vary, so ask about eye contact *during shared play*.

### Screen time
- A 2023 meta-analysis (46 observational studies) found an association, but it was no longer significant after correcting for publication bias, so the evidence is "inconclusive." Source: [JAMA Netw Open 2023](https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2812722)
- A Japanese birth cohort (84,030 dyads) found longer screen time at age 1 was associated with an ASD diagnosis at 3 in boys only. Source: [JAMA Pediatrics 2022](https://jamanetwork.com/journals/jamapediatrics/fullarticle/2788488). This is observational and the direction of effect is unclear.
- **Guidelines:** WHO says no sedentary screen time for 1-year-olds and no more than 1 hour at age 2, with 11–14 hours of sleep for ages 1–2. Source: [WHO 2019](https://www.who.int/news/item/24-04-2019-to-grow-up-healthy-children-need-to-sit-less-and-play-more), [WHO guideline](https://www.who.int/publications/i/item/9789241550536). AAP says to avoid screens under 18 months except video chat. Source: [AAP Media and Young Minds 2016](https://publications.aap.org/pediatrics/article/138/5/e20162591/60503)
- **Framing:** screen time is a general development and habits item ("more talk and play helps language"), **not** an autism cause.

---

## 5. Neurodiversity-affirming language for parents
- Bottema-Beutel et al. (2021) recommend: use "autistic" or "on the autism spectrum"; avoid "high/low functioning," "suffers from," "cure" and "burden" framing; describe specific strengths and support needs. Source: [Autism in Adulthood](https://pmc.ncbi.nlm.nih.gov/articles/PMC8992888/)
- No single term suits everyone. "Autism" and "on the autism spectrum" were the most widely endorsed, and autistic adults and families often preferred "autistic." Source: [Kenny 2016, PubMed 26134030](https://pubmed.ncbi.nlm.nih.gov/26134030/). ASHA guidance is similar. Source: [ASHA](https://www.asha.org/practice-portal/clinical-topics/autism/communication-about-autism/)
- **For the app:** use "likelihood" instead of "risk" in parent-facing text; "signs worth checking" instead of "symptoms" or "abnormal"; "differences" alongside "difficulties"; "support needs" instead of "severity." Results should say "On track," "Keep watching," "Talk to a doctor soon" and "See a doctor now." Never say "your child has autism."
- **Urdu wording** should be reviewed by a native-speaking clinician to avoid stigmatising words such as "پاگل" or "ذہنی معذور." I did not find a published Urdu terminology guide; that is a gap.

---

## 6. Communicating results, hearing and vision checks, and early intervention

### Messages by level (drawn from CDC, NICE and AAP)
- **Green (on track):** "Your answers don't show signs that need a check right now. Keep enjoying play and talk. Screen again at [next age]. If you notice your child losing skills, or you're worried, talk to a doctor; you know your child best." CDC uses "You know your child best. Don't wait." Source: [CDC 18 mo](https://www.cdc.gov/ncbddd/actearly/milestones/milestones-18mo.html)
- **Grey (keep watching):** give activity tips, rescreen in 1–3 months, and say "If any worry continues, ask your doctor for a developmental check." (The rescreen interval is my proposal; M-CHAT data show sensitivity improves with repeat screening. Source: [Guthrie 2019](https://pubmed.ncbi.nlm.nih.gov/31562252/))
- **Orange (talk to a doctor soon):** "Some answers suggest your child may benefit from a closer look by a child specialist (paediatrician or developmental paediatrician). This is not a diagnosis. Many children with these answers turn out to have a speech delay, a hearing issue or another need, and early help works best."
- **Red (see a doctor now):** use this for regression, high scores, or several core social-communication signs. Book a developmental paediatrician and a hearing test. NICE says to refer children under 3 with regression directly. Source: [NICE 1.3.1](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)
- NICE asks professionals to raise concerns sensitively and to stress "that there may be many explanations." Source: [NICE 1.2.8–1.2.10](https://www.nice.org.uk/guidance/cg128/chapter/recommendations). The app's messages should follow the same tone.

### Hearing and vision
- AAP recommends a hearing evaluation for any child with language delay or suspected ASD. Source: [AAP 2020](https://pubmed.ncbi.nlm.nih.gov/31843864/). Children with developmental or behavioural differences may need audiology referral because routine screening may not be accurate. Source: [AAP hearing assessment](https://publications.aap.org/pediatrics/article/124/4/1252/71841/Hearing-Assessment-in-Infants-and-Children)
- NICE's signs assume "normal hearing" and "adequate vision." Source: [NICE appendix](https://www.nice.org.uk/guidance/cg128/chapter/Appendix-Features-suggesting-possible-autism)
- **App implication:** every Orange or Red result, and any "no response to sound" answer, should recommend a hearing test and an eye check.

### Early intervention
- An overview of reviews found the strongest evidence among developmental approaches for Naturalistic Developmental Behavioral Interventions (NDBI), with gains in social communication, language and other outcomes. Source: [PMC9339513](https://pmc.ncbi.nlm.nih.gov/articles/PMC9339513/)
- A 2023 umbrella review found positive NDBI effects, but no single intervention suits every child. Source: [Trembath 2023](https://journals.sagepub.com/doi/10.1177/13623613221119368)
- The Lancet Commission recommends personalised, stepped care involving caregivers. Source: [Lancet Commission](https://pmc.ncbi.nlm.nih.gov/articles/PMC10388786/)
- Parent-mediated, non-specialist delivery is feasible in Pakistan. Source: [PASS](https://pubmed.ncbi.nlm.nih.gov/26704571/)
- **For the app:** activity tips should be play-based and parent-led (following the child's lead, simple turn-taking games, labelling). Avoid promising a "cure."

### Context figure
US ADDM 2022 data: 1 in 31 eight-year-olds identified with ASD, 3.4 times more common in boys. These are US figures and not Pakistan prevalence. Source: [CDC MMWR 2025](https://www.cdc.gov/mmwr/volumes/74/ss/ss7402a1.htm)

---

## 7. Prioritised changes to questionnaire v1 and scoring

### P0: must do before any public release
1. **Separate autism likelihood from general health.** Section A has 26 items. Its health and lifestyle items (iron, B12, vitamin D, breastfeeding, late weaning, junk food, sleep hours, poor sleep, screens, lethargy, unfiltered water, tummy problems, growth) should **not** feed the autism zone or the "risk adjustment."
   - Label them in the app and PDF: **"General health — not autism-specific."** Each gets its own health advice.
   - Only evidence-based background items keep a role: sibling or parent autism; preterm <35 weeks or very low birth weight; NICU or resuscitation; seizures or encephalopathy; known genetic syndrome; valproate or topiramate in pregnancy (new item); diagnosed ADHD or intellectual disability in older children.
   - Even these should only **lower the threshold for "talk to a doctor"** (for example Grey to Orange, or "rescreen sooner"). They should never produce a Red result on their own.
2. **Regression item in every age group as an automatic flag.** Ask: "Has your child stopped using words, babbling, gestures or social skills they used to have?" Yes means "see a doctor now" and a Red flag, whatever the score. Under 3, the message says autism and development specialist. For motor regression, or language regression over 3, the message says paediatrician or paediatric neurologist first. Sources: [NICE 1.3.1–1.3.2](https://www.nice.org.uk/guidance/cg128/chapter/recommendations), [Filipek](https://www.apa.org/about/policy/autism-screening-diagnosis-archived.pdf), [Tan 2021](https://pubmed.ncbi.nlm.nih.gov/33491292/)
3. **Remove or relabel weak causal framing.**
   - Never imply that water, junk food, deficiencies, C-section or jaundice cause autism.
   - Add an info-page myth-buster: vaccines do not cause autism ([WHO GACVS 2025](https://www.who.int/news/item/11-12-2025-statement-gacvs-vaccines-autism)).
   - Remove the item-level "risk score ≥6 bumps a zone" rule, because it is driven mostly by health items with no autism evidence.
4. **Licensing.** Several items closely resemble M-CHAT-R/F wording: pointing, name response, showing, pretend play, interest in other children, imitation, unusual finger movements, noise sensitivity. Choose one route:
   - **(a)** License the official M-CHAT-R/F, including Urdu, from Diana Robins and use it unchanged for 16–30 months; or
   - **(b)** Rewrite our items so they are original, anchored to CDC and NICE behaviours, and present the app as a "developmental check-in," not a validated autism screener.
   - The same applies to ASQ and SCQ content.
   - **Recommendation:** route (a) for 16–30 months if it's affordable, because it's the only validated tool with an official Urdu translation. Sources: [M-CHAT FAQ](https://www.mchatscreen.com/contact-2/)
5. **"Not a diagnosis" wording, plus hearing and vision checks, on every Orange or Red result and in the PDF.** Sources: [AAP 2020](https://pubmed.ncbi.nlm.nih.gov/31843864/), [CDC key points](https://www.cdc.gov/act-early/milestones/key-points.html)

### P1: content changes by age group
6. **Fill the 18–24 month gap with a dedicated group (18–23 months)** rather than reusing the 12–18 month questions. This is the core AAP screening window (18 and 24 months) and covers the average regression onset (about 20 months).
   - Use CDC 18-month and 2-year items: points to show something interesting; says 3 or more words besides mama and dada; follows one-step directions without gestures; looks at a book with you; copies chores; notices when others are hurt (by 24 months); and response to name.
   - Also consider splitting 12–18 months into **12–15** and **15–18** to match the CDC 12- and 15-month checklists.
   - Add a "<12 months" note: "This check starts at 12 months; for younger babies use the CDC milestones and talk to your doctor."
7. **12–18 month group:**
   - Change "uses 3–5 meaningful words" so it's age-anchored. Under 16 months, ask "babbles with consonants" and "uses gestures (waves, points)." From 16 months, ask "says at least one word" ([Filipek](https://www.apa.org/about/policy/autism-screening-diagnosis-archived.pdf)).
   - Add "shows you objects to share interest (by 15 months)" ([CDC](https://www.cdc.gov/autism/signs-symptoms/)).
   - Add "follows your point: looks where you point" ([NICE](https://www.nice.org.uk/guidance/cg128/chapter/Appendix-Features-suggesting-possible-autism)).
8. **2–3 years:**
   - Make the two-word item explicit: "puts 2 words together on their own, not just repeating" ([Filipek](https://www.apa.org/about/policy/autism-screening-diagnosis-archived.pdf), [CDC 2 yr](https://www.cdc.gov/ncbddd/actearly/milestones/milestones-2yr.html)).
   - Add "uses at least 10 words" ([NICE](https://www.nice.org.uk/guidance/cg128/chapter/Appendix-Features-suggesting-possible-autism)), "notices when others are hurt or upset," and "echolalia / repeats phrases out of context."
   - Remove motor and self-care items (stairs, spoon) from the autism score. Keep them as general development items.
9. **3–5 years:** add "joins other children in play" (36 months), "pretend or role play" (48 months), "lines up toys / upset if order changes," "very focused interests," and "extreme food selectivity" (counted as a sign, not a cause).
10. **5–7+ years:**
    - Reduce academic items (reading at grade level, letters, counting, tying shoes). These measure learning and school exposure, which varies widely in Pakistan, and are not autism-specific. Move them to a "learning and school" general section.
    - Add NICE primary-school features: takes things literally; trouble with two-way conversation or talks "at" others; difficulty with friendships; distress with change; sensory overload; demand avoidance; and masking prompts (copies peers, exhausted or meltdowns after school).
11. **Bilingual instruction on all language items:** "Count words in any language your child uses (Urdu, Punjabi, Pashto, English…)." Add a question on which languages are spoken at home ([NICE 1.2.6](https://www.nice.org.uk/guidance/cg128/chapter/recommendations), [bilingual SR](https://pubmed.ncbi.nlm.nih.gov/38065434/)).
12. **Add a parent-concern item** to every group: "Are you or anyone else worried about how your child talks, plays or gets along with others?" Yes should lift Green to at least Grey and prompt "talk to a doctor." NICE says to take parent concern seriously ([NICE 1.2.2](https://www.nice.org.uk/guidance/cg128/chapter/recommendations)).

### P1: scoring and cut-offs
13. **Use core-sign flags, not just a total.** Any of the following means at least Orange:
    - no pointing to show by 18 months;
    - no response to name with normal hearing;
    - no words by 16 months, or no spontaneous 2-word phrases by 24 months;
    - no gestures by 12 months;
    - loss of skills, which means Red.
    
    This matches the CDC 75% logic, where one missed milestone justifies a check ([Zubler 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9680195/)). It is close to the current "3 or more Section B Nos → Orange" rule, but that rule should become "any 1 core item → Orange; 3 or more general milestone Nos → Orange." On the client's open question of whether 3 or more Nos means Orange or Red: the research supports **Orange (talk to a doctor soon)**, with Red kept for regression or multiple core social-communication flags.
14. **Score Sections C–E (social, language, repetitive) as the autism-likelihood score.** Score Section B milestones as a general developmental-delay score. Show both in the PDF, because many positive screens turn out to be other delays ([PMC10423742](https://pmc.ncbi.nlm.nih.gov/articles/PMC10423742/)).
15. **Treat the current bands as provisional.** Our cut-offs are not validated; only licensed tools such as the M-CHAT-R/F have validated cut-offs.
    - Say so in the app ("this check-in has not been clinically validated").
    - Plan a small pilot with a Pakistani clinic, comparing app results against clinician assessment, before calling it a "screening tool."
16. **Repeat screening reminders:** prompt rescreening at each age band, with a sooner rescreen (1–3 months) for Grey ([Guthrie 2019](https://pubmed.ncbi.nlm.nih.gov/31562252/)).

### P2: polish
17. Replace "risk," "abnormal" and "symptoms" in parent-facing text with "likelihood," "signs worth checking" and "differences" ([Bottema-Beutel 2021](https://pmc.ncbi.nlm.nih.gov/articles/PMC8992888/)). Get the Urdu wording reviewed by a native-speaking clinician.
18. Add a girls and masking info card, a bilingual-family info card, and a "Vaccines do not cause autism" myth-buster.
19. Base activity tips on NDBI and PASS-style parent-led play ([PMC9339513](https://pmc.ncbi.nlm.nih.gov/articles/PMC9339513/), [PASS](https://pubmed.ncbi.nlm.nih.gov/26704571/)). Link to the WHO Caregiver Skills Training programme.
20. Screen-time and sleep items should cite the WHO limits as **healthy-habit advice** ([WHO 2019](https://www.who.int/news/item/24-04-2019-to-grow-up-healthy-children-need-to-sit-less-and-play-more)), with no autism-cause claim ([JAMA Netw Open 2023](https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2812722)).

### Items to label "General health — not autism-specific" (current 12–18 mo numbering; the same items exist in the other groups)
A3 (did not cry; keep only as "needed resuscitation / NICU"), A4 (cyanosis), A5 (jaundice), A6 (emergency C-section), A14 (growth), A15 (iron), A16 (B12), A17 (vitamin D), A18 (breastfeeding), A19 (late weaning), A20 (packaged snacks), A21 (poor sleep), A22 (sleep hours), A23 (screens), A24 (lethargy), A25 (unfiltered water), A26 (tummy problems). In Section B, motor and self-care items (stairs, spoon, dressing, shoe tying) and academic items (letters, counting, reading) should be labelled general development or learning.

A12 (no response to sounds) and A13 (vision) are already treated as medical red flags. Keep them, and make them trigger a hearing or eye referral.

---

## Open gaps and uncertainties
- I found no published, peer-reviewed Urdu autism terminology guide.
- The 2025 Multan Urdu M-CHAT validation appears in a journal whose standing I couldn't confirm.
- Licence costs for the M-CHAT-R/F app licence are not public; you have to contact the author.
- None of the proposed cut-offs are validated. They need paediatrician sign-off and ideally a local pilot.
