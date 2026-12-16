# SOW R2-08: electricity and magnetism scenes (Ohm with real resistivity, induction, battery/bulb/magnet models)

Lessons 7 and 11. Read `plan-r2.md` sections 4, 6 (rows `dong-dien-va-dien-tro`, `dien-tu`) and 9 first. Models are delivered later by Opus: your scenes must be complete and pass with none of them present.

## Files you own
`Knowledge/Data/Lessons/DongDienVaDienTro.lean`, `Knowledge/Data/Lessons/DienTu.lean`, `web/static/assets/scenes/dong-dien-va-dien-tro.js`, `web/static/assets/scenes/dien-tu.js`, `web/static/assets/sim/wire.js`, `web/static/assets/sim/induction.js`, `tests/sim/wire.test.mjs`, `tests/sim/induction.test.mjs`.

## A. Lean
New facts (bilingual statements, `quantity`, `sources := []` unless sure):
`DongDienVaDienTro.lean`, concept `dien-tro`:
| id | statement vi / en | quantity |
|---|---|---|
| `dt-day-dai` | Dây dẫn trong hình dài 10 m (khi thanh trượt chiều dài ở mức 1). / The wire in the picture is 10 m long (length slider at 1). | `⟨10, 0, "m"⟩` |
| `dt-day-tiet-dien` | Dây dẫn trong hình có tiết diện 0,05 mm² (khi thanh trượt tiết diện ở mức 1). / The wire in the picture has a cross-section of 0.05 mm² (thickness slider at 1). | `⟨5, -2, "mm²"⟩` |

`DienTu.lean`, concept `cam-ung-dien-tu`: id `dtu-so-vong`: `Cuộn dây trong hình có 7 vòng. / The coil in the picture has 7 turns.` `⟨7, 0, ""⟩`.

`scene.facts`: dong-dien `["dt-day-dai", "dt-day-tiet-dien"]`; dien-tu `["dtu-so-vong"]`. `scene.data` of dong-dien already lists `resistivity` (keep).

Captions: delete the sentences "không phải mô phỏng chính xác / not exact". dong-dien vi: `Chọn vật liệu, kéo thanh trượt để đổi U, chiều dài và tiết diện dây. R, I và P tính đúng theo R = ρ·l / S với điện trở suất thật; dây vẽ không theo tỉ lệ và electron vẽ chạy nhanh hơn thật nhiều.` (+ en). dien-tu vi: `Đưa nam châm qua lại hoặc để nó đứng yên, rồi quan sát đèn và đồ thị. Độ lớn suất điện động cảm ứng tính theo sự biến thiên của từ thông qua cuộn dây, ở đơn vị tương đối; đường sức từ chỉ là cách vẽ để hình dung.` (+ en). Labels: dong-dien add `ro-rho` (ρ), `ro-len` (chiều dài / length), `ro-area` (tiết diện / cross-section) readouts; the slider labels `len-label`, `area-label` stay but their units now show real values (see below). dien-tu: add `ro-flux` (Từ thông qua cuộn dây / Flux through the coil, relative), `ro-dir` (Chiều dòng điện / Current direction), `dir-pos`, `dir-neg`, `dir-none` (`+`, `−`: use words, e.g. "chiều thuận" / "forward", "chiều ngược" / "reverse", "không có dòng điện" / "no current"), `lbl-plot` (Suất điện động theo thời gian / EMF over time); keep existing keys.

## B. `assets/sim/wire.js`
```js
export const MM2 = 1e-6;                                  // m² per mm²
export function circuit({ rho, L, A, U }) { const R = (rho * L) / A; const I = U / R; return { R, I, P: U * I }; }   // SI units; U = 0 gives I = 0, P = 0
```
`wire.js` exports only `MM2` and `circuit`.

## C. `assets/sim/induction.js`
Point magnet on the coil axis; flux of a point dipole through a coaxial circular ring of radius `a` at axial distance `z`, in units where μ₀m/2 = 1:
```js
export const flux = (z, a) => (a * a) / (a * a + z * z) ** 1.5;
// dPhi/dz = -3 a² z (a²+z²)^(-5/2); one ring's EMF = -dPhi/dt = 3 a² z vz (a²+z²)^(-5/2)
export function emfRing(z, vz, a) { return (3 * a * a * z * vz) / (a * a + z * z) ** 2.5; }
export function emfCoil({ ringX, a, x, vx }) { return ringX.reduce((s, rx) => s + emfRing(x - rx, vx, a), 0); }    // x = magnet position, rings at ringX
export function fluxCoil({ ringX, a, x }) { return ringX.reduce((s, rx) => s + flux(x - rx, a), 0); }
export function peakEmf({ ringX, a, amp, omega, samples = 2000 }) // max |EMF| over one period of x = amp sin(omega t), by scanning samples
```
Magnet motion in the scene: `x = amp·sin(ω t)`, `vx = amp·ω·cos(ω t)`, `amp = 3` world units (layout constant), `ω = 1.5 × speedSlider` rad/s (time scale of the picture). Ring axial positions `ringX[k] = (k − (N − 1)/2) × 0.25` with `N = ctx.fact('dtu-so-vong').value` (the scene draws N rings), `a = 0.9` (the drawn ring radius).

