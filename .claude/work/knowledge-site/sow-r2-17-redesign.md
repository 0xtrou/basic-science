# SOW R2-17: whole-site UI/UX redesign, wide viewport, fix UI bugs

The owner sent a screenshot of the live site, as seen in their browser at a width of about 990px. They asked: "làm lại UI/UX toàn bộ app nha e, mở rộng viewport ra luôn, và fix lỗi UI".

What the screenshot shows:
- The curriculum dialog has no styling: blue underlined links, browser list numbers next to our own numbers ("1. 1Nguyên tử…"), and plain bullets.
- The sidebar's stage accordions are stacked at the top of the page, above the course bar.
- The lesson art image is huge.

**Root cause 1: stale cache.** The zone `solo.engineer` forces `Cache-Control: max-age=14400` on every non-HTML file. HTML is not cached. So the browser had new HTML and old `style.css` and `course.js`. Fix this for good in §1.

**Root cause 2: fragile CSS.** The CSS is scoped by parent, so it breaks whenever markup lands somewhere new. Fix this in §3.

Keep the Goozz UI plastic look: the vendor `goozz.css` with the Village and Lantern palettes, `gz-*` components and `--gz-*` tokens. Read `.claude/work/knowledge-site/ref/goozz-notes.md` and look at `ref/goozz-home.png`.

## Files you own
- `scripts/render.mjs`
- `web/templates/home.html`
- `web/templates/lesson.html`
- `web/static/assets/css/style.css` (rewrite allowed)
- `web/static/assets/js/course.js`
- `web/static/assets/js/site.js`
- `web/static/_headers`
- `scripts/check.mjs`: only to update selectors your markup renames, and to add the checks in §5. Keep every existing rule.

## Do not touch
- Scenes, `scene-runner.js`, `lesson.js`, `models.js`, `sound.js`, sims, Lean, vendor, and models.
- Logo files: Opus is regenerating them in parallel. Keep the paths `/assets/img/logo.svg`, `/favicon.svg`, `/favicon-32.png` and `/apple-touch-icon.png`.
- `lesson.js` builds `.stage__controls` content: sliders `.kn-range`, toggle groups and readouts. You may restyle and reposition the `.stage__controls` container with CSS only.

## 1. Cache busting (`render.mjs`)
After `dist` is written, version every local static reference so that a deploy is always seen at once:
- Compute a short content hash (sha1, 8 hex characters) for every file under `dist/assets/` and `dist/vendor/`, plus the root favicon and touch-icon files.
- In every rendered HTML file, rewrite each attribute URL that starts with `/assets/`, `/vendor/`, `/favicon` or `/apple-touch-icon` to `url?v=<hash of that file>`. This covers `href=`, `src=`, `<link rel=modulepreload>`, `srcset` and `<img>`. Leave a URL alone if no such file exists.
- **ES modules:** relative imports inside JS (for example `./sound.js` or `../sim/x.js`) and the runner's dynamic `import(sceneUrl)` resolve to URLs without a query. Add an import map entry on **every** page that maps each local `.js` URL to its versioned URL, for example `"/assets/js/sound.js": "/assets/js/sound.js?v=ab12cd34"`.
  - Import maps apply to resolved URLs, so this covers relative and dynamic imports too.
  - Merge these entries with the existing `three` entries on lesson pages. Home pages get their own import map.
  - There must be exactly one `<script type="importmap">` per page, placed before any module script.
- **Fonts in `fonts.css`:** a `url()` inside CSS cannot use the map, so rewrite the `url()` values inside `dist/vendor/goozz/fonts.css` and `dist/assets/css/*.css` to versioned URLs as well. Hash the fonts first, then the CSS, so the CSS hash covers its rewritten text.
- **Selftest:** add one to `render.mjs --selftest`. It checks that a rendered page has versioned `style.css` and `site.js` URLs and an import map that holds `/assets/js/sound.js`.
- **`_headers`:** keep it. Add `Cache-Control: public, max-age=31536000, immutable` is NOT possible per query, so leave the cache lines as they are; versioning does the work.
- **Shortcut comment:** `fetch()` calls (`models/index.json`, `.glb`) are not versioned. Leave a `shortcut:` comment in `render.mjs` saying so.

## 2. Wide layout
- **Page shell:**
  - The site container is `max-width: 1440px`, with side padding `clamp(16px, 3vw, 40px)`.
  - The header is a full-width sticky bar on a surface background with a bottom outline. It holds:
    - the logo and site name
    - the main nav: "Khoá học" goes home, "Nội dung" goes to `#noi-dung`
    - on lesson pages only, a compact progress pill (`3/14`)
    - the sound toggle and the language switch
  - On narrow screens the nav collapses into icons or short labels. Never wrap onto two lines.
