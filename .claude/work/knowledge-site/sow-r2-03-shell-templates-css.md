# SOW R2-03: templates, renderer and CSS on Goozz

Read `plan-r2.md` sections 1 to 3, 7; then `scripts/render.mjs`, `web/templates/*.html`, `web/static/assets/css/style.css`. The vendor CSS (SOW-01) may not exist yet when you start: write against the markup contract, then look at the result when `web/static/vendor/goozz/` exists (the render does not depend on it).

## Goal
Pages use the Goozz Plastic classes of plan-r2 section 3. Home cards and lesson pages optionally show a lesson image. `render.mjs` embeds scene facts and writes the model manifest. `style.css` shrinks to layout plus what Goozz lacks. All release-1 behaviour that `check.mjs` tests (ids, hreflang, one h1, 4 `.tags .tag`, `.card`, `.card__src`, `.lang-switch`, `.site-footer__credit`, `details` count) must keep passing without editing `check.mjs`.

## 1. `web/templates/lesson.html` (replace the file; slots in CAPS are new or changed)
`<head>`: keep charset, viewport, title, description, canonical, `{{ALT_LINKS}}`, favicon, import map, modulepreload exactly as they are. Add (in this order, before the import map): 
```html
<meta name="color-scheme" content="light dark">
<meta name="theme-color" content="#F3E7C9" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#1B1828" media="(prefers-color-scheme: dark)">
<link rel="preload" href="/vendor/goozz/fonts/GoozzSansText-Regular.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/vendor/goozz/fonts.css">
<link rel="stylesheet" href="/vendor/goozz/goozz.css">
<link rel="stylesheet" href="/assets/css/style.css">
```
(the old single `style.css` link is removed). `<body>`:
```html
<a class="skip-link" href="#main">{{ui.skip}}</a>
<header class="site-header">
  <a class="site-header__brand" href="{{HOME_HREF}}">{{ui.siteName}}</a>
  <div class="site-header__tools">{{SOUND_TOGGLE}}{{LANG_SWITCH}}</div>
</header>
<main id="main">
  <article class="lesson">
    <header class="lesson__head">
      {{ART}}
      <nav aria-label="{{ui.breadcrumb}}">{{BREADCRUMB}}</nav>
      <h1>{{TITLE}}</h1>
      <p class="lead">{{LEAD}}</p>
      <p class="tags">{{TAGS}}</p>
    </header>
    … figure.stage, sections, nav: unchanged from release 1 …
  </article>
</main>
<footer class="site-footer">…unchanged…</footer>
<script type="application/json" id="lesson-data">{{DATA_JSON}}</script>
<script type="module" src="/assets/js/site.js"></script>
<script type="module" src="/assets/js/lesson.js"></script>
```
Remove the old `<p class="crumbs">` and the four hand-written `<span class="tag">` (they become `{{BREADCRUMB}}` and `{{TAGS}}`). Keep `<figure class="stage" id="stage">`, `.stage__frame`, canvas attributes, `.stage__labels`, `.stage__fallback`, `.stage__controls`, `<figcaption id="cap">` exactly. Section elements keep their ids (`y-chinh`, `giai-thich`, `de-nham`, `tu-kiem-tra`); the callout section becomes `<section id="de-nham" class="callout gz-card" aria-labelledby="h-de-nham">`.

## 2. `web/templates/home.html`
Same head additions (no import map, no modulepreload). Same header as above. `<main id="main">` keeps `.home-hero` (`h1`, `p`) then `{{MON_SECTIONS}}`. Footer unchanged. Before `</body>`: `<script type="module" src="/assets/js/site.js"></script>`.

## 3. `scripts/render.mjs` changes
Keep structure, escaping order, `fill`, selftest. Edit:

1. `UI` (both languages): add `breadcrumb` (vi `Đường dẫn`, en `Breadcrumb`) and `sound` (vi `Âm thanh`, en `Sound`). Replace `footer` with
   - vi: `Nội dung học tập cơ bản, đối chiếu với sách giáo khoa Việt Nam trước 2016. Hình 3D dùng số liệu trong từng bài; hình dạng, kích thước và màu sắc chỉ mang tính minh họa.`
   - en: `Basic study notes, checked against pre-2016 Vietnamese textbooks. The 3D views use the numbers in each lesson; shapes, sizes and colours are illustrative.`
