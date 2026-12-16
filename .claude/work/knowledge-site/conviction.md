# Conviction: knowledge.solo.engineer

## Goal
Owner's words: "anh muốn lập 1 trang knowledge.solo.engineer, em đưa hết tất cả các kiến thức khoa học cơ bản lên đó, có threejs minh hoạ cho anh." Then: "làm chuẩn từ đầu đi em".

Mine: a public Vietnamese-language site at https://knowledge.solo.engineer that teaches basic science (Vật lý, Hóa học, Sinh học, level THCS → đầu THPT) as short lessons, each with an interactive Three.js illustration. Built properly from day one: a git repo, a structure that grows lesson by lesson, deployed on Cloudflare Pages under the owner's solo.engineer zone.

## Why it matters
The owner discovered he misremembered "vàng không dẫn điện" (confused "trơ" = khó phản ứng with "không dẫn điện"). He wants to relearn the basics and correct wrong memories. Lessons must explain the *why*, and point out common confusions explicitly.

## Taste and principles
- **Bilingual Vietnamese + English** (owner decision 2026-12-16). Vietnamese is primary (written first, textbook terminology); English is a faithful translation using standard English science terms. Every human-readable string in the Lean data is a `{vi, en}` pair; a build check fails if either side is empty.
- Audience: the **general public** (adults relearning science), not exam prep. Plain everyday language, explain every term, no exam drills; textbooks are the accuracy reference, not the tone.
- Vietnamese, plain, warm, short sentences. Each lesson: core idea, explanation, "Dễ nhầm" (common confusion), "Tự kiểm tra" (2–3 self-check questions with hidden answers).
- Follows the learning roadmap given in chat: Giai đoạn 1 nền tảng → 2 mở rộng → 3 chuyên đề.
- Accuracy over volume. Reference curriculum (owner decision 2026-12-16): the **pre-2016 Vietnamese textbooks (chương trình 2006)**: Vật lý 6–9, Hóa học 8–9, Sinh học 6–9 (THCS) and Vật lý / Hóa học / Sinh học 10–12 (THPT). NOT the new KHTN books. Terminology follows those books (e.g. "hiđro", "oxi", "dãy hoạt động hóa học của kim loại"). Each concept/lesson records its source book + lớp (+ bài when verified; never invent a bài number).
- Knowledge is modeled in **Lean 4** (owner decision 2026-12-16): "dữ liệu phải logic và mở rộng ra thì kiến thức mới chuẩn được". Lean is the single source of truth for concepts, facts (with numeric values and units), prerequisite links and lessons. Lean's type checker + `decide`/`#guard`-style checks enforce consistency (every reference resolves, prerequisites acyclic and point to earlier-or-same giai đoạn, ordered facts like the activity series and resistivity ranking agree with their numbers). A `lake exe` exports JSON; a dependency-free Node script renders static HTML from that JSON. No Mathlib (too heavy); pure Lean core only.
- Front end stays lean: no framework, Three.js via pinned CDN import map, one shared shell; adding a lesson = Lean entries + one scene module.
- 3D illustrates the concept (electron sea in metal, atom shells, DNA helix), not decoration. Must work on phones; respects prefers-reduced-motion; page readable if WebGL fails.

## Non-negotiables
- No secrets in the repo. Deploy uses CLOUDFLARE_API_TOKEN / CLOUDFLARE_ACCOUNT_ID from env only.
- Commits as 0xtrou (noreply email set in repo config), every commit ending with the session's Co-Authored-By / Claude-Session trailers.
- Site footer credit (both languages): "Đồng tác giả: Claude (Anthropic)" / "Co-authored with Claude (Anthropic)". No model version string in files.
- Accessible: semantic HTML, contrast AA, canvas has text alternative, keyboard navigable.
- No tracking/analytics unless the owner asks.

## Done means
1. https://knowledge.solo.engineer serves the home page over HTTPS.
2. Home page lists all lessons grouped by môn and giai đoạn.
3. First release has ≥ 12 lessons, each with a working Three.js scene, including "Kim loại dẫn điện & chất trơ" and "Dãy hoạt động hóa học" (the Vietnamese page includes the câu nhớ "Khi Nào May Áo Giáp Sắt Phải Hỏi Cửa Á Âu"; the English page omits it).
4. Headless Chromium loads every page with zero console errors and a non-blank canvas.
5. `lake build` passes with all consistency checks; the site is generated from the Lean export, no lesson facts hand-written outside Lean.
6. Code in a private GitHub repo 0xtrou/knowledge-solo-engineer.

## Out of scope (first release)
Accounts, comments, search backend, quizzes with scoring, CMS.

## Open questions
- Repo public or private? Assumed private.
- Full curriculum is grown over later releases; first release = 12 lessons spanning the roadmap.

