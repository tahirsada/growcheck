import React from 'react';
import {AbsoluteFill, Img, interpolate, staticFile, useCurrentFrame} from 'remotion';
import {C, DISPLAY, FPS, SANS, URDU} from '../theme';
import {Background, Callout, clamp, ease, Illus, Paper, Phone, prog, SceneFrame, UrduTitle, useLayout, useSpring} from '../components/core';
import {FamilyScene, Heart, Icon, UniqueScene} from '../components/Figures';

export type SceneProps = {start: number; dur: number};
/** Frame (local to the scene) at which an absolute narration time occurs. */
const at = (start: number, sec: number) => Math.round((sec - start) * FPS);
const scr = (n: string) => `screens/ur_${n}.png`;

/** Two-zone layout: title block + visual. Vertical stacks them; landscape puts Urdu text on the right. */
const Split: React.FC<{title: React.ReactNode; visual: React.ReactNode; titleTop?: number}> = ({title, visual, titleTop}) => {
  const {v, u} = useLayout();
  if (v) {
    return <AbsoluteFill>
      <div style={{position: 'absolute', top: (titleTop ?? 120) * u, left: 0, right: 0, display: 'flex', justifyContent: 'center'}}>{title}</div>
      <div style={{position: 'absolute', top: 470 * u, bottom: 330 * u, left: 0, right: 0, display: 'flex', alignItems: 'center', justifyContent: 'center'}}>{visual}</div>
    </AbsoluteFill>;
  }
  return <AbsoluteFill style={{flexDirection: 'row'}}>
    <div style={{position: 'absolute', left: 80 * u, width: 820 * u, top: 40 * u, bottom: 150 * u, display: 'flex', alignItems: 'center', justifyContent: 'center'}}>{visual}</div>
    <div style={{position: 'absolute', right: 110 * u, width: 820 * u, top: 0, bottom: 150 * u, display: 'flex', alignItems: 'center', justifyContent: 'flex-end'}}>{title}</div>
  </AbsoluteFill>;
};

const Kicker: React.FC<{text: string; color?: string; delay?: number; latin?: boolean}> = ({text, color = C.primary, delay = 0, latin}) => {
  const {u} = useLayout();
  const s = useSpring(delay);
  return <div style={{display: 'inline-block', background: color, color: '#fff', borderRadius: 99, padding: latin ? `${10 * u}px ${30 * u}px` : `${0}px ${30 * u}px`,
    fontFamily: latin ? SANS : URDU, fontWeight: 700, fontSize: (latin ? 30 : 34) * u, lineHeight: latin ? 1.2 : 2.1, direction: latin ? 'ltr' : 'rtl', opacity: s, transform: `scale(${0.8 + 0.2 * s})`, letterSpacing: latin ? 1 : 0}}>{text}</div>;
};

const TitleBlock: React.FC<{lines: string[]; sub?: string[]; kicker?: React.ReactNode; delay?: number; size?: number; color?: string; subDelay?: number}> = ({lines, sub, kicker, delay = 6, size, color = C.deep, subDelay}) => {
  const {v, u} = useLayout();
  const fs = (size ?? (v ? 66 : 64)) * u;
  return <div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end', gap: 6 * u, maxWidth: (v ? 980 : 820) * u}}>
    {kicker && <div style={{marginBottom: 16 * u}}>{kicker}</div>}
    <UrduTitle lines={lines} size={fs} delay={delay} align={v ? 'center' : 'right'} color={color} lineGap={1.85} />
    {sub && <UrduTitle lines={sub} size={fs * 0.6} delay={subDelay ?? delay + 18} align={v ? 'center' : 'right'} color={C.primary} weight={400} lineGap={1.95} stagger={14} />}
  </div>;
};

// 1 ─ Opening family moments
export const S1Family: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  return <SceneFrame dur={dur} fadeIn={20}>
    <Background />
    <Split titleTop={150}
      title={<TitleBlock lines={['بچے کا ہر چھوٹا قدم،', 'ایک بڑی خوشی']} delay={at(start, 5.6)} size={v ? 74 : 70} />}
      visual={<div style={{transform: `scale(${interpolate(f, [0, dur], [0.96, 1.02])})`}}><FamilyScene w={(v ? 960 : 820) * u} t={f} /></div>} />
  </SceneFrame>;
};