2. `langSwitch(lang, href)`: markup becomes `<a class="lang-switch gz-button gz-button--outline gz-button--sm" lang=… hreflang=… href=…>text</a>`.
3. New slot `SOUND_TOGGLE` (both page kinds), the same string for both languages except the label:
```js
const soundToggle = (lang) => `<button type="button" id="sound-toggle" class="gz-button gz-button--ghost gz-button--icon gz-button--sm" aria-pressed="false" aria-label="${esc(UI[lang].sound)}" title="${esc(UI[lang].sound)}">` +
  `<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">` +
  `<path d="M4 9v6h4l5 4V5L8 9H4z"/><path class="snd-on" d="M16.5 8.5a5 5 0 0 1 0 7M19 6a8.5 8.5 0 0 1 0 12"/><path class="snd-off" d="M16 9l5 6M21 9l-5 6"/></svg></button>`;
```
4. `BREADCRUMB` slot (lesson page) = the `<ol class="gz-breadcrumb">…</ol>` of plan-r2 section 3: Home link, separator, môn name (plain `<span class="gz-breadcrumb__item">` text, not a link: there is no môn page), separator, `Stage N` text, separator, the lesson title as `gz-breadcrumb__page` with `aria-current="page"`. Separator `<li class="gz-breadcrumb__sep" aria-hidden="true">›</li>`.
5. `TAGS` slot = five or four `<span class="tag gz-badge …">` joined (class `tag` stays so `check.mjs` still counts 4): `tag gz-badge gz-badge--info|--reward|--success` (ly|hoa|sinh) with the môn name; `tag gz-badge gz-badge--secondary` `Stage N`; `tag gz-badge gz-badge--outline` `Lesson N`; `tag gz-badge gz-badge--outline` with `title="{ui.sources}"` and the source label. Exactly four spans.
6. `tableHtml` and `mnemonicHtml`: new classes of plan-r2 section 3 (`gz-table-wrap` div around `table.gz-table`, `caption.gz-table__caption`, `thead.gz-table__header`, `th.gz-table__head`, `tbody.gz-table__body`, `tr.gz-table__row`, `td.gz-table__cell`, row header `th.gz-table__head scope="row"`). The mnemonic `<aside class="mnemonic gz-card">`; its table uses the same helper.
7. Self-check item: `<li><p>Q</p><details class="gz-accordion__item"><summary class="gz-accordion__trigger">{showAnswer}{CHEVRON}</summary><div class="gz-accordion__inner"><p>A</p></div></details></li>` with
```js
const CHEVRON = '<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 6 6 6-6 6"/></svg>';
```
8. Home cards: `<li class="card"><a class="gz-card gz-card--interactive home-card" href="…">` + `lessonImage` (below) + `<span class="home-card__badges"><span class="gz-badge gz-badge--{info|reward|success}">môn</span><span class="gz-badge gz-badge--secondary">Stage N</span></span>` + the existing `card__no`, `card__title`, `card__desc`, `card__src` spans (add `gz-card__title` to the title span and `gz-card__description` to the desc span). Keep `.gd`, `.gd__title`, `.mon`, `.mon__title`, `.cards` wrappers.
9. Lesson image: 
```js
const imageFile = (slug, staticDir) => path.join(staticDir, 'assets/img/lessons', slug + '.webp');
const artImg = (slug, staticDir, cls) => fs.existsSync(imageFile(slug, staticDir))
  ? `<img class="${cls}" src="/assets/img/lessons/${slug}.webp" alt="" width="640" height="640" decoding="async"${cls === 'card__art' ? ' loading="lazy"' : ''}>` : '';
