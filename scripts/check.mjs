#!/usr/bin/env node
// Browser check of the built site: every page in vi and en, in a desktop and a reduced-motion mobile profile.
// Usage: node scripts/check.mjs [--root dist] [--only slug1,slug2] [--home-only]
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { createRequire } from 'node:module';

const { chromium } = createRequire(import.meta.url)('playwright');
const DEFAULT_ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', 'dist');
const TYPES = {
  '.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
  '.svg': 'image/svg+xml', '.json': 'application/json; charset=utf-8', '.txt': 'text/plain; charset=utf-8',
};
const SECTION_IDS = ['y-chinh', 'giai-thich', 'de-nham', 'tu-kiem-tra'];
const CREDIT = { vi: 'Đồng tác giả: Claude (Anthropic)', en: 'Co-authored with Claude (Anthropic)' };
const PROFILES = [
  { name: 'desktop', opts: { viewport: { width: 1280, height: 800 } }, desktop: true },
  { name: 'mobile-reduced', opts: { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, reducedMotion: 'reduce' }, mobile: true },
];

function parseArgs(argv) {
  const o = { root: DEFAULT_ROOT, only: null, homeOnly: false };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--root') o.root = path.resolve(argv[++i] ?? '');
    else if (argv[i] === '--only') o.only = (argv[++i] ?? '').split(',').filter(Boolean);
    else if (argv[i] === '--home-only') o.homeOnly = true;
    else throw new Error(`unknown argument: ${argv[i]}`);
  }
  return o;
}

// Maps a URL path to a file under root: a directory serves its index.html. Returns null when missing.
function resolveFile(root, urlPath) {
  let f;
  try {
    f = path.join(root, decodeURIComponent(urlPath));
  } catch {
    return null;
  }
  if (fs.existsSync(f) && fs.statSync(f).isDirectory()) f = path.join(f, 'index.html');
  return fs.existsSync(f) && fs.statSync(f).isFile() ? f : null;
}

function startServer(root) {
  const server = http.createServer((req, res) => {
    const send = (code, body) => { res.writeHead(code, { 'content-type': 'text/plain; charset=utf-8' }); res.end(body); };
    let urlPath;
    try {
      urlPath = decodeURIComponent(new URL(req.url, 'http://localhost').pathname);
    } catch {
      return send(400, 'bad request');
    }
    if (urlPath.split('/').includes('..')) return send(400, 'bad request');
    const file = resolveFile(root, urlPath);
    if (!file) return send(404, 'not found');
    res.writeHead(200, { 'content-type': TYPES[path.extname(file)] ?? 'application/octet-stream' });
    fs.createReadStream(file).pipe(res);
  });
  return new Promise((resolve) => server.listen(0, '127.0.0.1', () => resolve(server)));
}

const isLessonHref = (h) => h.match(/^\/bai\/([a-z0-9-]+)\/$/)?.[1] ?? null;
const isEnLessonHref = (h) => h.match(/^\/en\/lesson\/([a-z0-9-]+)\/$/)?.[1] ?? null;

// Pixel test on the WebGL canvas: a blank or flat frame has almost no luminance spread or few colours.
async function nonBlankProblem(page) {
  const r = await page.evaluate(() => {
    const src = document.querySelector('canvas[data-scene]');
    const c = document.createElement('canvas');
    c.width = 64;
    c.height = 64;
    const g = c.getContext('2d', { willReadFrequently: true });
    g.drawImage(src, 0, 0, 64, 64);
    const d = g.getImageData(0, 0, 64, 64).data;
    const lums = [];
    const colours = new Set();
    for (let i = 0; i < d.length; i += 4) {
      const [R, G, B] = [d[i], d[i + 1], d[i + 2]];
      lums.push(0.2126 * R + 0.7152 * G + 0.0722 * B);
      colours.add(((R >> 4) << 8) | ((G >> 4) << 4) | (B >> 4));
    }
    const mean = lums.reduce((a, b) => a + b, 0) / lums.length;
    const std = Math.sqrt(lums.reduce((a, b) => a + (b - mean) ** 2, 0) / lums.length);
    return { std, colours: colours.size };
  });
  if (r.std < 4 || r.colours < 6) {
    return `non-blank canvas failed: std=${r.std.toFixed(2)}, colours=${r.colours} (need std >= 4 and >= 6 colours)`;
  }
  return null;
}

