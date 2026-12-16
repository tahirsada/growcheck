import json, re, copy
P=json.load(open('/workspace/autism-app/build-scripts/parsed.json',encoding='utf-8'))

GROUPS=[
 dict(id='g1',label='12–18 months',min=12,max=18,orig=[(0,7),(8,12),(13,18),(19,None)],prop=[(0,5),(6,9),(10,13),(14,None)]),
 dict(id='g2',label='2–3 years (24–36 months)',min=24,max=36),
 dict(id='g3',label='3–4 years',min=36,max=48),
 dict(id='g4',label='4–5 years',min=48,max=60),
 dict(id='g5',label='5–6 years',min=60,max=72),
 dict(id='g6',label='6–7 years',min=72,max=84),
 dict(id='g7',label='7+ years',min=84,max=None),
]
for g in GROUPS[1:]:
    g['orig']=[(0,8),(9,14),(15,20),(21,None)]; g['prop']=[(0,6),(7,10),(11,14),(15,None)]
ZN=['Green','Grey','Orange','Red']

TYPOS=[]
def fix(t, grp, num):
    o=t
    t=re.sub(r'\s*Yes / No\s*$','',t)
    t=t.replace('?(Scaled)','?').replace('(Scaled)?','?').replace(' (Scaled)?','?').replace('interaction(Scaled)','interaction')
    t=t.replace(' (Scaled)','').replace('(Scaled)','')
    t=t.replace('4-5 word','4–5 word')
    t=re.sub(r' +',' ',t).strip()
    t=t.replace(' ?','?')
    return t

YN_RISK=lambda: [dict(label='Yes',points=1,concern=True),dict(label='No',points=0,concern=False)]
YN_DEV=lambda: [dict(label='Yes',points=0,concern=False),dict(label='No',points=1,concern=True)]
SC_RISK=lambda: [dict(label='Never',points=0,concern=False),dict(label='Sometimes',points=1,concern=False),dict(label='Often / Always',points=2,concern=True)]
SC_DEV=lambda: [dict(label='Never',points=2,concern=True),dict(label='Sometimes',points=1,concern=False),dict(label='Often / Always',points=0,concern=False)]

def A_items(gid):
    young = gid=='g1'; toddler = gid=='g2'
    items=[]
    def add(key,text,src,sub,orig=None,rf=None,note=None):
        items.append(dict(key=key,text=text,source=src,subgroup=sub,original_number=orig,red_flag=bool(rf),red_flag_action=rf,note=note))
    sub='Birth & newborn period'
    add('preterm','Was your child born prematurely (before 37 weeks)?','original',sub,4)
    add('nicu','Did your child need NICU admission after birth?','original',sub,5)
    add('birth_cry','Did your baby NOT cry immediately at birth (cried late, or needed help to start breathing / resuscitation)?','new',sub)
    add('cyanosis','Did your baby turn blue (cyanosis) at birth or in the first days of life?','new',sub)
    add('jaundice','Did your baby have jaundice (yellow skin or eyes) that needed light treatment (phototherapy) or lasted more than 2 weeks?','new',sub)
    add('csection_complication','Was your baby born by emergency C-section because of a complication (for example, baby in distress or a difficult labour)?','new',sub,note='A planned C-section with no complication should be answered "No".')
    add('low_birth_weight','Was your baby’s birth weight low (less than 2.5 kg)?','new',sub)
    add('newborn_other','Did a doctor report any other problem in the newborn period (for example, abnormal thyroid screening, serious infection, breathing problems or low blood sugar)?','new',sub)
    sub='Family history'
    add('family_autism_close','Has a parent, brother or sister of the child been diagnosed with autism?','new',sub)
    add('family_dev_other','Has anyone else in the family (grandparents, aunts, uncles, cousins) been diagnosed with autism, or has any close relative had developmental delay, intellectual disability or significant speech delay?','new',sub)
    sub='Medical'
    add('seizures','Has your child had seizures or unexplained fits?','original',sub,6,rf='See a doctor promptly about the seizures/fits, whatever the zone result.')
    add('hearing','Does your child not respond to loud sounds or familiar voices?','original',sub,7,rf='Ask your doctor for a hearing test, whatever the zone result.')
    add('vision','Do you suspect vision problems (not fixing gaze, not tracking)?','original',sub,8,rf='Ask your doctor for an eye/vision check, whatever the zone result.')
    sub='Growth, nutrition & deficiencies'
    add('growth','Has a doctor or health worker told you that your child’s weight or height is below normal for their age (underweight, short, or not growing well)?','new',sub)
    add('iron','Has your child ever been diagnosed with iron deficiency?','original',sub,1)
    add('b12','Has your child been diagnosed with Vitamin B12 deficiency?','original',sub,2)
    add('vitd','Has your child been diagnosed with Vitamin D deficiency?','original',sub,3)
    if young or toddler:
        add('breastfeeding','Was your child not breastfed, or breastfed for less than 6 months?','new',sub)
    if young:
        add('weaning','Were soft or mashed foods (for example, puree, khichri or porridge) started late (after 8 months), or does your child still refuse most solid foods?','new',sub,note='"After 8 months" is a proposed threshold for pediatrician review.')
    elif toddler:
        add('picky_eating','Does your child still refuse most family foods, or eat only a very small number of foods?','new',sub)
    else:
        add('limited_diet','Does your child eat a very limited variety of foods (for example, refuses most fruits, vegetables, meat, eggs or lentils)?','new',sub)
    add('junk_food','Does your child have packaged snacks, sweets, chips, biscuits or sugary/fizzy drinks on most days?','new',sub)
    sub='Sleep & daily life'
    add('sleep_pattern','Does your child have very poor sleep patterns (frequent night waking, difficulty settling)?','original',sub,9)
    hrs={'g1':11,'g2':11,'g3':10,'g4':10,'g5':10,'g6':9,'g7':9}[gid]
    add('sleep_duration',f'Does your child usually sleep less than {hrs} hours in total in 24 hours (including naps)?','new',sub,note='Hour threshold is proposed for pediatrician review.')
    if young:
        st='Does your child watch screens (mobile phone, TV, tablet) on most days?'
    elif gid in('g2','g3','g4'):
        st='Does your child spend more than 1 hour a day on screens (mobile phone, TV, tablet)?'
    else:
        st='Does your child spend more than 2 hours a day on screens (mobile phone, TV, tablet), not counting schoolwork?'
    add('screen_time',st,'new_from_intake',sub,note='Screen-time threshold is proposed for pediatrician review.')
    add('lethargy','Does your child appear unusually inactive or lethargic most days?','original',sub,10)
    sub='Water & digestion'
    add('water','Does your child usually drink tap, well or hand-pump water that has NOT been filtered or boiled?','new',sub)
    add('gut','Does your child often have stomach problems (constipation, diarrhoea, bloating or tummy pain)?','new_from_intake',sub)
    return items