## D. Tests
`wire.test.mjs` (numbers via `_k.mjs`: `rho` from `dataset('resistivity')`, `L0 = fact('dt-day-dai').value`, `A0 = fact('dt-day-tiet-dien').value * MM2`): `circuit` is consistent (`R·I === U` within 1e-12 relative, `P === U²/R`); doubling `L` doubles `R`; doubling `A` halves `R`; `U = 0` gives `I === 0`; for the five materials at the same `L0, A0` the resistance order equals the order of the dataset (Ag < Cu < Au < Al < Fe); `R` for copper is within 1e-9 relative of `rhoCu·L0/A0`.
`induction.test.mjs`: `flux(z, a) === flux(-z, a)`; `emfRing(0, v, a) === 0`; `emfRing(z, v, a)` changes sign with `z` and is linear in `v` (double `v` doubles it, within 1e-12); the single-ring maximum of `|emfRing(z, 1, a)|` over `z ∈ (0, 2a)` (fine scan, 1e-4 step) is at `z` within 0.01·a of `a/2`; `emfCoil` for a coil of 7 rings symmetric about 0 is zero at `x = 0` and antisymmetric (`emfCoil(x) === -emfCoil(-x)` for equal `vx`); `peakEmf` scales linearly with `omega`; at `vx = 0` the EMF is exactly 0.

## E. Scenes
### dong-dien-va-dien-tro
- `R, I, P` from `circuit({ rho: material.resistivity.value, L: k_len × L0, A: k_area × A0 × MM2, U })`. Sliders: `U` 0 to 12 V step 1 (UI range), length multiplier 1 to 4 and thickness multiplier 1 to 4, but their displayed text shows the real value: the slider's `unit` is ignored, instead give the slider `digits: 0` and set the readouts `ro-len` = `ctx.num(k_len × L0, 0)` + ` m` and `ro-area` = `ctx.num(k_area × A0, 2)` + ` mm²`; keep the slider label text from Lean with the multiplier shown as `×1…×4` (`unit: ' ×'`).
- Readouts: `ro-rho` = `ctx.fmt(material.resistivity)`, `ro-r` Ω (`ctx.sci(R, 3)`), `ro-i` A (`ctx.sci(I, 3)`), `ro-p` W (`ctx.sci(P, 3)`), `ro-len`, `ro-area`. No more `rhoRel` or the factor 2.
- Drawing keeps its release-1 layout (relative geometry: length `2·k_len` units, radius `0.25·√k_area`); the wire colour comes from `COLOR_OF`. Electron drift speed on screen ∝ `I` (visual only, say so in the caption as written above). Lamp glow = `min(1, I / iRef)` with `iRef = 12 / circuit({ rho: minRho, L: L0, A: 4*A0*MM2, U: 1 }).R` (largest current the controls can produce at 12 V for the best conductor, so the indicator never saturates early; compute `minRho` from the dataset).
- Models: `ctx.loadModel('battery')` (height 1.2, bottom at the cell's y) and `ctx.loadModel('bulb')` (height 0.9 at the lamp position); both called at mount. Keep the procedural box and lamp sphere in the scene until the promise gives a non-null group, then `remove` the procedural mesh (dispose its geometry only if you created it as a separate geometry; shared unit geometries are left alone), add the model, `ctx.requestRender()`. With the bulb model present, keep a transparent additive halo sphere (`ctx.plastic('warn', { opacity: glow × 0.6 })` or a `MeshBasicMaterial` with `blending: THREE.AdditiveBlending`) around it as the glow. Wire, `plus` marker and lamp use `ctx.plastic`; outline the battery box, the lamp and the wire ends with `ctx.outline` (not the unit-scaled cylinders: use `ctx.edges` for those if you want an ink line); one `ctx.contactShadow` under the battery and one under the lamp.
- The wire stays semi-transparent so the electrons inside are visible: `ctx.plastic(colour, { opacity: 0.4 })`.

### dien-tu
- Replace `Math.abs(vx) * Math.exp(-(x*x)/2)` with `emfCoil` (section C). Readouts: `ro-induced` = signed EMF divided by `peak1` where `peak1 = peakEmf` at speed factor 1 (so that at speed 1 the peak reads about ±1,0; at 3× it reads about ±3,0; show with `ctx.num(v, 2)`); `ro-flux` = `fluxCoil / fluxCoil(x = 0)`; `ro-dir` shows `dir-pos` / `dir-neg` when `|EMF| > 0.02·peak1`, else `dir-none` (write it only when the key changes; it is a live region). Lamp glow = `min(1, |EMF| / (peak1 × 2))`.
- Add the plot: a `THREE.Line` (ink colour) of EMF over one period at the current speed (120 points), placed lower right of the scene (for example x from 2.4 to 5.2, y centre −2.8, height 1.3), a flat baseline, and a small plastic sphere marker at the current time. Recompute the line when the speed or mode changes (not per frame). Label it with `lbl-plot`.
- Magnet: build two plastic boxes N (`bad`) and S (`electron`) as before and `ctx.loadModel('magnet')` at mount; when it arrives, hide the two boxes (keep the `N`/`S` labels attached to anchor objects that stay) and add the model (height 0.7, long axis along x: if the delivered model is longer in another axis, report it, do not guess). Field lines stay children of the `magnet` group. Coil rings, leads and lamp: `ctx.plastic`; outline the lamp and one `ctx.edges` on the rings is optional.

Both scenes: no lights, no `scene.background`, no hard-coded physical number, `update(0, t)` correct for reduced motion.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node --test tests/sim/wire.test.mjs tests/sim/induction.test.mjs \
  && node scripts/check.mjs --only dong-dien-va-dien-tro,dien-tu
```
Expected `# fail 0`, `CHECK PASSED (6 pages)` (the check prints `data-models` state `fallback` as acceptable while no `.glb` exists). `grep -n 'rhoRel\|DRIFT_PER_AMP\|Math.exp(-(x' web/static/assets/scenes/*.js` prints nothing.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons and scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
