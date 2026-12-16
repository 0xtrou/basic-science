# Common brief for lesson SOWs R3-01..R3-29

You are an implementer (Haiku class). You build **one or two lessons**: Lean data, one scene per lesson, one pure sim module per lesson, one node test per sim. Read in this order: this file, `plan-r3.md` (sections 2 and 3), your `sow-r3-NN-*.md`, then `plan-r2.md` sections 3, 4, 9 (scene API and look checklist), `plan.md` section 3.1 (Lean writing rules), and the reference lessons `Knowledge/Data/Lessons/NangLuong.lean` + `web/static/assets/scenes/nang-luong.js` + `web/static/assets/sim/pendulum.js` + `tests/sim/pendulum.test.mjs`.

## 0. Hard rules
1. Edit **only** the files listed under "Files you own" in your SOW. Never touch: `Basic.lean`, `Check.lean`, `All.lean`, `Plan.lean`, `Concepts.lean`, `Datasets.lean`, `Main.lean`, `Verify.lean`, `render.mjs`, `check.mjs`, templates, CSS, `course.js`, `scene-runner.js`, other lessons, other scenes, `sim/chem.js`, `sim/rng.js`, `sim/ode.js`. If one of them looks wrong, say so in your report.
2. Never invent a fact, number, bài number or source. Use exactly the facts, values, units and sources in your SOW. A number you need that the SOW does not give: stop and report it, do not guess.
3. No commit. The coordinator commits after each wave.
4. Never write "Claude", "Anthropic" or any model name in any file. Never print environment variable values.
5. Run commands with `export PATH="$HOME/.elan/bin:$PATH"` from `/home/user/knowledge-solo-engineer`. Other implementers work in the same checkout at the same time; every other lesson already exists as a stub (`facts := []`, `lesson := none`), so `lake build` stays green. If an error points to a file that is not yours, wait one minute and rebuild.

## 1. Audience and tone
General public: adults relearning basic science. Plain everyday Vietnamese, short sentences, warm, no exam drills, no "ghi nhớ để thi". Explain every term the first time it appears (a few words in brackets). Explain the **why**. Each lesson has "Dễ nhầm" (real common confusions, at least 2 when the SOW lists them) and "Tự kiểm tra" (2 or 3 friendly questions). English is a faithful translation with standard English science terms, same meaning, no fact on one side only. Terminology of the pre-2016 Vietnamese textbooks (hiđro, oxi, nơtron, lớp electron, ...; see `plan.md` 3.2). The Vietnamese mnemonic is not used in these lessons (`mnemonic := none`).

**Languages in the SOW tables.** To keep SOWs short they give the **Vietnamese** text of facts, labels and outlines only (and the English title where it matters). You write the English side yourself: a faithful translation (same meaning, same numbers, same `{q:id}` ids) with standard English science terms; chemical and physical formulas are identical in both languages. The Vietnamese text in the SOW is binding: copy it, you may fix only obvious typos and must report them. Unless a table says otherwise, the English of a label is the natural English of the Vietnamese.

