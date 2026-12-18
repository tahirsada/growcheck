// Original flat illustrations drawn for this promo in the style of the app's own artwork
// (sage dome, teal parent, mustard child). All shapes are hand-authored SVG.
import React from 'react';
import {useCurrentFrame} from 'remotion';
import {C} from '../theme';

const sin = Math.sin;

/** Ground dome backdrop used by the app's illustrations. */
export const Dome: React.FC<{w: number; h: number; color?: string}> = ({w, h, color = C.mint}) => (
  <svg width={w} height={h} viewBox="0 0 1000 760" style={{position: 'absolute', left: 0, top: 0}}>
    <path d="M60 760 L60 330 Q60 40 500 40 Q940 40 940 330 L940 760 Z" fill={color} />
    <ellipse cx="500" cy="720" rx="470" ry="40" fill="#BFDCCB" />
  </svg>
);

export const Sprout: React.FC<{x: number; y: number; s?: number; grow?: number}> = ({x, y, s = 1, grow = 1}) => (
  <g transform={`translate(${x} ${y}) scale(${s})`}>
    <rect x={-4} y={-120 * grow} width={8} height={120 * grow} rx={4} fill={C.primary} />
    <g transform={`translate(0 ${-110 * grow}) scale(${grow})`}>
      <path d="M0 0 C-30 -40 -80 -40 -100 -20 C-80 10 -30 20 0 0Z" fill={C.primary} />
      <path d="M0 -10 C30 -60 90 -60 110 -40 C90 -5 35 5 0 -10Z" fill={C.sage} />
    </g>
  </g>
);

/** Adult kneeling/standing figure. */
export const Parent: React.FC<{x: number; y: number; s?: number; arm?: number; kneel?: boolean; hijab?: boolean; flip?: boolean; body?: string}> =
  ({x, y, s = 1, arm = 0, kneel = true, hijab = false, flip = false, body = C.primary}) => (
  <g transform={`translate(${x} ${y}) scale(${flip ? -s : s} ${s})`}>
    {kneel
      ? <path d="M-120 0 L-110 -70 Q-100 -110 -40 -110 L60 -110 Q110 -110 100 -60 L80 0 Z" fill={C.deep} />
      : <><rect x={-55} y={-230} width={45} height={230} rx={20} fill={C.deep} /><rect x={5} y={-230} width={45} height={230} rx={20} fill={C.deep} /></>}
    <g transform={`translate(0 ${kneel ? -100 : -220})`}>
      <path d="M-85 0 L-80 -190 Q-75 -250 0 -255 Q75 -250 80 -190 L85 0 Z" fill={body} />
      <path d="M-70 -200 Q0 -150 70 -200 L70 -240 Q0 -260 -70 -240Z" fill={C.sage} />
      {/* arm reaching forward */}
      <g transform={`translate(40 -210) rotate(${-25 + arm})`}>
        <rect x={0} y={-18} width={150} height={36} rx={18} fill={body} />
        <circle cx={152} cy={0} r={20} fill={C.skin2} />
      </g>
      <rect x={-12} y={-290} width={24} height={40} fill={C.skin2} />
      <circle cx={0} cy={-320} r={52} fill={C.skin2} />
      {hijab
        ? <path d="M-62 -310 Q-62 -390 0 -392 Q62 -390 62 -310 L62 -250 Q0 -230 -62 -250Z" fill={C.accent} opacity={0.95} />
        : <path d="M-54 -318 Q-56 -382 0 -380 Q56 -382 54 -318 Q40 -350 0 -350 Q-40 -350 -54 -318Z" fill={C.hair} />}
      {hijab && <circle cx={0} cy={-312} r={40} fill={C.skin2} />}
    </g>
  </g>
);

