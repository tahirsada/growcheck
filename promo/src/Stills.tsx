import React from 'react';
import {AbsoluteFill, Img, staticFile} from 'remotion';
import {C, DISPLAY, URDU} from './theme';
import {FontFaces} from './components/Fonts';
import {Background, Phone, useLayout} from './components/core';
import {FamilyScene} from './components/Figures';
import {EndCard} from './scenes/Scenes';

// Stills render frame 0: animated parts get a negative delay so they are fully in.

const Brand: React.FC<{size: number}> = ({size}) => (
  <div style={{display: 'flex', alignItems: 'center', gap: size * 0.3}}>
    <Img src={staticFile('img/icon_1024.png')} style={{width: size * 1.4, borderRadius: '50%', background: '#fff', boxShadow: '0 8px 24px rgba(23,109,96,0.2)'}} />
    <div style={{fontFamily: DISPLAY, fontSize: size, color: C.deep}}>Grow Awareness</div>
  </div>
);

export const Cover: React.FC = () => {
  const {u} = useLayout();
  return <><AbsoluteFill>
    <FontFaces />
    <Background />
    <AbsoluteFill style={{alignItems: 'center', paddingTop: 110 * u}}>
      <Brand size={70 * u} />
      <div style={{fontFamily: URDU, fontWeight: 700, fontSize: 92 * u, color: C.deep, direction: 'rtl', textAlign: 'center', lineHeight: 1.9, marginTop: 30 * u}}>
        ہر چھوٹا قدم،<br />ایک بڑی کامیابی
      </div>
      <div style={{fontFamily: URDU, fontSize: 46 * u, color: C.primary, direction: 'rtl', lineHeight: 2}}>اپنے بچے کو سمجھیں، اس کا ساتھ دیں</div>
    </AbsoluteFill>
    <div style={{position: 'absolute', left: 60 * u, bottom: 90 * u}}><FamilyScene w={560 * u} t={400} /></div>
    <div style={{position: 'absolute', right: 70 * u, bottom: 110 * u}}><Phone src="screens/ur_home.png" height={900 * u} tilt={-12} delay={-120} /></div>
  </AbsoluteFill></>;
};

export const Thumbnail: React.FC = () => {
  const {u} = useLayout();
  return <><AbsoluteFill>
    <FontFaces />
    <Background tint={C.mint} tint2={C.accentSoft} />
    <div style={{position: 'absolute', left: 70 * u, top: 70 * u}}><Phone src="screens/ur_result_green.png" height={800 * u} tilt={14} delay={-120} /></div>
    <div style={{position: 'absolute', left: 520 * u, top: 560 * u}}><FamilyScene w={430 * u} t={400} /></div>
    <AbsoluteFill style={{alignItems: 'flex-end', justifyContent: 'center', paddingRight: 80 * u, paddingBottom: 30 * u}}>
      <div style={{fontFamily: URDU, fontWeight: 700, fontSize: 118 * u, color: C.deep, direction: 'rtl', textAlign: 'right', lineHeight: 1.85}}>
        بچوں کی نشوونما<br /><span style={{color: C.primary}}>کو سمجھیں</span>
      </div>
      <div style={{background: C.accent, color: '#fff', fontFamily: URDU, fontWeight: 700, fontSize: 54 * u, borderRadius: 99, padding: `0 ${40 * u}px`, lineHeight: 2.1, direction: 'rtl', marginTop: 10 * u}}>
        اسکریننگ · تھراپی گائیڈز · 7 زبانیں
      </div>
      <div style={{marginTop: 34 * u}}><Brand size={64 * u} /></div>
    </AbsoluteFill>
  </AbsoluteFill></>;
};

export const EndStill: React.FC = () => <AbsoluteFill><FontFaces /><EndCard start={0} dur={9999} still /></AbsoluteFill>;