async function waitScene(page) {
  try {
    await page.waitForFunction(() => {
      const c = document.querySelector('canvas[data-scene]');
      return c && c.dataset.sceneState && c.dataset.sceneState !== 'loading';
    }, null, { timeout: 25000 });
    await page.waitForTimeout(600);
  } catch (err) {
    return `scene did not start: ${err.message.split('\n')[0]}`;
  }
  const state = await page.evaluate(() => document.querySelector('canvas[data-scene]').dataset.sceneState);
  if (state === 'fallback') return 'scene fell back';
  if (state !== 'ready') return `scene state is "${state}", expected "ready"`;
  return null;
}

// Visits one page in one profile; returns the list of problems found (empty = ok).
async function visit(context, prof, pg, base, root, full, summaries) {
  const reasons = [];
  const page = await context.newPage();
  page.on('console', (m) => { if (m.type() === 'error') reasons.push(`console error: ${m.text()}`); });
  page.on('pageerror', (e) => reasons.push(`page error: ${e.message}`));
  page.on('requestfailed', (r) => {
    if (!r.url().endsWith('/favicon.ico')) reasons.push(`request failed ${r.url()}: ${r.failure()?.errorText}`);
  });
  page.on('response', (r) => {
    if (r.status() >= 400 && !r.url().endsWith('/favicon.ico')) reasons.push(`HTTP ${r.status()} ${r.url()}`);
  });
  try {
    await page.goto(base + pg.url, { waitUntil: 'load', timeout: 60000 });
    const info = await page.evaluate((ids) => {
      const alt = (h) => document.querySelector(`link[rel=alternate][hreflang="${h}"]`)?.getAttribute('href') ?? null;
      const sw = document.querySelector('a.lang-switch');
      return {
        htmlLang: document.documentElement.getAttribute('lang'),
        h1: document.querySelectorAll('h1').length,
        h1Text: document.querySelector('h1')?.textContent.trim() ?? '',
        title: document.title.trim(),
        desc: document.querySelector('meta[name=description]')?.getAttribute('content') ?? '',
        alts: { vi: alt('vi'), en: alt('en'), 'x-default': alt('x-default') },
        canonical: !!document.querySelector('link[rel=canonical]'),
        langSwitch: sw ? { hreflang: sw.getAttribute('hreflang'), href: sw.getAttribute('href') } : null,
        credit: document.querySelector('.site-footer__credit')?.textContent.trim() ?? null,
        overflow: document.documentElement.scrollWidth - (window.innerWidth + 1),
        links: [...document.querySelectorAll('a[href^="/"]')].map((a) => a.getAttribute('href')),
        canvases: document.querySelectorAll('canvas').length,
        scenes: document.querySelectorAll('canvas[data-scene]').length,
        canvasLabel: document.querySelector('canvas[data-scene]')?.getAttribute('aria-label') ?? '',
        ids: ids.filter((id) => document.getElementById(id)),
        details: document.querySelectorAll('#tu-kiem-tra details').length,
        coreItems: document.querySelectorAll('#y-chinh li').length,
        tags: document.querySelectorAll('.tags .tag').length,
        mnemonics: document.querySelectorAll('.mnemonic').length,
        monTitles: document.querySelectorAll('h2.mon__title').length,
        cards: [...document.querySelectorAll('.card')].map((c) => c.querySelector('.card__src')?.textContent.trim() ?? ''),
      };
    }, SECTION_IDS);

    // Checks on every page.
    const other = pg.lang === 'vi' ? 'en' : 'vi';
    if (info.htmlLang !== pg.lang) reasons.push(`html lang is "${info.htmlLang}", expected "${pg.lang}"`);
    if (info.h1 !== 1) reasons.push(`expected exactly one h1, found ${info.h1}`);
    if (!info.title) reasons.push('empty title');
    if (info.desc.length < 40 || info.desc.length > 160) reasons.push(`meta description is ${info.desc.length} characters (need 40 to 160)`);
    for (const h of ['vi', 'en', 'x-default']) {
      if (!info.alts[h]) reasons.push(`missing hreflang ${h}`);
      else if (!resolveFile(root, new URL(info.alts[h], base).pathname)) reasons.push(`hreflang ${h} target missing: ${info.alts[h]}`);
    }
    if (!info.canonical) reasons.push('missing canonical link');
    if (!info.langSwitch) reasons.push('missing a.lang-switch');
    else {
      if (info.langSwitch.hreflang !== other) reasons.push(`lang switch hreflang is "${info.langSwitch.hreflang}", expected "${other}"`);
      if (!resolveFile(root, new URL(info.langSwitch.href, base).pathname)) reasons.push(`lang switch target missing: ${info.langSwitch.href}`);
    }
    if (info.credit !== CREDIT[pg.lang]) reasons.push(`footer credit is "${info.credit}"`);
    if (prof.mobile && info.overflow > 0) reasons.push(`horizontal overflow of ${info.overflow} px on mobile`);
    if (full) {
      for (const href of new Set(info.links)) {
        const p = href.split('#')[0].split('?')[0];
        if (p && !resolveFile(root, p)) reasons.push(`broken link ${href}`);
      }
    }

    if (pg.kind === 'home') {
      // At least 1: partial builds have only some subjects (SOW acceptance expects a one-subject home to pass).
      if (info.monTitles < 1) reasons.push(`expected at least 1 h2.mon__title, found ${info.monTitles}`);
      if (info.canvases !== 0) reasons.push('home page must have no canvas');
      const empty = info.cards.filter((s) => !s).length;
      if (empty) reasons.push(`${empty} card(s) without .card__src`);
    } else {
      if (info.scenes !== 1) reasons.push(`expected exactly one canvas[data-scene], found ${info.scenes}`);
      if (!info.canvasLabel) reasons.push('canvas aria-label is empty');
      const missing = SECTION_IDS.filter((id) => !info.ids.includes(id));
      if (missing.length) reasons.push(`missing section ids: ${missing.join(', ')}`);
      if (info.details < 2 || info.details > 3) reasons.push(`#tu-kiem-tra has ${info.details} details (need 2 to 3)`);
      if (info.coreItems < 3 || info.coreItems > 5) reasons.push(`#y-chinh has ${info.coreItems} items (need 3 to 5)`);
      if (info.tags !== 4) reasons.push(`expected 4 tags, found ${info.tags}`);
      if (pg.lang === 'en' && info.mnemonics > 0) reasons.push('mnemonic shown on an English page');

      // Vietnamese and English versions of the same lesson: translated heading, same sections.
      const key = `${prof.name}|${pg.slug}`;
      const entry = summaries.get(key) ?? {};
      entry[pg.lang] = { h1: info.h1Text, ids: info.ids };
      summaries.set(key, entry);
      if (pg.lang === 'en' && entry.vi) {
        if (info.h1Text === entry.vi.h1) reasons.push('English heading equals the Vietnamese heading (translation missing?)');
        if (info.ids.join() !== entry.vi.ids.join()) reasons.push('section ids differ from the Vietnamese page');
      }

      const sceneProblem = await waitScene(page);
      if (sceneProblem) reasons.push(sceneProblem);
      else {
        const blank = await nonBlankProblem(page);
        if (blank) reasons.push(blank);
        if (prof.desktop) {
          await page.evaluate(() => {
            for (const r of document.querySelectorAll('.stage__controls input[type=range]')) {
              for (const v of [r.max, r.min]) {
                r.value = v;
                r.dispatchEvent(new Event('input', { bubbles: true }));
              }
            }
          });
          const buttons = page.locator('.stage__controls button');
          const n = await buttons.count();
          for (let i = 0; i < n; i++) await buttons.nth(i).click();
          await page.waitForTimeout(300);
          const after = await nonBlankProblem(page);
          if (after) reasons.push(`after controls: ${after}`);
        }
      }
    }
  } catch (err) {
    reasons.push(`exception: ${err.message.split('\n')[0]}`);
  } finally {
    await page.close();
  }
  return reasons;
}

