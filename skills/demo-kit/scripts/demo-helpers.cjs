'use strict';
// Helpers for recording a demo video of a running web app with Playwright.
// Used by demo-template.cjs. Adapted from ECC's ui-demo skill (MIT).

// Runs in every page before its own scripts, so the cursor and caption bar survive navigation.
const OVERLAY = () => {
  const mount = () => {
    if (document.getElementById('demo-cursor')) return;
    const cursor = document.createElement('div');
    cursor.id = 'demo-cursor';
    cursor.innerHTML = '<svg width="24" height="24" viewBox="0 0 24 24"><path d="M5 3L19 12L12 13L9 20L5 3Z" fill="white" stroke="black" stroke-width="1.5" stroke-linejoin="round"/></svg>';
    const last = JSON.parse(sessionStorage.getItem('demo-cursor') || '[640,360]');
    cursor.style.cssText = `position:fixed;z-index:2147483647;pointer-events:none;width:24px;height:24px;left:${last[0]}px;top:${last[1]}px;transition:left .1s,top .1s;filter:drop-shadow(1px 1px 2px rgba(0,0,0,.35))`;
    const bar = document.createElement('div');
    bar.id = 'demo-caption';
    bar.style.cssText = 'position:fixed;left:0;right:0;bottom:0;z-index:2147483646;pointer-events:none;text-align:center;padding:12px 24px;background:rgba(0,0,0,.75);color:#fff;font:500 16px -apple-system,"Segoe UI",sans-serif;opacity:0;transition:opacity .3s';
    document.body.append(cursor, bar);
    document.addEventListener('mousemove', e => {
      cursor.style.left = e.clientX + 'px';
      cursor.style.top = e.clientY + 'px';
      sessionStorage.setItem('demo-cursor', JSON.stringify([e.clientX, e.clientY]));
    });
  };
  if (document.body) mount(); else document.addEventListener('DOMContentLoaded', mount);
};

async function addOverlay(context) {
  await context.addInitScript(OVERLAY);
}

function locate(page, target) {
  return typeof target === 'string' ? page.locator(target).first() : target;
}

// Lists the visible interactive elements on the page, for the discover phase and for rehearsal failures.
async function listInteractive(page) {
  return page.evaluate(() => [...document.querySelectorAll('input, select, textarea, button, a[href], [contenteditable="true"], [role="button"], [role="combobox"]')]
    .filter(el => el.offsetParent !== null)
    .map(el => ({
      tag: el.tagName.toLowerCase(),
      type: el.type || '',
      name: el.name || '',
      placeholder: el.placeholder || '',
      text: (el.textContent || '').trim().slice(0, 40),
      role: el.getAttribute('role') || '',
      options: el.tagName === 'SELECT' ? [...el.options].map(o => ({ value: o.value, text: o.text })) : undefined,
    })));
}

async function mustSee(page, target, label) {
  const el = locate(page, target);
  if (await el.isVisible().catch(() => false)) return el;
  const seen = (await listInteractive(page)).map(e => `${e.tag}[${e.type}] "${e.text || e.placeholder || e.name}"`).join('\n  ');
  throw new Error(`not visible: "${label}" (${typeof target === 'string' ? target : 'locator'})\n  visible now:\n  ${seen}`);
}

async function moveTo(page, el) {
  await el.scrollIntoViewIfNeeded();
  const box = await el.boundingBox();
  if (box) await page.mouse.move(box.x + box.width / 2, box.y + box.height / 2, { steps: 12 });
}

async function caption(page, text) {
  await page.evaluate(t => {
    const bar = document.getElementById('demo-caption');
    if (!bar) return;
    bar.textContent = t || '';
    bar.style.opacity = t ? '1' : '0';
  }, text);
}

// Runs the story. With rehearse: true it performs every action at full speed and stops at the first missing element.
async function runSteps(page, steps, { baseUrl, rehearse = false } = {}) {
  const wait = ms => (rehearse ? Promise.resolve() : page.waitForTimeout(ms));
  for (const [i, s] of steps.entries()) {
    const label = s.label || `step ${i + 1}`;
    switch (s.do) {
      case 'goto':
        await page.goto(new URL(s.path, baseUrl).href, { waitUntil: 'networkidle' });
        await wait(s.ms ?? 3000);
        break;
      case 'caption':
        if (!rehearse) await caption(page, s.text);
        await wait(s.ms ?? 800);
        break;
      case 'click': {
        const el = await mustSee(page, s.target, label);
        if (!rehearse) { await moveTo(page, el); await wait(400); }
        await el.click();
        await wait(s.ms ?? 2000);
        break;
      }
      case 'type': {
        const el = await mustSee(page, s.target, label);
        if (!rehearse) { await moveTo(page, el); await wait(300); }
        await el.click();
        await el.fill('');
        await el.pressSequentially(s.text, { delay: rehearse ? 0 : (s.charMs ?? 35) });
        await wait(s.ms ?? 600);
        break;
      }
      case 'select': {
        const el = await mustSee(page, s.target, label);
        if (!rehearse) { await moveTo(page, el); await wait(500); }
        await el.selectOption(s.value);
        await wait(s.ms ?? 1500);
        break;
      }
      case 'hover': {
        const el = await mustSee(page, s.target, label);
        if (!rehearse) await moveTo(page, el);
        await wait(s.ms ?? 800);
        break;
      }
      case 'scroll':
        if (!rehearse) await page.evaluate(y => window.scrollTo({ top: y, behavior: 'smooth' }), s.y);
        await wait(s.ms ?? 1500);
        break;
      case 'see':
        await mustSee(page, s.target, label);
        await wait(s.ms ?? 1500);
        break;
      case 'pause':
        await wait(s.ms ?? 1500);
        break;
      default:
        throw new Error(`unknown step type "${s.do}" at ${label}`);
    }
    if (rehearse) console.log(`ok  ${label}`);
  }
}

module.exports = { addOverlay, listInteractive, runSteps, caption };
