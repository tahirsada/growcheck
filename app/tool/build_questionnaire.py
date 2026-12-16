#!/usr/bin/env python3
"""Builds the app's questionnaire asset (v2) from /workspace/autism-app/questionnaire-v1.json.
Applies the neurodiversity-affirming content changes recorded in questionnaire-changes-v2.md.
Re-run after the v1 file changes:  python3 tool/build_questionnaire.py"""
import json, copy, sys, os
SRC = sys.argv[1] if len(sys.argv) > 1 else '/workspace/autism-app/questionnaire-v1.json'
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'questionnaire', 'questionnaire.json')
d = json.load(open(SRC, encoding='utf-8'))
v2 = copy.deepcopy(d)
v2['version'] = 'v2 (app build, neurodiversity-affirming wording; draft for pediatrician review)'
v2['derived_from'] = d.get('version')

v2['disclaimer'] = ('This app is a screening and awareness aid for parents. It is not a diagnostic test and cannot confirm '
    'or rule out autism or any other condition. Only a qualified professional can make a diagnosis after a full assessment. '
    'If you are worried about your child, please talk to a doctor.')

v2['zone_messages'] = {
 'Green': {'title': 'On track',
   'meaning': 'Your child’s development looks on track for their age.',
   'parent_message': 'Your answers show development that looks on track for your child’s age. Keep talking, playing and reading together every day, and do this screening again at the next age stage or any time you have a worry.'},
 'Grey': {'title': 'Keep an eye & re-check in 3 months',
   'meaning': 'Some areas are developing a little differently or unevenly.',
   'parent_message': 'Some answers show areas where your child may be developing a little differently. This is common and does not mean your child has autism. Spend extra time playing and talking together, try the home tips below, and do this screening again in 3 months. If you are worried before then, talk to your doctor.'},
 'Orange': {'title': 'Talk to a doctor soon',
   'meaning': 'Several signs that may need a closer look.',
   'parent_message': 'Several answers show signs that may need a closer look. This does not mean your child has autism. Please talk to a pediatrician or child development specialist soon, and ask about hearing and vision checks. Early support helps every child, whatever the reason for the differences.'},
 'Red': {'title': 'Please see a specialist soon',
   'meaning': 'Many signs that should be checked by a specialist.',
   'parent_message': 'Many answers show signs that should be checked by a specialist. This screening cannot diagnose autism or any other condition, but a full assessment can give you clear answers. Please book an appointment with a pediatrician or child development specialist as soon as you can, and ask about early intervention. Starting support early helps children learn and grow.'},
}
v2['risk_notes'] = {
 'Moderate': 'Your answers about birth, health and daily life include a few factors worth mentioning to your doctor. On their own they do not mean autism.',
 'High': 'Your answers about birth, health and daily life include several factors worth discussing with your doctor. On their own they do not mean autism, but together with the other answers they are a good reason for a check-up.',
}
v2['final_recommendations'] = [
 'This screening does not mean your child has autism. It only shows areas that may need a closer look.',
 'Early support helps every child learn and grow, whatever the result.',
 'If your result is Orange or Red: see a pediatrician, ask for hearing and vision checks, and ask about speech therapy or early intervention services.',
 'Trust your instincts. If you are worried, it is always okay to ask for help early. You do not need to wait.',
 'If you marked any health factors in Section A (for example deficiencies, growth worries, poor sleep, unfiltered drinking water or frequent stomach problems), talk to your doctor about them, even if the result is Green.',
]
SECTION_TITLES = {'A': 'Birth, health & daily life', 'B': 'Developmental milestones', 'C': 'Social connection & shared attention',
                  'D': 'Language & communication', 'E': 'Behaviour, senses & routines'}
