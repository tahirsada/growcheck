import React from 'react';
import {AbsoluteFill, Easing, Img, interpolate, spring, staticFile, useCurrentFrame, useVideoConfig} from 'remotion';
import {C, URDU} from '../theme';

export const useLayout = () => {
  const {width, height, fps} = useVideoConfig();
  const v = height > width;
  // u = one design unit; 1080 px wide (vertical) or 1080 px tall (landscape) maps to 1000 units.
  const u = (v ? width : height) / 1000;
  return {v, W: width, H: height, u, fps};
};

export const clamp = {extrapolateLeft: 'clamp', extrapolateRight: 'clamp'} as const;
export const ease = Easing.bezier(0.22, 1, 0.36, 1);
export const easeInOut = Easing.bezier(0.65, 0, 0.35, 1);

/** Progress 0..1 between two frames, eased. */
export const prog = (f: number, a: number, b: number, e = ease) => interpolate(f, [a, b], [0, 1], {...clamp, easing: e});

export const useSpring = (delay = 0, damping = 16, mass = 0.9) => {
  const f = useCurrentFrame();
  const {fps} = useVideoConfig();
  return spring({frame: f - delay, fps, config: {damping, mass, stiffness: 110}});
};

/** Scene envelope: fades and gently zooms in/out at the edges of a scene. */
export const SceneFrame: React.FC<{dur: number; children: React.ReactNode; fadeIn?: number; fadeOut?: number; zoom?: boolean}> = ({dur, children, fadeIn = 14, fadeOut = 14, zoom = true}) => {
  const f = useCurrentFrame();
  const o = Math.min(prog(f, 0, fadeIn), 1 - prog(f, dur - fadeOut, dur, easeInOut));
  const s = zoom ? interpolate(f, [0, dur], [1.0, 1.035]) : 1;
  return <AbsoluteFill style={{opacity: o, transform: `scale(${s})`}}>{children}</AbsoluteFill>;
};

/** Soft, slowly drifting brand background. */
export const Background: React.FC<{tint?: string; tint2?: string; base?: string}> = ({tint = C.mint, tint2 = C.accentSoft, base = C.bg}) => {
  const f = useCurrentFrame();
  const {W, H, u} = useLayout();
  const blobs = [
    {x: 0.15, y: 0.18, r: 420, c: tint, sp: 0.004, ph: 0},
    {x: 0.85, y: 0.3, r: 360, c: tint2, sp: 0.005, ph: 2},
    {x: 0.3, y: 0.85, r: 480, c: tint, sp: 0.003, ph: 4},
    {x: 0.9, y: 0.88, r: 300, c: C.mintSoft, sp: 0.006, ph: 1},
  ];
  return (
    <AbsoluteFill style={{background: base, overflow: 'hidden'}}>
      {blobs.map((b, i) => (
        <div key={i} style={{
          position: 'absolute', width: b.r * 2 * u, height: b.r * 2 * u, borderRadius: '50%', background: b.c,
          left: b.x * W - b.r * u + Math.sin(f * b.sp * 6 + b.ph) * 40 * u,
          top: b.y * H - b.r * u + Math.cos(f * b.sp * 5 + b.ph) * 40 * u,
          filter: `blur(${70 * u}px)`, opacity: 0.85,
        }} />
      ))}
      <Particles />
    </AbsoluteFill>
  );
};

const Particles: React.FC = () => {
  const f = useCurrentFrame();
  const {W, H, u} = useLayout();
  const ps = React.useMemo(() => Array.from({length: 18}, (_, i) => {
    const r = (n: number) => ((Math.sin(i * 928.37 + n * 13.1) + 1) / 2);
    return {x: r(1), y: r(2), s: 4 + r(3) * 9, sp: 0.15 + r(4) * 0.35, c: [C.sage, C.accent, C.mint][i % 3]};
  }), []);
  return <>{ps.map((p, i) => {
    const y = ((p.y * H - f * p.sp * u * 2) % H + H) % H;
    return <div key={i} style={{position: 'absolute', left: p.x * W + Math.sin(f / 40 + i) * 12 * u, top: y, width: p.s * u, height: p.s * u,
      borderRadius: '50%', background: p.c, opacity: 0.45}} />;
  })}</>;
};