// 2 ─ Every child is unique
export const S2Unique: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  return <SceneFrame dur={dur}>
    <Background tint2={C.btSoft} />
    <Split titleTop={170}
      title={<TitleBlock lines={['ہر بچہ منفرد ہے']} sub={['ہر بچے کی سیکھنے کی رفتار مختلف ہوتی ہے']} delay={8} size={v ? 80 : 74} subDelay={at(start, 16)} />}
      visual={<UniqueScene w={(v ? 1000 : 860) * u} t={f} />} />
  </SceneFrame>;
};

// 2b ─ Curiosity → awareness
export const S3Aware: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const swap = prog(f, at(start, 26.4), at(start, 27.4));
  const w = (v ? 900 : 800) * u;
  return <SceneFrame dur={dur}>
    <Background tint={C.mint} tint2={C.stSoft} />
    <Split titleTop={150}
      title={<TitleBlock lines={['بروقت سمجھ،', 'بہتر مدد']} sub={['ہر سنگِ میل اہم ہے']} delay={at(start, 26.6)} size={v ? 78 : 72} />}
      visual={<div style={{position: 'relative', width: w, height: w * 0.75}}>
        <div style={{position: 'absolute', inset: 0, opacity: 1 - swap}}><Illus src="img/onboard_milestones.png" width={w} delay={4} /></div>
        <div style={{position: 'absolute', inset: 0, opacity: swap}}><Illus src="img/onboard_understand.png" width={w} delay={at(start, 26.4)} /></div>
        <Lens f={f} w={w} />
      </div>} />
  </SceneFrame>;
};
const Lens: React.FC<{f: number; w: number}> = ({f, w}) => {
  const p = prog(f, 10, 60);
  const x = w * (0.2 + 0.5 * p) + Math.sin(f / 25) * w * 0.03;
  const y = w * 0.18 + Math.cos(f / 30) * w * 0.03;
  return <svg width={w * 0.22} height={w * 0.22} viewBox="0 0 100 100" style={{position: 'absolute', left: x, top: y, opacity: Math.min(1, p * 3) * (1 - prog(f, 150, 175))}}>
    <circle cx={42} cy={42} r={28} fill="rgba(255,255,255,0.35)" stroke={C.deep} strokeWidth={7} />
    <path d="M63 63 L88 88" stroke={C.deep} strokeWidth={11} strokeLinecap="round" />
  </svg>;
};

// 3 ─ App reveal
export const S4Reveal: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const logoIn = at(start, 35.5);
  const phoneIn = at(start, 37.6);
  const lp = prog(f, logoIn, logoIn + 20);
  const toCorner = prog(f, phoneIn - 6, phoneIn + 22);
  const ph = (v ? 1000 : 720) * u;
  return <SceneFrame dur={dur}>
    <Background tint={C.mint} tint2={C.accentSoft} />
    {/* Logo burst, then it settles into the title block */}
    <AbsoluteFill style={{alignItems: 'center', justifyContent: 'center', opacity: 1 - toCorner}}>
      <div style={{transform: `scale(${0.6 + 0.4 * lp})`, opacity: lp, display: 'flex', flexDirection: 'column', alignItems: 'center'}}>
        <div style={{width: 380 * u, height: 380 * u, borderRadius: '50%', background: '#fff', boxShadow: `0 ${30 * u}px ${80 * u}px rgba(23,109,96,0.25)`, display: 'flex', alignItems: 'center', justifyContent: 'center'}}>
          <Img src={staticFile('img/icon_1024.png')} style={{width: 330 * u, borderRadius: '50%'}} />
        </div>
        <div style={{fontFamily: DISPLAY, fontSize: 104 * u, color: C.deep, marginTop: 30 * u}}>Grow Awareness</div>
        <div style={{fontFamily: URDU, fontSize: 56 * u, color: C.primary, direction: 'rtl', lineHeight: 2}}>گرو اویئرنس</div>
      </div>
      <Rings f={f - logoIn} u={u} />
    </AbsoluteFill>
    <AbsoluteFill style={{opacity: toCorner}}>
      <Split titleTop={110}
        title={<div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end'}}>
          <div style={{display: 'flex', alignItems: 'center', gap: 18 * u, marginBottom: 10 * u}}>
            <Img src={staticFile('img/icon_1024.png')} style={{width: 92 * u, borderRadius: '50%'}} />
            <div style={{fontFamily: DISPLAY, fontSize: 64 * u, color: C.deep}}>Grow Awareness</div>
          </div>
          <TitleBlock lines={['بچوں کی نشوونما کو', 'سمجھنے کا آسان طریقہ']} delay={phoneIn + 8} size={v ? 66 : 62} />
        </div>}
        visual={f >= phoneIn - 8 ? <Phone src={scr('home')} height={ph} delay={phoneIn} tilt={v ? -10 : 12}
          scroll={{tall: scr('home_tall'), from: 0, to: 0.42, start: at(start, 41.5), end: at(start, 49.5)}} /> : null} />
    </AbsoluteFill>
  </SceneFrame>;
};
const Rings: React.FC<{f: number; u: number}> = ({f, u}) => <>{[0, 1, 2].map(i => {
  const p = interpolate(f - i * 8, [0, 50], [0, 1], clamp);
  return <div key={i} style={{position: 'absolute', width: 420 * u, height: 420 * u, borderRadius: '50%', border: `${4 * u}px solid ${C.sage}`,
    transform: `scale(${1 + p * 1.6}) translateY(${-90 * u / (1 + p * 1.6)}px)`, opacity: p > 0 ? (1 - p) * 0.7 : 0}} />;
})}</>;