PARENT_INTRO = {
 'A': 'Questions about your child’s birth, health and daily life. These do not mean autism on their own. Where you see “Not sure”, you can choose it if you don’t know the answer.',
 'B': 'Skills most children show by this age. Answer based on what your child usually does now.',
 'C': 'How your child connects with people and shares attention with you.',
 'D': 'How your child understands and uses words, sounds and gestures.',
 'E': 'Behaviours, interests and reactions to sounds, sights and touch. Many children do some of these sometimes. Answer based on what is usual for your child.',
}
NOT_SURE_SUBGROUPS = {'Birth & newborn period', 'Family history', 'Medical'}
EYE_OLD = 'Does your child make eye contact during feeding or play?'
EYE_NEW = 'Does your child make eye contact during conversation or play?'
REGRESSION_TEXT = 'Has your child lost words, babbling, or social skills they used to have?'
REGRESSION_ACTION = 'Losing skills that a child used to have is always important to check. Please see a pediatrician or child development specialist soon, whatever the result.'
EX = {
 'Does your child point to objects they want or find interesting?': 'Example: your child points at a bird in the sky and then looks at you, to share it with you, not only to ask for something.',
 'Does your child point to objects to show interest or ask for them?': 'Example: pointing at a toy on a shelf to ask for it, or pointing at a dog and looking at you to show you.',
 'Does your child look at you and then an object to share attention?': 'Example: your child sees a balloon, looks at you, then looks back at the balloon, as if saying “look!”',
 'Does your child imitate simple actions (clapping, facial expressions)?': 'Example: you clap your hands or stick out your tongue, and your child copies you.',
 'Does your child engage in pretend play (e.g., feeding a doll, talking on a toy phone)?': 'Example: pretending to cook food in a toy pot, feeding a doll, or talking on a pretend phone.',
 'Does your child pretend play (e.g., pretend cooking or role-playing)?': 'Example: pretending to cook food in a toy pot, playing “shop”, or pretending to be a doctor or teacher.',
 'How often does your child attempt two-way vocal interaction?': 'Example: you say something, your child makes a sound back, you answer, and they reply again, like a little conversation.',
 'How often does your child engage socially with caregivers?': 'Example: coming to you to play, sharing a smile, enjoying cuddles, or bringing you something to show you.',
 'How often does your child engage socially with caregivers or peers?': 'Example: coming to you or other children to play, sharing a smile, or bringing something to show.',
 'How often does your child appear “in their own world”?': 'Example: seeming not to notice the people around them for long periods, or not responding when spoken to, even though their hearing is fine.',
 'How often does your child appear “in their own world” (detached from social interactions)?': 'Example: seeming not to notice the people around them for long periods, or not responding when spoken to, even though their hearing is fine.',
 'Does your child flap hands, rock, or spin repeatedly?': 'Example: flapping hands, rocking the body, or spinning around again and again. Many children do this when excited; answer “Yes” if it happens a lot.',
 'Does your child flap hands, rock, or spin repeatedly when excited or stressed?': 'Example: flapping hands, rocking the body, or spinning around again and again. Answer “Yes” if it happens a lot.',
 'Does your child inspect objects unusually closely (spinning wheels, staring)?': 'Example: staring at a spinning fan or toy wheels for a long time, or looking at objects from the corner of the eye.',
 'Does your child show interest in people more than objects?': 'Example: enjoying looking at faces and people, rather than mostly at toys, lights or objects.',
 'Does your child try to gain your attention (sounds, gestures, eye contact)?': 'Example: calling out, tapping you, or holding up a toy so that you will look at them.',
 'Does your child follow a familiar adult around the room (showing interest)?': 'Example: following a parent from room to room to see what they are doing.',
 'Does your child show understanding of social cues (taking turns in conversation, recognizing others’ feelings)?': 'Example: noticing when a friend is sad, or waiting for their turn to speak.',
 'Does your child use different sounds for different needs?': 'Example: a different cry or sound when hungry, tired, or wanting to be picked up.',
 REGRESSION_TEXT: 'Example: a child who used to say a few words or wave bye-bye stops doing so, or stops responding to their name.',
}
def domain(sec, text):
    t = text.lower()
    if sec == 'C': return 'social'
    if sec == 'D': return 'communication'
    if sec == 'B': return 'everyday'
    if sec == 'E':
        if any(k in t for k in ('upset by small changes', 'line up', 'repeat certain')): return 'routines'
        if any(k in t for k in ('interest in interactive', 'interest in social games', 'own world')): return 'social'
        return 'sensory'
    return None

