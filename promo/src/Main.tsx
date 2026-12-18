import React from 'react';
import {AbsoluteFill, Audio, Sequence, staticFile} from 'remotion';
import {FPS} from './theme';
import {NARR_OFFSET, SCENES} from './data/timeline';
import {FontFaces} from './components/Fonts';
import {Captions} from './components/Captions';
import {EndCard, S10Library, S11Features, S12Disclaimer, S13Close, S1Family, S2Unique, S3Aware, S4Reveal, S5Screening, S6Center, SArea, SceneProps} from './scenes/Scenes';

const OVER = 8; // frames of cross-fade overlap between scenes

const list: [keyof typeof SCENES, React.FC<SceneProps>][] = [
  ['family', S1Family], ['unique', S2Unique], ['aware', S3Aware], ['reveal', S4Reveal], ['screening', S5Screening], ['center', S6Center],
  ['bt', p => <SArea {...p} area="bt" subAt={79.3} guideAt={80.6} />],
  ['ot', p => <SArea {...p} area="ot" subAt={85.8} guideAt={89.0} />],
  ['st', p => <SArea {...p} area="st" subAt={97.4} guideAt={99.4} />],
  ['library', S10Library], ['features', S11Features], ['disclaimer', S12Disclaimer], ['close', S13Close], ['end', EndCard],
];

export const Main: React.FC<{captions?: boolean; audio?: boolean}> = ({captions = true, audio = true}) => (
  <AbsoluteFill style={{background: '#F3F8F6'}}>
    <FontFaces />
    {list.map(([k, Comp]) => {
      const [a0, b0] = SCENES[k];
      const a = a0 + NARR_OFFSET, b = b0 + NARR_OFFSET;
      const from = Math.max(0, Math.round(a * FPS) - OVER);
      const dur = Math.round(b * FPS) - from + (k === 'end' ? 0 : OVER);
      return <Sequence key={k} from={from} durationInFrames={dur} name={k}>
        <Comp start={from / FPS - NARR_OFFSET} dur={dur} />
      </Sequence>;
    })}
    {captions && <Captions />}
    {audio && <Audio src={staticFile('audio/mix_final.wav')} />}
  </AbsoluteFill>
);
