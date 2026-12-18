// Render a set of review frames: node tools/frames.mjs <Composition> <outDir> <sec,sec,...>
import {bundle} from '@remotion/bundler';
import {renderStill, selectComposition} from '@remotion/renderer';
import path from 'node:path';
const [comp, out, secs] = process.argv.slice(2);
const serveUrl = await bundle({entryPoint: path.resolve('src/index.ts')});
const opts = {serveUrl, browserExecutable: '/opt/pw-browsers/chromium', chromiumOptions: {gl: 'swangle'}};
const composition = await selectComposition({...opts, id: comp});
for (const s of secs.split(',')) {
  const frame = Math.min(composition.durationInFrames - 1, Math.round(parseFloat(s) * 30));
  await renderStill({...opts, composition, frame, output: path.join(out, `${comp}_${String(s).padStart(6, '0')}.jpg`), imageFormat: 'jpeg', jpegQuality: 85, scale: 0.5});
  console.log('frame', s);
}