for g in v2['age_groups']:
    num = 0
    for s in g['sections']:
        s['title'] = 'Section %s: %s' % (s['id'], SECTION_TITLES[s['id']])
        s['parent_intro'] = PARENT_INTRO[s['id']]
        if s['id'] == 'B' and not any(q['key'] == 'B_regression' for q in s['questions']):
            s['questions'].append({'id': g['id'] + '_regression', 'key': 'B_regression', 'number': 0, 'text': REGRESSION_TEXT,
              'type': 'yes_no', 'options': [{'label': 'Yes', 'points': 1, 'concern': True}, {'label': 'No', 'points': 0, 'concern': False}],
              'red_flag': True, 'red_flag_action': REGRESSION_ACTION, 'age_band': g['label'], 'source': 'new (v2, proposed)',
              'original_number': None, 'note': None, 'scored_in': 'developmental', 'milestone': False, 'status': 'proposed, needs pediatrician review'})
        for q in s['questions']:
            num += 1
            q['number'] = num
            if s['id'] == 'A' and q.get('subgroup') in NOT_SURE_SUBGROUPS and q['type'] == 'yes_no' and len(q['options']) == 2:
                q['options'].append({'label': 'Not sure', 'points': 0, 'concern': False})
            if q['text'] == EYE_OLD and (g['age_months_min'] or 0) >= 36:
                q['text'] = EYE_NEW
            if q['text'] in EX: q['example'] = EX[q['text']]
            q['domain'] = domain(s['id'], q['text'])
            q.pop('raw_original', None)
    g['question_count'] = num
    g['developmental_score_max'] = sum(max(o['points'] for o in q['options']) for s in g['sections'] if s['id'] != 'A' for q in s['questions'])
    g['risk_score_max'] = sum(max(o['points'] for o in q['options']) for s in g['sections'] if s['id'] == 'A' for q in s['questions'])

v2['support_content'] = {
 'home_tips': {
  'communication': {'title': 'Communication', 'tips': [
    'Talk about what your child is doing and looking at, using short, simple words.',
    'After you speak, wait a few seconds so your child has a chance to answer in any way: a sound, a look, a gesture or a word.',
    'Respond warmly to every way your child communicates, including pointing, gestures and pictures.',
    'Look at picture books together every day and name the pictures.',
    'Sing simple songs and rhymes with actions, and pause so your child can join in.']},
  'social': {'title': 'Social play', 'tips': [
    'Join your child’s play on the floor and follow their lead, even if their play looks different.',
    'Play simple back-and-forth games like rolling a ball, peek-a-boo, or building blocks and knocking them down.',
    'Get down to your child’s eye level and use a warm, playful face and voice.',
    'Keep play short and fun, and stop before your child gets tired or upset.']},
  'sensory': {'title': 'Senses & comfort', 'tips': [
    'Notice which sounds, lights, textures or crowds are hard for your child, and reduce them when you can.',
    'Offer a quiet, calm corner where your child can rest when they feel overwhelmed.',
    'Give a gentle warning before loud or busy activities, and allow a comfort item or ear protection if it helps.',
    'Allow safe movement like swinging, jumping or rocking if it helps your child feel calm.']},
  'routines': {'title': 'Routines & changes', 'tips': [
    'Keep a predictable daily routine for meals, play and sleep.',
    'Prepare your child for changes ahead of time, using simple words or pictures.',
    'Use a simple picture plan: “first this, then that”.',
    'Respect your child’s favourite interests and use them to connect and learn together.']},
  'everyday': {'title': 'Everyday skills & play', 'tips': [
    'Break new skills into small steps and praise every try.',
    'Let your child practise everyday tasks like eating, dressing and tidying up, with help when needed.',
    'Make time for active play outdoors, like running, climbing and throwing a ball.',
    'Reduce screen time and replace it with play and talking together.']},
 },
 'doctor_visit_checklist': [
  'Bring this report, printed or on your phone.',
  'Write down your main worries and when you first noticed them.',
  'Note any skills your child has lost, and when.',
  'Bring your child’s health card, vaccination record and any past reports (birth, hearing, vision or blood tests).',
  'If you can, record short videos of the behaviours you want to ask about.',
  'Ask about hearing and vision tests.',
  'Ask about speech therapy, occupational therapy or early intervention services near you.',
  'Write your questions down before the visit, and ask when to come back for a follow-up.'],
 'about': [
  {'title': 'What is autism?', 'body': 'Autism is a lifelong difference in how a person communicates, connects with others and experiences the world. It is called a spectrum because every autistic person is different, with their own strengths and their own needs.'},
  {'title': 'Every child develops differently', 'body': 'Children learn skills at their own pace. Some differences are part of normal variation, and some mean a child may benefit from extra support. A difference is not a failure, by the child or by the parents.'},
  {'title': 'Neurodiversity', 'body': 'Neurodiversity means that brains naturally work in different ways. Autism, ADHD and other differences are part of this natural variety. Good support helps a child communicate, learn and feel comfortable. It is not about changing who they are.'},
  {'title': 'Signs that may need a closer look', 'body': 'Not responding to their name; little pointing or showing things; few gestures or words for their age; little shared smiling or eye contact; losing words or skills they used to have; very strong reactions to sounds, lights or textures; repeated movements or a very strong need for sameness. One sign alone does not mean autism.'},
  {'title': 'Why early support helps', 'body': 'Young children learn very quickly. Early support, such as speech therapy, play-based therapy and guidance for parents, helps every child build skills and confidence, whatever the reason for the differences. You do not need a diagnosis to start playing, talking and connecting more at home.'},
  {'title': 'About this app', 'body': 'This app is a screening and awareness tool for parents. It does not diagnose autism or any other condition. Only a qualified professional can make a diagnosis after a full assessment. Your answers stay on your phone.'},
 ],
}

