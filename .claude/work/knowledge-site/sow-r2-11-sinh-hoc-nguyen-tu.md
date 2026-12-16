# SOW R2-11: DNA geometry, the cell and the atom

Lessons 13, 12 and 1. Read `plan-r2.md` sections 4, 6 (rows `adn-di-truyen`, `nguyen-tu-electron`), 9 and the look-port checklist first.

## Files you own
`Knowledge/Data/Lessons/AdnDiTruyen.lean`, `Knowledge/Data/Lessons/TeBao.lean`, `Knowledge/Data/Lessons/NguyenTuElectron.lean`, `web/static/assets/scenes/adn-di-truyen.js`, `web/static/assets/scenes/te-bao.js`, `web/static/assets/scenes/nguyen-tu-electron.js`, `web/static/assets/sim/dna.js`, `tests/sim/dna.test.mjs`, `tests/sim/atom.test.mjs`.

## A. Lean
`AdnDiTruyen.lean` new facts (concept `adn`, `sources := [{ subject := .sinh, lop := 9 }]`):
| id | statement vi / en | quantity |
|---|---|---|
| `adn-cap-moi-vong` | Mỗi vòng xoắn của ADN có 10 cặp nuclêôtit. / Each turn of the DNA helix has 10 base pairs. | `⟨10, 0, ""⟩` |
| `adn-buoc-xoan` | Mỗi vòng xoắn dài 3,4 nm. / Each turn of the helix is 3.4 nm long. | `⟨34, -1, "nm"⟩` |
| `adn-duong-kinh` | Đường kính của chuỗi xoắn kép là 2 nm. / The double helix is 2 nm wide. | `⟨2, 0, "nm"⟩` |
| `adn-khoang-cach-cap` | Hai cặp nuclêôtit kề nhau cách nhau 0,34 nm. / Neighbouring base pairs are 0.34 nm apart. | `⟨34, -2, "nm"⟩` |
(If the lesson already states these in prose, keep the prose and make the facts agree.) `scene.facts := ["adn-cap-moi-vong", "adn-buoc-xoan", "adn-duong-kinh", "adn-khoang-cach-cap"]`.
Caption: replace "Hình minh họa, không đúng tỉ lệ thật." by `Hình vẽ theo đúng tỉ lệ của ADN dạng B: 10 cặp bazơ mỗi vòng xoắn, bước xoắn 3,4 nm, đường kính 2 nm (hai rãnh được vẽ bằng nhau cho đơn giản; trình tự bazơ chỉ là ví dụ).` / `The helix is drawn to the proportions of B-DNA: 10 base pairs per turn, a 3.4 nm pitch and a 2 nm width (the two grooves are drawn equal to keep it simple; the base sequence is only an example).` and keep the sentence about the slider. New labels (both languages): `ro-hbonds` (Liên kết hiđro còn nối / Hydrogen bonds still joining), `fmt-hb` (`{n}`), `ro-turn` (Một vòng xoắn / One turn), `fmt-turn` (`{n} cặp bazơ, dài {l} nm` / `{n} base pairs, {l} nm long`), `lbl-hbond` (liên kết hiđro: A–T có 2, G–X có 3 / hydrogen bonds: A–T has 2, G–C has 3). Keep every existing key.
`TeBao.lean`: only the caption, no change needed unless it hedges something now false; leave as is (it is a structural illustration; its caption already says "not to scale").
`NguyenTuElectron.lean`: no change (audit only, section D).