SECT_TITLES={'A':'Section A: Birth, Medical & Health History',
 'B':'Section B: Developmental Milestones (Critical Section)',
 'C':'Section C: Social Interaction & Joint Attention',
 'D':'Section D: Language & Communication',
 'E':'Section E: Behavior, Sensory & Repetitive Signs'}
SECT_NOTES={'A':'Risk modifiers. These alone do NOT mean autism, and they can never move a child up a zone on their own. They increase concern only when combined with developmental signs in Sections B–E. Yes = 1 point, No = 0 points.',
 'B':'These milestones are expected by {age}. Yes = 0 points, No = 1 point. If 3 or more answers here are “No” → automatic Orange Zone flag, regardless of total score.',
 'C':'Concerns are flagged if responses are “No”. Yes = 0, No = 1. Scaled: Never = 2, Sometimes = 1, Often/Always = 0.',
 'D':'Yes = 0, No = 1. Scaled: Never = 2, Sometimes = 1, Often/Always = 0.',
 'E':'Yes = 1, No = 0. Scaled: Never = 0, Sometimes = 1, Often/Always = 2.'}
AGE_TXT={'g1':'12–18 months','g2':'2–3 years','g3':'3–4 years','g4':'4–5 years','g5':'5–6 years','g6':'6–7 years','g7':'7+ years'}

