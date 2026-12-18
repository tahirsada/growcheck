// Renders Google Play store screenshots, the feature graphic and the 512px icon.
// Run from the repo root:  node store/tool/render.js
// Needs Playwright (Chromium). Screens come from app/screenshot_test/goldens/.
const { chromium } = require('playwright');
const path = require('path');
const fs = require('fs');

const root = path.resolve(__dirname, '../..');
const app = path.join(root, 'app');
const out = path.join(root, 'store');
const url = (p) => 'file://' + path.join(app, p);

const captions = {
  en: [
    ['3_home', 'Every milestone matters', 'Gentle developmental screening for ages 12 months to 7+'],
    ['4_questions', 'Simple yes/no questions', 'One short section at a time, with examples'],
    ['5_result', 'Clear, kind results', 'Know when to talk to a doctor, and get a PDF report'],
    ['2_language', 'In 7 languages', 'English, Urdu, Arabic, Hindi, Pashto, Sindhi and Punjabi'],
    ['6_history', 'See progress over time', 'Every check is saved for each child'],
    ['7_about', 'Learn about autism', 'Easy, research-based guidance for parents'],
  ],
  ur: [
    ['3_home', 'ہر سنگِ میل اہم ہے', '12 ماہ سے 7 سال سے زیادہ عمر کے بچوں کی نرم جانچ'],
    ['4_questions', 'آسان ہاں / نہیں سوالات', 'ایک وقت میں ایک حصہ، مثالوں کے ساتھ'],
    ['5_result', 'واضح اور نرم نتیجہ', 'جانیں کب ڈاکٹر سے بات کرنی ہے، اور PDF رپورٹ لیں'],
    ['2_language', '7 زبانوں میں', 'اردو، انگریزی، عربی، ہندی، پشتو، سندھی اور پنجابی'],
    ['6_history', 'وقت کے ساتھ ترقی دیکھیں', 'ہر بچے کا ہر چیک محفوظ رہتا ہے'],
    ['7_about', 'آٹزم کے بارے میں جانیں', 'والدین کے لیے تحقیق پر مبنی آسان معلومات'],
  ],
};

const fonts = `
@font-face{font-family:NotoSans;src:url(${url('assets/fonts/NotoSans-Regular.ttf')});}
@font-face{font-family:NotoSans;font-weight:700;src:url(${url('assets/fonts/NotoSans-Bold.ttf')});}
@font-face{font-family:Display;src:url(${url('assets/fonts/DMSerifDisplay-Regular.ttf')});}
@font-face{font-family:Nastaliq;src:url(${url('assets/fonts/NotoNastaliqUrdu-Regular.ttf')});}
@font-face{font-family:Nastaliq;font-weight:700;src:url(${url('assets/fonts/NotoNastaliqUrdu-Bold.ttf')});}
*{margin:0;box-sizing:border-box}
body{font-family:NotoSans,sans-serif;overflow:hidden}
.bg{position:absolute;inset:0;background:radial-gradient(120% 80% at 20% 0%,#1E7F70 0%,#176D60 45%,#174E48 100%)}
.blob{position:absolute;border-radius:50%;background:rgba(220,239,232,.08)}
.phone{position:absolute;background:#0F2E2A;border-radius:84px;padding:22px;box-shadow:0 40px 80px rgba(8,40,38,.35)}
.phone img{display:block;width:100%;border-radius:62px}
.notch{position:absolute;top:44px;left:50%;width:26px;height:26px;margin-left:-13px;border-radius:50%;background:#10302d}
`;

// Each device is laid out on a logical canvas (w x h) and scaled by `zoom` to the
// store's exact pixel size. `src` is the golden folder, `ratio` the screen's height/width.
const devices = {
  play: { w: 1080, h: 1920, zoom: 1, src: '', ratio: 2340 / 1080, out: 'screenshots',
    title: [74, 70], sub: [40, 38], textTop: [110, 70], phone: { w: 780, top: [480, 400], pad: 22, r: 84 } },
  iphone: { w: 1080, h: 2868 / (1320 / 1080), zoom: 1320 / 1080, src: '', ratio: 2340 / 1080, out: 'app-store/iphone-6.9',
    title: [74, 70], sub: [40, 38], textTop: [110, 70], phone: { w: 840, top: [480, 400], pad: 22, r: 84 } },
  ipad: { w: 1032, h: 1376, zoom: 2, src: 'tablet/', ratio: 2752 / 2064, out: 'app-store/ipad-13',
    title: [56, 52], sub: [28, 27], textTop: [70, 40], phone: { w: 800, top: [290, 250], pad: 18, r: 44 } },
};

