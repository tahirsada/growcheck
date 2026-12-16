import json
from docx import Document
from docx.shared import Pt, RGBColor, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
D=json.load(open('/workspace/autism-app/questionnaire-v1.json',encoding='utf-8'))
doc=Document()
st=doc.styles['Normal']; st.font.name='Calibri'; st.font.size=Pt(10)
for s in doc.sections:
    s.left_margin=s.right_margin=Cm(1.8); s.top_margin=s.bottom_margin=Cm(1.6)
def shade(cell,hexc):
    tcPr=cell._tc.get_or_add_tcPr(); sh=OxmlElement('w:shd'); sh.set(qn('w:val'),'clear'); sh.set(qn('w:color'),'auto'); sh.set(qn('w:fill'),hexc); tcPr.append(sh)
def table(rows,header,widths=None,fill='D9E2F3'):
    t=doc.add_table(rows=1,cols=len(header)); t.style='Table Grid'
    for i,h in enumerate(header):
        c=t.rows[0].cells[i]; c.text=''; r=c.paragraphs[0].add_run(h); r.bold=True; shade(c,fill)
    for row in rows:
        cells=t.add_row().cells
        for i,v in enumerate(row):
            cells[i].text=''
            p=cells[i].paragraphs[0]
            if isinstance(v,tuple):
                txt,kw=v; r=p.add_run(txt)
                if kw.get('bold'): r.bold=True
                if kw.get('color'): r.font.color.rgb=RGBColor.from_string(kw['color'])
                if kw.get('fill'): shade(cells[i],kw['fill'])
            else: p.add_run(str(v))
    if widths:
        t.autofit=False
        for i,w in enumerate(widths): t.columns[i].width=Cm(w)
        for row in t.rows:
            for i,w in enumerate(widths): row.cells[i].width=Cm(w)
    for row in t.rows:
        for c in row.cells:
            for p in c.paragraphs:
                p.paragraph_format.space_after=Pt(0)
                for r in p.runs: r.font.size=Pt(9)
    doc.add_paragraph()
    return t
def para(text,bold=False,italic=False,size=None,color=None):
    p=doc.add_paragraph(); r=p.add_run(text); r.bold=bold; r.italic=italic
    if size: r.font.size=Pt(size)
    if color: r.font.color.rgb=RGBColor.from_string(color)
    return p
def bullet(text): doc.add_paragraph(text,style='List Bullet')

t=doc.add_heading(D['title'],0)
para('Revised questionnaire with numbering and scoring, '+D['version']+'. Prepared for app development (English first; Urdu and other languages to follow).',italic=True)
doc.add_heading('Introduction',1)
para('This document contains seven age-specific parent questionnaires (12–18 months up to 7+ years). Each has five sections (A–E), ordered from birth onward: Section A covers birth, family, medical and health history; Sections B–E cover milestones, social interaction, language, and behaviour/sensory signs. Questions are numbered continuously within each age group. At the end, the app shows parents one of four zones: Green (on track), Grey (watch and re-check), Orange (contact a doctor) or Red (get a professional evaluation now).')
para('What changed in this revision:',bold=True)
for b in ['Section A renamed “Birth, Medical & Health History” and expanded: birth history, family history, nutrition (breastfeeding / weaning / junk food), weight/height for age, sleep, drinking water, digestion and screen time were added as numbered Yes/No questions in the same pattern and scoring direction (Yes = 1 point). Existing preterm/NICU questions now sit next to the new birth questions; iron, B12 and Vitamin D questions sit with nutrition and growth.',
 'No new sections were added: every age group still has 5 sections (A–E).',
 'Sections B–E are unchanged apart from formatting/typo fixes (listed in the appendix).',
 'Because Section A is now longer, it is scored separately as a “risk score” that can raise concern only when developmental signs are already present. Zone cut-offs were adjusted accordingly and are labelled “proposed, needs pediatrician review” with the original cut-offs shown beside them.']: bullet(b)
doc.add_heading('Disclaimer',1)
para(D['disclaimer'],bold=True,color='9C0006')

doc.add_heading('How to answer',1)
para(D['answering_instructions'])
table([[k,v] for k,v in D['scoring']['section_scoring'].items()],['Section','Points per answer'],[3,14])
para('A “concern” answer is the one that scores points (shown in red in the tables below).',italic=True)

