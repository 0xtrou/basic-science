# UX audit R3 (live site, 2026-12-16)

Input to `sow-r3-00c`, `00d` and `00e`. Method: Playwright (Chromium, software GL) against https://knowledge.solo.engineer, pages `/` (home), `/vat-ly/` (course), `/bai/dong-dien-va-dien-tro/` (lesson), at 390x844, 1280x800, 1920x1080, light and dark. Screenshots (viewport and, for the lesson, full page `-full`) are in:

`/tmp/claude-0/s/849508895067/scratchpad/ux-audit/` — 24 files named `<home|course|lesson>-<390|1280|1920>-<light|dark>[-full].png`.
Script that took them: `/tmp/claude-0/s/849508895067/scratchpad/ux-shot.mjs` (re-run after the work to produce the "after" set in `.../ux-audit/after/`).

What was actually looked at: lesson 1280 light, lesson 1920 dark, lesson 390 light and dark-full, home 1280 light, course 390 dark. The other files were captured but not inspected one by one; the implementers re-check them (see 00e acceptance). Contrast was judged by eye plus token values (Village muted text `#6B4E36` on page `#F3E7C9` is about 5.9:1; Lantern passes `check.mjs` contrast checks), not measured per pixel.

Audience rule (owner, binding): adults and curious people of every age, never children. Copy and imagery must be respectful and non-childish; the Goozz look stays. No reader-facing mention of textbooks, grades or "SGK".

Severity: **H** blocks learning or use, **M** hurts comprehension or comfort, **L** polish. "Owner" is the SOW that fixes it.

## A. Findings and fixes

