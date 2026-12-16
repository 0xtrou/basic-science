# SOW R2-16: course navigation (academy-style UX)

Owner request: "build luôn nav đi em, tổ chức thành 1 trang khoá học thân thiện nhé em, academy/udemy UX". The whole site becomes one course of 14 lessons, taken in order of `lesson.order` and grouped by `lesson.stage` (1, 2, 3). It has a course landing page, a lesson player with a curriculum sidebar, and progress saved in the browser. There is no account and no backend.

## Files you own
- `scripts/render.mjs`: UI strings, `renderHome`, `renderLesson`, a new helper `curriculumHtml`, and the selftest.
- `web/templates/home.html`
- `web/templates/lesson.html`
- `web/static/assets/css/style.css`
- `web/static/assets/js/course.js` (new)
- `web/static/assets/js/site.js`: one line only, `import './course.js';`

## Do not touch
- `scripts/check.mjs`: another SOW is editing it, and Opus adds the course checks afterwards.
- Scenes, `lesson.js`, Lean files, vendor.
- The logo files: Opus adds `web/static/assets/img/logo.svg` and new favicon files. Reference them exactly as described in §1.

## Rules that `check.mjs` enforces
Keep all of these true:
- Every `<button>` has class `gz-button` or `gz-toggle`.
- Every `img` in `main` has an `alt`.
- Tables stay inside `.gz-table-wrap`.
- `#sound-toggle` is on every page.
- `.tags .tag` stays in the lesson head.
- `.lead`, `.site-footer p` and `a` keep readable contrast, in light mode and in dark (Lantern) mode.
- Home pages make no external request.
- No new dependency and no external font or script.

Use Goozz classes. Read `.claude/work/knowledge-site/ref/goozz-notes.md` and grep `web/static/vendor/goozz/goozz.css` for these:
- `gz-button`, with modifiers `--primary`, `--outline`, `--ghost`, `--sm`, `--lg` and `--icon`
- `gz-progress`, `gz-progress__fill` and `gz-progress--success`
- `gz-dialog`, `gz-dialog__title` and `gz-dialog__close`
- `gz-badge`, `gz-card` and `gz-accordion__*`

## 1. Header (both templates)
- Brand: `<a class="site-header__brand" href="{{HOME_HREF}}"><img src="/assets/img/logo.svg" alt="" width="32" height="32"> {{ui.siteName}}</a>`.
- In `site-header__tools`, before the sound toggle, add a ghost button link to the course content: `<a class="gz-button gz-button--ghost gz-button--sm" href="{{HOME_HREF}}#noi-dung">{{ui.curriculum}}</a>`.
- In `<head>`, replace the favicon links with these three:
  - `<link rel="icon" href="/favicon.svg" type="image/svg+xml">`
  - `<link rel="icon" href="/favicon-32.png" sizes="32x32" type="image/png">`
  - `<link rel="apple-touch-icon" href="/apple-touch-icon.png">`

## 2. Course landing (home)
Replace the per-subject card sections with this structure, top to bottom.

1. **Hero**, `section.course-hero`:
   - An eyebrow line with three badges, one per subject (Vật lý / Hóa học / Sinh học).
   - `h1` with `{{ui.homeTitle}}`, and the intro paragraph.
   - A stats row `ul.course-stats` with three items: `14 bài`, `3 giai đoạn` and `≈ N phút`. N is the sum of the reading minutes defined in §5. Write it in English the same way.
   - A primary CTA `a#course-cta.gz-button.gz-button--primary.gz-button--lg` that links to lesson 1. The text is `ui.start` ("Bắt đầu học" / "Start the course").
   - A progress block `div#course-progress[hidden]` holding:
     - a `gz-progress` bar with `role="progressbar"`, `aria-valuemin="0"`, `aria-valuemax="14"` and `aria-valuenow="0"`
     - a text line `<span data-progress-text></span>`
   - On the right side of the hero, on desktop only, show lesson 1's art image or a 2×2 collage of the first art images. Pick whichever looks better. The `alt` stays empty.
2. **What you will learn**, `section.course-learn`:
   - Use 6 to 8 bullets with check icons. Take the first `core` item of lessons 1, 2, 5, 7, 12 and 14, as plain text.
3. **Curriculum**, `section#noi-dung.course-curriculum`:
   - `h2` with `ui.curriculum` ("Nội dung khoá học" / "Course content"), followed by a summary line (`14 bài · 3 giai đoạn · ≈ N phút`).
   - Then one `details.gz-accordion__item` per stage, open by default:
     - The `summary.gz-accordion__trigger` shows the stage title from `stageTitle`, then `k bài · m phút`, then the chevron.
     - Inside is an `ol.curriculum` of rows. Each row is `li > a.curriculum__row[data-slug]` containing:
       - a number circle (`lesson.order`)
       - a 48px thumbnail (art image, empty `alt`)
       - the title, with the summary as a muted line below it
       - a subject badge
       - `N phút` / `N min`
       - `span.curriculum__done` with a check mark, hidden until the lesson is done; it has `aria-label` set to `ui.done`
4. Keep the footer as it is.

## 3. Lesson player
Layout on `main`, using a new wrapper `div.course-layout`:
- **≥ 1024px:** two columns, `aside.course-sidebar` 300px plus the `article`. The sidebar is sticky (`top: 16px; max-height: calc(100vh - 32px); overflow: auto`).
- **< 1024px:** the sidebar is not shown inline. A **course bar** sits above the article instead. It is `div.course-bar` and holds:
  - the text `Bài 5/14` (`ui.lesson` order/total)
  - a small `gz-progress--sm`
  - a `button.gz-button.gz-button--outline.gz-button--sm#curriculum-open` labelled `ui.curriculum`, which opens `dialog#curriculum-dialog.gz-dialog`
  - The dialog contains the same curriculum markup plus a `button.gz-button.gz-button--icon.gz-dialog__close` with an `aria-label`.
  - Use the native `<dialog>` element with `showModal()`. Esc closes it, and so does a click on the backdrop.