out_groups=[]
for gi,(g,pg) in enumerate(zip(GROUPS,P)):
    n=0; secs=[]
    for S in 'ABCDE':
        qs=[]
        if S=='A':
            for it in A_items(g['id']):
                n+=1
                qs.append(dict(id=f"{g['id']}_q{n:02d}",key='A_'+it['key'],number=n,text=it['text'],type='yes_no',
                    options=YN_RISK(),red_flag=it['red_flag'],red_flag_action=it['red_flag_action'],age_band=g['label'],
                    source=it['source'],original_number=it['original_number'],subgroup=it['subgroup'],note=it['note'],scored_in='risk'))
        else:
            for q in pg['sections'][S]:
                n+=1
                t=fix(q['raw'],g['id'],q['orig_num'])
                scaled=t.lower().startswith('how often')
                if S=='E': opts=SC_RISK() if scaled else YN_RISK()
                else: opts=SC_DEV() if scaled else YN_DEV()
                qs.append(dict(id=f"{g['id']}_q{n:02d}",key=f"{S}_{q['orig_num']}",number=n,text=t,type='scaled' if scaled else 'yes_no',
                    options=opts,red_flag=False,red_flag_action=None,age_band=g['label'],source='original',original_number=q['orig_num'],
                    raw_original=q['raw'],note=None,scored_in='developmental',milestone=(S=='B')))
        secs.append(dict(id=S,title=SECT_TITLES[S],instructions=SECT_NOTES[S].format(age=AGE_TXT[g['id']]),questions=qs))
    dev_max=sum(max(o['points'] for o in q['options']) for s in secs[1:] for q in s['questions'])
    risk_max=len(secs[0]['questions'])
    def zl(cuts,status):
        return [dict(zone=ZN[i],min=a,max=b,status=status) for i,(a,b) in enumerate(cuts)]
    out_groups.append(dict(id=g['id'],label=g['label'],age_months_min=g['min'],age_months_max=g['max'],
        sections=secs,question_count=n,developmental_score_max=dev_max,risk_score_max=risk_max,
        zones=dict(original=dict(applies_to='Original total: original 10 Section A items + Sections B–E (max 35)',bands=zl(g['orig'],'original')),
                   proposed=dict(applies_to=f'Developmental score: Sections B–E only (max {dev_max}). Section A handled by risk adjustment.',
                                 status='proposed, needs pediatrician review',bands=zl(g['prop'],'proposed, needs pediatrician review')))))

# typo log (computed from diff)
typos=[]
for g in out_groups:
    for s in g['sections'][1:]:
        for q in s['questions']:
            if q['raw_original']!=q['text']:
                typos.append((g['label'],q['number'],q['original_number'],q['raw_original'],q['text']))
json.dump(typos,open('/workspace/autism-app/build-scripts/typos.json','w'),ensure_ascii=False,indent=1)

MESSAGES={
 'Green':dict(title='Green Zone: On track',meaning='Development appears age-appropriate.',
   parent_message='Your child’s development looks on track for their age. Keep talking, playing and reading together every day. Continue normal monitoring and repeat this check when your child reaches the next age group, or sooner if you have new worries.'),
 'Grey':dict(title='Grey Zone: Watch and re-check',meaning='Mild or uneven development.',
   parent_message='Some answers show mild or uneven development. This is common and does not mean your child has autism. Increase social interaction and play (talking, singing, turn-taking games, less screen time) and re-screen after 3 months. If you are worried before then, talk to your pediatrician.'),
 'Orange':dict(title='Orange Zone: Contact a doctor',meaning='Multiple red flags present.',
   parent_message='Several answers show signs that should be checked by a professional. Please consult a pediatrician or developmental specialist soon. Ask for hearing and vision screening and about developmental therapy or early intervention. This result is not a diagnosis, but early help leads to better outcomes.'),
 'Red':dict(title='Red Zone: Get a professional evaluation now',meaning='High risk for neurodevelopmental disorder.',
   parent_message='Many answers show signs of a possible developmental difference. Immediate professional evaluation is recommended: please book an appointment with a pediatrician, child neurologist or developmental specialist as soon as possible, and ask for hearing and vision screening. This result is not a diagnosis. Acting early gives your child the best support.'),
}
RISK_LEVELS=[dict(level='Low',min=0,max=2),dict(level='Moderate',min=3,max=5),dict(level='High',min=6,max=None)]
RISK_NOTES={'Moderate':'Your answers about birth, health and daily habits include a few risk factors. Please discuss them with your doctor at your child’s next check-up.',
 'High':'Your answers about birth, health and daily habits include several risk factors. Please discuss them with your doctor; tests such as a blood count, iron, Vitamin D and B12 levels may be suggested.'}

RECS=['This screening does not mean your child has autism.','Early identification leads to better outcomes.',
 'If in Orange or Red Zone: consult a pediatrician; request hearing and vision screening; ask about developmental therapy / early intervention.',
 'Trust your instincts. Delay is harmful.',
 'If any health risk factors were marked in Section A (for example deficiencies, growth concerns, poor sleep, unsafe drinking water or frequent stomach problems), discuss them with your doctor even if the result is Green.']

DISCLAIMER=('This questionnaire is a screening and awareness aid for parents. It is NOT a diagnostic test and cannot confirm or rule out autism or any other condition. '
 'Results show a level of concern only. A diagnosis can only be made by a qualified professional (pediatrician, child neurologist, developmental pediatrician or child psychologist) after a full assessment. '
 'If you are worried about your child at any time, contact a doctor, whatever the result. The cut-offs marked “proposed” have not yet been reviewed or validated by a pediatrician.')

