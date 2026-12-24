#!/usr/bin/env node
// Browser check of the built site: every page in vi and en, in a desktop and a reduced-motion mobile profile.
// Usage: node scripts/check.mjs [--root dist] [--only slug1,slug2] [--home-only] [--require-models]
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { createRequire } from 'node:module';
import { COURSES, homeUrl } from './render.mjs';

const { chromium } = createRequire(import.meta.url)('playwright');
const DEFAULT_ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', 'dist');
const TYPES = {
  '.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
  '.svg': 'image/svg+xml', '.json': 'application/json; charset=utf-8', '.txt': 'text/plain; charset=utf-8',
  '.glb': 'model/gltf-binary', '.webp': 'image/webp', '.woff2': 'font/woff2', '.png': 'image/png', '.jpg': 'image/jpeg',
};
const SECTION_IDS = ['y-chinh', 'giai-thich', 'de-nham', 'tu-kiem-tra'];
const CREDIT = { vi: 'Đồng tác giả Claude (Anthropic) và GPT Astra', en: 'Co-authored with Claude (Anthropic) and GPT Astra' };
const PROFILES = [
  { name: 'desktop', opts: { viewport: { width: 1280, height: 800 } }, desktop: true },
  { name: 'mobile-reduced', opts: { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, reducedMotion: 'reduce' }, mobile: true },
  { name: 'dark', opts: { viewport: { width: 1280, height: 800 }, colorScheme: 'dark' }, dark: true, limit: 4 },
];
const SCENE_MODELS = {
  'chat-ban-dan-va-chip': ['chip'], 'dong-dien-va-dien-tro': ['battery', 'bulb'],
  'axit-bazo-muoi': ['beaker'], 'day-hoat-dong-hoa-hoc': ['beaker'], 'kim-loai-dan-dien-va-chat-tro': ['gold-bar'],
};
let SUBJECT_OF = {}; // lesson slug -> subject, from the built knowledge.json
const MODELS = ['chip', 'battery', 'bulb', 'beaker', 'gold-bar'];
const FIXTURE = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', 'tests', 'fixtures', 'triangle.glb');