## B. `assets/sim/dna.js`
```js
export const PAIR = { A: 'T', T: 'A', G: 'C', C: 'G' };
export const partner = (b) => PAIR[b];
export const hBonds = (b) => (b === 'A' || b === 'T' ? 2 : 3);       // A–T 2, G–C 3
export const complement = (seq) => [...seq].map(partner).join('');
export function geometry({ pairsPerTurn, pitch, diameter, rise, step })
// step = drawn height of one base pair (world units). Returns { twist, radius, turnHeight }:
//   twist = 2π / pairsPerTurn (radians per pair); radius = (diameter / 2) / rise * step (backbone radius in world units);
//   turnHeight = step * pairsPerTurn. (pitch and rise must agree: |pitch - pairsPerTurn*rise| < 1e-9, else throw.)
```
## C. Tests
`dna.test.mjs` (facts via `_k.mjs`): `partner(partner(b)) === b` for A, T, G, C; `complement('ATGC') === 'TACG'`; `hBonds('A') + hBonds('T') === 4`, `hBonds('G') + hBonds('C') === 6`; `geometry({ pairsPerTurn: fact('adn-cap-moi-vong').value, pitch: fact('adn-buoc-xoan').value, diameter: fact('adn-duong-kinh').value, rise: fact('adn-khoang-cach-cap').value, step: 0.4 })` gives `twist` within 1e-12 of `2π/10`, `turnHeight` within 1e-12 of `4`, `radius` within 1e-9 of `(2/2)/0.34*0.4` and 20 base pairs make exactly 2 turns (`20 * twist` within 1e-12 of `4π`); a geometry call with `pitch` 3.0 throws.
`atom.test.mjs` (dataset `elements`): for every element `shells.reduce(+) === z`, `massNumber - z >= 0`, shell capacities respect `[2, 8, 8]`; a helper written in the test (not a module) computes the ion charge `z − electrons` and checks Na (z 11) with 10 electrons is +1 and Cl (z 17) with 18 is −1; neutron count of Na is 12 and of H is 0.

## D. Scenes
### adn-di-truyen
- Use `geometry` with the facts and `STEP = 0.4` (layout constant) for the twist, backbone radius `rk0` and the 10-per-turn count; delete `TWIST = (2π·2.5)/N`. Base radius `rb0 = rk0 − 0.6` (bases sit inside the backbone); when unzipping, `rb = rb0 + 0.7·sep` as now. The second strand stays at `+π` (stated in the caption).
- Pairing and complements through `partner`/`complement` from `dna.js`; `COLOUR` map unchanged.
- Hydrogen bonds: a `LineSegments` `hbonds` with, per pair, `hBonds(base)` short parallel segments between the two bases (offsets along the helix axis of ±0.04 for 2 bonds, −0.07/0/+0.07 for 3, ink colour via `palette.muted`), visible only while that pair is not separated (`sep < 0.5`) and view is `all`. Add the readout `ro-hbonds` = total bonds of the pairs not yet separated (`fmt-hb`), `ro-turn` = `fmt-turn` with `n` and `l` from the facts (`ctx.num(l, 1)`), and a label `lbl-hbond` attached to the middle pair.
- Look: bases `ctx.plastic(colour)` (ghost bases with `{ opacity: 0.55 }`), backbone beads `ctx.plastic('silver')`; outline the bases (40 meshes, acceptable) with `ctx.outline` thickness 0.02. No contact shadow (floating helix).
### te-bao
Look port only (checklist). Parts whose colour/opacity the scene changes on selection get `{ unique: true }`; membranes and walls translucent via `opacity`. Hero objects to outline: nucleus, one mitochondrion mesh type (not instanced). Keep fixed positions and part logic unchanged.
### nguyen-tu-electron
Look port plus audit: protons = `el.z`, neutrons = `el.massNumber − el.z`, electrons per shell from the dataset configuration filled in order with the capacities (verify the scene reads the capacities from a local constant that matches the dataset rule 2, 8, 8 and say so in a comment, or derive them from the elements dataset if you can do it in under 10 lines), ion charge `z − electrons`. No outlines (too many small meshes). Electrons `ctx.plastic('electron')`, protons `ctx.plastic('proton')`, neutrons `ctx.plastic('neutron')` (private `unique` materials are fine because `dispose()` already disposes them; keep that code correct).

All three: no lights, no `scene.background`, `update(0, t)` right for reduced motion.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node --test tests/sim/dna.test.mjs tests/sim/atom.test.mjs \
  && node scripts/check.mjs --only adn-di-truyen,te-bao,nguyen-tu-electron
```
Expected `# fail 0`, `CHECK PASSED (8 pages)`. `grep -n 'TWIST = \|2.5)' web/static/assets/scenes/adn-di-truyen.js` prints nothing.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons and scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
