# Conviction: 48 more Mathematics, Physics, Chemistry and Biology lessons

- **Goal:** 12 lessons per course, in two waves of 26 and 22, one pull request each. 192 lessons become 240.
- **Why these:** no lesson of their own yet, each fixes something people commonly misremember, and each has one formula a reader can drag. The Mathematics course opened with logic and proofs and had no everyday basics, so wave 1 adds the module "Toán trong đời sống" at its front.
- **Binding:** `../knowledge-site/conviction.md` (bilingual, adult readers, accuracy over volume, Lean is the source of truth, no textbook named on a page).
- **Shape:** same as `../science-lessons-r4/`: one Lean file and one scene per lesson, registered in `Plan.lean`, `Concepts.lean`, `All.lean`, `readings.mjs`, `papers.json` and `graphs.test.mjs` before the text is written.
- **Done means, per wave:** `lake exe export --complete` passes, all unit tests pass, `check.mjs` passes on every new page in both languages, one independent review and one fix pass. Merge and deploy wait for the owner.
- **Out of scope:** generated cover images (a written image brief per lesson goes in `images-wave1.md` and `images-wave2.md`).