function shotHtml(lang, [screen, title, sub], d) {
  const rtl = lang === 'ur';
  const i = rtl ? 1 : 0;
  const tf = rtl ? 'Nastaliq' : 'NotoSans';
  const hf = rtl ? 'Nastaliq' : 'Display';
  const ph = d.phone;
  return `<html><head><style>${fonts}
  html{zoom:${d.zoom}}
  .txt{position:absolute;top:${d.textTop[i]}px;left:60px;right:60px;text-align:center;color:#fff;direction:${rtl ? 'rtl' : 'ltr'}}
  h1{font-family:${hf};font-weight:${rtl ? 700 : 400};font-size:${d.title[i] * (rtl ? 1 : 1.08)}px;line-height:${rtl ? 2.0 : 1.12};letter-spacing:${rtl ? 0 : -0.5}px}
  h1:after{content:'';display:block;width:72px;height:6px;border-radius:3px;background:#E3AD64;margin:${rtl ? 4 : 26}px auto 0}
  p{font-family:${tf};font-size:${d.sub[i]}px;line-height:${rtl ? 2.1 : 1.35};margin-top:${rtl ? 0 : 22}px;opacity:.95}
  .phone{padding:${ph.pad}px;border-radius:${ph.r}px}.phone img{border-radius:${ph.r - ph.pad}px}
  </style></head><body style="width:${d.w}px;height:${d.h}px;position:relative">
  <div class="bg"></div><div class="blob" style="width:${d.w * 0.65}px;height:${d.w * 0.65}px;left:${-d.w * 0.24}px;top:${d.h * 0.47}px"></div>
  <div class="blob" style="width:${d.w * 0.48}px;height:${d.w * 0.48}px;right:${-d.w * 0.18}px;top:${-d.w * 0.13}px"></div>
  <div class="txt"><h1>${title}</h1><p>${sub}</p></div>
  <div class="phone" style="left:${(d.w - ph.w) / 2}px;top:${ph.top[i]}px;width:${ph.w}px"><img src="${url(`screenshot_test/goldens/${d.src}${lang}_${screen}.png`)}"></div>
  </body></html>`;
}

const featureHtml = `<html><head><style>${fonts}
  .phone{border-radius:44px;padding:12px}.phone img{border-radius:33px}.notch{top:24px;width:14px;height:14px;margin-left:-7px}
  </style></head><body style="width:1024px;height:500px">
  <div class="bg"></div><div class="blob" style="width:420px;height:420px;left:-160px;top:220px"></div>
  <div class="blob" style="width:300px;height:300px;left:430px;top:-170px"></div>
  <div style="position:absolute;left:64px;top:92px;width:520px;color:#fff">
    <div style="display:flex;align-items:center;gap:22px">
      <div style="width:112px;height:112px;border-radius:50%;background:#DCEFE8;display:flex;align-items:center;justify-content:center"><img src="${url('assets/branding/logo_full.png')}" style="width:84px;height:84px"></div>
      <div><div style="font-family:Display;font-size:52px;line-height:1;white-space:nowrap">Grow Awareness</div>
      <div style="font-size:24px;margin-top:8px;opacity:.95">Child Development Check</div></div>
    </div>
    <div style="font-size:29px;line-height:1.3;margin-top:34px;font-weight:700">Every milestone matters.<br><span style="font-weight:400;font-size:23px;opacity:.92">Gentle developmental screening for parents</span></div>
    <div style="display:flex;gap:10px;margin-top:24px;font-size:19px">
      ${['7 languages', 'Works offline', 'Private'].map((t) => `<span style="background:rgba(220,239,232,.14);border:1.5px solid rgba(227,173,100,.75);padding:7px 16px;border-radius:30px">${t}</span>`).join('')}
    </div>
  </div>
  <div class="phone" style="left:640px;top:46px;width:200px;transform:rotate(-6deg)"><img src="${url('screenshot_test/goldens/en_5_result.png')}"></div>
  <div class="phone" style="left:790px;top:86px;width:200px;transform:rotate(5deg)"><img src="${url('screenshot_test/goldens/en_3_home.png')}"></div>
  </body></html>`;

(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ deviceScaleFactor: 1 });
  const render = async (html, w, h, file) => {
    await page.setViewportSize({ width: w, height: h });
    const tmp = path.join(require('os').tmpdir(), 'growcheck-store.html');
    fs.writeFileSync(tmp, html);
    await page.goto('file://' + tmp, { waitUntil: 'load' });
    await page.evaluate(() => document.fonts.ready);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    await page.screenshot({ path: file, clip: { x: 0, y: 0, width: w, height: h } });
    console.log(path.relative(root, file));
  };
  const sizes = { play: [1080, 1920], iphone: [1320, 2868], ipad: [2064, 2752] };
  for (const [name, d] of Object.entries(devices)) {
    for (const lang of Object.keys(captions)) {
      for (const [i, c] of captions[lang].entries()) {
        await render(shotHtml(lang, c, d), ...sizes[name], path.join(out, d.out, lang, `${i + 1}_${c[0].replace(/^\d_/, '')}.png`));
      }
    }
  }
  await render(featureHtml, 1024, 500, path.join(out, 'feature-graphic-1024x500.png'));
  await render(`<html><body style="margin:0;width:512px;height:512px"><img src="${url('assets/branding/icon_1024.png')}" style="width:512px;height:512px;display:block"></body></html>`, 512, 512, path.join(out, 'icon-512.png'));
  await browser.close();
})();
