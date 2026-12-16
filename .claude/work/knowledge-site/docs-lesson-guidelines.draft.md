# Lesson guidelines

How to write a lesson for Basic Science (https://knowledge.solo.engineer). A lesson is **data in Lean 4 plus one scene module**; the site is generated from it. Read `CONTRIBUTING.md` first for the workflow and `docs/design-guidelines.md` for the look.

## 1. Who we write for

Adults and curious people of every age who want to understand how things work. Not children, not exam candidates. Plain, calm, precise; respect the reader's intelligence and time. Explain every term the first time it appears, explain the **why**, and name the common confusion out loud.

Hard rules for everything a reader can see:
- **Never mention school books or grades**: no "SGK", "sách giáo khoa", "textbook", "lớp 9", "grade 9", "curriculum". The build fails on these words. The `Source` records in Lean are internal provenance (they decide what we may claim) and are never shown.
- No emoji, no exclamation marks in instructions, no praise adjectives ("tuyệt vời", "amazing"), no cute narration, no mascots.
- No exam language ("ghi nhớ để thi", "you must memorise").

## 2. Languages

Vietnamese is written first, with standard Vietnamese science terms (hiđro, oxi, nơtron, lớp electron, dãy hoạt động hóa học). English is a faithful translation: same meaning, same numbers, same markers, standard English terms. Every human-readable string is a `{vi, en}` pair and the build fails if one side is empty. Language-neutral strings (formulas such as `H₂O`, symbols) use `Text.both`. Mnemonics are Vietnamese only. Numbers are formatted by the site: decimal comma in Vietnamese, decimal point in English, never typed by hand when a fact exists (use markers, section 5). Use the same unit strings in both languages.

## 3. Shape of a lesson

| part | rule |
|---|---|
| `description` | 40 to 155 characters per language; says what the reader will understand |
| `lead` | one or two sentences that make the reader curious; no jargon |
| `core` | 3 to 5 key ideas, one sentence each |
| `sections` | headings plus short paragraphs, bullets or one table; 150 to 450 words per lesson body is typical; paragraphs of at most four sentences |
| `confusions` ("Dễ nhầm") | at least one real, common mix-up, stated and corrected |
| `selfCheck` ("Tự kiểm tra") | 2 or 3 friendly questions with answers; no trick questions |
| `scene` | alt (at most 140 characters), long alt, caption, labels, datasets, facts, state (section 6) |
| `guide` | 3 to 5 guided steps (section 7) |
| `formulas` | 0 to 3 live formulas (section 8) |

Reading time shown on cards is computed from the text; keep a lesson to about 5 minutes of reading. Link to other lessons only when they are already written (`[label](lesson:<slug>)`); a link to a stub breaks the build.

## 4. Sources and honesty

Every fact has at least one source (`ly`, `hoa`, `sinh`, `dia` helpers; `ext` with a full citation for material beyond the school curriculum, marked in the text once: "Phần mở rộng"). Never invent a number, a source or a chapter. If you are not sure, say so in the report and soften or drop the claim. Where a modern value and a classical value differ (for example respiration yields), state both and say which the lesson uses. Facts that are simplifications say so ("giá trị đại diện", "gần đúng với biên độ nhỏ").

## 5. Facts and numbers

- A fact is `{ id, concept, statement, quantity?, sources }`. Ids are `<prefix>-<name>` with the prefix given in your scope of work; ids are globally unique.
- A quantity is exact: `mantissa × 10^exp10` with a unit string (SI where possible). No floating point in Lean.
- In prose write `{q:fact-id}` for every number that has a fact; the renderer prints the formatted value with its unit in each language. A number without a fact must be a plain consequence of facts and shown as such.
- A fact used by a scene is listed in `scene.facts`; constants never appear as literals in scene code or in formulas.

## 6. The scene

One module `web/static/assets/scenes/<slug>.js` exporting `mount(ctx)`, one pure simulation module in `sim/` with a node test that reads numbers from the Lean export.
- It illustrates the concept; it is not decoration. 3D is for what cannot be seen in a diagram: structure, motion, scale.
- Numbers come from `ctx.fact(id)` and `ctx.data.<dataset>`; every visible string comes from `ctx.t(key)` (Lean labels). At least two user controls.
- Every control has a `key` and is declared in Lean `scene.state` (slider range and step, choice options, default); every number worth reading (R, I, pH) is exposed with `ctx.expose(key)` and declared as a readout. Keys are short and camelCase (`len`, `mat`, `angle`).
- The default state must be the clearest first picture. Labels: at most 28 characters, unit in the unit field, no parentheses.
- Look rules: no lights, no background (the runner owns them), plastic materials from `ctx.plastic`, outlines on one to three hero objects, palette roles only, instancing for repeated meshes. The content fills about 70 percent of the canvas (use `ctx.fit`).
- `update(0, t)` must draw a correct pose (reduced motion draws one static frame); animate from `t`, never by accumulating.
- The caption says what is exact (computed from the facts) and what is illustrative (sizes, colours, speed of the animation).
- The page must work if WebGL fails (alt texts and the guided steps still read).

## 7. Guided exploration ("Khám phá có hướng dẫn")

3 to 5 steps stored in Lean. Each step: a short instruction, an optional prediction (2 to 4 choices, exactly one correct), a machine-checked goal on the scene state, and an explanation of why with numbers.
1. Step 1 is the easiest and most visible; the last step corrects a mix-up listed in `confusions`.
2. At least one prediction per lesson, and about half of the steps. Wrong choices mirror real misconceptions, never silly ones. The question names the settings, never the result.
3. The goal talks about state, not clicks: `F = 20 && m = 2 && fric = 'none'`. It must be **false** at the default state and reachable through the controls only. Time-dependent goals are marked `timed` and must hold at t = 2 s (reduced motion).
4. Allowed goal syntax: comparisons `> >= < <= = !=` of declared keys with numbers or `'strings'`, `&&`, `||`, `!`, parentheses, `near(key, target, tolerance)`. Anything else is rejected.
5. `witness` lists the control settings that satisfy the goal; the tests and the "Cho tôi xem" button use it.
6. The explanation says the cause, then the numbers, with `{q:fact}` or `{r:formula}` markers (`{r:...}` is the result of a lesson formula at the step's witness state). One to three sentences.
7. Instruction: one sentence naming the control labels exactly and the values to set.

Example (Vietnamese): instruction "Đặt F = 20 N, giữ m = 2 kg, tắt ma sát." question "Lực kéo tăng từ 10 N lên 20 N. Gia tốc của xe sẽ…" choices "Không đổi" / "Tăng gấp đôi" (correct) / "Tăng gấp bốn"; why "Gia tốc a = F / m = {r:f-gia-toc}. Lực tăng gấp đôi thì gia tốc tăng gấp đôi."

## 8. Formulas

Only for quantities the scene computes or shows. 1 to 3 per lesson. A formula is a small expression tree in Lean (`+ − × ÷`, powers, `sqrt`, `log10`, `sind`, `cosd`, `asind`, `max`, `min`). The site prints the symbolic form from the tree, substitutes the live numbers with units, and shows the result; Lean evaluates the same tree at export, so the numbers in the text agree with the formula. Variables come from facts, from slider values, from a choice (a different fact per option) or from earlier formulas. Rules:
- Constants are facts; literals are limited to small integers, powers of ten (for unit conversion), 0.5 and π.
- Declare `sceneKey` when the scene shows the same quantity; the check compares them.
- Approximations go in `note` ("chỉ chính xác với biên độ nhỏ").
- Show SI units unless the data uses another (`°`, `mol/L`).

## 9. Accessibility of content

- Alt text says what the picture shows and what changes with the controls; the long alt describes it without sight.
- Steps and instructions must make sense without seeing the canvas ("bóng đèn sáng yếu đi").
- Headings in order, tables with captions and headers, links with meaning ("xem bài Dòng điện", not "bấm vào đây").
- Contrast, focus and motion are handled by the shared components; do not add colours or animations in lesson code.

## 10. Before you submit

```
lake build
lake exe export            # use --release when every lesson is written
node scripts/render.mjs
npm test
node scripts/check.mjs --only <your-slug>
```
Look at the screenshots of your lesson at 1280 and 390 wide, light and dark: the 3D is non-blank and fills the canvas, labels do not overlap, every step can be completed, formulas update. Re-read the English side as a native reader would. Never commit secrets; never print environment variables.