/** Urdu text block (RTL, Nastaliq). Lines rise in one after another. */
export const UrduTitle: React.FC<{lines: string[]; size: number; delay?: number; color?: string; align?: 'center' | 'right' | 'left'; weight?: number; lineGap?: number; stagger?: number}> =
  ({lines, size, delay = 0, color = C.deep, align = 'center', weight = 700, lineGap = 1.9, stagger = 8}) => {
  const f = useCurrentFrame();
  return (
    <div style={{direction: 'rtl', textAlign: align, fontFamily: URDU, fontWeight: weight, color, fontSize: size, lineHeight: lineGap}}>
      {lines.map((l, i) => {
        const p = prog(f, delay + i * stagger, delay + i * stagger + 22);
        return <div key={i} style={{opacity: p, transform: `translateY(${(1 - p) * size * 0.5}px)`, whiteSpace: 'nowrap'}}>{l}</div>;
      })}
    </div>
  );
};

/** Rounded pill callout with a coloured dot icon. */
export const Callout: React.FC<{text: string; delay: number; color?: string; size: number; icon?: React.ReactNode; from?: 'left' | 'right'}> =
  ({text, delay, color = C.primary, size, icon, from = 'right'}) => {
  const s = useSpring(delay, 14);
  const dx = (from === 'right' ? 1 : -1) * (1 - s) * size * 3;
  return (
    <div style={{display: 'inline-flex', flexDirection: 'row-reverse', alignItems: 'center', gap: size * 0.45,
      background: 'rgba(255,255,255,0.96)', borderRadius: size * 2, padding: `${size * 0.12}px ${size * 0.75}px ${size * 0.12}px ${size * 0.55}px`,
      boxShadow: `0 ${size * 0.25}px ${size * 0.9}px rgba(23,78,72,0.16)`, opacity: s, transform: `translateX(${dx}px) scale(${0.85 + 0.15 * s})`,
      border: `${Math.max(2, size * 0.05)}px solid ${color}22`}}>
      <div style={{width: size * 1.25, height: size * 1.25, borderRadius: '50%', background: color, color: '#fff', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0}}>
        {icon ?? <Check size={size * 0.7} />}
      </div>
      <div style={{direction: 'rtl', fontFamily: URDU, fontWeight: 700, color: C.text, fontSize: size, lineHeight: 2.0, whiteSpace: 'nowrap'}}>{text}</div>
    </div>
  );
};

export const Check: React.FC<{size: number; color?: string}> = ({size, color = '#fff'}) => (
  <svg width={size} height={size} viewBox="0 0 24 24"><path d="M5 12.5l4.2 4.2L19 7" fill="none" stroke={color} strokeWidth={3} strokeLinecap="round" strokeLinejoin="round" /></svg>
);

export type Scroll = {tall: string; from: number; to: number; start: number; end: number};

