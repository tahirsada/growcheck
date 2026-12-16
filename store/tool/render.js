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
    ['3_home', 'Check your child’s development', 'A gentle check-in for ages 12 months to 7+ years'],
    ['4_questions', 'Simple yes/no questions', 'One short section at a time, with examples'],
    ['5_result', 'Clear, kind results', 'Know when to talk to a doctor, and get a PDF report'],
    ['2_language', 'In 7 languages', 'English, Urdu, Arabic, Hindi, Pashto, Sindhi and Punjabi'],
    ['6_history', 'See progress over time', 'Every check is saved for each child'],
    ['7_about', 'Learn about autism', 'Easy, research-based guidance for parents'],
  ],
  ur: [
    ['3_home', 'اپنے بچے کی نشوونما چیک کریں', '12 ماہ سے 7 سال سے زیادہ عمر کے بچوں کے لیے'],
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
@font-face{font-family:Nastaliq;src:url(${url('assets/fonts/NotoNastaliqUrdu-Regular.ttf')});}
@font-face{font-family:Nastaliq;font-weight:700;src:url(${url('assets/fonts/NotoNastaliqUrdu-Bold.ttf')});}
*{margin:0;box-sizing:border-box}
body{font-family:NotoSans,sans-serif;overflow:hidden}
.bg{position:absolute;inset:0;background:linear-gradient(150deg,#1f9f86 0%,#35aeb4 55%,#5cbde9 100%)}
.blob{position:absolute;border-radius:50%;background:rgba(255,255,255,.09)}
.phone{position:absolute;background:#10302d;border-radius:84px;padding:22px;box-shadow:0 40px 80px rgba(8,40,38,.35)}
.phone img{display:block;width:100%;border-radius:62px}
.notch{position:absolute;top:44px;left:50%;width:26px;height:26px;margin-left:-13px;border-radius:50%;background:#10302d}
`;

function shotHtml(lang, [screen, title, sub]) {
  const rtl = lang === 'ur';
  const tf = rtl ? 'Nastaliq' : 'NotoSans';
  return `<html><head><style>${fonts}
  .txt{position:absolute;top:${rtl ? 70 : 110}px;left:70px;right:70px;text-align:center;color:#fff;direction:${rtl ? 'rtl' : 'ltr'}}
  h1{font-family:${tf};font-weight:700;font-size:${rtl ? 70 : 74}px;line-height:${rtl ? 2.0 : 1.15};letter-spacing:${rtl ? 0 : -1}px}
  p{font-family:${tf};font-size:${rtl ? 38 : 40}px;line-height:${rtl ? 2.1 : 1.35};margin-top:${rtl ? 0 : 22}px;opacity:.95}
  </style></head><body style="width:1080px;height:1920px">
  <div class="bg"></div><div class="blob" style="width:700px;height:700px;left:-260px;top:900px"></div>
  <div class="blob" style="width:520px;height:520px;right:-200px;top:-140px"></div>
  <div class="txt"><h1>${title}</h1><p>${sub}</p></div>
  <div class="phone" style="left:150px;top:${rtl ? 400 : 480}px;width:780px"><img src="${url(`screenshot_test/goldens/${lang}_${screen}.png`)}"></div>
  </body></html>`;
}

const featureHtml = `<html><head><style>${fonts}
  .phone{border-radius:44px;padding:12px}.phone img{border-radius:33px}.notch{top:24px;width:14px;height:14px;margin-left:-7px}
  </style></head><body style="width:1024px;height:500px">
  <div class="bg"></div><div class="blob" style="width:420px;height:420px;left:-160px;top:220px"></div>
  <div class="blob" style="width:300px;height:300px;left:430px;top:-170px"></div>
  <div style="position:absolute;left:64px;top:92px;width:520px;color:#fff">
    <div style="display:flex;align-items:center;gap:22px">
      <img src="${url('assets/branding/logo_full.png')}" style="width:104px;height:104px;filter:drop-shadow(0 8px 18px rgba(0,0,0,.18))">
      <div><div style="font-weight:700;font-size:60px;line-height:1">Grow Check</div>
      <div style="font-size:24px;margin-top:8px;opacity:.95">Child Development Check</div></div>
    </div>
    <div style="font-size:29px;line-height:1.3;margin-top:34px;font-weight:700">Early development &amp; autism-signs check for parents</div>
    <div style="display:flex;gap:10px;margin-top:24px;font-size:19px">
      ${['7 languages', 'Works offline', 'Private'].map((t) => `<span style="background:rgba(255,255,255,.2);border:1.5px solid rgba(255,255,255,.55);padding:7px 16px;border-radius:30px">${t}</span>`).join('')}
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
  for (const lang of Object.keys(captions)) {
    for (const [i, c] of captions[lang].entries()) {
      await render(shotHtml(lang, c), 1080, 1920, path.join(out, 'screenshots', lang, `${i + 1}_${c[0].replace(/^\d_/, '')}.png`));
    }
  }
  await render(featureHtml, 1024, 500, path.join(out, 'feature-graphic-1024x500.png'));
  await render(`<html><body style="margin:0;width:512px;height:512px"><img src="${url('assets/branding/icon_1024.png')}" style="width:512px;height:512px;display:block"></body></html>`, 512, 512, path.join(out, 'icon-512.png'));
  await browser.close();
})();