doc.add_heading('Scoring and results',1)
doc.add_heading('How totals are computed',2)
para('Developmental score = points from Sections B + C + D + E (maximum 25 in every age group).')
para('Risk score = points from Section A (maximum 26 for 12–18 months and 2–3 years; 25 for older groups). Risk level (proposed, needs pediatrician review): Low 0–2, Moderate 3–5, High 6 or more.')
doc.add_heading('Result algorithm (for the app)',2)
for s in D['scoring']['algorithm']: para(s)
para('Why this change: in the original method, the 10 Section A points were added straight into the total, so a child with only medical/birth risk factors could reach the Grey Zone (for example, 8 Section A “Yes” answers at 12–18 months = Grey) without any developmental sign. With 15–16 more Section A questions, this effect would become much stronger. Scoring Section A separately and letting it raise the zone only when Grey or Orange signs already exist keeps the rule that risk factors “alone do NOT mean autism but increase concern when combined”.',italic=True)

doc.add_heading('Zone cut-offs: original vs proposed',2)
para('Proposed bands were derived by scaling the original bands to the developmental score (25/35 of the original scale, rounded), because Section A points are no longer in the total. All proposed bands need pediatrician review.',italic=True)
rows=[]
fills={'Green':'C6EFCE','Grey':'E7E6E6','Orange':'FCE4D6','Red':'FFC7CE'}
for g in D['age_groups']:
    for o,p in zip(g['zones']['original']['bands'],g['zones']['proposed']['bands']):
        f=lambda b: f"{b['min']}–{b['max']}" if b['max'] is not None else f"{b['min']}+"
        rows.append([g['label'],(o['zone'],{'fill':fills[o['zone']],'bold':True}),f(o)+' (total incl. Section A)',(f(p)+' (B–E only), proposed, needs pediatrician review',{})])
table(rows,['Age group','Zone','Original cut-off','Proposed cut-off'],[3.5,2,4.5,7])
para('Red Zone also applies, as in the original, where the milestone auto-flag is triggered (see open questions: the original says “automatic Orange Zone flag” in Section B but “Red Zone: … OR milestone auto-flag” in the zone list; the app currently uses Orange as the minimum).',italic=True)

doc.add_heading('Parent-facing result messages',2)
table([[(v['title'],{'bold':True,'fill':fills[k]}),v['meaning'],v['parent_message']] for k,v in D['zone_messages'].items()],['Zone','Meaning (original)','Message shown to parents'],[3.5,3.5,10])
para('Additional notes shown with any zone:',bold=True)
table([[f'Risk level {k}',v] for k,v in D['risk_notes'].items()],['When','Note shown'],[4,13])

doc.add_heading('Red-flag items (shown regardless of total)',2)
g0=D['age_groups'][0]
rf=[q for q in g0['sections'][0]['questions'] if q['red_flag']]
table([[q['text'],'Yes',q['red_flag_action']] for q in rf],['Question (Section A)','Concern answer','Message shown'],[7,2.5,7.5])
para('These are medical follow-up messages. They are shown whatever the zone, but they do not change the developmental zone. The milestone auto-flag (3 or more “No” answers in Section B → at least Orange Zone) is the developmental red-flag rule and is kept from the original.')
doc.add_heading('Worked examples (12–18 months, proposed bands)',2)
for e in ['Child with 7 Section A risk factors and 0 points in B–E → developmental score 0 → Green. Risk note “High” shown; zone does not change.',
          'Child with 7 developmental points and 2 risk factors → Grey (6–9). Risk level Low → stays Grey; re-screen after 3 months.',
          'Child with 7 developmental points and 6 risk factors → Grey, then risk adjustment → Orange: consult a pediatrician.',
          'Child with 3 “No” answers in Section B and 4 developmental points total → auto-flag → Orange.']: bullet(e)