async function readHomes(browser, base) {
  const context = await browser.newContext(PROFILES[0].opts);
  const page = await context.newPage();
  try {
    const links = async (url) => {
      await page.goto(base + url, { waitUntil: 'load', timeout: 60000 });
      return page.$$eval('main a[href]', (as) => as.map((a) => a.getAttribute('href')));
    };
    return { vi: await links('/'), en: await links('/en/') };
  } finally {
    await context.close();
  }
}

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  const root = opts.root;
  if (!fs.existsSync(path.join(root, 'index.html'))) {
    console.error(`no index.html under ${root}; run: npm run build`);
    return 1;
  }
  const full = !opts.only && !opts.homeOnly;
  const server = await startServer(root);
  const base = `http://127.0.0.1:${server.address().port}`;
  const problems = [];
  const visited = new Set();
  let browser = null;
  try {
    browser = await chromium.launch();
    const homes = await readHomes(browser, base);
    const viSlugs = [...new Set(homes.vi.map(isLessonHref).filter(Boolean))];
    const enSlugs = [...new Set(homes.en.map(isEnLessonHref).filter(Boolean))];

    if (opts.only) {
      const unknown = opts.only.filter((s) => !viSlugs.includes(s));
      if (unknown.length) {
        console.error(`not on the home page: ${unknown.join(', ')}`);
        return 1;
      }
    }
    if (full) {
      if (viSlugs.length < 12) problems.push(`home lists ${viSlugs.length} lessons (need at least 12)`);
      for (const s of viSlugs) {
        if (!resolveFile(root, `/bai/${s}/`)) problems.push(`card target missing: /bai/${s}/`);
        if (!resolveFile(root, `/en/lesson/${s}/`)) problems.push(`card target missing: /en/lesson/${s}/`);
      }
      if (viSlugs.join() !== enSlugs.join()) problems.push('vi and en homes list different lessons');
      for (const p of problems) console.log(`FAIL list: ${p}`);
    }

    const slugs = opts.only ?? viSlugs;
    const pages = [{ lang: 'vi', url: '/', kind: 'home' }, { lang: 'en', url: '/en/', kind: 'home' }];
    if (!opts.homeOnly) {
      for (const s of slugs) {
        pages.push({ lang: 'vi', url: `/bai/${s}/`, kind: 'lesson', slug: s });
        pages.push({ lang: 'en', url: `/en/lesson/${s}/`, kind: 'lesson', slug: s });
      }
    }
    const summaries = new Map();
    for (const prof of PROFILES) {
      const context = await browser.newContext(prof.opts);
      try {
        for (const pg of pages) {
          visited.add(pg.url);
          const reasons = await visit(context, prof, pg, base, root, full, summaries);
          if (reasons.length) {
            console.log(`FAIL ${prof.name} ${pg.url}: ${reasons.join('; ')}`);
            problems.push(...reasons.map((r) => `${prof.name} ${pg.url}: ${r}`));
          } else {
            console.log(`ok   ${prof.name} ${pg.url}`);
          }
        }
      } finally {
        await context.close();
      }
    }
  } finally {
    await browser?.close();
    server.closeAllConnections();
    await new Promise((resolve) => server.close(resolve));
  }
  if (problems.length) {
    console.log(`CHECK FAILED (${problems.length} problems)`);
    return 1;
  }
  console.log(`CHECK PASSED (${visited.size} pages)`);
  return 0;
}

main().then(
  (code) => { process.exitCode = code; },
  (err) => { console.error(`CHECK CRASHED: ${err.stack}`); process.exitCode = 2; },
);