// 4 ─ Screening demo
export const S5Screening: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const ph = (v ? 1000 : 720) * u;
  const qA = at(start, 55.7), qB = at(start, 57.6), res = at(start, 59.1), rep = at(start, 61.2), doc = at(start, 63.4);
  const cs = (v ? 40 : 36) * u;
  const reportIn = prog(f, rep - 4, rep + 16);
  return <SceneFrame dur={dur}>
    <Background tint={C.mint} tint2={C.accentSoft} />
    <Split titleTop={110}
      title={<div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end', gap: 14 * u}}>
        <TitleBlock lines={['آسان اسکریننگ']} kicker={<Kicker text="عمر: 12 ماہ سے 7 سال اور زیادہ" delay={8} />} delay={4} size={v ? 70 : 66} />
        {!v && <div style={{display: 'flex', flexDirection: 'column', alignItems: 'flex-end', gap: 18 * u, marginTop: 20 * u}}>
          <Callout text="عمر کے مطابق سوالات" delay={qA} size={cs} icon={<Icon name="list" size={cs * 0.7} />} />
          <Callout text="نتیجہ فوراً دیکھیں" delay={res} size={cs} color={C.sage} icon={<Icon name="chart" size={cs * 0.7} />} />
          <Callout text="رپورٹ محفوظ کریں" delay={rep} size={cs} color={C.accent} icon={<Icon name="doc" size={cs * 0.7} />} />
          <Callout text="ڈاکٹر سے رہنمائی حاصل کریں" delay={doc} size={cs} color={C.st} icon={<Icon name="doctor" size={cs * 0.7} />} />
        </div>}
      </div>}
      visual={<div style={{position: 'relative', display: 'flex', alignItems: 'center', justifyContent: 'center', width: (v ? 1000 : 860) * u}}>
        <div style={{transform: `translateX(${reportIn * (v ? -170 : -200) * u}px) scale(${1 - reportIn * 0.1})`}}>
          <Phone src={scr('child_info')} height={ph} delay={2} tilt={v ? 8 : 10}
            swaps={[{at: qA, src: scr('questions_a')}, {at: qB, src: scr('questions_b')}, {at: res, src: scr('result_green')}]} />
        </div>
        {f >= rep - 6 && <div style={{position: 'absolute', left: v ? 430 * u : 380 * u, top: v ? 120 * u : 90 * u}}>
          <Paper src="screens/report_ur_p1.png" width={(v ? 480 : 440) * u} delay={rep} crop={0.56} rot={5} />
        </div>}
        {v && <div style={{position: 'absolute', right: -10 * u, bottom: -40 * u, display: 'flex', flexDirection: 'column', alignItems: 'flex-end', gap: 14 * u}}>
          <Callout text="عمر کے مطابق سوالات" delay={qA} size={cs} icon={<Icon name="list" size={cs * 0.7} />} />
          {f < rep + 30 && <Callout text="نتیجہ فوراً دیکھیں" delay={res} size={cs} color={C.sage} icon={<Icon name="chart" size={cs * 0.7} />} />}
        </div>}
        {v && <div style={{position: 'absolute', left: -10 * u, top: 700 * u, display: 'flex', flexDirection: 'column', alignItems: 'flex-start', gap: 14 * u}}>
          <Callout text="رپورٹ محفوظ کریں" delay={rep + 10} size={cs} color={C.accent} from="left" icon={<Icon name="doc" size={cs * 0.7} />} />
          <Callout text="ڈاکٹر سے رہنمائی حاصل کریں" delay={doc} size={cs} color={C.st} from="left" icon={<Icon name="doctor" size={cs * 0.7} />} />
        </div>}
      </div>} />
  </SceneFrame>;
};

