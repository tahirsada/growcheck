#!/usr/bin/env python3
"""Merges tool/ur_parts/*.json (index-based against strings_en_frozen1.json) and tool/ur_extra.json (en->ur)
into assets/questionnaire/i18n/ur.json. Prints strings still missing."""
import json, os, glob, sys
sys.path.insert(0, os.path.dirname(__file__))
from collect_strings import collect
H = os.path.dirname(__file__)
frozen = json.load(open(os.path.join(H, 'strings_en_frozen1.json'), encoding='utf-8'))
ur = {}
for f in sorted(glob.glob(os.path.join(H, 'ur_parts', '*.json'))):
    for k, v in json.load(open(f, encoding='utf-8')).items(): ur[frozen[int(k)]] = v
extra = os.path.join(H, 'ur_extra.json')
if os.path.exists(extra): ur.update(json.load(open(extra, encoding='utf-8')))
d = json.load(open(os.path.join(H, '..', 'assets', 'questionnaire', 'questionnaire.json'), encoding='utf-8'))
need = collect(d)
out = {s: ur[s] for s in need if s in ur}
os.makedirs(os.path.join(H, '..', 'assets', 'questionnaire', 'i18n'), exist_ok=True)
json.dump(out, open(os.path.join(H, '..', 'assets', 'questionnaire', 'i18n', 'ur.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
missing = [s for s in need if s not in ur]
json.dump(missing, open(os.path.join(H, 'ur_missing.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
print('have', len(out), 'missing', len(missing))
for s in missing: print('-', s)
