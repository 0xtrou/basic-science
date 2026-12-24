# Implementer brief: write lesson text

Work in your own git worktree. The models, registry and sources already exist. You write only the bilingual text and three small extras.

## Read first
1. `Knowledge/Data/Lessons/ApSuatVaLucDay.lean`: the exact shape, tone and depth to match.
2. `Knowledge/Data/Lessons/KhiQuyen.lean`: a second example, for tone.
3. For each of your lessons, `web/static/assets/scenes/<slug>.js`: formula, slider range, and `key`, which says what the 3D shows.
4. Your lesson sheet (`implementer-<letter>.md`, beside this file). It gives every fact, number and source.

## Files you may write
- `Knowledge/Data/Lessons/<Module>.lean`, one per lesson. They exist as stubs; replace the whole file.
- `practice-<letter>.mjs` in the worktree root: `export default { '<slug>': [true|false, { vi: '…', en: '…' }], … }`, one self-contained true/false statement per lesson in the style of `scripts/practice.mjs`. Do not repeat a self-check question. Mix true and false, and recompute each statement to be sure of its truth value.
- `images-<letter>.md` in the worktree root: per lesson `## <slug>` and 2 or 3 English sentences describing one still illustration for the lesson (objects, arrangement, what it makes clear). No text or numbers inside the image, no real people, accurate science.
Nothing else. No commits, no pushes. Report a refused command instead of retrying it.

## Facts
- Write one `Fact` per row of the sheet, keeping its id, its quantity `⟨mantissa, exp10, "unit"⟩` and its source. `concept` is the lesson's concept id and `concepts := [that id]`. No quantity in the row: omit the field.
- Sources: `ly 10` means `{ subject := .ly, lop := 10 }`; declare a helper such as `private def ly (lop : Nat) : Source := { subject := .ly, lop }`. `ext:…` means `{ subject := .<course>, lop := 0, ext := some "…" }`, copied exactly.
- Never invent a fact, number, study or source. You may use elementary arithmetic on given numbers and commonly known qualitative statements. If something in the sheet looks wrong, write what is correct and say so in your report.

## Text rules
- 3 to 5 `core` items, 3 to 5 `sections`, 2 or 3 `confusions` (from the "Often misremembered" line), 2 or 3 `selfCheck` with worked answers. Cover the "Cover" line. Length about that of `ApSuatVaLucDay.lean`; use a `table` where values are compared.
- The first or second section explains the model's formula in LaTeX, names every symbol with its unit, states the model's assumptions, and works the example with exactly the numbers in the sheet.
- Explain why, not only what. Open `lead` with a concrete everyday question.
- Vietnamese comes first: natural, warm, short sentences, for adults, never a word-for-word copy of English syntax. Older school terms: hiđro, oxi, prôtêin, axit, bazơ, hoocmôn. No filler, no exclamation marks, no emoji, no em dashes. English is a faithful natural translation with the same facts and numbers.
- Every number and formula in prose goes in `$…$`, with a decimal point `.` in both languages and thousands written `10\\,000`. Inside Lean strings every backslash is doubled: `\\mathrm{kg}`. Units `25\\,\\mathrm{cm}`, percent `21\\%`, chemistry `$\\mathrm{H_2O}$`. Vietnamese words do not go inside `$…$`: write `$100$ triệu đồng`.
- `description`: no LaTeX, 40 to 155 characters in each language (count them). `scene.alt`: at most 140 characters each, no LaTeX.
- Never write: sách giáo khoa, SGK, lớp 8 (or any grade), textbook, grade, phần mở rộng, Claude, AI. Do not call the reader a student. Health lessons explain mechanisms and give no treatment advice.
- Links `[text](lesson:<slug>)`: at most two per lesson, only to slugs in `Knowledge/Data/Plan.lean` that are already written or in your own sheet, never inside `core`.
- `scene`: `data := []`, no `facts`, exactly two labels, `first` and `result`, with the texts in the sheet. `alt` and `altLong` describe the 3D (from `key`) plus the graph. `caption` tells the reader what to drag, gives the formula and the worked example, and says what is simplified.

## Prove it
```
export PATH="$HOME/.elan/bin:$PATH"
lake build && lake exe export --release && node scripts/render.mjs
```
All three must succeed. Run them after each lesson or two. Then recompute every number in your worked examples, self-checks and tables with `node -e` and fix any mismatch. Read your Vietnamese once more from top to bottom.

## Report (short)
Lessons done; tail of the three commands; every fact you doubt or changed; anything not done.