// 5 ─ Therapy & Learning Center reveal
export const S6Center: React.FC<SceneProps> = ({start, dur}) => {
  const {v, u} = useLayout();
  const ph = (v ? 1000 : 720) * u;
  const chips = at(start, 70.8);
  return <SceneFrame dur={dur}>
    <Background tint={C.mint} tint2={C.btSoft} />
    <Split titleTop={110}
      title={<div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end', gap: 16 * u}}>
        <Kicker text="Grow Together · Therapy & Learning Center" latin delay={at(start, 66.2)} color={C.deep} />
        <TitleBlock lines={['صرف اسکریننگ نہیں،', 'سیکھنے کا ایک مکمل سفر']} delay={at(start, 66.6)} size={v ? 64 : 62} />
        <div style={{display: 'flex', gap: 16 * u, direction: 'ltr'}}>
          <AreaChip code="ST" color={C.st} delay={chips + 12} />
          <AreaChip code="OT" color={C.ot} delay={chips + 6} />
          <AreaChip code="BT" color={C.bt} delay={chips} />
        </div>
      </div>}
      visual={<Phone src={scr('hub')} height={ph} delay={6} tilt={v ? -8 : 12}
        scroll={{tall: scr('hub_tall'), from: 0, to: 0.38, start: at(start, 69.5), end: at(start, 74.8)}} />} />
  </SceneFrame>;
};
const AreaChip: React.FC<{code: string; color: string; delay: number}> = ({code, color, delay}) => {
  const {u} = useLayout();
  const s = useSpring(delay, 12);
  return <div style={{fontFamily: SANS, fontWeight: 700, fontSize: 36 * u, color: '#fff', background: color, borderRadius: 22 * u, padding: `${12 * u}px ${30 * u}px`,
    transform: `scale(${s})`, boxShadow: `0 ${10 * u}px ${24 * u}px ${color}55`}}>{code}</div>;
};

// 6–8 ─ BT / OT / ST
const AREA = {
  bt: {color: C.bt, soft: C.btSoft, label: 'بیہیویرل تھراپی', en: 'Behaviour Therapy · BT', lines: ['رویے اور جذبات کو سمجھیں'], sub: 'مثبت رہنمائی اور روزمرہ کی عادات', img: 'img/learn_bt.png'},
  ot: {color: C.ot, soft: C.otSoft, label: 'آکیوپیشنل تھراپی', en: 'Occupational Therapy · OT', lines: ['روزمرہ کی مہارتیں'], sub: 'کھیل کے ذریعے سیکھنا', img: 'img/learn_ot.png'},
  st: {color: C.st, soft: C.stSoft, label: 'اسپیچ تھراپی', en: 'Speech Therapy · ST', lines: ['زبان، گفتگو اور اظہار'], sub: 'رابطے کے نئے طریقے', img: 'img/learn_st.png'},
} as const;

