# SOW R2-12: semiconductors and chip model, periodic table and bonds (look port)

Lessons 14, 2 and 3. Read `plan-r2.md` sections 4 and 9 (including the look-port checklist) first. `chip.glb` arrives later from Opus; the scene must be complete without it.

## Files you own
`Knowledge/Data/Lessons/ChatBanDanVaChip.lean`, `Knowledge/Data/Lessons/BangTuanHoan.lean`, `Knowledge/Data/Lessons/LienKetHoaHoc.lean`, `web/static/assets/scenes/chat-ban-dan-va-chip.js`, `web/static/assets/scenes/bang-tuan-hoan.js`, `web/static/assets/scenes/lien-ket-hoa-hoc.js`. No new sim modules and no new tests (nothing here is computed beyond what the datasets already encode).

## A. chat-ban-dan-va-chip
Lean: add labels (both languages) `lbl-package` (con chip nhìn từ ngoài / the chip seen from outside) and `lbl-inside` (bên trong: lõi silic và dây vàng / inside: the silicon die and gold wires); keep every existing key and the caption (it already says "not to scale and not a measured structure", which stays true).
Scene (`build(mode)` rebuilds per mode; keep that structure and the `own()` disposal pattern):
- Modes `pure`, `n`, `p`: unchanged logic (silicon atoms with 4 bonds; phosphorus dopant with one free electron; boron dopant with one hole that hops). Counts come from the doping rule already in the code: one free electron per phosphorus atom, one hole per boron atom; check that the code does not draw more carriers than dopants and say so in your report. Port to the look: atoms `ctx.plastic` (silicon `'silver'`, phosphorus `'cation'`, boron `'anion'`), bonds `ctx.plastic('muted')`, carriers keep emissive plastic (`ctx.plastic(role, { emissive, emissiveIntensity, unique: true })`).
- Mode `chip`: left, `x = -3.4`: the package. Procedural fallback: `BoxGeometry(2.4, 0.5, 2.4)` in `ctx.plastic('ink')`-like dark (use `ctx.plastic(0x2a2a2e)`) with two rows of six pins (existing pin code, scaled) and `ctx.outline`. Right, `x = +2.2`: the cutaway at 0.55 scale (the existing die, base, circuit lines and twelve gold wires, with the gold wires `ctx.plastic('gold', { kind: 'wall' })` instead of `metalness 0.8`). `ctx.loadModel('chip')` is called at mount (not inside `build`, keep the returned group in a variable; add it to the current root when mode is `chip`, remove it when leaving; a model that arrives while mode is not `chip` is just stored). When the model is present it replaces the procedural package (height 1.0, base at y = −0.55). Labels `lbl-package` (on the package) and `lbl-inside` (on the cutaway); keep `lbl-gold`. `ctx.contactShadow` under the package and under the cutaway base.
- Camera for chip mode `[5, 5, 7]` as today; check that both parts are fully inside the frame at 390 px width (the check script's mobile profile), adjust `x` offsets if not.
## B. bang-tuan-hoan
Look port only. Element tiles `ctx.plastic(role)` per kind (the existing `KIND_COLOUR` table), tiles whose colour/opacity changes on highlight use `{ unique: true }` or a private material. `ctx.outline` is too heavy for 18 tiles with text: skip; use `ctx.edges` on each tile only if it reads well. Text sprites/canvas textures: make their ink colour `palette.text` and background transparent or `palette.panel` so they stay readable on both themes. No lesson text change.
## C. lien-ket-hoa-hoc
Look port plus one data fix: replace `const HALF_ANGLE = (52.25 * Math.PI) / 180` by a value computed in `mount` from the Lean fact: `const HALF_ANGLE = (ctx.fact('lk-nuoc-goc').value / 2) * Math.PI / 180;` and add `facts := ["lk-nuoc-goc"]` to the lesson's `scene` (after `data`). Materials whose opacity animates (`ringMat`, `preMat`, `sharedMat`) become `ctx.plastic(role, { opacity: 1, unique: true })` or stay private; atoms `ctx.plastic` (Na `'cation'`, Cl `'anion'`, O `'electron'`, H `'silver'` or what the scene uses now: keep the same role for the same atom).

All scenes: no lights, no `scene.background`, `update(0, t)` right for reduced motion.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node scripts/check.mjs --only chat-ban-dan-va-chip,bang-tuan-hoan,lien-ket-hoa-hoc
```
Expected `CHECK PASSED (8 pages)`. The check's mobile profile (390 px) must pass the non-blank test for the chip scene in `chip` mode: also click the "chip" button in a throwaway Playwright script and take a screenshot at 390×844 to confirm both parts are in frame (report the path). `grep -n '52.25' web/static/assets/scenes/lien-ket-hoa-hoc.js` prints nothing.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons and scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