- **Home:**
  - The hero uses the full width: text on the left, the 2×2 art collage on the right, and a larger h1.
  - "Bạn sẽ học được gì" is laid out in 3 columns at ≥ 1024px.
  - The curriculum shows each stage as a section heading with "k bài · m phút", followed by a **grid of lesson cards**. The grid has 4 columns at ≥ 1280px, 3 at ≥ 960px, 2 at ≥ 600px and 1 below that.
    - Each card shows the art image on top (lazy-loaded, aspect 1:1 or 4:3), "Bài N", the title, a one-line summary, the subject badge and the minutes.
    - Done cards get a success check badge in the corner. The card linking to the "continue" lesson gets a highlighted outline and a "Học tiếp" tag. Both come from `course.js`.
    - Use `gz-card gz-card--interactive`, then remove the accordion here.
- **Lesson page:**
  - **≥ 1280px:** a 3-column grid made of
    - the course sidebar (280px, sticky)
    - the main column
    - an "In this lesson" sticky TOC (220px) on the right, which highlights the section in view using IntersectionObserver
  - **1024–1279px:** the sidebar and main column only. The TOC is hidden; it stays in the sidebar under the current lesson as it is now.
  - **< 1024px:** a single column, the course bar and the dialog.
  - **Main column:**
    - The header is compact: breadcrumb, h1, lead and tags. The lesson art is a small 96px thumbnail floated right; it is hidden below 600px and is never larger.
    - Then the **3D stage at full main-column width**. At ≥ 1100px of main-column space, `.stage` becomes a 2-column grid: the canvas frame (about 65%, aspect 4:3) and the `.stage__controls` panel (about 35%, scrollable if tall), styled as a Goozz panel. Below that width, the controls sit under the canvas. The canvas must resize correctly. The runner already handles size changes; verify it.
    - The reading sections (Ý chính, Giải thích, Dễ nhầm, Tự kiểm tra) are capped at about 72ch for readability, left-aligned in the main column. Tables may use the full main-column width.
    - Then the lesson end: the mark-done toggle and the prev/next cards.

## 3. Fix UI bugs and harden the CSS
- **Curriculum and TOC lists:**
  - Style them by their own class (`.curriculum`, `.curriculum__row`, `.curriculum__toc`), never by parent. The sidebar, the dialog and the TOC must look identical wherever they appear.
  - Set `list-style: none; padding: 0; margin: 0`, so the browser adds no numbers.
  - Links inside the curriculum use `color: inherit; text-decoration: none`, and show the underline only on hover or focus for TOC links.
- **Dialog:**
  - Centred, `width: min(92vw, 480px)`, `max-height: 85vh`, scrolling inside.
  - A styled `::backdrop` using the Goozz scrim token, or `rgba(0, 0, 0, .4)` if there is none.
  - The close button sits in the header row.
  - Make sure the stage accordions inside it are styled.
- **Breakpoints:** the sidebar and the course-bar dialog must never both be visible at any width. Test 390, 768, 990, 1024, 1280, 1440 and 1920.
- **Stage labels:** fix the clipped `.stage__label` at the frame top. Clamp the label position inside the frame in CSS (for example, `overflow: visible` on the frame and enough top padding). If that cannot be done with CSS alone, report it.
- **Contrast:** check text contrast in both palettes. Keep the `a.gz-button { color: var(--fg) }` fix, so anchors styled as buttons are not overridden by the unlayered `a` rule.
- **Size:** keep `style.css` organised by section with short comments, under about 450 lines.

## 4. course.js
Keep the current behaviour (progress, CTA, mark done, dialog). Then add:
- the card done badges and the "continue" highlight on home
- the header progress pill
- the right TOC scroll-spy

Keep it under about 130 lines. Write no UI copy in the JS: all text comes from `data-` attributes.

## 5. Verify
With `PATH=$HOME/.elan/bin:$PATH`, all of these must pass:
- `lake build && lake exe export --release && node scripts/render.mjs --selftest && node scripts/render.mjs`
- `npm test`
- `node scripts/check.mjs --require-models` (CHECK PASSED, 30 pages)

Add to `check.mjs`:
- Every page has exactly one import map, and every local `<link>`/`<script src>` URL carries `?v=`.
- On a lesson page at 1280×800: `.course-sidebar` is visible and `#curriculum-open` is hidden. At 390×844: the reverse. At 990×800: exactly one of the two is visible.
- `ol.curriculum` has a computed `list-style-type` of `none`.

Take screenshots with a throwaway Playwright script in the scratchpad (do not commit it), at deviceScaleFactor 1, into `/tmp/claude-0/s/849508895067/scratchpad/r2-17/`:
- home at 1920, 1280 and 390
- lesson `dong-dien-va-dien-tro` at 1920, 1280, 990 and 390, plus the 390 dialog open
- home in dark mode at 1280

Look at every screenshot and fix what looks off: spacing, alignment, cramped controls, empty areas on wide screens. A design that looks unfinished at 1920 counts as a failure.