| # | Area | Sev | Problem (evidence) | Fix | Owner |
|---|---|---|---|---|---|
| 1 | Stage | H | The 3D content fills about a third of the canvas; the rest is empty (lesson 1280 and 1920: the circuit sits in the middle of a large blank frame). Readers see a small toy, not "the thing". | Runner auto-fit: after mount, frame the bounding box of the scene content (`ctx.fit`, margin 12 percent) unless a scene sets its own camera. Frame aspect 16:10 on wide screens. | 00c (runner) + 00e (frame CSS) |
| 2 | Controls | H | At 1280 and 1920 the controls panel is fixed to the canvas height with its own scrollbar; the readouts (ρ, l, S, R, I, P) are cut off below the fold ("Diện trở suất ρ: 1,68 ×…" is half visible). The numbers that carry the lesson are the ones hidden. | Readouts leave the controls column: a runner-owned readout strip under the canvas (`data-role=readouts`), 2 to 3 columns, never scrolled. Controls panel gets natural height. | 00c (host element) + 00e (CSS) |
| 3 | Mobile | H | At 390 px the canvas is small (about 300x230) and the controls sit below it; moving a slider scrolls the canvas out of view, so the reader cannot see the effect. | Sticky stage on `< 64rem`: the canvas frame is `position: sticky` under the header, height 40 vh; controls, steps and formulas scroll beneath it. Provide "collapse canvas" toggle for tiny landscape screens. | 00e |
| 4 | Stage labels | M | Two labels overlap at 390 px ("electron chuyển động" over "chiều dòng điện quy ước"). | Runner label de-overlap pass after projection (greedy vertical nudge, max 3 steps, keep inside frame). | 00c |
| 5 | Affordance | M | Nothing says the canvas can be dragged; zoom is disabled so the wheel scrolls the page (correct) but a first-time visitor does not know either. | One-time hint chip on the canvas "Kéo để xoay" / "Drag to rotate", removed on first pointer or key interaction; `cursor: grab`. Keyboard orbit (arrow keys when the canvas is focused). | 00e (hint) + 00c (keyboard orbit) |
| 6 | Learning loop | H | A lesson is: read, play with sliders, read more. Nothing tells the reader what to try or why it matters; the owner's own slip (gold "does not conduct") shows that free play does not correct a wrong belief. | Guided exploration: predict, try, understand (sow 00c). | 00c |
| 7 | Numbers | H | Readouts show results but never the formula behind them, so the reader cannot connect slider to equation. | Live formula panel: symbolic, substituted, result (sow 00c). | 00c |
| 8 | Onboarding | M | A first-time visitor gets no "how to use this page". The header pill "0/6" has no label (a tooltip only). | First-visit strip "Cách học trên trang này" (3 steps), dismissible and re-openable; pill text becomes "0/6 bài" and links to the course. | 00e |
| 9 | Hierarchy | M | Lesson head has 4 chips, art thumbnail floated right and a long lead; the stage starts below the fold on 1280x800, so the first screen is text, not the lab. | Compact head: title, lead (max 2 lines on desktop), badges on one line; stage starts above the fold at 1280x800. Art moves into the course cards only. | 00e |
| 10 | Mobile length | M | The mobile lesson is about 6 000 px of continuous text (lesson-390 full page): no way to jump. The TOC exists only at 90rem and above. | Sticky horizontal chip bar of sections under the stage on `< 90rem`: Khám phá, Công thức, Ý chính, Giải thích, Dễ nhầm, Tự kiểm tra. | 00e |
| 11 | Control labels | M | Slider labels wrap to two lines and carry odd units ("Chiều dài dây (so với dây gốc): 1 ×"). | Label rule: at most 28 characters, unit after a colon, no parentheses; scenes use `×` multipliers only with the base value shown in the readout strip. 14 existing labels are shortened while retrofitting. | 00c |
| 12 | Button groups | L | The five material buttons wrap unevenly (3 + 2). | `gz-toggle-group` becomes a grid of equal columns (`repeat(auto-fit, minmax(5.5rem, 1fr))`). | 00e |
| 13 | Callout colour | M | "Dễ nhầm" uses the danger tint (red), which reads as an error, not as a helpful warning. | Use the reward (amber) tint and a small icon; keep danger only for real errors. | 00e |
| 14 | Home | M | The hero has an empty right half at 1280 and 1920; the only action is "Chọn khoá học"; the card heading "Ba khoá học" is hard-coded. | Right column: a 2x2 mosaic of lesson art (1:1, one per course, data-driven) and the three-step "how to learn" strip; heading from the course count; a quiet "Sân chơi" promo card. | 00e (+00d slot) |
| 15 | Empty states | M | A course with no written lesson yet (new courses during waves) has no designed state. | Card "Sắp ra mắt" without a link; course page shows "Sắp có N bài"; map and lab hub skip empty courses. | 00e |
| 16 | Motion | L | Goozz bounce and the progress fill animate even for users who asked for less motion (only the canvas honours `prefers-reduced-motion`). | One `@media (prefers-reduced-motion: reduce)` block in `style.css` and `learn.css` disabling transitions, `gz-motion-*` classes and smooth scroll; JS checks the same query before success animations. | 00e / 00c |
| 17 | Accessibility | M | Canvas is not focusable (no keyboard orbit); every slider move fires `aria-live="polite"` readouts, which is chatty for screen readers. | Canvas `tabindex=0` with arrow-key orbit and visible focus ring; live readouts throttled (announce at most every 1 s, only for readouts marked `live`). | 00c |
| 18 | Wide screens | L | At 1920 the content is capped at 1680 px but the stage stays about 650 px wide, leaving the lab small next to a 280 px sidebar and 220 px TOC. | At `>= 90rem` stage grid 16fr / 6fr, frame max-height 78 vh; guide and formulas sit under the stage in two columns. | 00e |
| 19 | Dark mode | L | Dark (Lantern) reads well; badge text is small (0.8 rem). | Keep; raise badge text to 0.85 rem; verify new components in both palettes (screenshot gate). | 00e |
| 20 | Discoverability | M | Nowhere to play with a simulation without the reading, nowhere to see how concepts connect. | Playground: lab hub, lab view with shareable state, knowledge map, formula explorer (sow 00d). Header link "Sân chơi" and a "Mở toàn màn hình" link beside each stage. | 00d |
| 21 | Course lists | L | Course lists, nav and badges enumerate subjects in several places. | One `COURSES` table (`scripts/lib/courses.mjs`); every new feature iterates it, so a sixth course (Toán) needs one new row and no code edits. | 00c |
| 22 | Content scope | M | Source badge and textbook wording appeared on pages. | Already removed by the coordinator; `check.mjs` fails any page that mentions sách giáo khoa, SGK or textbook. New guide and formula text must obey it (Lean rule in 00c). | 00c |

## B. What is good (keep)

- Goozz plastic look is coherent in both palettes; sticky header, breadcrumb, sidebar curriculum and TOC are clear and the sidebar highlights the current lesson.
- Body measure 72 ch, 18 px base, line height 1.65: comfortable.
- Focus ring (3 px) is visible; skip link exists; sliders expose `aria-valuetext`.
- Progress in localStorage, bilingual switch preserves the page.

## C. Targets for the "after" screenshots

Same 24 views plus: lesson with guide open at step 2 (390 and 1280), lesson with formulas, `/san-choi/`, a lab at 1280 and 390, the knowledge map at 1280 (graph) and 390 (list). Pass criteria: first screen of a lesson at 1280x800 shows title, the stage and at least one slider; at 390x844 the sticky canvas stays visible while a slider is dragged; no horizontal scroll at 390; the readout strip is fully visible at 1920.