/** Phone mockup showing a real app capture (1080×2340). Optional scroll through a tall capture. */
export const Phone: React.FC<{src: string; height: number; delay?: number; tilt?: number; scroll?: Scroll; swaps?: {at: number; src: string}[]; nav?: boolean; glow?: string}> =
  ({src, height, delay = 0, tilt = 0, scroll, swaps = [], nav = true, glow = C.sage}) => {
  const f = useCurrentFrame();
  const s = useSpring(delay, 15, 1);
  const w = height * (1080 / 2340);
  const bez = height * 0.022;
  const r = height * 0.07;
  const sh = w; // screen width
  const scale = sh / 1080;
  const ry = tilt * (1 - s) * 1.6 + tilt * 0.35 + Math.sin(f / 50) * 2.2;
  const rx = 4 * (1 - s) + Math.cos(f / 60) * 1.4;
  // which still to show
  let cur = src;
  let swapP = 1;
  for (const sw of swaps) {
    if (f >= sw.at) {
      cur = sw.src;
      swapP = prog(f, sw.at, sw.at + 12);
    }
  }
  const prev = (() => {
    let p = src;
    for (const sw of swaps) if (f >= sw.at && sw.src !== cur) p = sw.src;
    const idx = swaps.findIndex(sw => sw.src === cur && f >= sw.at);
    if (idx > 0) p = swaps[idx - 1].src; else if (idx === 0) p = src;
    return p;
  })();
  let body: React.ReactNode;
  if (scroll && f >= scroll.start - 1 && !swaps.some(sw => f >= sw.at)) {
    const maxShift = sh * (2340 * 3.2 - 2340) / 1080;
    const p = interpolate(f, [scroll.start, scroll.end], [scroll.from, scroll.to], {...clamp, easing: easeInOut});
    body = <>
      <Img src={staticFile(scroll.tall)} style={{position: 'absolute', width: sh, top: -p * maxShift, left: 0}} />
      {nav && <div style={{position: 'absolute', left: 0, bottom: 0, width: sh, height: 230 * scale, overflow: 'hidden'}}>
        <Img src={staticFile(src)} style={{position: 'absolute', width: sh, bottom: 0, left: 0}} />
      </div>}
    </>;
  } else {
    body = <>
      <Img src={staticFile(prev)} style={{position: 'absolute', width: sh, top: 0, left: 0}} />
      <Img src={staticFile(cur)} style={{position: 'absolute', width: sh, top: 0, left: 0, opacity: swapP, transform: `translateX(${(1 - swapP) * sh * 0.08}px)`}} />
    </>;
  }
  return (
    <div style={{perspective: height * 2.4, opacity: Math.min(1, s * 1.4)}}>
      <div style={{width: w + bez * 2, height: height + bez * 2, transform: `translateY(${(1 - s) * height * 0.25}px) rotateY(${ry}deg) rotateX(${rx}deg)`, position: 'relative'}}>
        <div style={{position: 'absolute', inset: -height * 0.06, borderRadius: r * 2, background: glow, filter: `blur(${height * 0.07}px)`, opacity: 0.45}} />
        <div style={{position: 'absolute', inset: 0, borderRadius: r + bez, background: 'linear-gradient(145deg,#2b3a37,#0f1b19)', boxShadow: `0 ${height * 0.04}px ${height * 0.09}px rgba(10,40,35,0.35)`}} />
        <div style={{position: 'absolute', left: bez, top: bez, width: sh, height, borderRadius: r, overflow: 'hidden', background: C.bg}}>
          {body}
          <div style={{position: 'absolute', inset: 0, background: 'linear-gradient(120deg, rgba(255,255,255,0.10), rgba(255,255,255,0) 40%)'}} />
        </div>
        <div style={{position: 'absolute', top: bez + height * 0.014, left: '50%', width: w * 0.22, height: height * 0.022, marginLeft: -w * 0.11, borderRadius: 99, background: '#0b1312'}} />
      </div>
    </div>
  );
};

/** A paper sheet (e.g. the PDF report) floating in. */
export const Paper: React.FC<{src: string; width: number; delay: number; crop?: number; rot?: number}> = ({src, width, delay, crop = 0.55, rot = -4}) => {
  const s = useSpring(delay, 16);
  const h = width * (2339 / 1654) * crop;
  return (
    <div style={{width, height: h, overflow: 'hidden', borderRadius: width * 0.03, background: '#fff', boxShadow: `0 ${width * 0.05}px ${width * 0.12}px rgba(23,78,72,0.25)`,
      transform: `translateY(${(1 - s) * width * 0.4}px) rotate(${rot * s}deg) scale(${0.9 + 0.1 * s})`, opacity: s}}>
      <Img src={staticFile(src)} style={{width}} />
    </div>
  );
};

export const Illus: React.FC<{src: string; width: number; delay?: number; float?: boolean}> = ({src, width, delay = 0, float = true}) => {
  const f = useCurrentFrame();
  const s = useSpring(delay, 18);
  return <Img src={staticFile(src)} style={{width, opacity: s, transform: `translateY(${(1 - s) * 60 + (float ? Math.sin(f / 35) * 8 : 0)}px) scale(${0.92 + 0.08 * s})`}} />;
};