for g in D['age_groups']:
    doc.add_page_break()
    doc.add_heading(f"Age group: {g['label']}",1)
    para(f"{g['question_count']} questions · Developmental score max {g['developmental_score_max']} · Risk score max {g['risk_score_max']}",italic=True)
    for s in g['sections']:
        doc.add_heading(s['title'],2)
        para(s['instructions'],italic=True,size=9)
        rows=[]; last_sub=None
        for q in s['questions']:
            opts='; '.join(f"{o['label']} = {o['points']}" for o in q['options'])
            concern=', '.join(o['label'] for o in q['options'] if o['concern'])
            tags=[]
            if q['source']=='new': tags.append('NEW')
            if q['source']=='new_from_intake': tags.append('NEW (intake form)')
            if q['red_flag']: tags.append('RED FLAG')
            if q.get('original_number') and s['id']=='A': tags.append(f"orig. A{q['original_number']}")
            if q.get('note'): tags.append(q['note'])
            txt=q['text']
            if s['id']=='A' and q['subgroup']!=last_sub:
                rows.append([('',{'fill':'F2F2F2'}),(q['subgroup'],{'bold':True,'fill':'F2F2F2'}),('',{'fill':'F2F2F2'}),('',{'fill':'F2F2F2'}),('',{'fill':'F2F2F2'})]); last_sub=q['subgroup']
            rows.append([(str(q['number']),{'bold':True}),txt,opts,(concern,{'color':'C00000','bold':True}),(' · '.join(tags),{'color':'C00000' if q['red_flag'] else '1F4E79'})])
        table(rows,['No.','Question','Options & points','Concern if','Notes'],[1,7.5,3.5,2,3.5])
    para('Scoring for this age group',bold=True)
    rows=[]
    for o,p in zip(g['zones']['original']['bands'],g['zones']['proposed']['bands']):
        f=lambda b: f"{b['min']}–{b['max']}" if b['max'] is not None else f"{b['min']}+"
        rows.append([(o['zone'],{'fill':fills[o['zone']],'bold':True}),f(o),f(p)+' (proposed, needs pediatrician review)',D['zone_messages'][o['zone']]['meaning']])
    table(rows,['Zone','Original (total)','Proposed (B–E score)','Meaning'],[2.2,3,7,5.3])
    para('Milestone auto-flag: if 3 or more Section B answers are “No” → automatic Orange Zone flag, regardless of total score. Risk adjustment: High risk (Section A ≥ 6) moves Grey→Orange or Orange→Red; never from Green.',size=9)

doc.add_page_break()
doc.add_heading('Final recommendations for parents',1)
for i,r in enumerate(D['final_recommendations'],1): para(f'{i}. {r}')
doc.add_heading('Note on sources and licensing',1)
for l in D['licensing_notes']:
    p=doc.add_paragraph(); r=p.add_run(l['tool']+': '); r.bold=True; p.add_run(l['note'])

doc.add_heading('Appendix: typo and formatting fixes',1)
para('Only formatting and obvious typos were changed in Sections B–E. Wording is otherwise as in the original template.')
for b in ['“Yes / No” answer labels that were joined onto the end of question text (e.g., “…during feeding or play?Yes / No”) were removed from the text and moved into the answer options (Section C, Q18–21, all groups from 2–3 years up).',
 '“(Scaled)” labels joined onto question text (e.g., “caregivers?(Scaled)”, “interaction(Scaled)?”) were removed from the text; the question type is now set in the options (Q22, Q26, Q32 in all groups).',
 '“4-5 word sentences” → “4–5 word sentences” (4–5 years, Section B, original Q11), for consistency with the rest of the document.',
 'Scoring rules: “No = 1 points” → “No = 1 point”; “Yes = 0 point” → “Yes = 0 points”; “questions(Section A & E)” → “questions (Sections A & E)”.',
 'Scaled answer label harmonised to “Often / Always” (the question lines said “Often”, the rules said “Often / Always”).',
 'Section B heading harmonised to “Developmental Milestones (Critical Section)” in all groups (only the first two groups had “(Critical Section)”).',
 '7+ years Q32 had no “(Scaled)” marker but has Never / Sometimes / Often options; treated as scaled like the other groups.',
 'Summary page (not used in the app): “1–2 years” in the summary list does not match the first questionnaire’s “12–18 months”; “using this questionnaires” → “using these questionnaires”.']: bullet(b)

doc.add_heading('Open questions for review',1)
for b in ['Age coverage: there is a gap between 18 and 24 months, nothing under 12 months, and no upper limit for “7+ years”. Proposed app rule until decided: 12–23 months → first questionnaire. Please confirm.',
 'Milestone auto-flag: Section B says “automatic Orange Zone flag” but the zone list says “Red Zone: … OR milestone auto-flag”. Which is correct? The app currently uses Orange as the minimum.',
 'Pediatrician review: is there a pediatrician or developmental specialist who can sign off on the proposed cut-offs, the risk levels (3 / 6 points), the risk-adjustment rule and the sleep, screen-time and weaning thresholds?',
 'Should “Not sure / Don’t know” be offered for birth, family and deficiency questions (scored 0)? Parents often do not know Apgar or birth details.',
 'Should the app ask for measured weight and height (and compare with WHO growth charts) instead of asking whether a doctor said growth is below normal?',
 'Section C question 18 asks about eye contact “during feeding or play” even for 4–7+ years. Keep as is, or reword for older children?',
 'Should loss of previously learned words or skills (regression) be added as a red-flag question? It is not in the current template.',
 'Should parents being related (cousin marriage), other intake-form items (hearing test done, therapies received, lab results) be collected as unscored profile information?',
 'M-CHAT-R/F permission: several items resemble M-CHAT-R/F; permission may be needed for app use.']: bullet(b)
doc.save('/workspace/autism-app/questionnaire-v1.docx')