function parseArgs(argv) {
  const o = { root: DEFAULT_ROOT, only: null, homeOnly: false, requireModels: false };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--root') o.root = path.resolve(argv[++i] ?? '');
    else if (argv[i] === '--only') o.only = (argv[++i] ?? '').split(',').filter(Boolean);
    else if (argv[i] === '--home-only') o.homeOnly = true;
    else if (argv[i] === '--require-models') o.requireModels = true;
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
  if (urlPath === '/vi') f += '.html';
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

// Expected canvas.dataset.models for a lesson: 'loaded' or 'fallback' only for scenes that call loadModel(.
function expectedModels(root, slug, requireModels) {
  const models = SCENE_MODELS[slug];
  if (!models) return 'none';
  if (requireModels) return 'loaded';
  const src = fs.existsSync(path.join(root, 'assets/scenes', `${slug}.js`))
    ? fs.readFileSync(path.join(root, 'assets/scenes', `${slug}.js`), 'utf8') : '';
  if (!src.includes('loadModel(')) return 'none';
  return models.every((m) => fs.existsSync(path.join(root, 'assets/models', `${m}.glb`))) ? 'loaded' : 'fallback';
}

// Waits up to 8 s for the scene to leave "loading", then returns its canvas.dataset.models.
async function settledModels(page) {
  await page.waitForFunction(() => document.querySelector('canvas[data-scene]').dataset.models !== 'loading',
    null, { timeout: 8000 }).catch(() => {});
  return page.evaluate(() => document.querySelector('canvas[data-scene]').dataset.models);
}

// Pixel test on the WebGL canvas: a blank or flat frame has almost no luminance spread or few colours.
async function nonBlankProblem(page) {
  const r = await page.evaluate(() => {
    const src = document.querySelector('canvas[data-scene]');
    const c = document.createElement('canvas');
    c.width = 128;
    c.height = 128;
    const g = c.getContext('2d', { willReadFrequently: true });
    g.drawImage(src, 0, 0, c.width, c.height);
    const d = g.getImageData(0, 0, c.width, c.height).data;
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

async function checkLab(page, checkSwap = true) {
  const issue = await waitScene(page);
  if (issue) return issue;
  const blank = await nonBlankProblem(page);
  if (blank) return blank;
  const moon = page.locator('[data-switch-lab=moonbase]');
  if (await moon.count()) {
    if (!checkSwap) return null;
    await moon.click();
    const moonIssue = await waitScene(page);
    if (moonIssue) return moonIssue;
    if (!await page.locator('canvas[data-selene=true]').count()) return 'missing Moonbase model';
    const moonBlank = await nonBlankProblem(page);
    if (moonBlank) return moonBlank;
    await page.locator('[data-switch-lab=original]').click();
    return waitScene(page);
  }
  if (!await page.locator('canvas[data-selene=true]').count()) return 'missing Moonbase model';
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
async function visit(context, prof, pg, base, root, full, summaries, requireModels) {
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
  page.on('request', (r) => {
    const u = new URL(r.url());
    if (!u.protocol.startsWith('http') || u.hostname === '127.0.0.1') return;
    reasons.push(`external request ${r.url()}`);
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
        textbook: (document.body.innerText + ' ' + document.title + ' ' + (document.querySelector('meta[name=description]')?.content ?? '')).match(/sách giáo khoa|\bSGK\b|textbook/i)?.[0] ?? null,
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
        importMaps: document.querySelectorAll('script[type=importmap]').length,
        unversioned: [...document.querySelectorAll('link[href], script[src]')].map((e) => e.getAttribute('href') ?? e.getAttribute('src'))
          .filter((u) => u.startsWith('/') && !u.includes('?v=')),
        navLinks: [...document.querySelectorAll('a[rel=prev], a[rel=next]')].map((a) => a.getAttribute('href')),
        courseLessons: [...document.querySelectorAll('main a[data-slug]')].map((a) => a.dataset.slug),
        cards: [...document.querySelectorAll('.card')].map((c) => c.querySelector('.card__src')?.textContent.trim() ?? ''),
      };
    }, SECTION_IDS);

    // Goozz CSS, fonts, controls, sound toggle presence (every page).
    const gz = await page.evaluate(async () => {
      await document.fonts.ready;
      const gzClass = /\bgz-(button|toggle)\b/;
      const toggles = [...document.querySelectorAll('.stage__controls .gz-toggle')];
      return {
        goozzCss: !!document.querySelector('link[href^="/vendor/goozz/goozz.css"]'),
        fontsCss: !!document.querySelector('link[href^="/vendor/goozz/fonts.css"]'),
        material: document.body.dataset.material,
        gzPage: getComputedStyle(document.documentElement).getPropertyValue('--gz-page').trim(),
        fontLoaded: document.fonts.check('16px "Goozz Sans Text"'),
        bodyFont: getComputedStyle(document.body).fontFamily,
        plainButtons: [...document.querySelectorAll('button')].filter((b) => !gzClass.test(b.className)).map((b) => b.outerHTML.slice(0, 120)),
        plainRanges: [...document.querySelectorAll('input[type=range]')].filter((r) => !r.classList.contains('kn-range')).map((r) => r.outerHTML.slice(0, 120)),
        toggleOutside: toggles.filter((t) => !t.closest('.gz-toggle-group')).length,
        toggleState: toggles.filter((t) => t.dataset.state !== (t.getAttribute('aria-pressed') === 'true' ? 'on' : 'off')).length,
        detailsNoTrigger: [...document.querySelectorAll('#tu-kiem-tra details')].filter((d) => !d.querySelector(':scope > summary.gz-accordion__trigger')).length,
        tableNoWrap: [...document.querySelectorAll('table')].filter((t) => !t.closest('.gz-table-wrap')).length,
        soundTag: document.querySelector('#sound-toggle')?.tagName ?? null,
        soundPressed: document.querySelector('#sound-toggle')?.getAttribute('aria-pressed') ?? null,
      };
    });
    if (!gz.goozzCss) reasons.push('missing link /vendor/goozz/goozz.css');
    if (!gz.fontsCss) reasons.push('missing link /vendor/goozz/fonts.css');
    if (!gz.gzPage) reasons.push('--gz-page is empty: Goozz CSS not loaded');
    if (gz.material !== "business") reasons.push("missing Goozz Business material");
    if (!gz.fontLoaded) reasons.push('font "Goozz Sans Text" not loaded');
    if (!gz.bodyFont.startsWith('"Goozz Sans Text"')) reasons.push(`body font-family is ${gz.bodyFont}`);
    for (const h of gz.plainButtons) reasons.push(`button without gz class: ${h}`);
    for (const h of gz.plainRanges) reasons.push(`range without kn-range class: ${h}`);
    if (gz.toggleOutside) reasons.push(`${gz.toggleOutside} gz-toggle outside a .gz-toggle-group`);
    if (gz.toggleState) reasons.push(`${gz.toggleState} gz-toggle with data-state not matching aria-pressed`);
    if (gz.detailsNoTrigger) reasons.push(`${gz.detailsNoTrigger} answer details without summary.gz-accordion__trigger`);
    if (gz.tableNoWrap) reasons.push(`${gz.tableNoWrap} table outside .gz-table-wrap`);
    if (gz.soundTag !== 'BUTTON') reasons.push('missing button #sound-toggle');

    // Sound toggle: on by default on desktop, off by default under reduced motion; the choice persists.
    const soundPressed = () => page.$eval('#sound-toggle', (b) => b.getAttribute('aria-pressed'));
    const stored = () => page.evaluate(() => localStorage.getItem('kn-sound'));
    if (prof.desktop && pg.url === '/') {
      if (gz.soundPressed !== 'true') reasons.push(`sound toggle starts with aria-pressed="${gz.soundPressed}", expected "true"`);
      await page.click('#sound-toggle');
      if ((await soundPressed()) !== 'false' || (await stored()) !== 'off') reasons.push('sound toggle click did not turn sound off');
      await page.reload({ waitUntil: 'load', timeout: 60000 });
      if ((await soundPressed()) !== 'false') reasons.push('sound off not kept after reload');
      await page.click('#sound-toggle');
      if ((await soundPressed()) !== 'true') reasons.push('sound toggle did not turn sound back on');
    }
    if (prof.mobile && pg.url === '/' && gz.soundPressed !== 'false') {
      reasons.push(`sound toggle starts with aria-pressed="${gz.soundPressed}" under reduced motion, expected "false"`);
    }

    // Images in main decode and have an alt attribute (empty is fine).
    const imgs = await page.evaluate(async () => {
      const list = [...document.querySelectorAll('main img')];
      list.forEach((i) => { i.loading = 'eager'; });
      await Promise.all(list.map((i) => (i.complete ? null : new Promise((r) => {
        i.addEventListener('load', r, { once: true });
        i.addEventListener('error', r, { once: true });
        setTimeout(r, 10000);
      }))));
      return list.map((i) => { const r = i.getBoundingClientRect(); return { src: i.getAttribute('src'), w: i.naturalWidth, nh: i.naturalHeight, bw: r.width, bh: r.height, hasAlt: i.hasAttribute('alt') }; });
    });
    for (const i of imgs) {
      if (!i.w) reasons.push(`image did not load or is corrupt: ${i.src}`);
      if (!i.hasAlt) reasons.push(`img without alt attribute: ${i.src}`);
      // a box with the image's own ratio (object-fit: cover is fine only then); hidden images (no box) are skipped
      if (i.w && i.bh > 0 && Math.abs(i.bw / i.bh - i.w / i.nh) >= 0.02) reasons.push(`image shown with the wrong aspect ratio ${(i.bw / i.bh).toFixed(2)} (natural ${(i.w / i.nh).toFixed(2)}): ${i.src}`);
    }

    // Contrast of the main text and controls (background of a control taken from itself, skipped when transparent).
    const contrast = await page.evaluate(() => {
      // rgb(r, g, b) or color(srgb r g b / a) with channels in 0..1 (after a pressed toggle); alpha ignored.
      const rgb = (s) => (s.startsWith('color(') ? s.match(/[\d.]+/g).slice(0, 3).map((v) => Number(v) * 255)
        : s.match(/[\d.]+/g).slice(0, 3).map(Number));
      const lin = (c) => { c /= 255; return c <= 0.03928 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4; };
      const L = ([r, g, b]) => 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b);
      const ratio = (a, b) => { const [x, y] = [L(a), L(b)].sort((m, n) => n - m); return (x + 0.05) / (y + 0.05); };
      const bodyBg = rgb(getComputedStyle(document.body).backgroundColor);
      const out = [];
      const test = (sel, bgOf) => { const el = document.querySelector(sel); if (!el) return; const cs = getComputedStyle(el);
        if (bgOf && getComputedStyle(bgOf(el)).backgroundColor === 'rgba(0, 0, 0, 0)') return;
        out.push([sel, ratio(rgb(cs.color), bgOf ? rgb(getComputedStyle(bgOf(el)).backgroundColor) : bodyBg)]); };
      test('body'); test('.lead'); test('.site-footer p'); test('.crumbs, .gz-breadcrumb__link'); test('a');
      for (const sel of ['.gz-badge', '.gz-button']) test(sel, (el) => el);
      return { out, scheme: getComputedStyle(document.documentElement).colorScheme };
    });
    for (const [sel, r] of contrast.out) {
      if (r < 4.5) reasons.push(`contrast ${sel} = ${r.toFixed(2)} (need 4.5)`);
    }
    if (prof.dark && !contrast.scheme.includes('dark')) reasons.push(`color-scheme is "${contrast.scheme}", expected dark`);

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
    if (info.alts['x-default'] !== info.alts.en) reasons.push('x-default must match the English URL');
    if (pg.kind === 'home') {
      const slider = page.locator('#frequency');
      await slider.press('End');
      if (await page.locator('.scope output').textContent() !== '8 Hz') reasons.push('frequency control did not update');
    }
    if (!info.canonical) reasons.push('missing canonical link');
    if (!info.langSwitch) reasons.push('missing a.lang-switch');
    else {
      if (info.langSwitch.hreflang !== other) reasons.push(`lang switch hreflang is "${info.langSwitch.hreflang}", expected "${other}"`);
      if (!resolveFile(root, new URL(info.langSwitch.href, base).pathname)) reasons.push(`lang switch target missing: ${info.langSwitch.href}`);
    }
    if (info.importMaps !== 1) reasons.push(`expected exactly one import map, found ${info.importMaps}`);
    for (const u of info.unversioned) reasons.push(`local url without ?v=: ${u}`);
    if (info.credit !== CREDIT[pg.lang]) reasons.push(`footer credit is "${info.credit}"`);
    // owner rule: reader-facing text names no textbook; the title of a cited paper stays as published
    if (info.textbook && pg.kind !== 'sources') reasons.push(`page mentions a textbook: "${info.textbook}"`);
    if (prof.mobile && info.overflow > 0) reasons.push(`horizontal overflow of ${info.overflow} px on mobile`);
    if (full) {
      for (const href of new Set(info.links)) {
        const p = href.split('#')[0].split('?')[0];
        if (p && !resolveFile(root, p)) reasons.push(`broken link ${href}`);
      }
    }

    if (pg.kind !== 'lesson') {
      // At least 1: partial builds have only some subjects (SOW acceptance expects a one-subject home to pass).
      if (info.monTitles < 1) reasons.push(`expected at least 1 h2.mon__title, found ${info.monTitles}`);
      if (info.canvases !== 0) reasons.push('home page must have no canvas');
      if (pg.kind === 'course') {
        const want = Object.keys(SUBJECT_OF).filter((sl) => SUBJECT_OF[sl] === pg.subject);
        if ([...info.courseLessons].sort().join() !== [...new Set(info.courseLessons)].sort().join() || [...new Set(info.courseLessons)].sort().join() !== want.sort().join()) {
          reasons.push(`course page lists ${[...new Set(info.courseLessons)].length} lessons, expected exactly the ${want.length} of ${pg.subject}`);
        }
      }
      if (pg.kind === 'sources') {
        const bad = await page.evaluate(() => [...document.querySelectorAll('.refs a')].filter((a) => !document.getElementById(a.hash.slice(1))?.querySelector('blockquote')).length);
        if (bad) reasons.push(`${bad} reference(s) without a quoted source`);
        if (!await page.locator('.sources li').count()) reasons.push('no key points listed');
      }
      const empty = info.cards.filter((s) => !s).length;
      if (empty) reasons.push(`${empty} card(s) without .card__src`);
    } else {
      const formulas = await page.locator('.reading .katex').count();
      if (!formulas || formulas !== await page.locator('.reading math annotation[encoding="application/x-tex"]').count()) {
        reasons.push('missing LaTeX or accessible MathML');
      }
      if (await page.locator('.reading-source a').count() !== 1) reasons.push('missing lesson reference');
      if (await page.locator('.paper').count() !== await page.locator('.paper a[href^="https://doi.org/10."]').count()) reasons.push('paper without a DOI');
      if (info.scenes !== 1) reasons.push(`expected exactly one canvas[data-scene], found ${info.scenes}`);
      if (!info.canvasLabel) reasons.push('canvas aria-label is empty');
      const missing = SECTION_IDS.filter((id) => !info.ids.includes(id));
      if (missing.length) reasons.push(`missing section ids: ${missing.join(', ')}`);
      if (info.details < 2 || info.details > 3) reasons.push(`#tu-kiem-tra has ${info.details} details (need 2 to 3)`);
      if (info.coreItems < 3 || info.coreItems > 5) reasons.push(`#y-chinh has ${info.coreItems} items (need 3 to 5)`);
      if (info.tags !== 3) reasons.push(`expected 3 tags, found ${info.tags}`);
      for (const h of info.navLinks) {
        const sl = isLessonHref(h) ?? isEnLessonHref(h);
        if (sl && SUBJECT_OF[sl] !== SUBJECT_OF[pg.slug]) reasons.push(`prev/next crosses courses: ${h}`);
      }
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

      await page.locator('.modes [data-mode=quiz]').click();
      await page.locator('.prediction button').first().click();
      if (!await page.locator('.prediction output').textContent()) reasons.push('quiz feedback missing');
      await page.locator('.modes [data-mode=experiment]').click();
      const sceneProblem = await checkLab(page);
      if (sceneProblem) reasons.push(sceneProblem);
      else {
        const models = await settledModels(page);
        const wantModels = expectedModels(root, pg.slug, requireModels);
        if (models !== wantModels) reasons.push(`canvas data-models is "${models}", expected "${wantModels}"`);
        const example = {
          'kien-tao-mang': [20, '600'],
          'dao-ham': [0.25, '4.25'],
          'tich-phan': [2, '0.625'],
          'dai-so-tuyen-tinh': [1, '0'],
          'bat-dinh-do': [4, '5'],
        }[pg.slug];
        if (example) {
          const controls = page.locator('.stage__controls input[type=range]');
          await controls.first().fill(String(example[0]));
          const answer = await page.locator('.readout__value').textContent();
          if (answer.replace(',', '.') !== example[1]) reasons.push('unexpected diagram result: ' + answer);
          await page.locator('.lab__reset').click();
        }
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

// Model loading with a fixture GLB: routed (loads) and aborted (falls back). One desktop page, one scene.
async function modelTests(browser, base, root, only) {
  const slug = 'chat-ban-dan-va-chip';
  const srcFile = path.join(root, 'assets/scenes', `${slug}.js`);
  if (only && !only.includes(slug)) return [];
  if (!fs.existsSync(srcFile) || !fs.readFileSync(srcFile, 'utf8').includes('loadModel(')) {
    console.log(`skip models (${slug} does not call loadModel yet)`);
    return [];
  }
  if (!fs.existsSync(FIXTURE)) {
    console.log('FAIL models: fixture missing: tests/fixtures/triangle.glb');
    return ['models: fixture missing'];
  }
  const cases = [
    { name: 'models loaded (fixture)', abort: false, want: 'loaded' },
    { name: 'models fallback (aborted)', abort: true, want: 'fallback' },
  ];
  const problems = [];
  const context = await browser.newContext(PROFILES[0].opts);
  try {
    for (const c of cases) {
      const reasons = [];
      const page = await context.newPage();
      page.on('console', (m) => {
        // the browser itself logs the deliberately aborted .glb request
        if (m.type() === 'error' && !(c.abort && m.text().includes('net::ERR_FAILED'))) reasons.push(`console error: ${m.text()}`);
      });
      page.on('pageerror', (e) => reasons.push(`page error: ${e.message}`));
      page.on('requestfailed', (r) => {
        if (!(c.abort && r.url().endsWith('.glb'))) reasons.push(`request failed ${r.url()}: ${r.failure()?.errorText}`);
      });
      try {
        await page.route('**/assets/models/index.json', (r) => r.fulfill({ contentType: 'application/json', body: '{"models":["chip"]}' }));
        if (c.abort) await page.route('**/chip.glb', (r) => r.abort());
        else await page.route('**/assets/models/chip.glb', (r) => r.fulfill({ contentType: 'model/gltf-binary', body: fs.readFileSync(FIXTURE) }));
        await page.goto(`${base}/bai/${slug}/#stage`, { waitUntil: 'load', timeout: 60000 });
        const sceneProblem = await checkLab(page, false);
        if (sceneProblem) reasons.push(sceneProblem);
        else {
          const got = await settledModels(page);
          if (got !== c.want) reasons.push(`canvas data-models is "${got}", expected "${c.want}"`);
          const blank = await nonBlankProblem(page);
          if (blank) reasons.push(blank);
        }
      } catch (err) {
        reasons.push(`exception: ${err.message.split('\n')[0]}`);
      } finally {
        await page.close();
      }
      if (reasons.length) {
        console.log(`FAIL ${c.name}: ${reasons.join('; ')}`);
        problems.push(...reasons.map((r) => `${c.name}: ${r}`));
      } else {
        console.log(`ok   ${c.name}`);
      }
    }
  } finally {
    await context.close();
  }
  return problems;
}

// Derived from the one COURSES table in render.mjs.
const COURSE_HREF = Object.fromEntries(['vi', 'en'].map((l) => [l, new RegExp(`^${l === 'vi' ? '/' : '/en/'}(${COURSES.map((c) => c.route[l]).join('|')})/$`)]));
const COURSE_SUBJECT = Object.fromEntries(COURSES.flatMap((c) => [[c.route.vi, c.key], [c.route.en, c.key]]));

// The academy home links the courses; the course pages link the lessons.
async function readHomes(browser, base) {
  const context = await browser.newContext(PROFILES[0].opts);
  const page = await context.newPage();
  try {
    const links = async (url) => {
      await page.goto(base + url, { waitUntil: 'load', timeout: 60000 });
      return page.$$eval('main a[href]', (as) => as.map((a) => a.getAttribute('href')));
    };
    const out = {};
    for (const lang of ['vi', 'en']) {
      const courses = [...new Set((await links(homeUrl(lang))).filter((h) => COURSE_HREF[lang].test(h)))];
      out[lang] = { courses, lessons: [] };
      for (const c of courses) out[lang].lessons.push(...await links(c));
    }
    return out;
  } finally {
    await context.close();
  }
}

// Layout at fixed widths: the course sidebar and the dialog opener are never both visible, and lists carry no browser numbering.
async function layoutChecks(browser, base, slug) {
  const problems = [];
  const widths = [[1280, 800, 'sidebar'], [390, 844, 'opener'], [990, 800, 'one'], [1920, 1080, 'sidebar']];
  for (const [width, height, want] of widths) {
    const context = await browser.newContext({ viewport: { width, height } });
    const page = await context.newPage();
    try {
      await page.goto(`${base}/bai/${slug}/`, { waitUntil: 'load', timeout: 60000 });
      const r = await page.evaluate(() => {
        const vis = (el) => !!el && getComputedStyle(el).display !== 'none' && el.getBoundingClientRect().width > 0;
        const sticky = [...document.querySelectorAll('body *')].filter(el => getComputedStyle(el).position === 'sticky' && vis(el));
        return { sticky: sticky.map(el => el.className).join(','), side: vis(document.querySelector('.course-sidebar')), opener: vis(document.querySelector('#curriculum-open')),
          listStyle: getComputedStyle(document.querySelector('ol.curriculum')).listStyleType, overflow: document.documentElement.scrollWidth - innerWidth };
      });
      const ok = want === 'sidebar' ? r.side && !r.opener : want === 'opener' ? r.opener && !r.side : r.side !== r.opener;
      if (!ok) problems.push(`layout ${width}px: sidebar visible=${r.side}, opener visible=${r.opener}`);
      if (r.sticky !== (r.side ? 'course-sidebar' : '')) problems.push(`layout ${width}px: unexpected sticky elements ${r.sticky}`);
      if (r.listStyle !== 'none') problems.push(`layout ${width}px: ol.curriculum list-style-type is "${r.listStyle}"`);
      if (r.overflow > 0) problems.push(`layout ${width}px: horizontal overflow of ${r.overflow} px`);
    } finally {
      await context.close();
    }
  }
  for (const p of problems) console.log(`FAIL ${p}`);
  if (!problems.length) console.log('ok   layout 1280/390/990/1920');
  return problems;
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
    const viSlugs = [...new Set(homes.vi.lessons.map(isLessonHref).filter(Boolean))];
    const enSlugs = [...new Set(homes.en.lessons.map(isEnLessonHref).filter(Boolean))];
    const kj = path.join(root, 'knowledge.json');
    SUBJECT_OF = fs.existsSync(kj) ? Object.fromEntries(JSON.parse(fs.readFileSync(kj, 'utf8')).lessons.map((l) => [l.slug, l.subject])) : {};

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
    const pages = ['en', 'vi'].map(lang => ({ lang, url: homeUrl(lang), kind: 'home' }));
    const coursePages = ['vi', 'en'].flatMap((lang) => homes[lang].courses.map((url) => ({ lang, url, kind: 'course', subject: COURSE_SUBJECT[url.split('/').filter(Boolean).pop()] })));
    if (!opts.homeOnly) {
      for (const s of slugs) {
        pages.push({ lang: 'vi', url: `/bai/${s}/`, kind: 'lesson', slug: s });
        pages.push({ lang: 'en', url: `/en/lesson/${s}/`, kind: 'lesson', slug: s });
        pages.push({ lang: 'vi', url: `/bai/${s}/nguon/`, kind: 'sources', slug: s });
        pages.push({ lang: 'en', url: `/en/lesson/${s}/sources/`, kind: 'sources', slug: s });
      }
    }
    pages.push(...coursePages);
    if (full && coursePages.length !== 2 * COURSES.length) problems.push(`expected ${2 * COURSES.length} course pages, found ${coursePages.length}`);
    if (full) problems.push(...await layoutChecks(browser, base, viSlugs.includes('dong-dien-va-dien-tro') ? 'dong-dien-va-dien-tro' : viSlugs[0]));
    if (opts.requireModels) {
      const missing = MODELS.filter((m) => !fs.existsSync(path.join(root, 'assets/models', `${m}.glb`)));
      if (missing.length) {
        console.log(`FAIL models missing: ${missing.join(', ')}`);
        problems.push(`models missing: ${missing.join(', ')}`);
      }
    }
    const summaries = new Map();
    for (const prof of PROFILES) {
      const context = await browser.newContext(prof.opts);
      try {
        for (const pg of prof.limit ? pages.slice(0, prof.limit) : pages) {
          visited.add(pg.url);
          const reasons = await visit(context, prof, pg, base, root, full, summaries, opts.requireModels);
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
    problems.push(...await modelTests(browser, base, root, opts.only));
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