# ---------------- v2b: research-brief changes (see questionnaire-changes-v2.md) ----------------
BACKGROUND_KEYS = {'A_preterm', 'A_nicu', 'A_birth_cry', 'A_low_birth_weight', 'A_family_autism_close', 'A_family_dev_other',
                   'A_seizures', 'A_hearing', 'A_vision'}
WATER = 'Use boiled or filtered drinking water to protect your child from tummy infections.'
DEF = 'Ask your doctor about a blood test and the right treatment or supplements.'
FOOD = 'Offer a variety of home-cooked foods (vegetables, fruit, lentils, eggs, meat, milk). If eating stays very limited, ask your doctor.'
BIRTH = 'Mention this to your doctor as part of your child’s birth history. On its own it is not an autism sign.'
SLEEP_12 = 'WHO advises 11–14 hours of sleep in 24 hours (including naps) for children aged 1–2. A regular, calm bedtime routine helps.'
SLEEP_GEN = 'A regular bedtime routine and a calm, dark room help sleep. If sleep problems continue, talk to your doctor.'
SCREEN_12 = 'WHO advises no sedentary screen time for 1-year-olds and no more than 1 hour a day at age 2; less is better. Talking and playing together help language grow.'
SCREEN_GEN = 'Keep screen time limited and replace it with active play, talking and reading together.'
ADVICE = {
 'A_cyanosis': BIRTH, 'A_jaundice': BIRTH, 'A_csection_complication': BIRTH, 'A_newborn_other': BIRTH,
 'A_growth': 'Ask your doctor to check your child’s weight and height on a growth chart.',
 'A_iron': DEF, 'A_b12': DEF, 'A_vitd': DEF,
 'A_breastfeeding': 'Good nutrition matters for every child. Ask your doctor or health worker about a balanced diet for your child’s age.',
 'A_weaning': FOOD, 'A_solids': FOOD, 'A_limited_diet': FOOD, 'A_picky': FOOD,
 'A_junk_food': 'Try to keep packaged snacks, sweets and fizzy drinks for rare treats, and offer fruit, home food and water instead.',
 'A_sleep_pattern': SLEEP_GEN, 'A_screen_time': None, 'A_sleep_duration': None,
 'A_lethargy': 'Ask your doctor for a check-up, including a test for anaemia (low blood).',
 'A_water': WATER,
 'A_gut': 'Tummy problems are common and treatable. Ask your doctor about them.',
}
WORRY_TEXT = 'Are you, or anyone close to your child, worried about how your child talks, plays or gets along with others?'
LANG_TEXT = 'Which languages are spoken with your child at home? (Choose all that apply.)'
HEARING_TEXT = 'Does your child have any hearing problems, or do you worry about their hearing?'
HEARING_EXAMPLE = 'Things to notice: does your child turn when you call their name, or look towards sounds such as a door, a phone or a familiar voice? If not, or if you are not sure, mention it to your doctor.'
POINT_ITEMS = [
 ('C_follow_point', 'Does your child follow your pointing finger to look at what you are showing them?',
  'Example: you point at a cat or a toy on the other side of the room and say “look!”, and your child looks at the cat or toy, not just at your hand.'),
 ('C_point_share', 'Does your child point at things to share them with you, not only to ask for them?',
  'Example: your child points at an aeroplane or a dog and then looks at you, just so you can enjoy it together.'),
]
LANG_OPTIONS = ['Urdu', 'Punjabi', 'Pashto', 'Sindhi', 'Saraiki', 'Balochi', 'Hindko', 'English', 'Other']
LANG_NOTE = 'Count words in any language your child uses (Urdu, Punjabi, Pashto, English or any other).'
REG_TEXT_V2 = 'Has your child stopped using words, babbling, gestures or social skills they used to have?'
REG_ACTION_UNDER3 = 'Losing skills is always important. This is not a diagnosis, but please see a doctor now and ask for a referral to a child development or autism specialist.'
REG_ACTION_3PLUS = 'Losing skills is always important. This is not a diagnosis, but please see a doctor now. A pediatrician or pediatric neurologist should check this first.'
import re
def is_language_item(q):
    return bool(re.search(r'\b(word|words|sentence|sentences|phrases|speak|babble|say)\b', q['text'].lower()))