```
`renderLesson` slot `ART` = `artImg(slug, staticDir, 'lesson__art')`; home card uses `card__art`. `staticDir` defaults to `path.join(ROOT, 'web/static')`; thread it as an optional last argument through `renderLesson`, `renderHome`, `renderPages`, `writePages` so the selftest can pass a temp directory. Absent file: empty string, page valid.
10. `dataJson`: add `facts`. `scene.facts` ids → `{ id: fact.quantity }` looked up in `k.facts`; unknown id or null quantity throws `scene.facts: unknown or non-numeric fact "<id>" in <slug>`. Output shape `{"lang","labels","data","facts"}` (facts `{}` when none).
11. After `fs.cpSync(web/static → out)` in `main`: write `out/assets/models/index.json` = `{"models":[<names without .glb, sorted>]}` from `web/static/assets/models/*.glb` (empty list when the folder is absent; create the folder in `out`). Export a function `writeModelsIndex(out, staticDir)`.
12. Selftest additions (keep all existing assertions that still apply, update the ones broken by new markup): a temp static dir with `assets/img/lessons/bai-a.webp` (any bytes) and `assets/models/chip.glb` (any bytes): the vi lesson page for `bai-a` contains `class="lesson__art"`, the one for `bai-b` does not; home contains `card__art` exactly once; `models/index.json` equals `{"models":["chip"]}`; lesson page contains `gz-breadcrumb`, `gz-badge--info` (bai-a is `ly`) and `gz-badge--reward` (bai-b is `hoa`), `gz-accordion__trigger`, `gz-table__row`, `id="sound-toggle"`, `class="lang-switch gz-button`; the new footer sentence; DATA_JSON for a lesson whose scene lists `facts: ['rho-test']` contains `facts["rho-test"].value === 2.44e-8` (add that to the sample lesson), and a lesson listing an unknown fact id throws. Also `{{ui.breadcrumb}}`/`{{ui.sound}}` resolve in both languages.

## 4. `web/static/assets/css/style.css` (rewrite; target about 150 lines)
Only tokens `--gz-*` (never hex colours except none: the file contains no hex colour). Required content, in this order:

- `*{box-sizing:border-box}`, `[hidden]{display:none!important}`, `img,canvas,svg{max-width:100%}`.
- `body{margin:0;background:var(--gz-page);color:var(--gz-text);font-family:var(--gz-font-family);font-size:18px;line-height:1.65}`; headings `h1,h2,h3{font-family:var(--gz-font-family-display);font-weight:700;line-height:1.25}`; `a{color:var(--gz-text);text-decoration:underline;text-decoration-color:var(--gz-primary);text-decoration-thickness:2px;text-underline-offset:3px}` (link colour is the text colour so contrast is guaranteed in both schemes); `:focus-visible{outline:3px solid var(--gz-ring);outline-offset:3px}`. Links that are buttons/cards/badges (`a.gz-button`, `a.gz-card`, `.gz-breadcrumb__link`) get `text-decoration:none`.
- Layout: `main,.site-header,.site-footer{max-width:46rem;margin:0 auto;padding:0 1rem}`; skip link as release 1 (focused: surface background, ink border, z-index 10); `.site-header` flex, space-between, padding-block 1rem; `.site-header__tools{display:flex;align-items:center;gap:var(--gz-space-3)}` and `.site-header__tools .gz-button{margin-bottom:0}`; the sound icon: `#sound-toggle[aria-pressed="true"] .snd-off{display:none}` and `#sound-toggle[aria-pressed="false"] .snd-on{display:none}`; `.site-header__brand{font-family:var(--gz-font-family-display);font-weight:700;text-decoration:none}`.
- `.site-footer` top border `2px solid var(--gz-outline-soft)`, muted text (`--gz-text-muted`), `.site-footer__credit{font-weight:700}`.
- Lesson head: `.lesson__head` is a flow container; `.lesson__art{float:right;width:7.5rem;height:7.5rem;margin:0 0 .5rem 1rem;border-radius:var(--gz-radius-lg);border:var(--gz-border-thick) solid var(--gz-outline)}` (hidden below 30rem: `display:none`); `.lead{font-size:1.1rem;color:var(--gz-text-muted)}`; `.tags{display:flex;flex-wrap:wrap;gap:var(--gz-space-2);margin:.75rem 0 0;padding:0 0 6px}`; `.gz-breadcrumb` needs no CSS.
- Stage: `.stage{margin:1.5rem 0}`; `.stage__frame{position:relative;overflow:hidden;aspect-ratio:4/3;background:var(--gz-page);border:var(--gz-border-thick) solid var(--gz-outline);border-radius:var(--gz-radius-lg);box-shadow:0 var(--gz-depth-lift) 0 var(--gz-surface-wall),0 var(--gz-depth-lift) 0 var(--gz-border-thick) var(--gz-outline),0 calc(var(--gz-depth-lift) + 10px) 20px -8px var(--gz-contact);margin-bottom:calc(var(--gz-depth-lift) + 1rem)}` (16/10 from 40rem); canvas as release 1 (`touch-action:pan-y`); `.stage.is-fallback .stage__frame{display:none}`; `.stage__fallback` as a `gz-alert`-like block (surface, ink border, radius lg); `.stage__label` = small badge (surface background, `2px solid var(--gz-outline)`, radius sm, text token, `font-size:.8rem`, `padding:0 .4rem`, `white-space:nowrap`, `transform:translate(-50%,-120%)`, position absolute); `.stage figcaption{font-size:.95rem;color:var(--gz-text-muted)}`.
- Controls: `.stage__controls{display:grid;gap:var(--gz-space-3);padding:var(--gz-space-3) 0}`; `.ctl--buttons{border:0;margin:0;padding:0}` with `legend{font-weight:500;padding:0;margin-bottom:var(--gz-space-2)}`; `.ctl--slider label{display:block;font-weight:500}`; `.readout{margin:0;padding:var(--gz-space-2) var(--gz-space-3);border:var(--gz-border-thin) solid var(--gz-outline);border-radius:var(--gz-radius-md);background:var(--gz-surface-sunken);box-shadow:var(--gz-shadow-well);font-variant-numeric:tabular-nums}` `.readout__label{font-weight:500}`.
- Range slider `.kn-range` (native input, Goozz look; this block is the one non-trivial piece):
```css
.kn-range{--fill:0%;-webkit-appearance:none;appearance:none;display:block;width:100%;height:44px;background:transparent;cursor:pointer;touch-action:pan-y}
.kn-range::-webkit-slider-runnable-track{height:16px;border:var(--gz-border-thick) solid var(--gz-outline);border-radius:var(--gz-radius-full);box-shadow:var(--gz-shadow-well);background:linear-gradient(90deg,var(--gz-reward) var(--fill),var(--gz-surface-sunken) var(--fill))}
.kn-range::-moz-range-track{height:10px;border:var(--gz-border-thick) solid var(--gz-outline);border-radius:var(--gz-radius-full);box-shadow:var(--gz-shadow-well);background:var(--gz-surface-sunken)}
.kn-range::-moz-range-progress{height:10px;border-radius:var(--gz-radius-full);background:var(--gz-reward)}
.kn-range::-webkit-slider-thumb{-webkit-appearance:none;width:32px;height:32px;margin-top:-10px;border:var(--gz-border-thick) solid var(--gz-outline);border-radius:var(--gz-radius-full);background:radial-gradient(circle at 35% 28%,#fff 0 18%,var(--gz-surface) 42%,var(--gz-surface-sunken) 100%);box-shadow:inset 0 -4px 0 rgb(0 0 0/.12),0 4px 0 var(--gz-outline),0 8px 8px -3px var(--gz-contact)}
.kn-range::-moz-range-thumb{box-sizing:border-box;width:32px;height:32px;border:var(--gz-border-thick) solid var(--gz-outline);border-radius:var(--gz-radius-full);background:radial-gradient(circle at 35% 28%,#fff 0 18%,var(--gz-surface) 42%,var(--gz-surface-sunken) 100%);box-shadow:inset 0 -4px 0 rgb(0 0 0/.12),0 4px 0 var(--gz-outline)}
.kn-range:active::-webkit-slider-thumb{translate:0 2px}
```
(The `#fff` inside the thumb gradient is the only literal colour allowed: it copies Goozz's own thumb.) The runner (SOW-04) sets `--fill`.
- Content: `section{margin:2rem 0}`, `ul,ol{padding-left:1.4rem}`; `.callout{background:var(--gz-tint-danger)}` plus `.callout h2{margin-top:0}`; `.mnemonic{background:var(--gz-tint-info)}`; `.gz-table-wrap{margin:1rem 0 1.25rem}`; `.qa{padding-left:1.4rem}` `.qa li{margin-bottom:1.25rem}` `.qa .gz-accordion__item{margin-top:var(--gz-space-2)}`; `summary.gz-accordion__trigger{list-style:none}` `summary.gz-accordion__trigger::-webkit-details-marker{display:none}` `details[open]>summary.gz-accordion__trigger svg{rotate:-90deg}` `details[open]>summary.gz-accordion__trigger{box-shadow:inset 0 -2px 0 var(--gz-surface-sunken)}`.
- `.lesson-nav{display:flex;flex-wrap:wrap;justify-content:space-between;gap:var(--gz-space-3);margin-top:2.5rem;padding-top:1rem;border-top:2px solid var(--gz-outline-soft)}` with `a{min-height:44px;display:inline-flex;align-items:center;font-weight:500}`.
- Home: `.home-hero h1{font-size:2rem}`; `.mon__title{font-size:1.5rem;border-bottom:var(--gz-border-thick) solid var(--gz-outline-soft);padding-bottom:.25rem}`; `.gd__title{font-size:1.05rem;color:var(--gz-text-muted)}`; `.cards{list-style:none;padding:0;margin:.75rem 0 0;display:grid;gap:var(--gz-space-5);grid-template-columns:1fr}` (two columns from 40rem); `.home-card{color:var(--gz-text);height:100%;gap:var(--gz-space-2)}`; `.home-card__badges{display:flex;gap:var(--gz-space-2);flex-wrap:wrap;padding-bottom:6px}`; `.card__no{font-size:.8rem;color:var(--gz-text-muted)}`; `.card__art{width:100%;height:auto;aspect-ratio:1;object-fit:cover;border-radius:var(--gz-radius-md);border:var(--gz-border-thin) solid var(--gz-outline)}`; `.card__src{font-size:.85rem;color:var(--gz-text-muted)}`.
- Media query `(prefers-reduced-motion: reduce)`: `.stage__frame,.home-card,.kn-range::-webkit-slider-thumb{transition:none!important}` (Goozz handles its own).

`table`s: do not set `display:block`; the wrapper scrolls (`.gz-table-wrap{overflow-x:auto}` is Goozz's own).

## 5. `package.json`
Scripts become: `"build"` unchanged, `"test": "node --test \"tests/sim/*.test.mjs\""`, `"check"` unchanged, `"release": "lake build && lake exe export --release && node scripts/render.mjs && npm test && node scripts/check.mjs"`. (`node --test` with no matching file exits 0, verified.)

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
node scripts/render.mjs --selftest                     # SELFTEST OK
lake build && lake exe export && node scripts/render.mjs   # rendered 30 pages into …/dist
grep -c 'gz-card--interactive' dist/index.html          # 14
grep -c 'class="gz-breadcrumb"' dist/bai/nang-luong/index.html   # 1
test -f dist/assets/models/index.json && cat dist/assets/models/index.json    # {"models":[]}
grep -c '#[0-9a-fA-F]\{3,6\}' web/static/assets/css/style.css    # only the "#fff" of the thumbs: at most 2
node scripts/check.mjs --only nang-luong,adn-di-truyen   # CHECK PASSED (6 pages) (needs SOW-01 vendor files only for looks, not for the pass)
```
If `web/static/vendor/goozz/` exists, open `dist` in Playwright (any throwaway script in the scratchpad), take a screenshot of `/` and `/bai/nang-luong/` at 1280×800 and report whether cards show a raised plastic look and the slider thumb is round with an ink outline. Do not try to fix the vendor CSS.

## Do not touch
`scene-runner.js`, scene files, Lean files, `check.mjs`, `format.js`, vendor files, anything under `tests/`. Do not commit.