export const SArea: React.FC<SceneProps & {area: keyof typeof AREA; subAt: number; guideAt: number}> = ({start, dur, area, subAt, guideAt}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const a = AREA[area];
  const ph = (v ? 900 : 720) * u;
  const g = at(start, guideAt);
  return <SceneFrame dur={dur}>
    <Background tint={a.soft} tint2={C.mint} base="#F6F8F7" />
    <Split titleTop={100}
      title={<div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end', gap: 10 * u}}>
        <Kicker text={a.en} latin color={a.color} delay={4} />
        <div style={{marginBottom: 18 * u}}><UrduTitle lines={[a.label]} size={(v ? 44 : 42) * u} delay={6} color={a.color} align={v ? 'center' : 'right'} lineGap={2.3} /></div>
        <TitleBlock lines={[...a.lines]} sub={[a.sub]} delay={10} subDelay={at(start, subAt)} size={v ? 66 : 64} />
      </div>}
      visual={<div style={{position: 'relative', display: 'flex', alignItems: 'center', justifyContent: 'center', width: (v ? 1000 : 860) * u}}>
        <div style={{position: 'absolute', left: v ? -20 * u : -60 * u, bottom: v ? -30 * u : -10 * u, zIndex: 2}}>
          <div style={{borderRadius: 40 * u, overflow: 'hidden', background: '#fff', boxShadow: `0 ${20 * u}px ${50 * u}px rgba(0,0,0,0.12)`, width: (v ? 440 : 400) * u, transform: `rotate(-4deg)`}}>
            <Illus src={a.img} width={(v ? 440 : 400) * u} delay={14} float={false} />
          </div>
        </div>
        <div style={{transform: `translateX(${(v ? 110 : 140) * u}px)`}}>
          <Phone src={scr(area)} height={ph} delay={2} tilt={-10} glow={a.color}
            scroll={{tall: scr(`${area}_tall`), from: 0, to: 0.3, start: 24, end: g - 4}}
            swaps={[{at: g, src: scr(`guide_${area}`)}]} />
        </div>
        {f > g && <div style={{position: 'absolute', right: v ? -10 * u : -30 * u, top: v ? 40 * u : 30 * u, zIndex: 3}}>
          <Callout text="مرحلہ وار سرگرمیاں" delay={g + 6} size={(v ? 36 : 34) * u} color={a.color} icon={<Icon name="hand" size={24 * u} />} />
        </div>}
      </div>} />
  </SceneFrame>;
};

// 9 ─ Urdu / English library
export const S10Library: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const ph = (v ? 860 : 720) * u;
  const second = at(start, 104.6);
  const third = at(start, 107.5);
  return <SceneFrame dur={dur}>
    <Background tint={C.stSoft} tint2={C.accentSoft} />
    <Split titleTop={110}
      title={<div style={{display: 'flex', flexDirection: 'column', alignItems: v ? 'center' : 'flex-end', gap: 14 * u}}>
        <div style={{display: 'flex', gap: 14 * u, marginBottom: 30 * u}}>
          <Kicker text="English" latin color={C.st} delay={second} />
          <Kicker text="اردو" color={C.primary} delay={4} />
        </div>
        <TitleBlock lines={['اپنی زبان میں سیکھیں']} sub={['والدین کے لیے آسان رہنمائی']} delay={8} subDelay={at(start, 109.9)} size={v ? 70 : 66} />
      </div>}
      visual={<div style={{position: 'relative', width: (v ? 1000 : 860) * u, height: ph * 1.08, display: 'flex', justifyContent: 'center'}}>
        <div style={{position: 'absolute', left: (v ? 40 : 10) * u, top: 50 * u, transform: 'rotate(-5deg)'}}>
          {f >= second - 4 && <Phone src="screens/en_videos_en.png" height={ph * 0.9} delay={second} tilt={8} glow={C.st} />}
        </div>
        <div style={{position: 'absolute', right: (v ? 40 : 10) * u, top: 0, zIndex: 2}}>
          <Phone src={scr('videos_ur')} height={ph} delay={2} tilt={-8} swaps={[{at: third, src: scr('video_st')}]} />
        </div>
      </div>} />
  </SceneFrame>;
};