- On desktop, the course bar shows only the order and progress, and the open button is hidden.

Sidebar content:
- The course title, linking home.
- A `gz-progress` bar and the text `x/14 bài đã học`.
- The curriculum from §2.3, rendered once by `curriculumHtml(k, lang, current)` and reused for the home page, the sidebar and the dialog.
  - Rows are compact: no thumbnail and no summary.
  - The current row has `aria-current="page"` and is highlighted.
  - Under the current row, add a nested "In this lesson" list. It holds anchor links to `#stage` (`ui.view3d` "Hình 3D" / "3D view"), `#y-chinh`, `#giai-thich`, `#de-nham` and `#tu-kiem-tra`, using the existing `ui` headings.

End of the lesson: replace `nav.lesson-nav` with `div.lesson-end` containing:
- `button#mark-done.gz-toggle` with `aria-pressed` and `data-state`: "Đánh dấu đã học" / "Mark as done". When pressed it reads "Đã học ✓" / "Done ✓".
- `nav.lesson-nav` holding two large cards: `a.gz-button.gz-button--outline[rel=prev]` and `a.gz-button.gz-button--primary[rel=next]`. Each card shows a small label (`ui.prev` "Bài trước" / "Previous", `ui.next` "Bài tiếp theo" / "Next lesson") above the lesson title.
- On the last lesson, `next` becomes a link home with `ui.finish` ("Hoàn thành khoá học 🎉" / "Finish the course 🎉").
- Keep `rel` exactly as written above.

Keep the breadcrumb, but shorten it to Trang chủ › Giai đoạn N › title.

## 4. `course.js` (progressive enhancement; every link works without JS)
- Storage key `kn-progress` holds `{ "done": [slug…], "last": slug }`. It is shared by both languages, since the slugs are the same.
  - Read it with `try/catch`, and treat bad JSON as empty.
  - The list of valid slugs and their order comes from `a.curriculum__row[data-slug]` in document order. Drop unknown slugs.
- On every page:
  - Mark rows whose slug is done: add class `is-done` and show `.curriculum__done`.
  - Update every `[role=progressbar]` with `aria-valuenow` and a `--value` or `style.width` on its fill. Read the class names Goozz uses for the fill.
  - Update the `[data-progress-text]` lines.
- Home:
  - If any lesson is done, or `last` is set, show `#course-progress`.
  - Change the CTA to `ui.continue` ("Học tiếp: Bài N · title" / "Continue: Lesson N · title"), linking to `last` if it is not done. Otherwise link to the first lesson that is not done.
  - If all lessons are done, the CTA reads `ui.review` ("Ôn lại từ đầu" / "Review from the start").
  - The JS strings come from `data-` attributes rendered by `render.mjs`. Put no copy in the JS.
- Lesson page (a `canvas[data-scene]` exists):
  - Set `last` to this slug.
  - The `#mark-done` toggle adds or removes the slug, then updates the page live.
  - Clicking `a[rel=next]` marks the current lesson done before navigating, so no `preventDefault` is needed.
  - `#curriculum-open` and the dialog behave as described in §3. When the dialog opens, focus moves to the close button. When it closes, focus returns to the opener.
- Keep it small, about 80 lines or fewer. It needs no frameworks and makes no network calls.

## 5. Reading minutes (in `render.mjs`)
`minutes(lesson, lang) = max(3, round(words / 180) + 2)`. Words are counted over the lead, the core items, the section paragraphs and the confusions, in that language. The `+2` is time with the 3D view. Add a selftest assertion for `minutes`, and update the existing selftest expectations to the new markup. `node scripts/render.mjs --selftest` must pass.

## 6. CSS (`style.css`)
- Use the Goozz tokens already used in `style.css` (`--gz-*`). Add no hard-coded colours except through the tokens.
- The curriculum rows:
  - get the plastic hover lift from the existing card style
  - keep focus-visible rings
  - stay at least 44px tall on touch screens
  - have a done check coloured with the success token
- On mobile, the home page is one column and the hero art is hidden.
- Respect `prefers-reduced-motion`, so the dialog has no animation.
- Keep `style.css` readable. It is at 99 lines now, so stay under about 300.

## 7. Verify
With `PATH=$HOME/.elan/bin:$PATH`:
- Run `lake build && lake exe export --release && node scripts/render.mjs --selftest && node scripts/render.mjs && node scripts/check.mjs`. The result must be CHECK PASSED (30 pages). One known exception: if `anh-sang-khuc-xa` fails "non-blank canvas", it is not yours; report it.
- Write a throwaway Playwright script in the scratchpad (do not commit it) that:
  - opens `/` and checks the CTA text and link
  - opens lesson 1, clicks "mark done", goes back home, and checks that the progress shows 1/14 and the CTA now points to lesson 2
  - on a 390×844 viewport, opens the curriculum dialog and closes it with Esc
  - takes screenshots at deviceScaleFactor 1 into `/tmp/claude-0/s/849508895067/scratchpad/r2-16/` of: home desktop vi, home mobile, lesson desktop en, lesson mobile with the dialog open, and home in dark mode (`colorScheme: 'dark'`)
- Look at every screenshot and fix anything that looks broken or cramped.

If the logo files are not there yet, the `img` will 404 and `check.mjs` fails on it. In that case, create a placeholder `web/static/assets/img/logo.svg` (a simple circle) so your checks pass, and say so in your report. Opus will replace it.