/** Child figure. wave: 0..1 arm raised. step: walking phase in radians. */
export const Kid: React.FC<{x: number; y: number; s?: number; shirt?: string; skin?: string; wave?: number; step?: number; hair?: 'short' | 'bun' | 'curly' | 'cap'; arms?: number}> =
  ({x, y, s = 1, shirt = C.child, skin = C.skin1, wave = 0, step = 0, hair = 'short', arms = 0}) => {
  const lg = sin(step) * 14;
  return (
    <g transform={`translate(${x} ${y}) scale(${s})`}>
      <g transform={`rotate(${lg} -18 -100)`}><rect x={-32} y={-100} width={26} height={100} rx={10} fill="#2F5C55" /><ellipse cx={-20} cy={2} rx={22} ry={11} fill={C.deep} /></g>
      <g transform={`rotate(${-lg} 18 -100)`}><rect x={6} y={-100} width={26} height={100} rx={10} fill="#2F5C55" /><ellipse cx={20} cy={2} rx={22} ry={11} fill={C.deep} /></g>
      <path d="M-55 -95 L-50 -175 Q-45 -205 0 -208 Q45 -205 50 -175 L55 -95 Z" fill={shirt} />
      <g transform={`translate(-42 -185) rotate(${20 - arms})`}><rect x={-14} y={0} width={28} height={85} rx={14} fill={shirt} /><circle cx={0} cy={88} r={13} fill={skin} /></g>
      <g transform={`translate(42 -185) rotate(${-20 - wave * 140 + arms})`}><rect x={-14} y={0} width={28} height={85} rx={14} fill={shirt} /><circle cx={0} cy={88} r={13} fill={skin} /></g>
      <rect x={-10} y={-225} width={20} height={25} fill={skin} />
      <circle cx={0} cy={-262} r={46} fill={skin} />
      {hair === 'short' && <path d="M-47 -262 Q-50 -318 0 -315 Q50 -318 47 -262 Q40 -290 0 -292 Q-40 -290 -47 -262Z" fill={C.hair} />}
      {hair === 'bun' && <><circle cx={0} cy={-318} r={22} fill={C.hair} /><path d="M-48 -255 Q-52 -318 0 -314 Q52 -318 48 -255 Q42 -288 0 -290 Q-42 -288 -48 -255Z" fill={C.hair} /></>}
      {hair === 'curly' && <g fill={C.hair}>{[-38, -18, 2, 22, 40].map((cx, i) => <circle key={i} cx={cx} cy={-300 + (i % 2) * 6} r={20} />)}</g>}
      {hair === 'cap' && <><path d="M-48 -265 Q-48 -318 0 -316 Q48 -318 48 -265Z" fill={C.st} /><rect x={0} y={-275} width={60} height={12} rx={6} fill={C.st} /></>}
      <path d="M-14 -248 Q0 -236 14 -248" stroke={C.hair} strokeWidth={5} fill="none" strokeLinecap="round" />
      <circle cx={-16} cy={-266} r={5} fill={C.hair} /><circle cx={16} cy={-266} r={5} fill={C.hair} />
    </g>
  );
};

/** Crawling baby. */
export const Baby: React.FC<{x: number; y: number; s?: number}> = ({x, y, s = 1}) => {
  const f = useCurrentFrame();
  const b = sin(f / 6) * 4;
  return (
    <g transform={`translate(${x} ${y + b}) scale(${s})`}>
      <ellipse cx={0} cy={-60} rx={75} ry={45} fill={C.mint} stroke={C.sage} strokeWidth={6} />
      <rect x={-60} y={-40} width={24} height={40} rx={12} fill={C.skin1} />
      <rect x={40} y={-40} width={24} height={40} rx={12} fill={C.skin1} />
      <circle cx={95} cy={-85} r={42} fill={C.skin1} />
      <path d="M70 -110 Q95 -135 120 -110" stroke={C.hair} strokeWidth={8} fill="none" strokeLinecap="round" />
      <circle cx={108} cy={-90} r={4.5} fill={C.hair} />
      <path d="M100 -70 Q110 -62 120 -70" stroke={C.hair} strokeWidth={4} fill="none" strokeLinecap="round" />
    </g>
  );
};

export const Heart: React.FC<{x: number; y: number; s?: number; color?: string; o?: number}> = ({x, y, s = 1, color = C.accent, o = 1}) => (
  <path transform={`translate(${x} ${y}) scale(${s})`} opacity={o} fill={color}
    d="M0 30 C-40 0 -50 -25 -30 -40 C-15 -50 0 -40 0 -28 C0 -40 15 -50 30 -40 C50 -25 40 0 0 30Z" />
);

export const Sun: React.FC<{x: number; y: number; r: number}> = ({x, y, r}) => (
  <g><circle cx={x} cy={y} r={r * 1.35} fill="#F6E3C6" /><circle cx={x} cy={y} r={r} fill="#EEC793" /></g>
);

/** Scene 1: a family moment — first steps toward a parent, with hearts. */
export const FamilyScene: React.FC<{w: number; t: number}> = ({w, t}) => {
  const h = w * 0.76;
  const walk = Math.min(1, t / 120);
  const kx = 640 - walk * 140;
  return (
    <div style={{position: 'relative', width: w, height: h}}>
      <Dome w={w} h={h} />
      <svg width={w} height={h} viewBox="0 0 1000 760" style={{position: 'absolute', left: 0, top: 0}}>
        <Sun x={790} y={190} r={70 + sin(t / 30) * 3} />
        <Parent x={300} y={715} s={0.95} arm={-8 + sin(t / 20) * 4} hijab />
        <Parent x={830} y={715} s={0.9} kneel={false} flip body={C.st} arm={10} />
        <Kid x={kx} y={712} s={0.85} step={t / 4 * (walk < 1 ? 1 : 0)} wave={walk >= 1 ? 0.5 + 0.2 * sin(t / 8) : 0} arms={30} />
        <Sprout x={140} y={712} s={0.9} grow={Math.min(1, t / 60)} />
        {[0, 1, 2].map(i => {
          const p = ((t - 40 - i * 25) / 90);
          return p > 0 && p < 1 ? <Heart key={i} x={kx - 30 + i * 30} y={470 - p * 150} s={0.8 + i * 0.15} o={1 - p} color={i === 1 ? C.sage : C.accent} /> : null;
        })}
      </svg>
    </div>
  );
};

