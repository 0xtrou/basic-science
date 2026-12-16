# SOW R2-10: conductive metals and the reactivity series (relative drift, rule-driven reactions, gold bar and beaker models)

Lessons 4 and 9. Read `plan-r2.md` sections 4, 6 (rows `kim-loai-dan-dien-va-chat-tro`, `day-hoat-dong-hoa-hoc`) and 9 first. The `.glb` files arrive later from Opus: scenes must be complete without them.

## Files you own
`Knowledge/Data/Lessons/KimLoaiDanDienVaChatTro.lean`, `Knowledge/Data/Lessons/DayHoatDongHoaHoc.lean`, `web/static/assets/scenes/kim-loai-dan-dien-va-chat-tro.js`, `web/static/assets/scenes/day-hoat-dong-hoa-hoc.js`, `web/static/assets/sim/conduction.js`, `web/static/assets/sim/series.js`, `tests/sim/conduction.test.mjs`, `tests/sim/series.test.mjs`.

## A. Lean (no new numeric facts: both scenes use datasets)
- `KimLoaiDanDienVaChatTro.lean`: rewrite `scene.caption` (vi and en) to say: choose a material and drag the voltage; blue electrons drifting faster means a lower resistivity; argon has no free electrons. Then the honest note: `Tốc độ trôi trong hình là tương đối, tỉ lệ nghịch với điện trở suất (coi như mọi kim loại có cùng số electron tự do); tốc độ thật còn phụ thuộc số electron tự do của từng kim loại và nhỏ hơn nhiều so với hình vẽ.` / `The drift speed shown is relative, inversely proportional to resistivity (as if every metal had the same number of free electrons); the real speed also depends on each metal's free-electron density and is far smaller than drawn.` Remove "the speeds are not measured". New labels (both languages): `ro-drift` (Tốc độ trôi tương đối so với đồng / Drift speed relative to copper), `fmt-pct` (`{v} %`), `lbl-sample` (mẫu kim loại / metal sample). Keep every existing key.
- `DayHoatDongHoaHoc.lean`: caption: delete `Hình chỉ minh họa.` / `The picture is illustrative.`; add `Phản ứng xảy ra hay không do vị trí trong dãy quyết định; màu dung dịch và lớp kim loại bám vào chỉ mang tính minh họa.` / `Whether a reaction happens is decided by the position in the series; the colours of the solutions and the metal coating are illustrative.` `scene.data` unchanged.

## B. `assets/sim/conduction.js`
```js
export const relativeDrift = (rho, rhoRef) => rhoRef / rho;          // equal U, equal wire, equal electron density (stated assumption)
export const driftSpeed = ({ rho, rhoRef, U, k = 1 }) => k * U * relativeDrift(rho, rhoRef);   // k = scene time scale
export function byConductivity(materials) { return [...materials].sort((a, b) => a.resistivity.value - b.resistivity.value).map((m) => m.key); }
```
## C. `assets/sim/series.js`
```js
export function reacts(series, metalSymbol, ionSymbol)   // series: ctx.data.activitySeries (strongest first); true when metal index < ion index (ion may be 'H'); false when same or either missing
export function reactionFor(reactions, metalSymbol, solutionKey)   // the equation string or null
```
## D. Tests
`conduction.test.mjs` (`dataset('resistivity')`): `relativeDrift` of copper is exactly 1; `byConductivity` returns the dataset order `['ag','cu','au','al','fe']` AND equals the order sorted by descending `relativeDrift`; iron's relative drift equals `rhoCu / rhoFe` within 1e-12 and is below 0.2; `driftSpeed` is linear in `U` (double `U` doubles it) and zero at `U = 0`; every `relativeDrift` of a metal other than copper differs from 1.
`series.test.mjs` (`dataset('activitySeries')`, `dataset('solutions')`, `dataset('reactions')`): for every testable metal and every solution, `reacts(series, metal.symbol, solution.ion)` is true exactly when `reactionFor(reactions, metal.symbol, solution.key) !== null`; `reacts(series, 'Cu', 'H') === false`; `reacts(series, 'Fe', 'Fe') === false`; `reacts(series, 'Au', 'Ag') === false`; `reacts(series, 'Zn', 'Cu') === true`.

## E. Scenes
### kim-loai-dan-dien-va-chat-tro
- Replace `0.12 * volt / (ρ/1e-8)` by `driftSpeed({ rho: m.resistivity.value, rhoRef: cu.resistivity.value, U: volt, k: K_TIME })` where `K_TIME = 0.12` is a local layout constant (comment: "time scale of the picture"). `cu` = dataset entry `cu`. The lamp warms with `clamp01(relative drift × volt / 10)`.
- Readouts: `ro-rho` (existing), `ro-drift` = `ctx.num(relativeDrift × 100, 0)` with `fmt-pct`, `ro-free`, `ro-note` (existing). In argon mode `ro-drift` shows `0` with `fmt-pct`.
- Gold bar: `ctx.loadModel('gold-bar')` at mount. Procedural fallback: a rounded plastic box (`BoxGeometry(1.4, 0.45, 0.8)`) in the sample's colour. Place the sample below the lattice at `(-3.4, -2.7, 0)` with its base at y = −3; model height 0.9. Label it with `lbl-sample`. In mode `au` the model keeps its textured materials; in other metal modes replace every mesh material by `ctx.plastic(P[COLOR_KEY[mat]])` (remember the original materials per mesh in a `Map` and restore them for `au`); in argon mode the sample is hidden. Add one `ctx.contactShadow` under it.
- Look: lattice ions `ctx.plastic(0xffffff)` coloured per instance (as now, via `setColorAt`); electrons `ctx.plastic('electron')`; argon atoms `ctx.plastic('anion')`; the `+`/`−` markers and the indicator lamp `ctx.plastic`. Outline the two markers and the lamp (`ctx.outline`), not the instanced meshes.
### day-hoat-dong-hoa-hoc
- Use `reacts` and `reactionFor` from `series.js` in `rebuild()` instead of the inline rule and `find`.
- The series row of spheres: `ctx.plastic(colourOf(symbol))` with `ctx.outline` on each (11 meshes, fine).
- Beaker: keep the wire cylinder as the fallback (`ctx.edges`-style lines in `palette.ink`: replace the `MeshBasicMaterial wireframe` by `LineSegments(EdgesGeometry(cylinder))` with `ctx.palette.ink`); `ctx.loadModel('beaker')` at mount; when it arrives: height 2.6, base at the beaker base, materials made see-through (`m.transparent = true; m.opacity = 0.35; m.depthWrite = false`), remove the wire lines, `ctx.requestRender()`. Strip and deposits `ctx.plastic`; bubbles stay unlit.
- `ctx.sound.success()` when a user change makes `react` turn from false to true (not on the first draw).
- Remove all `AmbientLight`/`DirectionalLight` lines that may still exist (SOW-04 removed them mechanically; confirm).

Both scenes: no `scene.background`, no hard-coded language, no hard-coded physical number, `update(0, t)` right for reduced motion.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node --test tests/sim/conduction.test.mjs tests/sim/series.test.mjs \
  && node scripts/check.mjs --only kim-loai-dan-dien-va-chat-tro,day-hoat-dong-hoa-hoc
```
Expected `# fail 0`, `CHECK PASSED (6 pages)`. `grep -n '1e-8\|0.12 \*' web/static/assets/scenes/kim-loai-dan-dien-va-chat-tro.js` shows only the `K_TIME` line.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons and scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