for g in v2['age_groups']:
    young = (g['age_months_min'] or 0) < 24
    num = 0
    for s in g['sections']:
        if s['id'] == 'A':
            keys = [q['key'] for q in s['questions']]
            pre = []
            if 'A_worry' not in keys:
                pre.append({'id': g['id'] + '_worry', 'key': 'A_worry', 'number': 0, 'text': WORRY_TEXT, 'type': 'yes_no',
                  'options': [{'label': 'Yes', 'points': 0, 'concern': True}, {'label': 'No', 'points': 0, 'concern': False}],
                  'red_flag': False, 'red_flag_action': None, 'age_band': g['label'], 'source': 'new (v2b, NICE 1.2.2)', 'original_number': None,
                  'note': None, 'subgroup': 'Your observations', 'scored_in': 'none', 'category': 'parent_concern', 'status': 'proposed, needs pediatrician review'})
            if 'A_home_languages' not in keys:
                pre.append({'id': g['id'] + '_languages', 'key': 'A_home_languages', 'number': 0, 'text': LANG_TEXT, 'type': 'multi_choice',
                  'options': [{'label': l, 'points': 0, 'concern': False} for l in LANG_OPTIONS],
                  'red_flag': False, 'red_flag_action': None, 'age_band': g['label'], 'source': 'new (v2b, NICE 1.2.6)', 'original_number': None,
                  'note': 'This question is not scored. It helps your doctor understand your child’s language.', 'subgroup': 'Your observations', 'scored_in': 'none', 'category': 'info'})
            s['questions'] = pre + s['questions']
            for q in s['questions']:
                if q['key'] in ('A_worry', 'A_home_languages'): continue
                if q['key'] in BACKGROUND_KEYS:
                    q['category'] = 'background'; q['scored_in'] = 'background'
                else:
                    q['category'] = 'general_health'; q['scored_in'] = 'health'
                    adv = ADVICE.get(q['key'], 'Talk to your doctor about this at your next visit.')
                    if q['key'] == 'A_screen_time': adv = SCREEN_12 if young else SCREEN_GEN
                    if q['key'] == 'A_sleep_duration': adv = SLEEP_12 if young else SLEEP_GEN
                    q['health_advice'] = adv
        # v2c (Dec 2026): section names for localized headings, hearing wording, pointing items
        s['name'] = SECTION_TITLES[s['id']]
        if s['id'] == 'A':
            for q in s['questions']:
                if q['key'] == 'A_hearing':
                    q['text'] = HEARING_TEXT; q['example'] = HEARING_EXAMPLE
        if s['id'] == 'C':
            have = {q['key'] for q in s['questions']}
            for key, text, ex in POINT_ITEMS:
                if key not in have:
                    s['questions'].append({'id': g['id'] + '_' + key.lower(), 'key': key, 'number': 0, 'text': text, 'type': 'yes_no',
                      'options': [{'label': 'Yes', 'points': 0, 'concern': False}, {'label': 'No', 'points': 1, 'concern': True}],
                      'red_flag': False, 'red_flag_action': None, 'age_band': g['label'], 'source': 'new (v2c, original wording)',
                      'original_number': None, 'note': None, 'example': ex, 'domain': 'social', 'milestone': False,
                      'category': 'autism_signs', 'scored_in': 'autism_signs', 'status': 'proposed, needs pediatrician review'})
        for q in s['questions']:
            if q['key'] == 'B_regression':
                q['text'] = REG_TEXT_V2
                q['example'] = EX[REGRESSION_TEXT]
                q['options'] = [{'label': 'Yes', 'points': 0, 'concern': True}, {'label': 'No', 'points': 0, 'concern': False}]
                q['scored_in'] = 'none'; q['category'] = 'regression'; q['force_zone'] = 'Red'
                q['red_flag_action'] = REG_ACTION_3PLUS if (g['age_months_min'] or 0) >= 36 else REG_ACTION_UNDER3
            if s['id'] in ('B', 'D') and q['type'] in ('yes_no', 'scaled') and q.get('category') != 'regression' and is_language_item(q) and not q.get('note'):
                q['note'] = LANG_NOTE
            if s['id'] in ('B', 'C', 'D', 'E'):
                q.setdefault('category', {'B': 'milestones'}.get(s['id'], 'autism_signs'))
                q['scored_in'] = q.get('scored_in') if q.get('category') == 'regression' else ('milestones' if s['id'] == 'B' else 'autism_signs')
            num += 1; q['number'] = num
    g['question_count'] = num
    def mx(pred): return sum(max(o['points'] for o in q['options']) for s in g['sections'] for q in s['questions'] if pred(s, q))
    g['milestones_score_max'] = mx(lambda s, q: q['scored_in'] == 'milestones')
    g['autism_signs_score_max'] = mx(lambda s, q: q['scored_in'] == 'autism_signs')
    g['developmental_score_max'] = g['milestones_score_max'] + g['autism_signs_score_max']
    g['background_score_max'] = mx(lambda s, q: q['scored_in'] == 'background')
    g['health_score_max'] = mx(lambda s, q: q['scored_in'] == 'health')
    g.pop('risk_score_max', None)
    if g['id'] == 'g1':
        g['age_months_max_app'] = 23

