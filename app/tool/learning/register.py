"""Writes docs/CONTENT_REGISTER.md from assets/learning/catalog.json.
Usage: python3 tool/learning/register.py (from app/)."""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from videos import V
why = {v['id']: v['why'] for v in V}
c = json.load(open('assets/learning/catalog.json'))
cat = {x['id']: x['short'] + ' · ' + x['name']['en'] for x in c['categories']}
top = {x['id']: x['title']['en'] for x in c['topics']}
aud = {'en': 'English', 'ur': 'Urdu', 'hi-ur': 'Hindi/Urdu', 'unconfirmed': 'Not confirmed'}
out = ['# Grow Together — content source register', '',
       'Generated from `app/assets/learning/catalog.json` (content version %s, updated %s) by `app/tool/learning/register.py`. Do not edit by hand.' % (c['contentVersion'], c['updated']), '',
       '**Review status of every item: pending clinical review.** Nothing in this register has been approved by a clinician, and the Urdu text has not yet been reviewed by a second Urdu speaker.', '',
       '## What was checked, and what was not', '',
       '- Each video was checked on %s through YouTube\'s public oEmbed endpoint: the video exists, embedding is allowed, and the title and channel below are YouTube\'s own.' % c['updated'],
       '- The channel owner\'s identity and credentials were checked against their own websites or public professional profiles where noted.',
       '- **The videos have not been watched end to end by the app team.** Summaries describe the source and topic only. Duration, captions and the full content must be checked by the clinical reviewer before release.',
       '- Spoken language: "high" means the title or channel states it; "medium" means the title says Urdu/Hindi or the speaker is known to speak it; "low" means not confirmed. The app shows "Language not confirmed" for low.', '',
       '## Videos (%d)' % sum(l['type'] == 'video' for l in c['lessons']), '',
       '| # | Area / topic | App title (EN) | YouTube title · channel | Organisation · credential | Audio (confidence) | Why selected |', '|---|---|---|---|---|---|---|']
n = 0
for l in c['lessons']:
    if l['type'] != 'video':
        continue
    n += 1; v = l['video']
    out.append('| %d | %s / %s | %s | [%s](%s) · %s | %s · %s | %s (%s) | %s |' % (
        n, cat[l['category']], top[l['topic']], l['title']['en'], v['originalTitle'].replace('|', '/'), v['url'], v['channel'],
        v['organization'], v['credential'], aud[v['audio']], v['audioConfidence'], why[v['id']]))
out += ['', '## Written activity guides (%d)' % sum(l['type'] == 'guide' for l in c['lessons']), '',
        'Original text written for the app in English and Urdu, in our own words, from the sources listed. No text is copied from the sources.', '',
        '| Id | Area / topic | Title (EN) | Ages | Safety note | Sources |', '|---|---|---|---|---|---|']
for l in c['lessons']:
    if l['type'] != 'guide':
        continue
    src = '; '.join('[%s](%s) (%s)' % (s['title'], s['url'], s['organization']) for s in l['sources'])
    out.append('| `%s` | %s / %s | %s | %s | %s | %s |' % (l['id'], cat[l['category']], top[l['topic']], l['title']['en'], ', '.join(l['ages']),
                                                         l['safety']['en'] if l.get('safety') else '—', src))
out += ['', '## Considered and left out', '',
        '- Videos whose oEmbed check failed: `hDnxWO-Dnqw` (not found), `yLxwRf_6DNk` (forbidden), `Z_JJWJQurAM` (embedding disabled).',
        '- Channels whose creator or credentials could not be verified, re-uploads of other channels\' videos, and videos framed as a "cure" or "ilaj" for autism.',
        '- Videos that teach prompting, compliance training or behaviour modification without a supervising professional.',
        '- ASHA pages (the site refuses automated checks, so links could not be verified).', '',
        '## Gaps', '',
        '- Very few credible Urdu-language videos exist for occupational therapy and practical home skills. The OT area therefore relies on Urdu written guides and one Hindi video, labelled as Hindi.',
        '- Some Urdu videos are general information about autism and assessment rather than practical home activities.', '']
open('../docs/CONTENT_REGISTER.md', 'w').write('\n'.join(out))
print('videos', n)