// 10 ─ 7 languages / offline / privacy
export const S11Features: React.FC<SceneProps> = ({start, dur}) => {
  const {v, u} = useLayout();
  const ph = (v ? 700 : 720) * u;
  const items = [
    {icon: 'globe' as const, t: '7 مختلف زبانیں', s: 'LANGS', at: 114.3, c: C.primary},
    {icon: 'offline' as const, t: 'انٹرنیٹ کے بغیر اسکریننگ', s: 'ویڈیوز دیکھنے کے لیے انٹرنیٹ درکار ہے', at: 117.3, c: C.st},
    {icon: 'lock' as const, t: 'آپ کے بچے کی معلومات، آپ کے فون میں', s: '', at: 120.0, c: C.accent},
  ];
  const cards = <div style={{display: 'flex', flexDirection: 'column', gap: 22 * u, alignItems: v ? 'center' : 'flex-end'}}>
    {items.map((it, i) => <FeatureCard key={i} {...it} delay={at(start, it.at)} />)}
  </div>;
  return <SceneFrame dur={dur}>
    <Background tint={C.mint} tint2={C.stSoft} />
    {v ? <AbsoluteFill>
      <div style={{position: 'absolute', top: 110 * u, left: 0, right: 0, display: 'flex', justifyContent: 'center'}}>
        <Phone src={scr('language')} height={ph} delay={2} tilt={-6} />
      </div>
      <div style={{position: 'absolute', top: 900 * u, left: 0, right: 0, display: 'flex', justifyContent: 'center'}}>{cards}</div>
    </AbsoluteFill> : <Split title={cards} visual={<Phone src={scr('language')} height={ph} delay={2} tilt={10} />} />}
  </SceneFrame>;
};
const FeatureCard: React.FC<{icon: 'globe' | 'offline' | 'lock'; t: string; s: string; c: string; delay: number}> = ({icon, t, s, c, delay}) => {
  const {v, u} = useLayout();
  const sp = useSpring(delay, 15);
  return <div style={{display: 'flex', flexDirection: 'row-reverse', alignItems: 'center', gap: 26 * u, background: 'rgba(255,255,255,0.97)', borderRadius: 34 * u,
    padding: `${14 * u}px ${34 * u}px`, width: (v ? 900 : 800) * u, boxShadow: `0 ${16 * u}px ${40 * u}px rgba(23,78,72,0.12)`,
    opacity: sp, transform: `translateY(${(1 - sp) * 50 * u}px)`}}>
    <div style={{width: 96 * u, height: 96 * u, borderRadius: 28 * u, background: c, display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0}}><Icon name={icon} size={56 * u} /></div>
    <div style={{direction: 'rtl', textAlign: 'right', flex: 1}}>
      <div style={{fontFamily: URDU, fontWeight: 700, fontSize: 44 * u, color: C.deep, lineHeight: 2.0, whiteSpace: 'nowrap'}}>{t}</div>
      {s === 'LANGS' ? <Langs /> : s && <div style={{fontFamily: URDU, fontSize: 28 * u, color: C.primary, lineHeight: 2.0, marginTop: -14 * u, direction: 'rtl', textAlign: 'right'}}>{s}</div>}
    </div>
  </div>;
};

const LANGS: [string, string][] = [['اردو', URDU], ['English', SANS], ['العربية', "'Naskh'"], ['हिन्दी', "'Deva'"], ['پښتو', "'Naskh'"], ['پنجابی', URDU], ['سنڌي', "'Naskh'"]];
const Langs: React.FC = () => {
  const {u} = useLayout();
  return <div style={{display: 'flex', flexWrap: 'wrap', gap: 8 * u, direction: 'rtl', marginTop: 2 * u, marginBottom: 8 * u}}>
    {LANGS.map(([t, ff]) => <span key={t} style={{fontFamily: ff, fontSize: 24 * u, color: C.primary, background: C.mintSoft, borderRadius: 99, padding: `${2 * u}px ${14 * u}px`, lineHeight: ff === URDU ? 1.9 : 1.5}}>{t}</span>)}
  </div>;
};

