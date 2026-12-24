# Implementer brief: write lesson text

You fill Lean lesson stubs in your own git worktree. The interactive models already exist. You write only the bilingual text and the quiz line.

## Read first, in this order
1. `Knowledge/Data/Lessons/KhiQuyen.lean`: the exact shape, tone and depth to match. Also skim `Knowledge/Data/Lessons/NangLuong.lean` for `quantity`, `sources` and `table`.
2. For each of your lessons: its SOW in `.claude/work/knowledge-site/` (find it with `grep -l '^## Lesson.*<slug>' .claude/work/knowledge-site/sow-r3-*.md`). Use its fact table, core ideas, sections, confusions and self-check.
3. `web/static/assets/scenes/<slug>.js`: the formula, slider range and what the 3D shows.

**Ignore in the SOW:** Sim, Test, Scene, Labels, Acceptance, "Files you own", `guide`, `formulas`. **This brief wins** over the SOW.

## Files you may write
- `Knowledge/Data/Lessons/<Module>.lean` for your lessons
- `practice-C.mjs` in the worktree root: `export default { '<slug>': [true|false, { vi: '…', en: '…' }], … }`, one self-contained true/false statement per lesson in the style of `scripts/practice.mjs`. Do not repeat a self-check question. Mix true and false.
Nothing else. No commits, no pushes.

## Content rules
- Facts: take every row of the SOW fact table, with its id, concept, quantity and sources. Never invent a fact, number or source. Declare source helpers such as `private def ly (lop : Nat) : Source := { subject := .ly, lop }`; for `lyB`/`hoaB`/`sinhB`/`ext` copy the shape in `Knowledge/Data/Concepts.lean` or the SOW. `lesson.concepts` must equal the list in `lessonConcepts` (`Knowledge/Data/Plan.lean`).
- If a SOW fact looks wrong to you, keep the correct science in the prose, and list it in your report. In particular: bond breaking costs energy, so write that ATP *hydrolysis* releases energy, never that energy sits "in the bond".
- The first or second section must explain the model's formula in LaTeX, name every symbol with its unit, state the model's assumptions, and work through the example in the table below with the same number.
- 3 to 5 `core` items, 3 to 5 sections, 2 to 3 `confusions`, 2 to 3 `selfCheck` with worked answers. About the same length as `KhiQuyen.lean`.
- Every number and formula in prose goes in `$…$` LaTeX, with decimal point `.` in both languages as in `KhiQuyen.lean`. Inside Lean strings every backslash is doubled: `\\mathrm{kg}`. Units: `25\\,\\mathrm{cm}`. Percent: `21\\%`. Chemical formulas: `$\\mathrm{H_2O}$`. `{q:fact-id}` is optional; when used it must appear in both languages and never inside `$…$`.
- `description` has no LaTeX and is 40 to 155 characters per language (count them). `scene.alt` is at most 140 characters.
- Vietnamese is natural and warm, for adults; open `lead` with a concrete everyday question. Vietnamese terms follow the SOW (hiđro, oxi, prôtêin, axit). English is a faithful natural translation, not word for word.
- Never write: sách giáo khoa, SGK, lớp 8, textbook, grade, "phần mở rộng", Claude, AI. Do not call the reader a student. No emoji.
- Links `[text](lesson:<slug>)`: at most two per lesson, only to slugs listed in `Knowledge/Data/Plan.lean`, never inside `core`.
- `scene`: `data := []`, no `facts`, exactly two labels: `first` and `result` with the texts in the table. `alt`/`altLong` describe the 3D plus the graph; `caption` tells the reader what to drag, gives the formula and the worked example, and says what is simplified.

## Prove it
From your worktree:
```
export PATH="$HOME/.elan/bin:$PATH"
lake build && lake exe export --release && node scripts/render.mjs
```
All three must succeed (`render.mjs` rejects bad LaTeX). Then recompute every number you wrote in worked examples and self-checks with `node -e`, and fix any mismatch. Commands finish in about a minute; run them after each lesson or two, not only at the end.

## Report (short)
Lessons done; tail of the three commands; every SOW fact you doubt or changed; anything not done.

## Your lessons
| slug | `first` (vi / en) | `result` (vi / en) | example | model |
|---|---|---|---|---|
| `phan-tu-cua-su-song` | n | M (g/mol) | 2 → 342 | n glucose units joined by removing n − 1 waters: M = 180n − 18(n − 1) = 162n + 18. n is a whole number; n = 2 is maltose |
| `van-chuyen-qua-mang` | NaCl (%) | V/V₀ (%) | 1.8 → 70 | red cell volume V/V₀ = 40 + 60·0.9/c: 40 % of the volume is assumed not to respond to osmosis. Simplified; below about 0.5 % real cells begin to burst, so the slider starts at 0.6 % |
| `enzim-va-atp` | [S] (mM) | v / Vmax (%) | 2 → 50 | Michaelis–Menten v = Vmax[S]/(Km + [S]) with an illustrative Km = 2 mM |
| `quang-hop` | I (µmol·m⁻²·s⁻¹) | A (µmol·m⁻²·s⁻¹) | 200 → 13 | net photosynthesis A = 30I/(I + 200) − 2; illustrative parameters; light compensation point near I = 14.3; at I = 0 the leaf only respires (−2) |
| `ho-hap-te-bao` | Hiếu khí (%) / Aerobic (%) | ATP / glucôzơ / ATP / glucose | 50 → 16.5 | share p of glucose fully respired, the rest fermented: ATP = 2 + 29p/100, using 31 ATP aerobic and 2 ATP by fermentation. Mention the older figure 38 is a theoretical maximum |
| `phan-bao` | n | Số tế bào / Cells | 5 → 32 | 2ⁿ cells after n rounds of mitosis from one cell, no cell death. n is a whole number |
| `gen-protein-va-dot-bien` | n (bazơ) / n (bases) | Axit amin / Amino acids | 30 → 9 | coding mRNA of n bases from the start codon: floor(n/3) − 1, assuming the last complete codon is the stop codon |

A label cell with one text means the same text in both languages.
