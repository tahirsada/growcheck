import React from 'react';
import {Composition, Still, continueRender, delayRender, staticFile} from 'remotion';
import {Main} from './Main';
import {FPS} from './theme';
import {TOTAL_SEC} from './data/timeline';
import {Cover, Thumbnail, EndStill} from './Stills';

// Make sure every font is ready before any frame is captured.
const fonts: [string, string, string?][] = [
  ['Nastaliq', 'fonts/NotoNastaliqUrdu-Regular.ttf'], ['Nastaliq', 'fonts/NotoNastaliqUrdu-Bold.ttf', '700'],
  ['DMSerif', 'fonts/DMSerifDisplay-Regular.ttf'], ['NotoSansP', 'fonts/NotoSans-Regular.ttf'], ['NotoSansP', 'fonts/NotoSans-Bold.ttf', '700'],
  ['Naskh', 'fonts/NotoNaskhArabic-Regular.ttf'], ['Deva', 'fonts/NotoSansDevanagari-Regular.ttf'],
];
if (typeof document !== 'undefined') {
  const h = delayRender('fonts');
  Promise.all(fonts.map(([fam, file, w]) => new FontFace(fam, `url(${staticFile(file)})`, {weight: w ?? '400'}).load().then(ff => document.fonts.add(ff))))
    .then(() => continueRender(h)).catch(e => { console.error(e); continueRender(h); });
}

export const Root: React.FC = () => (
  <>
    <Composition id="Vertical" component={Main} durationInFrames={TOTAL_SEC * FPS} fps={FPS} width={1080} height={1920} />
    <Composition id="Landscape" component={Main} durationInFrames={TOTAL_SEC * FPS} fps={FPS} width={1920} height={1080} />
    <Composition id="VerticalNoCaptions" component={Main} defaultProps={{captions: false}} durationInFrames={TOTAL_SEC * FPS} fps={FPS} width={1080} height={1920} />
    <Composition id="LandscapeNoCaptions" component={Main} defaultProps={{captions: false}} durationInFrames={TOTAL_SEC * FPS} fps={FPS} width={1920} height={1080} />
    <Still id="CoverVertical" component={Cover} width={1080} height={1920} />
    <Still id="Thumbnail" component={Thumbnail} width={1280} height={720} />
    <Still id="EndCardVertical" component={EndStill} width={1080} height={1920} />
    <Still id="EndCardLandscape" component={EndStill} width={1920} height={1080} />
  </>
);
