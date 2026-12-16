#!/usr/bin/env python3
"""Machine-translates (Google gtx endpoint) UI ARB strings and questionnaire content into ar, hi, ps, pa (Shahmukhi), sd.
Output needs native review. Cached in tool/mt_cache.json."""
import json, os, re, sys, time, urllib.request, urllib.parse
sys.path.insert(0, os.path.dirname(__file__))
from collect_strings import collect
H = os.path.dirname(os.path.abspath(__file__)); APP = os.path.join(H, '..')
LANGS = {'ar': 'ar', 'hi': 'hi', 'ps': 'ps', 'pa': 'pa-Arab', 'sd': 'sd'}
ONLY = sys.argv[1:] or list(LANGS)
cache_p = os.path.join(H, 'mt_cache_%s.json' % ('_'.join(ONLY)))
cache = json.load(open(cache_p, encoding='utf-8')) if os.path.exists(cache_p) else {}
old = os.path.join(H, 'mt_cache.json')
if os.path.exists(old): cache.update(json.load(open(old, encoding='utf-8')))
def mt(text, tl):
    key = tl + '|' + text
    if key in cache: return cache[key]
    prot = {}
    def sub(m):
        k = '[%d]' % len(prot); prot[k] = m.group(0); return k
    t2 = re.sub(r'\{\w+\}', sub, text)
    t2 = t2.replace('Grow Check', '[G]')
    for attempt in range(3):
        try:
            u = 'https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=%s&dt=t&q=%s' % (tl, urllib.parse.quote(t2))
            d = json.load(urllib.request.urlopen(u, timeout=20))
            out = ''.join(s[0] for s in d[0] if s[0])
            break
        except Exception as e:
            time.sleep(1.5); out = None
    if out is None: return None
    out = out.replace('[G]', 'Grow Check').replace('[ G ]', 'Grow Check')
    for k, v in prot.items():
        out = out.replace(k, v).replace(k.replace('[', '[ ').replace(']', ' ]'), v)
    if any(v not in out for v in prot.values()): return None
    cache[key] = out; return out
for _l, _tl in LANGS.items():
    _p = os.path.join(APP, 'assets', 'questionnaire', 'i18n', _l + '.json')
    if os.path.exists(_p):
        for _k, _v in json.load(open(_p, encoding='utf-8')).items(): cache.setdefault(_tl + '|' + _k, _v)
d = json.load(open(os.path.join(APP, 'assets', 'questionnaire', 'questionnaire.json'), encoding='utf-8'))
content = collect(d)
en_arb = json.load(open(os.path.join(APP, 'lib', 'l10n', 'app_en.arb'), encoding='utf-8'))
for lang, tl in [(k, LANGS[k]) for k in ONLY]:
    tr = {}
    for s in content:
        o = mt(s, tl)
        if o: tr[s] = o
    json.dump(tr, open(os.path.join(APP, 'assets', 'questionnaire', 'i18n', lang + '.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    arb = {'@@locale': lang}
    for k, v in en_arb.items():
        if k.startswith('@'): continue
        if k == 'appName': arb[k] = 'Grow Check'; continue
        o = mt(v, tl); arb[k] = o if o else v
    json.dump(arb, open(os.path.join(APP, 'lib', 'l10n', 'app_%s.arb' % lang), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    json.dump(cache, open(cache_p, 'w', encoding='utf-8'), ensure_ascii=False)
    print(lang, len(tr), '/', len(content), flush=True)