// 11 ─ Disclaimer (prominent)
export const S12Disclaimer: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const s = useSpring(at(start, 123.9), 18);
  const step = at(start, 130.2);
  const p2 = prog(f, step, step + 24);
  return <SceneFrame dur={dur}>
    <Background tint={C.mintSoft} tint2={C.accentSoft} base="#F7F5EF" />
    <AbsoluteFill style={{alignItems: 'center', justifyContent: 'center', paddingBottom: (v ? 120 : 140) * u}}>
      <div style={{width: (v ? 940 : 1400) * u, background: '#fff', borderRadius: 48 * u, border: `${5 * u}px solid ${C.accent}`, padding: `${50 * u}px ${60 * u}px`,
        boxShadow: `0 ${30 * u}px ${80 * u}px rgba(120,80,20,0.15)`, transform: `scale(${0.9 + 0.1 * s})`, opacity: s, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 10 * u}}>
        <div style={{width: 120 * u, height: 120 * u, borderRadius: '50%', background: C.accentSoft, display: 'flex', alignItems: 'center', justifyContent: 'center'}}>
          <svg width={70 * u} height={70 * u} viewBox="0 0 24 24"><path d="M12 3l8 3v6c0 4.5-3.4 8.3-8 9-4.6-.7-8-4.5-8-9V6z" fill="none" stroke={C.ot} strokeWidth={2} strokeLinejoin="round" /><path d="M12 8v5M12 16.5v.5" stroke={C.ot} strokeWidth={2.4} strokeLinecap="round" /></svg>
        </div>
        <div style={{fontFamily: URDU, fontWeight: 700, fontSize: (v ? 40 : 42) * u, color: C.ot, direction: 'rtl', lineHeight: 2.4, marginBottom: 20 * u}}>یاد رکھیے</div>
        <div style={{fontFamily: URDU, fontWeight: 700, fontSize: (v ? 60 : 62) * u, color: C.text, direction: 'rtl', textAlign: 'center', lineHeight: 2.25}}>
          {v ? <>یہ ایپ طبی تشخیص یا<br />ماہر تھراپسٹ کا متبادل<br />نہیں ہے۔</> : <>یہ ایپ طبی تشخیص یا ماہر تھراپسٹ<br />کا متبادل نہیں ہے۔</>}
        </div>
        <div style={{height: 2 * u, width: '70%', background: C.mint, margin: `${10 * u}px 0`, opacity: p2}} />
        <div style={{fontFamily: URDU, fontSize: (v ? 44 : 46) * u, color: C.primary, direction: 'rtl', textAlign: 'center', lineHeight: 2.05, opacity: p2, transform: `translateY(${(1 - p2) * 30 * u}px)`}}>
          {v ? <>بلکہ آگاہی، سیکھنے اور درست رہنمائی<br />کی جانب ایک قدم ہے</> : <>بلکہ آگاہی، سیکھنے اور درست رہنمائی کی جانب ایک قدم ہے</>}
        </div>
        <div style={{fontFamily: URDU, fontSize: (v ? 30 : 30) * u, color: '#5E7570', direction: 'rtl', textAlign: 'center', lineHeight: 2.1, opacity: p2}}>
          فکر ہو تو اپنے ڈاکٹر یا ماہرِ اطفال سے ضرور بات کریں
        </div>
      </div>
    </AbsoluteFill>
  </SceneFrame>;
};

// 12 ─ Emotional close
export const S13Close: React.FC<SceneProps> = ({start, dur}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const words = [{t: 'محبت', at: 137.5, c: C.accent}, {t: 'توجہ', at: 138.95, c: C.primary}, {t: 'سمجھ', at: 139.9, c: C.st}];
  const tag = at(start, 142.4);
  const tp = prog(f, tag, tag + 24);
  return <SceneFrame dur={dur} fadeOut={18}>
    <Background tint={C.accentSoft} tint2={C.mint} />
    <AbsoluteFill style={{alignItems: 'center', justifyContent: v ? 'flex-start' : 'center', paddingTop: v ? 200 * u : 0, flexDirection: v ? 'column' : 'row-reverse', gap: v ? 40 * u : 80 * u}}>
      <div style={{display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6 * u, width: (v ? 1000 : 820) * u}}>
        <div style={{display: 'flex', gap: 40 * u, direction: 'rtl', opacity: 1 - tp}}>
          {words.map((w, i) => {
            const s = prog(f, at(start, w.at), at(start, w.at) + 16);
            return <div key={i} style={{fontFamily: URDU, fontWeight: 700, fontSize: 84 * u, color: w.c, lineHeight: 2, opacity: s, transform: `translateY(${(1 - s) * 40 * u}px) scale(${0.8 + 0.2 * s})`}}>{w.t}</div>;
          })}
        </div>
        <div style={{marginTop: -170 * u, opacity: tp, transform: `scale(${0.9 + 0.1 * tp})`, display: 'flex', flexDirection: 'column', alignItems: 'center'}}>
          <div style={{fontFamily: DISPLAY, fontSize: 74 * u, color: C.deep}}>Grow Awareness</div>
          <UrduTitle lines={['ہر چھوٹا قدم،', 'ایک بڑی کامیابی']} size={76 * u} delay={at(start, 144.5)} color={C.primary} />
        </div>
      </div>
      <div style={{position: 'relative'}}>
        <FamilyScene w={(v ? 900 : 780) * u} t={f + 140} />
        {Array.from({length: 7}).map((_, i) => {
          const p = ((f - i * 14) % 110) / 110;
          return <svg key={i} width={1000 * u} height={600 * u} viewBox="0 0 1000 600" style={{position: 'absolute', left: 0, top: 0, pointerEvents: 'none'}}>
            {f - i * 14 > 0 && <Heart x={330 + i * 45} y={560 - p * 170} s={0.7 + (i % 3) * 0.2} o={Math.sin(p * Math.PI) * 0.9} color={[C.accent, C.sage, C.primary][i % 3]} />}
          </svg>;
        })}
      </div>
    </AbsoluteFill>
  </SceneFrame>;
};