## Release 2 (owner request 2026-12-16)
Owner: "check env vars, và tripo 3d, dùng mô phỏng và llm chính xác hơn em nhé. https://plop.toys/ em tham khảo trang này." + "LLM solo engineer là openai, em sử dụng image gen api, gpt-image-2 nhé." Approved plan ("oke em"):
1. **Look = Goozz UI "Plastic"** (owner: "làm lại giao diện theo goozz UI plastic", https://goozz.io). Goozz is the owner's own MIT library (copyright 0xtrou): use `@goozz-ui/ui` CSS-only build, self-hosted and pinned, Village palette (Lantern for dark mode), Goozz Sans fonts. 3D scenes match it: moulded-plastic materials, chunky bevelled shapes, ink outlines, press sounds. plop.toys remains a reference for playful interaction only (no copying its art/code). Notes: ref/goozz-notes.md.
2. **Tripo 3D** GLB models (Smart Mesh, ~5k faces, textured) for 6–10 real objects; procedural Three.js stays where code is more exact (atoms, lattices, series, rays).
3. **Accurate simulation**: scenes compute real physics/chemistry from the Lean numbers (pendulum by numerical integration with energy bookkeeping, Snell's law + critical angle, Ohm's law with real resistivity, etc.). Captions stop saying "không phải mô phỏng chính xác" where the scene is now exact.
4. **LLM review** via the solo.engineer gateway (OpenAI-compatible, `SOLO_ENGINEER_API_URL` / `SOLO_ENGINEER_API_KEY`, never committed): a script asks a strong model to cross-check each lesson against textbook knowledge and writes a report; Opus reviews and edits Lean. Lean stays the source of truth.
5. **gpt-image-2** (`codex/gpt-image-2` on the gateway) for lesson illustrations/icons in the soft-toy style. Was rate-limited on 2026-12-16; build the pipeline, generate when quota returns.

## Decisions
- 2026-12-16: Owner: redo the UI in Goozz UI Plastic (goozz.io).
- 2026-12-16: Owner approved release 2 plan above; start with look, simulation and Tripo while image quota is limited.
- 2026-12-16: Owner: credit Claude as co-author (commit trailers + site footer).
- 2026-12-16: Owner: audience is the general public; drop the Vietnamese mnemonic from the English page.
- 2026-12-16: Owner: make the knowledge bilingual (vi + en).
- 2026-12-16: Owner: reference the pre-2016 Vietnamese textbook set (chương trình 2006), not KHTN.
- 2026-12-16: Owner: use Lean 4 to organize the knowledge data so it is logical and extensible. Build step allowed: lake build → export JSON → node render → dist/ → wrangler pages deploy.
- 2026-12-16: Owner: "làm chuẩn từ đầu" → go straight to repo + Cloudflare Pages + custom domain (skip artifact preview).

## Outcome
2026-12-16, release 1 live at https://knowledge.solo.engineer (Cloudflare Pages project `knowledge-solo-engineer`, proxied CNAME in zone solo.engineer).
- 14 bilingual lessons (vi `/bai/<slug>/`, en `/en/lesson/<slug>/`), each with a Three.js scene; 29 concepts; Lean checks pass in `--release` mode.
- `npm run release` passes: CHECK PASSED (30 pages). Live pages load in Chromium with 0 console errors.
- Deploy: `npx wrangler pages deploy dist --project-name knowledge-solo-engineer --branch main`.
- Open: GitHub repo 0xtrou/knowledge-solo-engineer not created (session cannot create repos); code is only in this container. Textbook sources mapped from memory, no bài numbers; English needs a native review; done-means #6 pending.

## Outcome, release 2 (2026-12-16)
- Live at https://knowledge.solo.engineer. `npm run release`: 56 unit tests pass, CHECK PASSED (30 pages), with light, mobile-reduced and dark (Lantern) profiles plus contrast checks. `--require-models` also passes. Live Chromium shows 0 console errors.
- Goozz UI plastic look, a course UX (landing, curriculum, sidebar or dialog, progress in localStorage, mark done, prev/next), and a new gpt-image-2 logo with favicons.
- The 14 scenes are computed from Lean facts through pure sim modules, each with tests. The 15 review errors and the factual warnings are fixed.
- Models in use: chip, battery, bulb, beaker and gold-bar. The magnet.glb horseshoe was dropped because the textbook uses a bar magnet.

## Release 3 decisions (owner, 2026-12-16)
- Redo the whole UI/UX with a wide viewport and fix the UI bugs. The cause was stale CSS/JS in browser caches (the zone forces max-age=14400), so assets are now cache-busted with ?v=hash and an import map.
- Images must keep their 1:1 ratio everywhere.
- Split the site into three courses: Vật lý, Hóa học, Sinh học. Academy home → course pages (/vat-ly/, /hoa-hoc/, /sinh-hoc/ and the en equivalents) → lessons, with lesson URLs unchanged. Prev/next and progress stay within each course.
- Regenerate the logo.
