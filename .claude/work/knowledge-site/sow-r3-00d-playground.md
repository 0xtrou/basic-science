# SOW R3-00d: playground (lab hub, lab view, knowledge map, formula explorer)

Owner request: "có playground để người đọc tự khám phá và hiểu thêm về logic." Read first: `sow-r3-00c-learning-core.md` (scene handle API, `formula.js`, hook contract, `courses.mjs`), `ux-audit-r3.md` (#20, #21), `plan-r3.md` section 3.

Binding rules (same as 00c): audience is adults and curious people of every age, calm adult tone, no emoji, no childish copy; no reader-facing mention of textbooks, grades, "SGK", "sách giáo khoa", "textbook"; **no literal list of subjects anywhere in new code**: every grouping, colour, filter, legend and count iterates `COURSES` (`scripts/lib/courses.mjs`) and the data. A sixth course (Toán) must appear in the hub, the filters and the map by adding one row to `COURSES` and writing lessons, nothing else.

## 0. Order and ownership

**Runs after** SOW 00c is accepted. **May run in parallel with** SOW 00e (disjoint files below; 00e does not touch the files in this list and you do not touch 00e's). **Before** nothing else depends on it, but the lesson waves may run before or after it (labs appear automatically as lessons are written).

### Files you own
- `scripts/lib/playground.mjs` (replace the stub; the hook of 00c: `ui`, `layoutSlots`, `lessonSlots`, `pages`, `sitemapUrls`, `selftest`), NEW `scripts/lib/graph-layout.mjs`, `scripts/lib/check-play.mjs` (replace the stub)
- NEW `web/templates/{playground.html,lab.html,map.html,formulas.html}`
- NEW `web/static/assets/js/{lab.js,lablink.js,state-hash.js,map.js,explorer.js,solve.js}`
- NEW `web/static/assets/css/playground.css`
- NEW tests `tests/sim/{graph-layout,state-hash,solve,playground-data}.test.mjs`
Nothing else. If you need a change in `render.mjs`, `check.mjs`, `scene-runner.js`, `learn.css`, `style.css`, a template of 00c/00e: stop and report. All strings you add go in `playground.mjs`'s `ui` (namespace `play`), vi given, en is a faithful translation.

## A. Routes and pages

| page | vi | en | template |
|---|---|---|---|
| hub | `/san-choi/` | `/en/playground/` | `playground.html` |
| lab | `/san-choi/<slug>/` | `/en/playground/<slug>/` | `lab.html` (one per written lesson that has a scene) |
| knowledge map | `/san-choi/ban-do-kien-thuc/` | `/en/playground/knowledge-map/` | `map.html` |
| formula explorer | `/san-choi/cong-thuc/` | `/en/playground/formulas/` | `formulas.html` |

Lesson slugs never equal `ban-do-kien-thuc`, `cong-thuc`, `knowledge-map`, `formulas`: `pages()` throws if one does. Each page has `<title>`, description, canonical, hreflang pair, the language switcher pointing at the twin page (JS appends the current `location.hash`), the sitemap entries. Header: `layoutSlots` returns `NAV_EXTRA` = a Goozz `gz-button--ghost gz-button--sm` link "Sân chơi" / "Playground" on **every** page (home, course, lesson, playground pages) and `HOME_PROMO` = a quiet `gz-card` after the course cards: "Sân chơi: thử từng mô hình toàn màn hình, xem bản đồ kiến thức, thử công thức." with three links. `lessonSlots` returns `STAGE_TOOLS` = `<a class="gz-button gz-button--outline gz-button--sm" data-lab-link href="<lab url>">Mở toàn màn hình</a>` and `SCRIPTS_EXTRA` = the `lablink.js` module tag (it rewrites the link's `href` to include the current scene state hash, using `state-hash.js` and `canvas.knScene.onChange`, debounced). Lessons without a scene get no link.

Data-driven everywhere: course order, names, slugs, tone token (`--tone: var(--gz-<tone>)` set inline from `COURSES`), marker shape.

## B. Lab hub (`playground.html`)
- Hero: title, one line, no long text. Row of three "tool" cards: Lab list (anchor), Bản đồ kiến thức, Công thức (links).
- Filter bar: search box (matches title and course name, diacritic-insensitive) and one toggle chip per course (`aria-pressed`, from `COURSES`, only courses with at least one lab), "Chỉ bài có công thức" toggle. Pure client filtering of server-rendered cards (`hidden` attribute); live count in a polite status line "12 mô hình". State in the hash `#q=...&c=ly,hoa&f=1` (course keys validated against the cards present).
- Cards grouped by course in `COURSES` order (heading per course with the tone marker). Each card: lesson art 1:1 when it exists (reuse `artImg`), title, small meta "3 điều khiển · có công thức", a link to the lab. The whole card is one link (`a.gz-card--interactive`), accessible name = title.
- Empty state when a filter matches nothing: "Không có mô hình nào khớp" with a "Xóa bộ lọc" button.
- Courses with no lab yet are not listed (no empty headings).

## C. Lab view (`lab.html`, `lab.js`)
Layout (full width, no reading text; `main` is `max-width: none` with `var(--pad)`): top bar with breadcrumb (Sân chơi › title), the buttons **Chia sẻ trạng thái**, **Đặt lại**, **Đọc bài học** (link to the lesson); then a `[data-lab]` grid:
- `≥ 64rem`: canvas frame left (height `clamp(420px, calc(100dvh - var(--header-h) - 9rem), 880px)`, aspect free), right dock 24rem with `data-role=controls`, `data-role=readouts` and the formula panel; the dock scrolls when needed, the canvas never does.
- `< 64rem`: canvas `position: sticky; top: var(--header-h)`, height 42dvh; controls, readouts, formulas below.
- The canvas has `role="img"`, `aria-label` = `scene.alt`; the fallback text block exists for no-WebGL (same as the lesson page); the lab shows **no** `lead`, `core`, caption or sections.
- The page JSON is the same as the lesson page's (`common.dataJson`), plus `"lab": true`. The script is `lab.js` (module): `const handle = await runScene(canvas, sceneUrl, page)`, `initFormulas(page, handle)` from `learn.js` (formula panel only), then the URL state logic below. No guide here.
- **URL state** (`state-hash.js`, pure, tested): `encodeState(decl, state)` returns `key=value` pairs joined by `&` for the **controls whose value differs from `init`**, in declaration order, values `encodeURIComponent`-ed (numbers via `String(v)`); `decodeState(decl, hash)` accepts a string with or without the leading `#`, ignores unknown keys and invalid values, clamps and step-rounds sliders, accepts only declared options for choices, never throws, returns an object. After `handle.ready`, apply `decodeState(...)` with `handle.set`. On every `handle.onChange` (debounced 300 ms) `history.replaceState(null, '', location.pathname + location.search + (hash ? '#' + hash : ''))`. Readouts never go in the hash.
- **Chia sẻ trạng thái**: copies the absolute URL with `navigator.clipboard.writeText`; on success a polite status text "Đã chép liên kết" appears for 3 s (no alert); when the clipboard API is missing or rejects, open a `dialog.gz-dialog` with a read-only input already selected and a close button. The button is hidden when the lesson declares no controls.
- **Đặt lại**: `handle.reset()` and `replaceState` without a hash; focus stays on the button; announce "Đã đặt lại".
- The language switch link and the "Đọc bài học" link keep working; the twin page of the other language receives the same hash (JS rewrites the `hreflang` switch link).
- If `handle` is `null` (no WebGL): show the fallback and the formula panel at defaults; hide Share and Reset.
- Keyboard: the whole dock is reachable by Tab, the canvas is focusable (arrow keys orbit, from SOW 00c); `Esc` closes the share dialog.
- Reduced motion: nothing extra animates; the page relies on the runner's static frame.

## D. Knowledge map

### D.1 Data (build time, `playground.mjs`)
Nodes = every concept of the export (`k.concepts`): `{ id, subject, stage, name, summary, prereqs, lessons: [{ slug, title }] }` where `lessons` are **written** lessons whose `concepts` contain the id (stubs excluded). Edges = `[prereq, concept]` for each prerequisite (direction: prerequisite on the left). Concepts with no written lesson are drawn dashed and labelled "Sắp có". Courses come from `COURSES` (a concept whose subject has no `COURSES` row is a build error).

### D.2 Layout (`scripts/lib/graph-layout.mjs`, pure, no DOM, deterministic)
```js
layoutGraph(nodes, edges, { colGap = 260, rowGap = 36, nodeW = 200, nodeH = 28, sweeps = 8, order = (n) => [n.subjectIndex, n.stage, n.id] })
// -> { nodes: [{ id, layer, index, x, y }], edges: [{ from, to, points: [[x, y], ...] }], width, height, crossings }
```
Algorithm (write it exactly so results are reproducible):
1. **Layering**: Kahn's algorithm; `layer(n) = 0` when it has no prerequisite, else `1 + max(layer(prereq))`. A cycle throws `Error('cycle: a -> b -> a')` naming the ids (Lean already forbids cycles; this is a guard).
2. **Dummy nodes**: an edge that spans more than one layer is split into a chain of invisible dummy nodes, one per intermediate layer (they take part in ordering, not in the output nodes).
3. **Initial order** inside each layer: by `order(n)` (subject index from `COURSES`, then stage, then id); dummies sort by the order key of their edge's source.
4. **Crossing reduction**: `sweeps` alternating passes: down (layer 1 to last: sort each layer by the mean index of its already-placed predecessors) and up (last to 0: by the mean index of successors); stable sort; a node with no neighbours in the reference direction keeps its current index as the barycenter. Keep the best arrangement (fewest crossings) seen, not the last one.
5. **Coordinates**: `x = layer * colGap`, `y = index * rowGap`; each layer is centred vertically around the tallest layer (offset `(H - h) / 2`). `width = (layers - 1) * colGap + nodeW`, `height = tallest * rowGap`.
6. **Edge geometry**: `points` = the source anchor `(x + nodeW, y + nodeH/2)`, the dummy positions (x + nodeW/2, y + nodeH/2), the target anchor `(x, y + nodeH/2)`. The browser draws them as a smooth path: for consecutive points `C (x1 + d, y1) (x2 - d, y2) (x2, y2)` with `d = (x2 - x1) / 2` (a helper `edgePath(points)` in the same module, used at build time).
7. `crossings` = number of crossing pairs between consecutive layers in the final arrangement (counted with the standard inversion count).
Tests (`graph-layout.test.mjs`, run on the real `build/knowledge.json` and on synthetic graphs): every edge goes from a lower layer to a higher one; no two nodes of a layer share a `y`; identical output for two runs; `crossings(final) <= crossings(initial order)`; a 3-node chain has layers 0, 1, 2; a diamond; a cycle throws; an isolated node sits in layer 0; 400 synthetic nodes with 600 random edges (seeded with `sim/rng.js`) finish in under 1.5 s; all concept ids of the export are present exactly once.

### D.3 Page (`map.html`, `map.js`)
Server-rendered, so the page is complete without JS:
- **Graph**: `<svg>` inside `<div class="map__scroll" tabindex="0" role="region" aria-label="Đồ thị khái niệm">`. Edges first (`<path class="edge" data-from data-to>`), then nodes: `<a class="node" href="#c=<id>" data-id data-subject data-stage data-layer data-has-lesson tabindex="-1">` containing a rounded rect (surface fill, 2 px outline), a 6 px coloured bar and a shape glyph in the course tone (`COURSES[...].shape`: circle, square, diamond, triangle, hexagon: colour is never the only cue), and the name truncated to `floor(nodeW / 7.2) - 2` characters with `…` plus `<title>` holding the full name. The SVG is drawn at natural size and scaled by CSS width/height from a zoom factor (default 0.8). Colours only through tokens: `fill: var(--gz-surface)`, `stroke: var(--gz-outline)`, tone via `--tone`.
- **Legend**: one entry per `COURSES` row that has concepts: marker, name, count.
- **Controls** (a toolbar above the graph, all native controls): search input (matches name and summary, diacritic-insensitive: NFD without combining marks, `đ` to `d`), course chips (from `COURSES`), stage chips 1 to 3, zoom `+`, `−`, "Vừa khung", "Xóa bộ lọc". Matching nodes keep full opacity, others get `data-dim`; a course or stage filter hides non-matching nodes and the edges that touch them; the status line (polite) says "N khái niệm".
- **Detail panel** (`<aside id="map-detail" aria-live="polite">`, right column `≥ 64rem`, under the graph otherwise): name, course badge (tone), stage, summary, **"Bài học dạy khái niệm này"** (links, or "Sắp có"), **"Cần biết trước"** (direct prerequisites as buttons that focus that node), **"Chuỗi lý do"** and **"Mở ra"**:
  - *Chuỗi lý do*: "Để hiểu *X*, bạn cần *P1* và *P2*; để hiểu *P1* cần *Q*..." rendered as a nested `<ol>` of at most 4 levels (each prerequisite once, deduplicated; a "Hiện tất cả N khái niệm tiên quyết" `details` lists every ancestor sorted by layer, earliest first, each a button). Ancestors get `data-rel="ancestor"` in the SVG (accent outline), the selected node `data-selected`, dependents `data-rel="descendant"`.
  - *Mở ra*: direct dependents (concepts that need this one).
  - Ancestors, dependents and the chain are computed in `map.js` from the embedded `#map-data` JSON (`{ nodes: [{id, s, st, l, p: [prereqIds]}], lang texts }`) with a plain BFS; no library.
- **List fallback** (always in the HTML, default view under `48rem` and for no-JS): `<section id="danh-sach">` with an `h2`, then per course (in `COURSES` order) per stage a `<ul>` of `<li id="c-<id>">`: concept name (bold), summary, "Cần biết trước:" links (`href="#c-<id>"`), "Bài học:" links. This is the accessible path: it is complete and ordered. Tabs (Goozz `gz-tabs`, a real `tablist`) switch "Đồ thị" / "Danh sách" on JS; at `≥ 48rem` the graph is the default tab; the choice is kept in the hash `#v=list`.
- **Keyboard on the graph**: the scroll region is focusable; nodes use a roving `tabindex` (one node at `0`); arrow keys: Left goes to a prerequisite (the nearest in `y`), Right to a dependent, Up and Down to the neighbour in the same layer; Enter or Space selects; `+`, `-`, `0` zoom and fit; `Esc` clears the selection. Focus moves the scroll position (`scrollIntoView({ block: 'center', inline: 'center', behavior: reduced ? 'auto' : 'smooth' })`).
- **Hash**: `#c=<concept-id>&q=<text>&s=<course keys>&t=<stages>&v=list`, all validated against the data, applied at load, updated with `replaceState`. A `#c-<id>` hash (list anchors) is also accepted.
- **Mouse**: drag on empty space pans (adjust `scrollLeft/Top`), Ctrl or Cmd plus wheel zooms, the plain wheel scrolls the page (never hijack it). Touch uses native scrolling of the region.
- **Performance**: all nodes in one SVG, no per-frame work, selection changes only toggle data attributes.
- **Reduced motion**: no smooth scrolling, no transitions on opacity (the CSS block).
- Size check: the HTML for a map of 300 concepts stays under 300 KB uncompressed per language (test).

## E. Formula explorer (`formulas.html`, `explorer.js`, `solve.js`)
Optional but cheap because the AST already exists; implement unless something blocks, and say so in the report.
- Data: all formulas of all written lessons, flattened: `{ lesson, course, lessonTitle, formula (with embedded fact values), state (declaration) }`, embedded as `#explorer-data`. Courses via `COURSES`.
- UI: a `<select>` grouped by course (`optgroup`) then lesson, listing formula titles; below it the formula article (same renderer as the lesson panel: symbolic, substituted, result) and a table of **inputs**: one row per variable that is not hidden (and not `result`-sourced): label, symbol, a number field with the unit (choice variables are a `<select>` of the scene's options with their scene labels; fact variables show "(giá trị từ bài học: 1,68 × 10⁻⁸)" with a "đặt lại" button), and a radio **"Tìm biến này"**. A final row for the result with its own number field and the radio "Tìm kết quả" (default). Changing any field recomputes live with `resolveFormula(..., overrides)` from `formula.js`. Any variable, even a derived one (`calc`), can be overridden: the override replaces its derivation (a small note says so).
- **Solving**: choosing a variable radio disables that field and enables the result field ("kết quả mong muốn"). `solveFor(formula, state, varName, target, opts)` (`solve.js`, pure):
  1. `f(x) = result(overrides + {var: x}) - target`; ignore points where the result is `null`.
  2. Candidate grid: `x = 0` and `x = ±10^k` for `k = -12 ... 12` in steps of 0.25 (about 200 points).
  3. For each pair of adjacent defined grid points with a sign change (or an exact zero) bisect 80 times.
  4. De-duplicate roots (relative `1e-9`), return at most 3, sorted by distance to the variable's current value.
  Output: "Có 2 giá trị: ±12" with each root as a button that fills the field; or "Không có giá trị thực nào thỏa" (the formula is undefined or never reaches the target; no error toast). Roots outside the scene's control range show a note "ngoài khoảng của mô hình (min đến max)".
- `solve.test.mjs` (pure): `R = ρ l / S` solve for `l` (one root), `P = U²/R` solve for `U` (two roots, plus and minus), `pH` formula solve for `a` (one root near 5 mL for pH 2.32, within `1e-6`), a target the formula cannot reach (none), a formula with `result` sources, and a choice variable that is not solvable (the UI never offers it).
- Hash: `#f=<formula-id>&<varName>=<value>` for the inputs that differ from defaults.

## F. Hook behaviour, assets, selftest
- `pages(k, { staticDir, lang })` returns the hub, one lab per written lesson that has a scene, the map and the explorer, for the current language call. Pages use the same shell as other pages (copy the header, footer and `HEAD_EXTRA` / `SCRIPTS_EXTRA` slots from `lesson.html`; add a `<link rel="stylesheet" href="/assets/css/playground.css">`). Import map for three.js is needed only in `lab.html`.
- `selftest(k, { out, need, read })` asserts on the sample knowledge: hub, lab, map and explorer files exist in both languages, no `{{`, the lab has `data-lab` and `id="lesson-data"` JSON with `"lab":true`, the map has as many `.node` as concepts and as many list items, the vi and en pages are twins (same node count).
- `sitemapUrls(k)`: all pages above.
- Cache busting (`?v=hash`) is done by the existing `versionAssets`; confirm it covers the new CSS and JS.

## G. `check-play.mjs` (hooked into `check.mjs` by 00c)
`extraUrls(k, { only })` returns hub, map, explorer and the labs of the lessons in scope (all labs for a full run in the desktop profile only; the lab of each `--only` slug in both profiles). `checkPage(page, info)`:
- **hub**: HTTP 200; one card per lab (count equals written lessons with a scene); every card link resolves; group headings equal the courses that have labs, in `COURSES` order; the course chips equal the same set; typing a query that matches one lesson leaves exactly that card visible; clearing restores all; no horizontal overflow at 390.
- **lab**: scene `ready`, canvas non-blank (reuse the existing pixel test), zero console errors; if the lesson declares controls: set the first slider (or choice) through the UI to a non-default value, the hash updates within 1 s, reload with the hash and the control has the value (and the formula panel shows the same result), press Reset: the hash disappears and the default value returns; the Share button writes a URL containing the hash to the clipboard (grant `clipboard-read` and `clipboard-write` in the browser context); an invalid hash (`#len=banana&zzz=1`) is ignored without errors; the formula panel exists when the lesson has formulas; no text of `lead` or `core` appears on the page.
- **map**: SSR node count equals concept count; every node has `data-layer`; for every `.edge`, layer(from) < layer(to) (read from the DOM); course chip click hides other courses' nodes (visible count equals the data count for that course); search "a" narrows; selecting a node via `#c=<id>` shows the detail panel with the name, and at least one `data-rel="ancestor"` for a concept that has prerequisites; keyboard: focus a node, press Right then Left and the focused id changes then returns; at 390 the list tab is active, all list links resolve (`#c-<id>` exists), no horizontal overflow; dark mode: node text contrast ≥ 4.5 using the helper already in `check.mjs`.
- **explorer**: choose `f-dien-tro` (or the first formula when it does not exist), the default result equals the lesson panel's text; switch to "Tìm biến" for `len`, enter the result 6,72 and the solver returns 2 (skip with a note if the formula is absent); no console errors.
- Zero textbook or grade wording on any playground page (`sgk`, `sách giáo khoa`, `textbook`).

## H. Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs --selftest && node scripts/render.mjs
npm test                                  # new tests included
node scripts/check.mjs                    # all pages incl. playground; report N
node scripts/check.mjs --only dong-dien-va-dien-tro,anh-sang-khuc-xa
ls dist/san-choi dist/en/playground | head
grep -rnE "'(ly|hoa|sinh|dia|luongtu|toan)'" scripts/lib/playground.mjs scripts/lib/graph-layout.mjs scripts/lib/check-play.mjs web/static/assets/js/{lab,lablink,map,explorer,solve,state-hash}.js    # prints nothing
```
Also prove the data-driven rule: temporarily add a fake `COURSES` row (key `zz`) and one fake lesson in a scratch copy of the export; confirm the hub, the chips, the map filter and the legend show it with no code change; revert (do not commit the fake).

**Screenshots** into `/tmp/claude-0/s/849508895067/scratchpad/r3d/` (Playwright, swiftshader, light and dark, 1280x800 and 390x844): hub; lab for `dong-dien-va-dien-tro` (default) and with `#mat=fe&len=3&u=9`; lab at 390 with the sticky canvas while a control is lower on the page; map at 1280 with a concept selected (chain visible) and at 390 (list tab); the explorer with a solved variable. Look at them: nothing clipped, the dock does not hide readouts, node labels readable, markers distinguishable without colour.

## I. Report back
Files changed, tails of `lake build`, `npm test`, `check.mjs` (N), crossings count of the real graph (initial vs final), build time of `render.mjs` before and after, screenshot paths, deviations, anything not done (say whether the explorer was done).