// End card (held ≥ 4 s after the narration ends)
export const EndCard: React.FC<SceneProps & {still?: boolean}> = ({start, dur, still}) => {
  const f = useCurrentFrame();
  const {v, u} = useLayout();
  const F = still ? 9999 : f;
  const l1 = still ? 0 : at(start, 148.5), l2 = still ? 0 : at(start, 150.7), l3 = still ? 0 : at(start, 152.4);
  const ps = (a: number) => (still ? 1 : prog(F, a, a + 20));
  const logo = still ? 1 : prog(F, 0, 22);
  return <AbsoluteFill style={{opacity: still ? 1 : Math.min(prog(f, 0, 14), 1 - prog(f, dur - 20, dur, ease))}}>
    <AbsoluteFill style={{background: `radial-gradient(circle at 50% 35%, #FFFFFF 0%, ${C.mintSoft} 45%, ${C.mint} 100%)`}} />
    <AbsoluteFill style={{alignItems: 'center', justifyContent: 'center', flexDirection: 'column', gap: 0, paddingBottom: (v ? 80 : 40) * u}}>
      <div style={{transform: `scale(${0.8 + 0.2 * logo})`, opacity: logo, display: 'flex', flexDirection: 'column', alignItems: 'center'}}>
        <div style={{width: (v ? 300 : 220) * u, height: (v ? 300 : 220) * u, borderRadius: '50%', background: '#fff', boxShadow: `0 ${24 * u}px ${70 * u}px rgba(23,109,96,0.22)`, display: 'flex', alignItems: 'center', justifyContent: 'center'}}>
          <Img src={staticFile('img/icon_1024.png')} style={{width: (v ? 260 : 190) * u, borderRadius: '50%'}} />
        </div>
        <div style={{fontFamily: DISPLAY, fontSize: (v ? 110 : 96) * u, color: C.deep, marginTop: 24 * u, lineHeight: 1.1}}>Grow Awareness</div>
      </div>
      <div style={{width: 160 * u, height: 4 * u, background: C.accent, borderRadius: 4, margin: `${26 * u}px 0 ${6 * u}px`, opacity: logo}} />
      <div style={{fontFamily: URDU, fontWeight: 700, fontSize: (v ? 62 : 58) * u, color: C.primary, direction: 'rtl', lineHeight: 2.1, textAlign: 'center', display: 'flex', gap: 18 * u}}>
        <span style={{opacity: ps(l1)}}>اپنے بچے کو سمجھیں،</span>
        <span style={{opacity: ps(l2)}}>اس کا ساتھ دیں</span>
      </div>
      <div style={{marginTop: 18 * u, opacity: ps(l3), transform: `translateY(${(1 - ps(l3)) * 30 * u}px)`, background: C.primary, color: '#fff', borderRadius: 99,
        fontFamily: URDU, fontWeight: 700, fontSize: (v ? 46 : 42) * u, padding: `0 ${50 * u}px`, lineHeight: 2.2, direction: 'rtl', boxShadow: `0 ${16 * u}px ${36 * u}px rgba(23,109,96,0.3)`}}>
        آج ہی آگاہی کا سفر شروع کریں
      </div>
    </AbsoluteFill>
    <div style={{position: 'absolute', bottom: (v ? 70 : 34) * u, left: 0, right: 0, textAlign: 'center', fontFamily: URDU, fontSize: (v ? 26 : 24) * u, color: '#5E7570', direction: 'rtl', lineHeight: 2, opacity: ps(l3)}}>
      یہ ایپ طبی تشخیص یا ماہر تھراپسٹ کا متبادل نہیں ہے۔
    </div>
  </AbsoluteFill>;
};