## 2. The Lean lesson file (exact shape)
The file already exists as a stub. Replace its whole content; keep `namespace`, and the names `facts` and `lesson`.
```lean
import Knowledge.Basic
namespace Knowledge.Data.<Module>
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }      -- or hoa / sinh, only what you use
/-- Facts of lesson `<slug>`. -/
def facts : List Fact := [
  { id := "xx-yy", concept := "<concept-id>",
    statement := ⟨"Câu tiếng Việt.", "English sentence."⟩,
    quantity := some ⟨mantissa, exp10, "unit"⟩,           -- optional; value = mantissa × 10^exp10 in that unit
    sources := [ly 8] },
  ...
]
/-- Lesson `<slug>` (<Môn>, giai đoạn N). -/
def lesson : Option Lesson := some {
  slug := "<slug>"
  description := ⟨"vi 40-155 ký tự", "en 40-155 chars"⟩
  lead := ⟨"…", "…"⟩
  concepts := ["id1", "id2"]            -- EXACTLY the concept ids listed in your SOW, every one has >= 1 fact
  core := [ ⟨"…","…"⟩, ... ]            -- 3 to 5 items
  sections := [ { heading := ⟨"…","…"⟩, paras := [...], bullets := [...], table := none }, ... ]
  confusions := [ ⟨"…","…"⟩, ... ]
  selfCheck := [ { q := ⟨"…","…"⟩, a := ⟨"…","…"⟩ }, ... ]   -- 2 or 3
  scene := { alt := ⟨…⟩, altLong := ⟨…⟩, caption := ⟨…⟩, labels := [ { key := "…", text := ⟨…⟩ }, ... ],
             data := ["datasetName"], facts := ["fact-id", ...] }
}
end Knowledge.Data.<Module>
```
Rules the build enforces (`Check.lean`): both languages non-empty everywhere; `core` 3 to 5; `selfCheck` 2 to 3; `confusions` at least 1; `sections` non-empty; `description` 40 to 155 characters per language; `scene.alt` at most 140 characters; label keys unique; every id in `scene.facts` exists and has a `quantity`; every `{q:id}` exists, has a quantity, and appears in **both** languages; `scene.data` names must be in `datasetNames`; every concept in `concepts` exists and has stage <= the lesson's stage; fact `concept` must exist; fact ids are globally unique.
- Fact ids: use the prefix your SOW gives. A fact's `concept` must be one of **your** lesson's concepts.
- Numbers: store exactly `mantissa × 10^exp10`; no floating point in Lean. Units: SI base units (m, kg, s, A, K, mol, Pa, J, W, V, Hz, N, C) wherever the SOW says so; the SOW names every other unit string explicitly (°C, °, L, mL, g, g/mol, mol/L, %, y, d, kcal/mol, ...). A unit string is copied exactly from the SOW.
- `{q:fact-id}` in prose prints the number with its unit (vi `2,44 × 10⁻⁸ Ω·m`, en `2.44 × 10⁻⁸ Ω·m`). Use it for every number that has a fact. A number in prose that has no fact must be a plain consequence of facts (a sum, a ratio) and must be shown in the lesson as such.
- Inline: `**bold**` and `[label](lesson:<slug>)`. Link **only** to lessons whose data already exists: the 14 original lessons, lessons from earlier waves (listed in your SOW under "May link to"), and your own pair. A link to any other slug makes `render.mjs` throw. Cross-links to later lessons are added by SOW 17.
- Plain Unicode sub/superscripts (H₂O, Na⁺, 10⁻⁸). Escape `"` as `\"`.
- Section tables: `table := some { caption := ⟨..⟩, header := [..], rows := [[..], ..] }` (Text cells).

## 3. Sources
Every fact lists its textbook place with `Source`. Use only `{ subject, lop }` plus, **only when your SOW gives it**, `bai := some N, baiTitle := some ⟨"vi","en"⟩`. `lop` must be valid (Lý 6-12, Hóa 8-12, Sinh 6-12, Địa 6-12). Never invent a bài. Source helper per file: `private def ly (lop : Nat) : Source := { subject := .ly, lop }` (and `hoa`, `sinh`, `dia`).
**Extension sources** (facts that go beyond the pre-2016 textbooks, always marked "(ext)" in the SOW): `{ subject := .<course>, lop := 0, ext := some "Full citation exactly as in the SOW" }`. The citation string is copied verbatim; it is language neutral. The lesson text must say in plain words, once, that this part goes beyond the school textbooks ("Phần mở rộng ngoài sách giáo khoa").

## 4. Sim module and test
- `web/static/assets/sim/<name>.js`: ES module, pure functions, no `three`, no DOM, no `Math.random` (use `sim/rng.js`), at most about 150 lines. Export exactly the functions the SOW lists (names and argument order are part of the contract).
- `tests/sim/<name>.test.mjs`: `node:test` + `node:assert/strict`. Read **every physical number from Lean** through `tests/sim/_k.mjs` (`fact(id).value`, `dataset(name)`); never copy a number out of Lean into a test. Pure mathematical identities (like 2 + 2) are fine. `_k.mjs` reads `build/knowledge.json`, so run `lake exe export` first. Run one file: `node --test tests/sim/<name>.test.mjs`.
- Shared libraries (read only): `sim/chem.js` (formulas, molar mass, balancing), `sim/rng.js` (`mulberry32(seed)` -> `() => [0,1)`), `sim/ode.js` (`rk4Step(f, t, y, h)`, `integrate(f, y0, t0, t1, h)`). Their exact API is in `sow-r3-00-registry.md` section G.

