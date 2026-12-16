# SOW R3-00b: site support for five courses (render, check, templates, CSS)

Runs **after** the Opus rewrite of `render.mjs`, templates, CSS, `course.js`, `check.mjs` has landed (per-subject course pages already exist for Vật lý, Hóa học, Sinh học) and **after** `sow-r3-00-registry.md` (Subject now has `.dia` and `.luongtu`, `Source.ext` exists, `build/knowledge.json` contains `places`, `planets`). Sequential, alone. Nothing here changes lesson content.

## Files you own
`scripts/render.mjs`, `scripts/check.mjs`, `scripts/review.mjs` (only the subject map if it has one), `scripts/gen-images.mjs` (only if it maps subjects), `web/templates/*` (home and course templates), `web/static/assets/css/*` (course grid and badge classes), `web/static/assets/js/course.js`. Read each file first and apply the **intent** below to whatever the current code looks like; do not rewrite what already works.

## Tasks
1. **Find every place that enumerates the three subjects.** `grep -n "ly\b.*hoa\b.*sinh\|SUBJECTS\|COURSE_SLUG\|BADGE_CLASS\|UI.subject\|courseName\|sourceLabel\|COURSE_SUBJECT\|'sinh'\|\"sinh\"" scripts web` and read each hit. Each needs the two new keys `dia` and `luongtu`.
2. **Names and routes.** Vietnamese course name / English course name / vi route / en route:
   - `ly`: Vật lý / Physics / `/vat-ly/` / `/en/physics/` (keep what exists)
   - `hoa`: Hóa học / Chemistry; `sinh`: Sinh học / Biology (keep)
   - `dia`: **Địa lý** / **Geography** / `/dia-ly/` / `/en/geography/`
   - `luongtu`: **Lượng tử** / **Quantum physics** / `/luong-tu/` / `/en/quantum/`
   Lesson URLs never change (`/bai/<slug>/`, `/en/lesson/<slug>/` as today). Each course page lists its lessons sorted by `order` (1..n per course) with stage groups exactly as the existing three do.
3. **Badges.** `BADGE_CLASS`: `dia` -> Goozz `accent` variant, `luongtu` -> `primary` variant (existing: ly info, hoa reward, sinh success). Check in the CSS that the two classes exist in the vendored Goozz file; if a class is missing, add a rule using existing colour tokens only (no new hex colours).
4. **Home page.** Five course cards in a responsive grid: 1 column under 640 px, 2 columns under 1024 px, 3 columns above (5 cards: 3 + 2, the last row left-aligned). Each card: course name, one-line description, lesson count (computed from the plan, never hard-coded), badge. Home descriptions (vi / en): Địa lý "Trái Đất, bản đồ, khí hậu, nước và con người" / "Earth, maps, climate, water and people"; Lượng tử "Từ ánh sáng và nguyên tử đến laze và máy tính lượng tử" / "From light and atoms to lasers and quantum computers". Keep the existing three descriptions. Do **not** add the decorative hero image collage (the owner removed it).
5. **Nav and breadcrumbs.** Course menu, breadcrumbs, "next lesson" and "course progress" use the subject map: confirm that the last lesson of a course has no "next" and that progress counters use per-course totals.
6. **Source labels (`sourceLabel`).** A `Source` now may have `ext` (and `lop == 0`). When `ext` is present print the citation text itself with a small label "Mở rộng" / "Extension" instead of "Lớp 0". Textbook sources print as today: "Địa lý 10" / "Geography 10" (add the two subject names to the label map; `luongtu` only appears with `ext`, but `hoa 10`-style sources inside Lượng tử lessons print under their own subject). In the page's source list, extension citations come after textbook sources.
7. **Datasets in the page JSON**: `places` and `planets` need no rendering code (generic embedding by name). Confirm `k.datasets.places` and `k.datasets.planets` reach `ctx.data`.
8. **Plan entries without a written lesson.** The renderer must list a plan entry only when its lesson exists in `k.lessons` (otherwise 404 links appear during waves); the course page shows only written lessons plus a quiet line "Sắp có N bài" / "N more lessons coming". Course totals shown on the home card are the **plan** total (71 / per course) once all waves ended; during the waves it is the written count. Implement as: card shows written count; add the "coming" line only on the course page.
9. **`check.mjs`**: extend `COURSE_SUBJECT` (or equivalent) with the two courses so `--only <lesson-slug>` still works for the new slugs, the course pages `/dia-ly/`, `/luong-tu/`, `/en/geography/`, `/en/quantum/` are checked (HTTP 200, title, lesson list not empty once a lesson exists), and the internal-link check covers the new pages.
10. **`gen-images.mjs`** has nothing to change unless it enumerates subjects; the prompt style for Địa lý is a clean educational illustration (no text in the image), for Lượng tử an abstract light/atom illustration. If it has a per-subject style table, add two entries; otherwise skip.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs
ls dist/dia-ly dist/luong-tu dist/en/geography dist/en/quantum   # all four exist
grep -c 'class=".*card' dist/index.html                               # five course cards (count the course cards only)
node scripts/check.mjs --only chuyen-dong-va-luc
npm test
```
Take screenshots (Playwright, 1280 and 390 wide) of home and of `/dia-ly/` and look: grid wraps cleanly, no overflow at 390 px, badge colours readable. Report: files changed, the card count, screenshots, anything that was not obvious.
