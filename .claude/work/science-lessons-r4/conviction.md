# Conviction: finish the Physics, Chemistry and Biology courses

Owner, 2026-12-24: "tạo 1 sesion để tiếp tục hoàn thiện learn.solo.engineer".

- **Reading:** `Plan.lean` holds 31 lessons that are still empty stubs (Physics 8, Chemistry 9, Biology 14). Finish them. `sow-r3-*.md` in `../knowledge-site/` already fix their facts, sources and outlines.
- **Binding:** `../knowledge-site/conviction.md` (bilingual, adult readers, accuracy over volume, Lean is the source of truth, no textbook named on a page).
- **Changed since R3:** lessons now use one graph plus one Selene model per lesson (`scenes/<slug>.js`), so the R3 scenes, sims, `guide` and `formulas` are not built.
- **Done means:** `lake exe export --complete` passes, all unit tests pass, `check.mjs` passes on every new page in both languages, one independent review, one PR. Merge and deploy wait for the owner.
- **Out of scope:** lesson cover images (they need the image gateway key), new courses.
