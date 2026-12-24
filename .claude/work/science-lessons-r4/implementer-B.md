# Implementer brief: write lesson text

You fill Lean lesson stubs in your own git worktree. The interactive models already exist. You write only the bilingual text and the quiz line.

## Read first, in this order
1. `Knowledge/Data/Lessons/KhiQuyen.lean`: the exact shape, tone and depth to match. Also skim `Knowledge/Data/Lessons/NangLuong.lean` for `quantity`, `sources` and `table`.
2. For each of your lessons: its SOW in `.claude/work/knowledge-site/` (find it with `grep -l '^## Lesson.*<slug>' .claude/work/knowledge-site/sow-r3-*.md`). Use its fact table, core ideas, sections, confusions and self-check.
3. `web/static/assets/scenes/<slug>.js`: the formula, slider range and what the 3D shows.

**Ignore in the SOW:** Sim, Test, Scene, Labels, Acceptance, "Files you own", `guide`, `formulas`. **This brief wins** over the SOW.

## Files you may write
- `Knowledge/Data/Lessons/<Module>.lean` for your lessons
- `practice-B.mjs` in the worktree root: `export default { '<slug>': [true|false, { vi: '…', en: '…' }], … }`, one self-contained true/false statement per lesson in the style of `scripts/practice.mjs`. Do not repeat a self-check question. Mix true and false.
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
| `phan-ung-hoa-hoc` | m(Mg) (g) | m(MgO) (g) | 24 → 40 | 2Mg + O₂ → 2MgO with plenty of oxygen: m(MgO) = m(Mg)·40/24 (Mg = 24, O = 16); 16 g of oxygen is taken in |
| `mol-va-tinh-toan-hoa-hoc` | n(H₂) (mol) | n(H₂O) (mol) | 3 → 2 | 2H₂ + O₂ → 2H₂O with 1 mol of O₂: n(H₂O) = min(n(H₂), 2); 1 mol of H₂ is left over |
| `oxi-khong-khi-su-chay` | V(CH₄) (L) | V(kk) (L) / V(air) (L) | 2.1 → 20 | CH₄ + 2O₂ → CO₂ + 2H₂O, same temperature and pressure, air 21 % oxygen: V(air) = 2V/0.21 |
| `nuoc-va-dung-dich` | m(NaCl) (g) | C (%) | 25 → 20 | C% = 100m/(m + 100), 100 g of water at 20 °C, slider stops at saturation 36 g |
| `hidrocacbon-va-nhien-lieu` | n | kg CO₂ / kg | 1 → 2.75 | complete combustion of alkane CₙH₂ₙ₊₂: 44n/(14n + 2) kg CO₂ per kg fuel. n is a whole number |
| `toc-do-phan-ung-va-can-bang` | t (°C) | v / v₂₀ | 50 → 8 | rule of thumb: rate doubles every 10 °C, v/v₂₀ = 2^((t−20)/10). Say clearly it is approximate and depends on activation energy. Equilibrium is covered in the text |
| `oxi-hoa-khu-va-pin-dien` | t (phút) / t (min) | m(Cu) (g) | 96.5 → 3.81 | electroplating copper at I = 2 A: m = M·I·t/(nF), M = 63.5, n = 2, F = 96500 C/mol, t in seconds. Galvanic cells are covered in the text |
| `ancol-axit-este` | Độ rượu (%) / ABV (%) | m(C₂H₅OH) (g) | 40 → 31.56 | ethanol in 100 mL of drink: m = 0.789·p (density 0.789 g/mL). Be neutral; one plain sentence that no amount of alcohol is good for health is enough, without new numbers |
| `polime-va-vat-lieu` | n (nghìn) / n (thousand) | M (kg/mol) | 10 → 280 | polyethylene unit 28 g/mol: M = 28n g/mol, so with n in thousands M is 28n kg/mol |

A label cell with one text means the same text in both languages.
