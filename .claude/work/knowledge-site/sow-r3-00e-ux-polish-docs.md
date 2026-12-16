# SOW r3-00e: UX polish, onboarding, guidelines, CONTRIBUTING

Architect: Sonnet. Implementer: Haiku. Read first: `ux-audit-r3.md` (findings #1 to #22; this SOW owns the rows marked 00e), `sow-r3-00c-learning-core.md` section 0 (hook contract, slots) and section G (markup and class names it introduces), `docs-lesson-guidelines.draft.md`, `docs-design-guidelines.draft.md`.

## 0. Order, ownership, rules

**Runs after 00c is merged; parallel to 00d** (00d never touches the files below). Wave lesson SOWs may run at the same time: nothing here changes lesson data.

**Binding owner rules (every string, comment and image you add):**
- Audience is adults and curious people of every age, not children. Respectful, plain tone. No mascots, no exclamation marks, no emoji.
- No textbook, "SGK", "sách giáo khoa", grade or "lớp" wording on any page. `check.mjs` already fails it; your new strings must pass.
- Everything iterates `COURSES` from `scripts/lib/courses.mjs`. No literal list of subjects, no "ba/năm khoá học" in any string (a sixth course, Toán, arrives without edits here).
- Goozz look stays. No new npm dependency, no framework. No emoji; icons are inline SVG.

**Owned files (nobody else edits them after 00c):**
- `web/static/assets/css/style.css`
- `web/templates/home.html` (also renders the course pages), `web/templates/lesson.html` (layout only: you may move blocks and add wrappers; keep every `{{SLOT}}` that 00c added)
- NEW `web/static/assets/js/polish.js`
- NEW `scripts/lib/polish.mjs` (render hook), NEW `scripts/lib/check-polish.mjs` (check hook)
- NEW `docs/lesson-guidelines.md`, `docs/design-guidelines.md`, `CONTRIBUTING.md`
- `web/static/assets/js/site.js` only if the pill link needs it (prefer not)

**Not touched:** `scene-runner.js` (frozen after 00c), `learn.css`, `guide.js`, `formula.js`, `playground.*`, `lab*.js`, `render.mjs`, `check.mjs` (they load your hook modules; 00c already wired `polish.mjs` and `check-polish.mjs` as optional imports, if the import is missing create the files and add nothing to `render.mjs`), any Lean file, `scripts/lib/courses.mjs`.

**Hook contract** (from 00c section 0): `scripts/lib/polish.mjs` exports any of `ui`, `layoutSlots(k, lang, kind, subject)`, `lessonSlots`, `selftest`. Slots you fill: `ONBOARD`, `LESSON_TOP` (chip bar), `NAV_EXTRA` (nothing, 00d owns it), `HOME_PROMO` is 00d's, `STAGE_TOOLS` is 00d's. You fill the home hero through `home.html` directly (no slot needed). `scripts/lib/check-polish.mjs` exports `async function checks(ctx)` as described in 00c section H.

If 00c's names differ from this text (class names, slot names), 00c wins; report the difference.

## 1. CSS and layout fixes (audit rows)

All in `style.css`, mobile-first, `rem` and container units, tokens from Goozz only (no raw hex except through existing custom properties). Add a short comment block per change with the audit row number.

| Row | Change | Acceptance |
|---|---|---|
| 1, 18 | `.lab__frame` `aspect-ratio: 16 / 10; max-height: 78dvh; width: 100%`. At `min-width: 90rem` the stage grid is `grid-template-columns: 16fr 6fr`, guide and formulas (00c blocks) below the stage in `columns: 2`. | 1920 screenshot: the stage is at least 1100 px wide; no inner scroll. |
| 2 | Controls panel `height: auto; overflow: visible`. The readout strip (`[data-role=readouts]`, created by the runner) is a grid `repeat(auto-fit, minmax(9rem, 1fr))`, label small, value large, tabular numerals, never scrolls. | 1280 and 1920: every readout of `dong-dien-va-dien-tro` is fully visible with no scrolling. |
| 3 | On `max-width: 63.99rem` the frame wrapper is `position: sticky; top: var(--header-h); z-index: 5; max-height: 42dvh`; a `Thu gọn hình` / `Mở rộng hình` toggle (`<button class="gz-btn gz-btn--sm" aria-expanded>`) built by `polish.js` collapses it to a 3.5 rem bar. In landscape under 32rem height it starts collapsed. | 390x844: scrolling to the controls keeps the canvas visible; toggle works with keyboard. |
| 5 | Hint chip `.hint-drag` (text from `ui.dragHint`: "Kéo để xoay" / "Drag to rotate") positioned bottom-left inside the frame; `polish.js` removes it on the first `pointerdown`, `keydown` or `wheel` on the canvas and stores `kn-hint-drag=1`. `.lab__frame canvas { cursor: grab }`, `:active { cursor: grabbing }`. Hidden under reduced motion? No, it is static; only the fade is disabled. | Appears once per browser; absent after interaction and on reload. |
| 9 | Lesson head compact: `h1`, lead clamped to 2 lines at `>= 48rem` (`-webkit-line-clamp: 2`, full text still in DOM), badges in one wrapping line, art thumbnail removed from the lesson head (kept in course cards and home mosaic). Stage starts above the fold at 1280x800. | Playwright: stage top < 560 px at 1280x800 for all 14 lessons. |
| 10 | Chip bar: see section 3. | |
| 12 | `.gz-toggle-group` inside `.controls`: `display: grid; grid-template-columns: repeat(auto-fit, minmax(5.5rem, 1fr)); gap: .5rem`. | Five material buttons never wrap 3+2 at 1280. |
| 13 | `.callout--pitfall` (class used by "Dễ nhầm"): reward tint tokens, 1.25 rem inline SVG icon (triangle with exclamation) before the title, `role="note"`. Danger tint only for `.callout--error`. | Dark and light screenshots. |
| 16 | One `@media (prefers-reduced-motion: reduce)` block: `*, *::before, *::after { animation-duration: .001ms !important; animation-iteration-count: 1 !important; transition-duration: .001ms !important; scroll-behavior: auto !important }` and disable `gz-motion-*`. | Playwright with `reducedMotion: 'reduce'`: no running animations (`document.getAnimations().length === 0` after load). |
| 19 | Badge font-size `.85rem`; verify contrast of every new component in both palettes (section 6). | |
| 14 | Home hero, section 4. | |
| 15 | Empty states, section 4. | |
| 8 | Header progress pill, section 3. | |

Do not change the body measure (72 ch), base size, or the Goozz colour tokens.

## 2. Onboarding strip "Cách học trên trang này"

Markup produced by `polish.mjs` into slot `ONBOARD` (placed by the lesson and home templates directly under the header; 00c's templates already contain `{{ONBOARD}}`).

```html
<section class="onboard" id="onboard" aria-labelledby="onboard-t" hidden>
  <h2 id="onboard-t">{{ui.onboardTitle}}</h2>
  <ol class="onboard__steps">
    <li><svg aria-hidden="true">...rotate...</svg><div><strong>{{ui.onboard1t}}</strong><span>{{ui.onboard1d}}</span></div></li>
    <li><svg aria-hidden="true">...target...</svg><div><strong>{{ui.onboard2t}}</strong><span>{{ui.onboard2d}}</span></div></li>
    <li><svg aria-hidden="true">...check...</svg><div><strong>{{ui.onboard3t}}</strong><span>{{ui.onboard3d}}</span></div></li>
  </ol>
  <button class="gz-btn gz-btn--sm" type="button" data-onboard-close>{{ui.onboardClose}}</button>
</section>
```

Copy (vi / en), adult and calm:
- title: "Cách học trên trang này" / "How to learn on this page"
- 1: "Xoay hình 3D" / "Turn the 3D view" ; "Kéo để xoay, các thanh trượt để thay đổi, rồi xem số liệu đổi theo." / "Drag to turn it, use the sliders to change things, and watch the numbers follow."
- 2: "Đoán trước, rồi thử" / "Predict, then try" ; "Ở mục Khám phá, chọn dự đoán của bạn trước khi thao tác. Kết quả sẽ cho biết bạn đúng ở đâu." / "In Explore, pick your prediction before you act. The result shows where you were right."
- 3: "Tự kiểm tra" / "Check yourself" ; "Cuối bài có vài câu hỏi ngắn, kèm lời giải thích." / "A few short questions at the end, each with an explanation."
- close: "Đã hiểu" / "Got it"; footer link "Cách học trên trang này" / "How to learn on this page" (re-opens).

Behaviour (`polish.js`, about 60 lines):
- The strip is `hidden` in HTML (no-JS readers do not see an empty box; the same three lines also exist in the footer link target `#onboard` shown on demand). JS shows it if `localStorage['kn-onboard'] !== '1'`.
- Close sets `kn-onboard=1`, hides, returns focus to the footer link. Footer link `data-onboard-open` shows it and focuses its heading (`tabindex=-1`).
- Auto-dismiss: also when the reader completes guide step 1 (listen for the `kn:guide-progress` event from 00c; if the event name differs, use 00c's).
- `localStorage` may throw (private mode): wrap in try/catch, treat as "not seen" and do not persist.
- Show on lesson pages and the home page only, not on playground pages.
- Icons: three small inline SVGs (24x24, `stroke="currentColor"`, no fill), drawn in `polish.mjs` constants.
- CSS: `.onboard` is a Goozz surface card, three columns at `>= 48rem`, stacked below; no animation beyond a 150 ms opacity fade (disabled by the reduced-motion block).

## 3. Lesson page polish

**Header pill (row 8).** Replace the bare "0/6" with a link `<a class="pill" href="{{course_url}}">0/6 bài</a>` (en: "0/6 lessons"). The count is course-specific and filled by `site.js` as today; only the text and link change. `aria-label` "Tiến độ khoá học: 0 trên 6 bài". The template change is in `lesson.html` and `home.html` (header partial if shared: edit once).

**Chip bar (row 10).** `polish.mjs` builds `LESSON_TOP`: `<nav class="chipbar" aria-label="{{ui.sections}}">` with anchors to the section ids that exist on that page: Khám phá (`#kham-pha`, only when the lesson has `guide`), Công thức (`#cong-thuc`, only with formulas), Ý chính, Giải thích, Dễ nhầm, Tự kiểm tra. Take ids from 00c's markup and the existing lesson template; omit chips whose target is absent. CSS: sticky under the stage on `< 90rem` (`top: calc(var(--header-h) + stage-height)` on mobile is complex: instead put the bar inside the sticky wrapper below the frame, so it sticks with it; when the stage is collapsed the bar remains). Horizontal scroll inside the bar only, `scroll-snap-type: x proximity`, 44 px tall touch targets. `polish.js` marks the section in view with `aria-current="true"` using one `IntersectionObserver`. At `>= 90rem` the bar is `display: none` (the existing TOC covers it).

**Guide and formulas placement.** 00c ships plain cards. Here: on `< 64rem` the order is stage, chip bar, controls, Khám phá card, Công thức card, content; at `>= 64rem` the guide card sits directly under the stage, formulas card beside it (two columns) so that a reader sees the sliders, the current step and the numbers together without scrolling at 1280x800 scale-down to 1280x1000. Only CSS grid areas and DOM order in `lesson.html`; no logic changes.

**Wide screens.** See row 1 and 18.

## 4. Home and course pages

`home.html` (also the course template):
- **Hero right column (row 14):** a 2x2 mosaic (CSS grid, `gap: .75rem`, `border-radius` from Goozz tokens) of the 1:1 course art, one tile per course in `COURSES` order, each a link to the course with the course name under it. Render the first 4 courses; with more courses the mosaic uses `repeat(auto-fit, minmax(9rem, 1fr))` so a 5th, 6th course just wraps. Below it the three-step strip (the same three headings as the onboarding, shortened, as a decorative `ol`; it is not the onboarding itself).
- **Heading:** "N khoá học" computed from `COURSES` (vi: `${n} khoá học`, en: `${n} courses`); delete the hard-coded "Ba khoá học". grep after: no literal number word for courses in templates or `UI`.
- **Quiet playground card:** place `{{HOME_PROMO}}` (00d fills) below the course grid; if empty the section is absent (no empty heading).
- **Empty states (row 15):** a course card whose course has 0 written lessons (stubs only) renders as `<div class="course-card course-card--soon" aria-disabled="true">` with the label "Sắp ra mắt" / "Coming soon" and no link; the course page of such a course (if still reachable) shows "Sắp có N bài" / "N lessons coming" and the list of stub titles without links. Stub lessons are those in the registry without body content; use the same predicate `render.mjs` already uses to skip stubs (look it up, do not reimplement; if none exists, report it and treat "no `blocks`" as stub).
- Course colour tone comes from `COURSES[i].tone`; do not hard-code per subject classes beyond the existing tone tokens.

## 5. Documentation (docs only, plain markdown)

1. `docs/lesson-guidelines.md`: copy `docs-lesson-guidelines.draft.md` verbatim as the starting point, then **verify every claim against the merged code** (field names, check rule ids such as L-STATE, L-GUIDE, L-FORM, L-UNIT, L-MAGIC, commands, file paths) and correct mismatches. Keep the sections: audience and no-textbook rule, languages, lesson shape, sources, facts, scene rules, guided exploration, formulas, accessibility, pre-submit commands.
2. `docs/design-guidelines.md`: copy `docs-design-guidelines.draft.md`, verify token and class names against `style.css`, `learn.css`, `playground.css` (if 00d is merged; otherwise leave the playground rows and note it in the report). Add a final section "Review checklist" if absent.
3. `CONTRIBUTING.md` (about 60 lines): what the project is (one paragraph, open source, Lean is the single source of truth); setup (`lake build`, `npm ci`, how the site is rendered); the workflow commands (`lake exe export --release`, `node scripts/render.mjs --selftest`, `node scripts/render.mjs`, `npm test`, `node scripts/check.mjs`); how to add a lesson (3 steps, link to `docs/lesson-guidelines.md`); how to change the UI (link to `docs/design-guidelines.md`); the rules in three bullets (adult audience, no textbook mention, every number comes from a Lean fact or formula); how to open a pull request. Never print or document secrets; no emoji.
4. In `README.md` only add two lines linking the new docs if a "Contributing" section exists; otherwise do not touch README.

All three docs: no emoji, no textbook words (they may name the forbidden words once inside the rule statement in `lesson-guidelines.md`; `check.mjs` scans `dist/` pages only, not `docs/`).

## 6. Checks (`scripts/lib/check-polish.mjs`)

Run on the existing Playwright profiles (`desktop`, `mobile` are provided by `check.mjs`; request `ctx.page(profile)`):
1. **Onboarding:** on a fresh context the lesson page shows `#onboard` (visible); after clicking close and reloading it is hidden; footer link reopens it.
2. **No horizontal scroll** at 390 on home, course page, lesson: `document.documentElement.scrollWidth <= innerWidth`.
3. **First screen at 1280x800:** the stage frame `getBoundingClientRect().top < 560` and its bottom `> 300` on one lesson per course (take the first non-stub lesson of each `COURSES` entry).
4. **Sticky canvas at 390:** scroll to the controls; the frame `top` stays within `[0, 140]`.
5. **Readouts visible at 1920:** every element in `[data-role=readouts]` is inside the viewport horizontally and its container `scrollHeight <= clientHeight + 1`.
6. **Forbidden words:** the visible text of home, a course and a lesson contains none of `SGK`, `sách giáo khoa`, `textbook`, `lớp \d`, `grade \d` (reuse the existing function if `check.mjs` exports one).
7. **Contrast:** compute WCAG contrast of `.onboard`, `.chipbar a`, `.hint-drag`, `.callout--pitfall` text against its background in light and dark (`colorScheme` emulation); fail below 4.5:1 (3:1 for large text).
8. **Reduced motion:** with `reducedMotion: 'reduce'` after load `document.getAnimations().length === 0` on a lesson page.
9. **Data-driven:** the number of tiles in the hero mosaic equals `min(COURSES.length, mosaicCount)` of those with a non-empty course; the heading number equals `COURSES.length`.

Self-test (`selftest` in `polish.mjs`, run by `render.mjs --selftest`): the chip bar omits chips whose section is absent; `ONBOARD` output contains no `{{`; both languages define every `ui.onboard*` key.

Each rule gets one negative test: temporarily break the condition in a scratch copy (not committed) and confirm the rule fails; report it.

## 7. Acceptance commands

```
lake build
lake exe export --release
node scripts/render.mjs --selftest
node scripts/render.mjs
npm test
node scripts/check.mjs
grep -rnE "SGK|sách giáo khoa|textbook" dist docs CONTRIBUTING.md | grep -v "lesson-guidelines.md"
grep -rnE "Ba khoá học|Three courses" web scripts
```
Expected: `lake build` clean; `npm test` `# fail 0`; `check.mjs` ends `CHECK PASSED (N pages)` including the new rules; both greps print nothing.

## 8. Screenshots

Re-take the 24 views of `ux-audit-r3.md` (home, course, lesson at 390/1280/1920 in light and dark) plus the extra views of its section C, into `/tmp/claude-0/s/849508895067/scratchpad/ux-audit/after/` with the same names as the "before" set. Open at least these and look: lesson 1280 (stage above the fold, readouts visible), lesson 390 (sticky canvas, chip bar, onboarding), home 1280 (mosaic), home 1920 dark, onboarding closed and reopened, reduced motion. Compare with the "before" images and list each audit row as fixed, partly fixed, or not fixed.

## 9. Report back (short)
- files created or changed;
- output tails of `lake build`, `npm test`, `check.mjs`, the two greps;
- screenshot directory and the audit-row table (fixed / partly / not);
- every place where 00c's class or slot names differed from this text;
- negative-test results; anything not done.