## 5. Scene module (`web/static/assets/scenes/<slug>.js`)
Interface and look rules: `plan.md` section 8, `plan-r2.md` sections 3, 4, 9. In short:
- `export function mount(ctx) { ... return { update(dt, t) {}, dispose() {} }; }`, synchronous, at most about 300 lines.
- No lights, no `scene.background` (the runner owns them). Solid objects `ctx.plastic(role)` (a material you change later: `{ unique: true }`); one to three hero objects `ctx.outline`; resting objects `ctx.contactShadow`; colours from `ctx.palette` roles only; more than about 60 identical meshes -> `InstancedMesh` (never outline those).
- Every visible string comes from `ctx.t(key, vars)` (Lean `scene.labels`); datasets text via `ctx.tx`. Formula text identical in both languages (`H₂O`) may be a literal. **No hard-coded physical number**: numbers come from `ctx.fact(id)` (declared in `scene.facts`) or `ctx.data.<dataset>` (declared in `scene.data`). Layout constants (positions, sizes in world units, colours) are fine. Number display through `ctx.num(v, digits)` or `ctx.sci(v, sig)`.
- `update(0, t)` must draw the correct pose for the current controls (reduced motion uses it). Animate from `t`, not by accumulating. Control handlers change state and call `ctx.requestRender()` (only after `mounted = true`, see `te-bao.js` pattern with `touch()`).
- Controls: `ctx.ui.slider`, `ctx.ui.buttons`, `ctx.ui.readout` (live readouts only for user-driven changes; per-frame values `live: false`). Never call `renderer.render`, `requestAnimationFrame`, `setSize`.
- Labels in 3D: `ctx.addLabel(text, target)` (small, at most 6).
- Phone: canvas must stay readable at 360 px width; keep text out of the canvas except short labels.
- Honest captions: the caption says what is exact (computed from the lesson's facts) and what is only illustrative (sizes, colours, speed of animation). State parameters that are scene choices, not textbook facts.

## 6. Acceptance (run all; replace the slugs and test names)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release || true      # release mode may list OTHER lessons as missing: fine. Your own lessons must not appear in that list.
lake exe export
node scripts/render.mjs
node --test tests/sim/<yourtest1>.test.mjs tests/sim/<yourtest2>.test.mjs
node scripts/check.mjs --only <slug1>,<slug2>
npm test
```
Expected: `lake build` without errors; `# fail 0` for your tests and for `npm test`; `check.mjs` ends with `CHECK PASSED (N pages)` (N depends on the course pages the site now generates; report the number, do not assert it). `check.mjs` needs network access to the three.js CDN. Take one screenshot per scene with Playwright (already installed, do not install it) into `/tmp/claude-0/s/849508895067/scratchpad/r3-scenes/<slug>.png` (page `dist/bai/<slug>/index.html` served from a local static server of `dist/`, viewport 1280x800 and 390x800) and look at it: the 3D must be non-blank, not clipped, labels readable.

## 7. Report back (short)
- files created or changed;
- the output tail of `lake build`, your `node --test` runs, `npm test`, `check.mjs`;
- screenshot paths;
- every deviation from the SOW and anything you could not do, and every fact you doubt.

## Owner rules added 2026-12-16 (binding for every wave SOW)
- **Audience:** adults and curious people of every age, not children. Plain, respectful tone; no childish wording or imagery.
- **No textbook mention in reader-facing text:** no "SGK", "sách giáo khoa", "textbook", grade (lớp) or bài numbers in any Text that reaches a page (titles, body, captions, scene labels, meta). `Source` records stay in Lean as internal provenance and are never rendered. `scripts/check.mjs` fails a page that mentions a textbook.
- **Images:** `scripts/gen-images.mjs` uses a refined editorial 3D style (no toys, mascots or faces).

## Guided steps and formulas (amendment, added with sow-r3-00c)
Every wave lesson SOW also delivers, for each lesson it creates:
- **`scene.state`**: the declared keys of the scene state (sliders and button groups use `key`, or `ctx.expose(key)` for internal values), as in `sow-r3-00c-learning-core.md` section F.
- **`guide`**: 3 to 5 steps (vi and en): instruction, an optional prediction (2 to 4 choices, exactly one correct, answered before trying), a machine-checkable `goal` on the scene state, and a success explanation with numbers. Where the scene computes a quantity, numbers in the explanation use the `{r:formulaId}` marker or `{q:fact-id}`; no typed physical constants (rule L-MAGIC).
- **`formulas`**: 1 to 3 per lesson wherever the scene computes a quantity (symbolic form, substituted values with units, result), built from the Lean `Expr` AST, with `leanDefault`/`leanExamples` for the Lean-JS agreement test.
- Follow the authoring rules of 00c section J and the pattern of the K-section retrofits. Lean checks L-STATE, L-GUIDE, L-MARK, L-FORM, L-UNIT, L-MAGIC, L-EVAL and L-TXT apply from the first wave lesson.
- Tests: `tests/sim/guide.test.mjs` and `tests/sim/formula-agreement.test.mjs` run through `npm test`. Acceptance for each lesson adds: `node --test tests/sim/guide.test.mjs tests/sim/formula-agreement.test.mjs`.
- A scene with no numeric controls still gets guided steps; goals then use the buttons or toggles.
- Wording: adult tone, no textbook, grade or SGK words (see the owner rules above); the guidelines are `docs/lesson-guidelines.md` (delivered by 00e; until then use `docs-lesson-guidelines.draft.md` in this folder).
- The coordinator may append a "Guided steps" table per wave SOW. Until a lesson has `scene.state`, `guide` and `formulas` it stays valid during the waves, but the release check (`lake exe export --release`) requires them.
- Order: 00c is merged before wave 1; 00d (playground) and 00e (UX polish and docs) run in parallel after 00c and do not block the waves.