v2['scoring'] = {
 'version': 'v2b (proposed, needs pediatrician review)',
 'scores': {
   'milestones': 'Section B points (general development; Yes = 0, No = 1).',
   'autism_signs': 'Sections C–E points (social, communication, behaviour/senses).',
   'developmental': 'milestones + autism_signs; compared with the age group’s proposed bands to get the base zone.',
   'background': 'Background factors (Section A, evidence-based). Can only lift Grey to Orange.',
   'health': 'General health — not autism-specific. Never changes the zone.'},
 'zone_order': ['Green', 'Grey', 'Orange', 'Red'],
 'band_set': 'proposed',
 'milestone_auto_flag': {'section': 'B', 'no_count_threshold': 3, 'minimum_zone': 'Orange'},
 'parent_concern': {'question_key': 'A_worry', 'minimum_zone': 'Grey'},
 'background_lift': {'min_points': 2, 'from_zone': 'Grey', 'to_zone': 'Orange'},
 'force_zone_questions': {'B_regression': 'Red'},
 'algorithm': [
   '1. Base zone from the developmental score (Sections B–E) using the age group’s proposed bands.',
   '2. Milestone rule: 3 or more “No” answers to Section B milestone questions → at least Orange.',
   '3. Parent concern: “Yes” to the worry question lifts Green to Grey.',
   '4. Background factors: 2 or more background factors lift Grey to Orange (never higher).',
   '5. Loss of skills: “Yes” → Red (“see a doctor now”), whatever the score.',
   '6. Red-flag items (seizures, hearing, vision, loss of skills) always show their own message. General-health answers show health advice and never change the zone.'],
 'status': 'Score bands are not clinically validated; they will be reviewed by a pediatrician before public release.',
}
v2.pop('risk_notes', None)
v2['zone_messages']['Red']['title'] = 'Please see a specialist soon'
v2['zone_messages']['Red']['parent_message'] = ('Many answers show signs that should be checked by a specialist, or your child has lost skills they used to have. '
  'This is not a diagnosis, but please see a doctor now. Book an appointment with a pediatrician or child development specialist, ask for hearing and vision checks, '
  'and ask about early intervention. Starting support early helps children learn and grow.')
