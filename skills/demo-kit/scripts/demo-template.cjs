'use strict';
// Demo video script. Copy to demo/<name>.cjs next to demo-helpers.cjs, fill in STEPS, then:
//   node demo/<name>.cjs --discover /some/page   list the interactive elements on a page
//   node demo/<name>.cjs --rehearse               run every step fast, no video, stop at the first miss
//   node demo/<name>.cjs                          record demo/<name>.webm
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
const { addOverlay, listInteractive, runSteps } = require('./demo-helpers.cjs');

const BASE_URL = process.env.DEMO_BASE_URL || 'http://localhost:3000';
const NAME = path.basename(__filename, '.cjs');
const OUT_DIR = __dirname;
const SIZE = { width: 1280, height: 720 };

// One entry per action, in story order. Selectors come from the discover phase.
// Types: goto, caption, click, type, select, hover, scroll, see, pause. Optional ms overrides the pause after the step.
const STEPS = [
  { do: 'goto', path: '/' },
  { do: 'caption', text: 'Step 1: Where you start' },
  // { do: 'click', target: 'button:has-text("Log run")', label: 'Log run button' },
  // { do: 'type', target: 'input[name="distance"]', text: '5.2', label: 'Distance field' },
  // { do: 'see', target: 'text=Weekly leaderboard', label: 'Leaderboard heading', ms: 3000 },
  { do: 'caption', text: '' },
];

(async () => {
  const args = process.argv.slice(2);
  const browser = await chromium.launch({ headless: true });
  try {
    if (args[0] === '--discover') {
      const page = await (await browser.newContext({ viewport: SIZE })).newPage();
      await page.goto(new URL(args[1] || '/', BASE_URL).href, { waitUntil: 'networkidle' });
      console.log(JSON.stringify(await listInteractive(page), null, 2));
      return;
    }
    if (args[0] === '--rehearse') {
      const page = await (await browser.newContext({ viewport: SIZE })).newPage();
      await runSteps(page, STEPS, { baseUrl: BASE_URL, rehearse: true });
      console.log('REHEARSAL PASSED');
      return;
    }
    const tmp = fs.mkdtempSync(path.join(OUT_DIR, '.rec-'));
    const context = await browser.newContext({ viewport: SIZE, recordVideo: { dir: tmp, size: SIZE } });
    await addOverlay(context);
    const page = await context.newPage();
    let failed = null;
    try {
      await runSteps(page, STEPS, { baseUrl: BASE_URL });
      await page.waitForTimeout(3000);
    } catch (err) {
      failed = err;
    }
    await context.close();
    const out = path.join(OUT_DIR, `${NAME}.webm`);
    fs.copyFileSync(await page.video().path(), out);
    fs.rmSync(tmp, { recursive: true, force: true });
    if (failed) throw failed;
    console.log(`recorded ${out}`);
  } catch (err) {
    console.error(`FAILED: ${err.message}`);
    process.exitCode = 1;
  } finally {
    await browser.close();
  }
})();
