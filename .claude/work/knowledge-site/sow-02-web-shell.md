# SOW-02: web shell (renderer, templates, CSS, scene runner)

Read first: `plan.md` sections 1, 2, 4 to 8 (all of it is the spec). Depends on: nothing (the self-test uses an in-memory sample). Parallel-safe: yes (with SOW-01). Size: large (about 600 lines across files); keep each file tidy.

## Create (exact paths, under `/home/user/knowledge-solo-engineer/`)

- `scripts/render.mjs`
- `web/templates/lesson.html`, `web/templates/home.html`
- `web/static/assets/css/style.css`
- `web/static/assets/js/scene-runner.js`, `web/static/assets/js/lesson.js`, `web/static/assets/js/format.js` (exports `formatQuantity(q, lang)` per plan.md section 6 item 4; pure, no imports; `render.mjs` imports it with `import { formatQuantity } from '../web/static/assets/js/format.js'` and does not define its own copy; the runner exposes it as `ctx.fmt = (q) => formatQuantity(q, page.lang)`)
- `web/static/favicon.svg` (32x32 viewBox, dark rounded square `#0f172a`, an orbit ellipse and a dot in `#2dd4bf`, under 600 bytes)
- `web/static/_headers`:
```
/*
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
/assets/*
  Cache-Control: public, max-age=3600
```
- `package.json` (scripts only, no dependencies): `build`, `check`, `release` exactly as in plan.md section 1; `"private": true`, `"type": "module"`.
- `README.md` (about 30 lines): what the site is; pipeline; commands; add a lesson = fill the Lean module + one scene file; deploy `npx wrangler pages deploy dist` with `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` from the environment only; license/credit line "Co-authored with Claude (Anthropic)".
- `.gitignore`: `dist`, `build`, `.lake`, `node_modules`, `.wrangler`, `*.log`, `.DS_Store` (if it exists already, ensure these lines are present).

## Do not touch

`Knowledge/`, `Main.lean`, `lakefile.toml`, `scripts/check.mjs` (SOW-03), `web/static/assets/scenes/`, `.claude/`. Never write a model name or version string in any file.

## 1. `scripts/render.mjs`

Implements plan.md section 6 exactly, with section 5 (URLs, i18n table, source label) and section 7 (templates). Node 22, ESM, imports only `node:fs`, `node:path`, `node:url`, `node:os`. Structure (one file, about 300 lines):

- `UI` constant: the table in plan.md section 5, copied exactly (both languages). Keys with dots (`subject.ly`, `stageTitle.1`) become nested objects: `UI.vi.subject.ly`.
- `esc(s)`, `inline(s, lang, knowledge)` (escape, then `{q:}`, then markup), `formatQuantity(q, lang)`, `sourceLabel(lesson, concepts, lang)`, `lessonUrl(slug, lang)` (`/bai/<slug>/` or `/en/lesson/<slug>/`), `homeUrl(lang)`, `renderLesson(k, lesson, lang)`, `renderHome(k, lang)`, `fill(template, slots, lang)` (replaces `{{NAME}}` from `slots` and `{{ui.KEY}}` from `UI[lang]`; throws on any unreplaced `{{...}}`), `main()`, `selftest()`.
- Output files: `dist/index.html` and `dist/en/index.html`; `dist/bai/<slug>/index.html` and `dist/en/lesson/<slug>/index.html`; static assets copied to the root of `dist/`; `dist/knowledge.json`.
- Subject display names and stage titles from `UI`; môn key (`ly|hoa|sinh`) is used for `.tag--<key>`.
- `LANG_SWITCH` slot: `<a class="lang-switch" lang="en" hreflang="en" href="<other-language URL of this same page>">English</a>` (for en: `lang="vi" hreflang="vi"` text `Tiếng Việt`); text from `UI[lang].langSwitchText`.
- `ALT_LINKS` slot: three `<link rel="alternate" hreflang="vi" href="https://knowledge.solo.engineer…">`, same for `en` and `x-default` (the vi URL). `CANONICAL` is the absolute URL of this page.
- Home slot `MON_SECTIONS`: markup in plan.md section 7; the card link goes to `lessonUrl`; `card__no` text is `<UI.lesson> <order>`; `card__src` is the source label.
- `DATA_JSON`: as plan.md section 6 item 7.
- Exit codes: any thrown error prints `RENDER FAILED: <message>` and exits 1. Success prints `rendered <n> pages into <out>`.