v2['zone_messages']['Orange']['parent_message'] = ('Several answers show signs that may need a closer look. This is not a diagnosis and does not mean your child has autism. '
  'Please talk to a pediatrician or child development specialist soon, and ask for hearing and vision checks. Many children with these answers turn out to have a speech delay, '
  'a hearing problem or another need, and early help works best for every child.')
v2['orange_red_notice'] = 'This result is not a diagnosis. Please ask your doctor for a hearing test and an eye (vision) check.'
v2['under_12_note'] = 'This check starts at 12 months. For younger babies, follow your doctor’s regular check-ups and talk to them about any worries.'
v2['background_note'] = 'Background factors help your doctor understand your child. On their own they do not mean autism.'
v2['health_note'] = 'General health — not autism-specific. These answers never change the result zone.'
v2['final_recommendations'][4] = ('If you marked any general health items (for example deficiencies, growth worries, poor sleep, unfiltered drinking water or frequent stomach problems), '
  'talk to your doctor about them, even if the result is Green. They are not autism signs, but they matter for your child’s health.')
sc = v2['support_content']
sc['about'] = [a for a in sc['about'] if a['title'] != 'About this app']
sc['about'] += [
 {'title': 'Vaccines do not cause autism', 'body': 'Large studies have found no link between vaccines and autism. In December 2025, the World Health Organization’s vaccine safety committee again stated that there is no evidence that vaccines cause autism. Keep your child’s vaccinations up to date.',
  'sources': ['https://www.who.int/news/item/11-12-2025-statement-gacvs-vaccines-autism', 'https://pubmed.ncbi.nlm.nih.gov/24814559/']},
 {'title': 'Girls and masking', 'body': 'Autism is often missed in girls. Some girls copy other children, seem quiet or “very good”, and hide their difficulties, then feel exhausted or have meltdowns at home. Being a girl is never a reason to worry less.',
  'sources': ['https://pubmed.ncbi.nlm.nih.gov/28545751/', 'https://www.nice.org.uk/guidance/cg128/chapter/recommendations']},
 {'title': 'Homes with more than one language', 'body': 'Speaking more than one language at home does not harm a child’s language development, including for autistic children. Keep using the languages your family speaks. When you answer questions about words, count words in any language your child uses.',
  'sources': ['https://pubmed.ncbi.nlm.nih.gov/38065434/']},
 {'title': 'Play-based support led by parents', 'body': 'Parents can do a lot at home: follow your child’s lead in play, take turns, name what your child is looking at, and celebrate every way they communicate. Research, including a study in Pakistan, shows that parent-led support can improve children’s communication. The WHO Caregiver Skills Training programme is built on this idea.',
  'sources': ['https://pubmed.ncbi.nlm.nih.gov/26704571/', 'https://www.who.int/teams/mental-health-and-substance-use/treatment-care/who-caregivers-skills-training-for-families-of-children-with-developmental-delays-and-disorders']},
 {'title': 'About this app', 'body': 'This app is a developmental check-in and screening aid for parents. It is not a validated diagnostic tool and does not diagnose autism or any other condition. Only a qualified professional can make a diagnosis after a full assessment. Score bands are not clinically validated; they will be reviewed by a pediatrician before public release. Your answers stay on your phone.'},
]

os.makedirs(os.path.dirname(OUT), exist_ok=True)
json.dump(v2, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('wrote', OUT, [(g['id'], g['question_count'], g['milestones_score_max'], g['autism_signs_score_max'], g['background_score_max'], g['health_score_max']) for g in v2['age_groups']])