LICENSING=[
 ('Overall','The questions are taken from the client’s own age-group template plus new items written for this revision. They are paraphrased rather than copied, but several closely resemble items in published tools. Before public release, have the content checked against those tools and get permission where needed.'),
 ('M-CHAT-R/F (Robins, Fein & Barton)','Items such as pointing to show interest, responding to name, pretend play, interest in other children, imitation, eye contact, showing/sharing attention, unusual finger or hand movements, and over-sensitivity to noise resemble M-CHAT-R/F items (12–18 month and 2–3 year forms especially). The M-CHAT-R/F is copyrighted. Free use is generally allowed for clinical, research and educational purposes, but use in apps, electronic or commercial products requires permission from the authors (see mchatscreen.com). Do not label the app as “M-CHAT” or reproduce its wording or scoring without permission.'),
 ('CDC “Learn the Signs. Act Early.” milestones','Milestone items (for example two-word phrases, walking up stairs, pretend play, two-step instructions, standing on one foot, counting, dressing) resemble the CDC milestone checklists. CDC materials are generally in the public domain and free to use, but the CDC name and logo must not be used in a way that suggests endorsement, and adapted content should not be presented as official CDC material.'),
 ('ASQ-3 / other tools','Some motor and self-help milestones are similar to items in commercial tools such as ASQ-3 (Brookes Publishing), which are copyrighted. The wording here is generic, but a reviewer should confirm no item is copied verbatim.'),
 ('Health thresholds','The sleep-hour and screen-time thresholds follow the general direction of widely published pediatric guidance (for example WHO guidance on screen time for under-5s and pediatric sleep recommendations). The low birth weight cut-off (2.5 kg) and prematurity cut-off (37 weeks) are standard definitions. All thresholds are marked proposed and should be confirmed by the reviewing pediatrician.'),
]

data=dict(schema_version='1.0',title='Early Developmental & Autism Risk Screening: Parent Questionnaire',version='v1 (draft for review)',
  languages=['en'],planned_languages=['ur'],
  disclaimer=DISCLAIMER,
  answering_instructions='Please answer honestly based on your child’s usual behavior over the past 2 months.',
  scoring=dict(
   section_scoring={'A':'Yes = 1, No = 0 (risk score)','B':'Yes = 0, No = 1','C':'Yes = 0, No = 1; Scaled: Never 2, Sometimes 1, Often/Always 0','D':'Yes = 0, No = 1; Scaled: Never 2, Sometimes 1, Often/Always 0','E':'Yes = 1, No = 0; Scaled: Never 0, Sometimes 1, Often/Always 2'},
   developmental_score='Sum of points from Sections B, C, D and E.',
   risk_score='Sum of points from Section A.',
   algorithm=[
    '1. Compute developmental_score (Sections B–E) and risk_score (Section A).',
    '2. Assign the base zone from developmental_score using the age group’s proposed bands.',
    '3. Milestone auto-flag: if 3 or more Section B answers are “No”, the zone is at least Orange.',
    '4. Risk adjustment: if risk level is High (risk_score ≥ 6) AND the zone after steps 2–3 is Grey or Orange, move up one zone (Grey→Orange, Orange→Red). Never move up from Green; never move more than one zone.',
    '5. Red-flag items (seizures, no response to sounds/voices, suspected vision problems): if answered with the concern answer, always show the item’s medical follow-up message, whatever the zone. They do not change the zone.',
    '6. Show the zone message, plus the risk note if risk level is Moderate or High, plus any red-flag messages.'],
   milestone_auto_flag=dict(section='B',no_count_threshold=3,minimum_zone='Orange'),
   risk_levels=RISK_LEVELS,risk_adjustment=dict(applies_when_risk_level='High',applies_to_zones=['Grey','Orange'],steps_up=1,status='proposed, needs pediatrician review'),
   risk_level_status='proposed, needs pediatrician review',
   legacy_scoring='Original method for comparison only: total = original 10 Section A items (keys A_iron, A_b12, A_vitd, A_preterm, A_nicu, A_seizures, A_hearing, A_vision, A_sleep_pattern, A_lethargy) + Sections B–E, against the original bands.'),
  zone_messages=MESSAGES,risk_notes=RISK_NOTES,final_recommendations=RECS,licensing_notes=[dict(tool=a,note=b) for a,b in LICENSING],
  age_groups=out_groups)
# strip raw_original from json? keep for traceability but rename
json.dump(data,open('/workspace/autism-app/questionnaire-v1.json','w'),ensure_ascii=False,indent=2)
for g in out_groups:
    print(g['label'],g['question_count'],[len(s['questions']) for s in g['sections']],g['developmental_score_max'],g['risk_score_max'])
print(len(typos))
for t in typos[:60]: print(t)
