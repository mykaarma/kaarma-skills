// Drive the debug Chrome (scripts/chrome.sh) through a list of steps and take 2x screenshots.
// usage: node run.mjs <tabName> <steps.json> [sanitize.js]
// steps: {goto:url} {click:"exact visible text"|"css:selector", nth} {type:"text"} {key:"Enter"} {focus:css}
//        {wait:ms} {wheel:[x,y,dy]} {mclick:[x,y]} {eval:"js", as} {box:"text|css:sel", as} {shot:"file.png", raw}
//        add optional:true to keep going when a step fails.
// Before every shot the sanitizer runs in every frame (dummy names, hide other partners/internals) unless raw:true.
// BOXES output gives element rectangles (CSS px at 1920x1080) so animations can target real UI positions.
import { createRequire } from 'module';
import fs from 'fs';
const require = createRequire(process.env.HOME + '/.cache/prepare-demo-video/node/');
const puppeteer = require('puppeteer-core');
const [,, name, file, sanitizer] = process.argv;
const steps = JSON.parse(fs.readFileSync(file, 'utf8'));
const san = sanitizer && fs.existsSync(sanitizer) ? fs.readFileSync(sanitizer, 'utf8') : null;
const b = await puppeteer.connect({ browserURL: 'http://127.0.0.1:9333', defaultViewport: null, protocolTimeout: 60000 });
let p = null;
for (const x of await b.pages()) { if (await x.evaluate(() => window.name).catch(() => '') === name) p = x; }
if (!p) p = await b.newPage();
await p.bringToFront(); await p.setViewport({ width: 1920, height: 1080, deviceScaleFactor: 2 });
const out = {};
const find = async (q, nth = 0) => {
  if (q.startsWith('css:')) return (await p.$$(q.slice(4)))[nth];
  const all = await p.$$(`xpath/.//*[not(self::script)][normalize-space(.)="${q}" and not(.//*[normalize-space(.)="${q}"])]`);
  return all[nth];
};
for (const s of steps) {
  try {
    if (s.goto) { await p.goto(s.goto, { waitUntil: 'networkidle2', timeout: 90000 }); await p.evaluate(n => { window.name = n; }, name); }
    if (s.click) { const el = await find(s.click, s.nth || 0); if (!el) throw new Error('not found ' + s.click); await el.click(); }
    if (s.box) { const el = await find(s.box, s.nth || 0); out[s.as || s.box] = el ? await el.boundingBox() : null; }
    if (s.eval) out[s.as || 'eval'] = await p.evaluate(s.eval);
    if (s.wheel) { await p.mouse.move(s.wheel[0], s.wheel[1]); await p.mouse.wheel({ deltaY: s.wheel[2] }); }
    if (s.mclick) await p.mouse.click(s.mclick[0], s.mclick[1]);
    if (s.focus) await p.click(s.focus, { clickCount: 3 });
    if (s.type !== undefined) await p.keyboard.type(s.type, { delay: 40 });
    if (s.key) await p.keyboard.press(s.key);
    if (s.wait) await new Promise(r => setTimeout(r, s.wait));
    if (s.shot && !s.raw && san) for (const f of p.frames()) await f.evaluate(san).catch(() => {});
    if (s.shot) await p.screenshot({ path: s.shot });
    console.log('ok  ', JSON.stringify(s).slice(0, 100));
  } catch (e) { console.log('FAIL', JSON.stringify(s).slice(0, 100), e.message); if (!s.optional) break; }
}
console.log('URL', p.url());
console.log('BOXES', JSON.stringify(out));
b.disconnect();
