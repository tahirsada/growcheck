import re, json
lines=open('/workspace/autism-app/source/clean.txt',encoding='utf-8').read().split('\n')
groups=[]; cur=None; sec=None; last=None
hdr=re.compile(r'^(Age Group: 12–18 Months|Age (\d–\d|7\+) years)')
for l in lines:
    if hdr.match(l):
        cur={'header':l,'sections':{},'zones':[]}; groups.append(cur); sec=None; last=None; continue
    if cur is None: continue
    m=re.match(r'^SECTION ([A-E]):',l)
    if m: sec=m.group(1); cur['sections'][sec]=[]; last=None; continue
    if re.match(r'^(SCORING|If 3 or more|These milestones|Never / Sometimes|\(|FINAL|-- |$)',l) or 'Zone' in l:
        if 'Zone:' in l: cur['zones'].append(l)
        if l.startswith('SCORING'): sec=None
        last=None; continue
    m=re.match(r'^(\d+)\. (.*)$',l)
    if m and sec:
        q={'orig_num':int(m.group(1)),'raw':m.group(2)}; cur['sections'][sec].append(q); last=q; continue
    if last is not None and sec and not l.startswith('SECTION)'):
        last['raw']+=' '+l
json.dump(groups,open('/workspace/autism-app/build-scripts/parsed.json','w'),ensure_ascii=False,indent=1)
for g in groups:
    print(g['header'], {k:len(v) for k,v in g['sections'].items()}, g['zones'])
