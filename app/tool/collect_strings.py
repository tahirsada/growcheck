#!/usr/bin/env python3
"""Lists every user-visible string in assets/questionnaire/questionnaire.json (order-stable)."""
import json, os
HERE = os.path.dirname(__file__)
def collect(d):
    S = []
    def add(x):
        if isinstance(x, str) and x.strip() and x not in S: S.append(x)
    add(d['disclaimer']); add(d.get('answering_instructions'))
    for z in ('Green','Grey','Orange','Red'):
        for k in ('title','meaning','parent_message'): add(d['zone_messages'][z][k])
    for v in d.get('risk_notes', {}).values(): add(v)
    for v in d['final_recommendations']: add(v)
    sc = d['support_content']
    for t in sc['home_tips'].values():
        add(t['title']); [add(x) for x in t['tips']]
    for x in sc['doctor_visit_checklist']: add(x)
    for a in sc['about']: add(a['title']); add(a['body'])
    for k in ('orange_red_notice','under_12_note','background_note','health_note'): add(d.get(k))
    for g in d['age_groups']:
        add(g['label']); add(g.get('app_note'))
        for s in g['sections']:
            add(s['title']); add(s.get('name')); add(s['parent_intro'])
            for q in s['questions']:
                add(q['text']); add(q.get('note')); add(q.get('example')); add(q.get('red_flag_action')); add(q.get('subgroup')); add(q.get('health_advice'))
                for o in q['options']: add(o['label'])
    return S
if __name__ == '__main__':
    d = json.load(open(os.path.join(HERE, '..', 'assets', 'questionnaire', 'questionnaire.json'), encoding='utf-8'))
    S = collect(d)
    json.dump(S, open(os.path.join(HERE, 'strings_en.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print(len(S))
