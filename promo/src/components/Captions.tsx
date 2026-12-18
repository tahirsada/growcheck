import React from 'react';
import {useCurrentFrame} from 'remotion';
import {CAPTIONS} from '../data/captions';
import {HIDE_CAPTIONS, NARR_OFFSET} from '../data/timeline';
import {C, FPS, URDU} from '../theme';
import {prog, useLayout} from './core';

/** Burned-in Urdu subtitles (Nastaliq), synced to the narration. */
export const Captions: React.FC = () => {
  const f = useCurrentFrame();
  const t = f / FPS - NARR_OFFSET;
  const {v, u} = useLayout();
  if (HIDE_CAPTIONS.some(([a, b]) => t >= a && t < b)) return null;
  const cue = CAPTIONS.find(c => t >= c.start - 0.05 && t < c.end + 0.25);
  if (!cue) return null;
  const a = (cue.start + NARR_OFFSET) * FPS, b = (cue.end + 0.25 + NARR_OFFSET) * FPS;
  const o = Math.min(prog(f, a - 2, a + 5), 1 - prog(f, b - 6, b));
  const lines = cue.text.split('\n');
  return (
    <div style={{position: 'absolute', left: 0, right: 0, bottom: (v ? 120 : 44) * u, display: 'flex', justifyContent: 'center', opacity: o}}>
      <div style={{background: 'rgba(23,62,57,0.82)', borderRadius: 26 * u, padding: `${4 * u}px ${34 * u}px ${10 * u}px`, maxWidth: (v ? 1000 : 1700) * u,
        direction: 'rtl', textAlign: 'center', fontFamily: URDU, color: '#fff', fontSize: (v ? 42 : 40) * u, lineHeight: 1.95,
        boxShadow: `0 ${10 * u}px ${30 * u}px rgba(0,0,0,0.18)`}}>
        {lines.map((l, i) => <div key={i} style={{whiteSpace: 'nowrap'}}>{l}</div>)}
      </div>
    </div>
  );
};
export const _unused = C;
