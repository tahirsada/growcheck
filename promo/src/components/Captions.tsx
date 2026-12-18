import React from 'react';
import {useCurrentFrame} from 'remotion';
import {CAPTIONS, Cue} from '../data/captions';
import {HIDE_CAPTIONS, NARR_OFFSET} from '../data/timeline';
import {FPS, URDU} from '../theme';
import {prog, useLayout} from './core';

const HOLD = 1.0; // cues closer than this stay in one steady caption box
const TAIL = 0.3; // seconds a caption lingers after the words end

// Cues inside the hidden ranges are dropped; the rest are grouped into runs.
const visible = CAPTIONS.filter(c => !HIDE_CAPTIONS.some(([a, b]) => c.start >= a && c.start < b));
const RUNS: Cue[][] = [];
for (const c of visible) {
  const last = RUNS[RUNS.length - 1];
  if (last && c.start - last[last.length - 1].end < HOLD) last.push(c);
  else RUNS.push([c]);
}

/** Burned-in Urdu subtitles (Nastaliq). The box stays put through a run of cues;
 *  only the words change, with a short cross-fade, so nothing blinks between lines. */
export const Captions: React.FC = () => {
  const f = useCurrentFrame();
  const t = f / FPS - NARR_OFFSET;
  const {v, u} = useLayout();
  const run = RUNS.find(r => t >= r[0].start - 0.1 && t < r[r.length - 1].end + TAIL);
  if (!run) return null;
  const fr = (s: number) => (s + NARR_OFFSET) * FPS;
  const box = Math.min(prog(f, fr(run[0].start) - 4, fr(run[0].start) + 4), 1 - prog(f, fr(run[run.length - 1].end + TAIL) - 8, fr(run[run.length - 1].end + TAIL)));
  let i = 0;
  for (let k = 0; k < run.length; k++) if (t >= run[k].start - 0.05) i = k;
  const cur = run[i];
  const fade = i === 0 ? 1 : prog(f, fr(cur.start) - 3, fr(cur.start) + 3);
  const prev = i > 0 && fade < 1 ? run[i - 1] : null;
  const fs = (v ? 42 : 40) * u;
  const lineH = fs * 1.95;
  const two = run.some(c => c.text.includes('\n'));
  const text = (c: Cue, o: number) => (
    <div style={{position: 'absolute', inset: 0, display: 'flex', flexDirection: 'column', justifyContent: 'center', alignItems: 'center', opacity: o}}>
      {c.text.split('\n').map((l, k) => <div key={k} style={{whiteSpace: 'nowrap', height: lineH}}>{l}</div>)}
    </div>
  );
  return (
    <div style={{position: 'absolute', left: 0, right: 0, bottom: (v ? 120 : 44) * u, display: 'flex', justifyContent: 'center', opacity: box}}>
      <div style={{position: 'relative', width: (v ? 960 : 1400) * u, height: lineH * (two ? 2 : 1) + 22 * u, background: 'rgba(23,62,57,0.84)', borderRadius: 26 * u,
        direction: 'rtl', textAlign: 'center', fontFamily: URDU, color: '#fff', fontSize: fs, lineHeight: 1.95, boxShadow: `0 ${10 * u}px ${30 * u}px rgba(0,0,0,0.18)`}}>
        {prev && text(prev, 1 - fade)}
        {text(cur, fade)}
      </div>
    </div>
  );
};