`inline()` details: `[label](lesson:slug)` regex `\[([^\]]+)\]\(lesson:([a-z0-9-]+)\)` (label already escaped). `**x**` regex `\*\*(.+?)\*\*`. `{q:id}` regex `\{q:([a-z0-9-]+)\}`.

## 2. Templates
Write `web/templates/lesson.html` exactly as in plan.md section 7 and `home.html` as described there (the `<head>` of the lesson template without the import map and modulepreload, `<title>` = `{{ui.homeTitle}} · {{ui.siteName}}`, description from `UI.homeIntro`, canonical + `ALT_LINKS`). Footer on both: `<footer class="site-footer"><p>{{ui.footer}}</p><p class="site-footer__credit">{{ui.coauthor}}</p></footer>`.

## 3. `style.css`
Implement the class list and tokens of plan.md section 7.1. Requirements:
- Custom properties on `:root` for the tokens; text colours `#1b1f24`, `#4b5563`, accent `#0b5cad` all pass AA on `#fbfaf7`; do not lighten them.
- `.tag--ly` / `--hoa` / `--sinh`: pill with background `#eef2f7`, a 4px left border in `#0b5cad` / `#b45309` / `#15803d`, text `#1b1f24`.
- `.callout`: background `#fff7e6`, left border 4px `#b45309`, padding 1rem. `.mnemonic`: background `#eef6ff`, border-left 4px `#0b5cad`, padding 1rem, its table full width.
- `.stage__frame` background `#0f172a`, `position: relative`, `overflow: hidden`; `canvas` `width:100%; height:100%; display:block; touch-action: pan-y`; `.stage__labels` `position:absolute; inset:0; pointer-events:none; overflow:hidden`; `.stage__label` `position:absolute; transform: translate(-50%,-120%); font-size:.8rem; color:#e2e8f0; background:rgba(15,23,42,.8); padding:.1rem .4rem; border-radius:4px; white-space:nowrap`.
- `.stage.is-fallback .stage__frame { display:none }`; `.stage__fallback` is a bordered note; `[hidden]{display:none !important}`.
- Controls: `.stage__controls{display:grid; gap:.75rem; padding:.75rem 0}`; `.ctl--slider` label above a full-width range input (`min-height:44px; accent-color:#0b5cad`); `.ctl--buttons` fieldset without border, legend, wrapping row of buttons (min 44x44, border 2px `#0b5cad`, radius 8px, white background, text `#0b5cad`; `[aria-pressed="true"]` background `#0b5cad`, text white); `.readout` bordered box, tabular numerals.
- `:focus-visible { outline: 3px solid #f59e0b; outline-offset: 2px }`; `.skip-link` off-screen until focused; `.lesson-nav` flex space-between, wraps, links min-height 44px; tables: borders, `caption` above, `th` bold, horizontal scroll wrapper not needed (`display:block; overflow-x:auto` on `table` is acceptable).
- `.lang-switch`: small bordered pill in the header, min-height 44px.
- Home: `.cards` one column, two from 40rem; `.card a` block with border, radius 10px, padding 1rem; `.card__no` small uppercase muted; `.card__title` bold block; `.card__desc` muted; `.card__src` small muted.
- No horizontal scroll at 360px. `@media (prefers-reduced-motion: reduce){*{transition:none !important;animation:none !important}}`.

## 4. `scene-runner.js` and `lesson.js`
`lesson.js` exactly as in plan.md section 7. `scene-runner.js` implements plan.md section 8.2 and 8.3. Skeleton:

```js
import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
const STATIC_T = 2;
const PALETTE = { /* plan.md 8.2 verbatim */ };
export async function runScene(canvas, sceneUrl, page) {
  canvas.dataset.sceneState = 'loading';
  const stage = canvas.closest('.stage'), frame = canvas.closest('.stage__frame');
  const controlsHost = stage.querySelector('.stage__controls'), labelsHost = stage.querySelector('.stage__labels');
  const fail = (msg, isError) => { (isError ? console.error : console.warn)('[scene] ' + msg);
    stage.classList.add('is-fallback'); stage.querySelector('.stage__fallback').hidden = false;
    canvas.dataset.sceneState = 'fallback'; };
  // 1 renderer in try/catch -> fail('WebGL unavailable', false); return
  // 2 build ctx
  // 3 await import(sceneUrl) in try/catch -> fail(err, true); api = mod.mount(ctx) in try/catch -> fail(err, true)
  // 4 observers, loop / reduced motion, pagehide disposal
}
```
Details:
- `ctx.t(key, vars)`: look up `page.labels[key]`, throw `Error('missing label ' + key)` if absent, replace `{name}` from `vars` (missing var leaves the text unchanged). `ctx.tx = (x) => x[page.lang]`. `ctx.lang = page.lang`, `ctx.data = page.data`.
- `ctx.ui.slider`: `<div class="ctl ctl--slider"><label for="ctl-N">LABEL: <output>VALUE UNIT</output></label><input id="ctl-N" type="range" min max step value></div>`; callback on each `input` event and once at creation; `set(v)` updates silently.
- `ctx.ui.buttons`: `<fieldset class="ctl ctl--buttons"><legend>LABEL</legend><button type="button" aria-pressed="false" data-value="…">TEXT</button>…</fieldset>`; click sets `aria-pressed` on all, calls `onChange(value)`; one call at creation with the initial value.
- `ctx.ui.readout(label, {live})`: `<p class="readout" aria-live="polite|off"><span class="readout__label">LABEL: </span><span class="readout__value"></span></p>`; `set` updates only when changed.
- `ctx.addLabel(text, target)`: span `.stage__label` in `labelsHost`; after every render project each label (hide if `z > 1`); returns `{el, setText, remove}`.
- `ctx.orbit(opts)`: `new OrbitControls(camera, canvas)` with defaults; `Object.assign(controls, opts)`; in reduced-motion add `controls.addEventListener('change', render)`.
- Frame: `api.update(dt, t)`, `orbit?.update()`, `renderer.render`, project labels; first render sets `canvas.dataset.sceneState = 'ready'`.
- All other behaviour exactly as plan.md 8.3 (ResizeObserver, IntersectionObserver, `visibilitychange`, dt clamp 0.05, reduced motion, `pagehide` disposal traversing `Mesh|Line|Points|InstancedMesh|Sprite`).

## Acceptance

```
cd /home/user/knowledge-solo-engineer
node scripts/render.mjs --selftest
# expect last line: SELFTEST OK   (the selftest also asserts formatQuantity examples from plan.md section 6 item 4)
node --check scripts/render.mjs && node --check web/static/assets/js/scene-runner.js && node --check web/static/assets/js/lesson.js && echo SYNTAX_OK
# expect: SYNTAX_OK   (bare 'three' imports are not resolved by --check)
grep -c "preserveDrawingBuffer: true" web/static/assets/js/scene-runner.js
# expect: 1
grep -rn "Claude Sonnet\|claude-sonnet\|claude-opus\|claude-haiku\|Opus 5\|Sonnet 5\|Haiku 4" --include=* . --exclude-dir=.claude --exclude-dir=.lake --exclude-dir=node_modules | head
# expect: no output (no model version string anywhere)
grep -c "Co-authored with Claude (Anthropic)" scripts/render.mjs
# expect: 1
# If SOW-01 is already done (build/knowledge.json exists):
node scripts/render.mjs && ls dist dist/en && grep -c 'hreflang' dist/index.html
# expect: dist/index.html and dist/en/index.html exist; hreflang count >= 3
```
