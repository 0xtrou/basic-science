# Implementer brief: write lesson text

You fill Lean lesson stubs in your own git worktree. The interactive models already exist. You write only the bilingual text and the quiz line.

## Read first, in this order
1. `Knowledge/Data/Lessons/KhiQuyen.lean`: the exact shape, tone and depth to match. Also skim `Knowledge/Data/Lessons/NangLuong.lean` for `quantity`, `sources` and `table`.
2. For each of your lessons: its SOW in `.claude/work/knowledge-site/` (find it with `grep -l '^## Lesson.*<slug>' .claude/work/knowledge-site/sow-r3-*.md`). Use its fact table, core ideas, sections, confusions and self-check.
3. `web/static/assets/scenes/<slug>.js`: the formula, slider range and what the 3D shows.

**Ignore in the SOW:** Sim, Test, Scene, Labels, Acceptance, "Files you own", `guide`, `formulas`. **This brief wins** over the SOW.

## Files you may write
- `Knowledge/Data/Lessons/<Module>.lean` for your lessons
- `practice-A.mjs` in the worktree root: `export default { '<slug>': [true|false, { vi: '…', en: '…' }], … }`, one self-contained true/false statement per lesson in the style of `scripts/practice.mjs`. Do not repeat a self-check question. Mix true and false.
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
| `ap-suat-va-luc-day` | h (m) | p (kPa) | 10 → 199.325 | p = p₀ + ρgh, p₀ = 101.325 kPa, ρ = 1000 kg/m³, g = 9.8 m/s², water at rest. Buoyancy is covered in the text |
| `nhiet-va-nhiet-do` | Q (kJ) | t (°C) | 565 → 50 | heating 1 kg of ice from −10 °C at 1 atm: c_ice 2.1, c_water 4.2 kJ/(kg·K), melting 334 kJ/kg (21 to 355 kJ flat at 0 °C), boiling starts at 775 kJ, all steam at 3035 kJ (beyond the slider). No heat loss |
| `mach-dien-noi-tiep-song-song` | R₂ (Ω) | R∥ (Ω) | 30 → 20 | R₁ = 60 Ω in parallel with R₂: R = R₁R₂/(R₁+R₂). In series the same pair gives 90 Ω |
| `thau-kinh-va-mat` | d (cm) | d′ (cm) | 30 → 15 | converging thin lens f = 10 cm: d′ = fd/(d − f), slider 12 to 60 cm so the image is always real |
| `song-va-am-thanh` | f (Hz) | λ (m) | 340 → 1 | λ = v/f with v = 340 m/s in air |
| `chat-khi-va-nhiet-dong-luc` | V (L) | p (kPa) | 25 → 99.77 | 1 mol of ideal gas at T = 300 K: p = nRT/V, R = 8.314 J/(mol·K); note 1 J/L = 1 kPa |
| `song-dien-tu-va-quang-pho` | λ (nm) | f (THz) | 500 → 599.58 | f = c/λ, visible band 380 to 760 nm, vacuum |
| `hat-nhan-va-phong-xa` | t / T½ | N/N₀ (%) | 3 → 12.5 | N/N₀ = 100·(1/2)^(t/T½) |

A label cell with one text means the same text in both languages.