/** Scene 2: every child is unique — four children with their own pace. */
export const UniqueScene: React.FC<{w: number; t: number}> = ({w, t}) => {
  const h = w * 0.62;
  const kids = [
    {x: 150, shirt: C.child, hair: 'short' as const, skin: C.skin1, act: 'wave'},
    {x: 380, shirt: C.bt, hair: 'bun' as const, skin: C.skin2, act: 'jump'},
    {x: 610, shirt: C.st, hair: 'curly' as const, skin: '#C98E66', act: 'walk'},
    {x: 850, shirt: C.ot, hair: 'cap' as const, skin: C.skin1, act: 'arms'},
  ];
  return (
    <svg width={w} height={h} viewBox="0 0 1000 620">
      <ellipse cx={500} cy={590} rx={480} ry={28} fill="#BFDCCB" />
      {kids.map((k, i) => {
        const appear = Math.min(1, Math.max(0, (t - i * 9) / 18));
        const jump = k.act === 'jump' ? Math.abs(sin(t / 9)) * 30 : 0;
        return (
          <g key={i} opacity={appear} transform={`translate(0 ${(1 - appear) * 60 - jump})`}>
            <circle cx={k.x} cy={300} r={120} fill={[C.accentSoft, C.btSoft, C.stSoft, C.otSoft][i]} />
            <Kid x={k.x} y={585} s={0.95 - (i % 2) * 0.1} shirt={k.shirt} hair={k.hair} skin={k.skin}
              wave={k.act === 'wave' ? 0.6 + 0.25 * sin(t / 7) : 0} step={k.act === 'walk' ? t / 4 : 0} arms={k.act === 'arms' ? 60 + 20 * sin(t / 8) : 0} />
          </g>
        );
      })}
    </svg>
  );
};

/** Simple line icons. */
export const Icon: React.FC<{name: 'globe' | 'offline' | 'lock' | 'book' | 'video' | 'heart' | 'chat' | 'hand' | 'doc' | 'doctor' | 'list' | 'chart' | 'spark'; size: number; color?: string}> = ({name, size, color = '#fff'}) => {
  const p = {fill: 'none', stroke: color, strokeWidth: 2, strokeLinecap: 'round' as const, strokeLinejoin: 'round' as const};
  const paths: Record<string, React.ReactNode> = {
    globe: <><circle cx={12} cy={12} r={9} {...p} /><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18" {...p} /></>,
    offline: <><path d="M2 8.5a15 15 0 0 1 20 0M5 12a10 10 0 0 1 14 0M8.5 15.5a5 5 0 0 1 7 0" {...p} /><circle cx={12} cy={19} r={1.2} fill={color} /></>,
    lock: <><rect x={5} y={10} width={14} height={10} rx={2} {...p} /><path d="M8 10V7a4 4 0 0 1 8 0v3" {...p} /></>,
    book: <><path d="M3 5h6a3 3 0 0 1 3 3v12a2 2 0 0 0-2-2H3zM21 5h-6a3 3 0 0 0-3 3v12a2 2 0 0 1 2-2h7z" {...p} /></>,
    video: <><rect x={3} y={6} width={13} height={12} rx={2} {...p} /><path d="M16 10l5-3v10l-5-3z" {...p} /></>,
    heart: <path d="M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10z" {...p} />,
    chat: <path d="M4 5h16v11H9l-5 4z" {...p} />,
    hand: <path d="M8 12V5a1.5 1.5 0 0 1 3 0v6M11 11V4a1.5 1.5 0 0 1 3 0v7M14 11V6a1.5 1.5 0 0 1 3 0v8a6 6 0 0 1-6 6h-1a6 6 0 0 1-5-3l-2-4a1.5 1.5 0 0 1 2.5-1.5L8 13" {...p} />,
    doc: <><path d="M6 3h8l4 4v14H6z" {...p} /><path d="M14 3v4h4M9 12h6M9 16h6" {...p} /></>,
    doctor: <><circle cx={12} cy={7} r={4} {...p} /><path d="M4 21a8 8 0 0 1 16 0M12 15v4M10 17h4" {...p} /></>,
    list: <path d="M9 6h11M9 12h11M9 18h11M4 6h.01M4 12h.01M4 18h.01" {...p} strokeWidth={2.4} />,
    chart: <path d="M4 20V10M10 20V4M16 20v-7M22 20H2" {...p} />,
    spark: <path d="M12 3v4M12 17v4M3 12h4M17 12h4M6 6l2.5 2.5M15.5 15.5 18 18M6 18l2.5-2.5M15.5 8.5 18 6" {...p} />,
  };
  return <svg width={size} height={size} viewBox="0 0 24 24">{paths[name]}</svg>;
};
