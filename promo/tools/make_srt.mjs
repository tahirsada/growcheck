// Writes Urdu SRT files from src/data/captions.ts (video timing = narration + lead-in).
import fs from 'node:fs';
const src = fs.readFileSync('src/data/captions.ts', 'utf8');
const off = parseFloat(fs.readFileSync('src/data/timeline.ts', 'utf8').match(/NARR_OFFSET = ([\d.]+)/)[1]);
const cues = [...src.matchAll(/\{start: ([\d.]+), end: ([\d.]+), text: '([^']+)'\}/g)].map(m => ({s: +m[1], e: +m[2], t: m[3].replace(/\\n/g, '\n')}));
const ts = x => { const ms = Math.round(x * 1000); const h = Math.floor(ms / 3600000), m = Math.floor(ms / 60000) % 60, s = Math.floor(ms / 1000) % 60;
  return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')},${String(ms % 1000).padStart(3, '0')}`; };
const build = o => cues.map((c, i) => `${i + 1}\n${ts(c.s + o)} --> ${ts(c.e + o + 0.2)}\n${c.t}\n`).join('\n');
fs.mkdirSync('out', {recursive: true});
fs.writeFileSync('out/GrowAwareness_Urdu.srt', '\ufeff' + build(off));
fs.writeFileSync('out/narration_timing_ur.srt', '\ufeff' + build(0));
console.log(cues.length, 'cues');
