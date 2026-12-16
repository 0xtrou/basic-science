# SOW R2-09: refraction and acid-base scenes, exact

Lessons 10 and 8. Read `plan-r2.md` sections 4, 6 (rows `anh-sang-khuc-xa`, `axit-bazo-muoi`) and 9 first. The beaker model is delivered later by Opus: the scene must be complete without it.

## Files you own
`Knowledge/Data/Lessons/AnhSangKhucXa.lean`, `Knowledge/Data/Lessons/AxitBazoMuoi.lean`, `web/static/assets/scenes/anh-sang-khuc-xa.js`, `web/static/assets/scenes/axit-bazo-muoi.js`, `web/static/assets/sim/optics.js`, `web/static/assets/sim/acidbase.js`, `tests/sim/optics.test.mjs`, `tests/sim/acidbase.test.mjs`.

## A. Lean
New facts (bilingual; `quantity`; `sources := []` unless sure):
`AnhSangKhucXa.lean`, concept `khuc-xa`: `kx-van-toc-as`: `Tốc độ ánh sáng trong chân không là khoảng 3 × 10⁸ m/s. / The speed of light in vacuum is about 3 × 10⁸ m/s.` `⟨3, 8, "m/s"⟩`. `scene.facts := ["kx-van-toc-as"]`. (`media` dataset stays in `data`.)
`AxitBazoMuoi.lean`, concept `thang-ph`:
| id | statement vi / en | quantity |
|---|---|---|
| `ab-nong-do-hcl` | Dung dịch axit HCl trong hình có nồng độ 0,1 mol/L. / The HCl acid solution in the picture has a concentration of 0.1 mol/L. | `⟨1, -1, "mol/L"⟩` |
| `ab-nong-do-naoh` | Dung dịch bazơ NaOH trong hình có nồng độ 0,1 mol/L. / The NaOH base solution in the picture has a concentration of 0.1 mol/L. | `⟨1, -1, "mol/L"⟩` |
| `ab-the-tich-nuoc` | Cốc trong hình ban đầu chứa 100 mL nước tinh khiết. / The beaker in the picture starts with 100 mL of pure water. | `⟨100, 0, "mL"⟩` |
| `ab-tich-so-ion-nuoc` | Ở 25 °C, trong nước tích [H⁺]·[OH⁻] luôn bằng 10⁻¹⁴ (mol/L)². / At 25 °C, the product [H⁺]·[OH⁻] in water is always 10⁻¹⁴ (mol/L)². | `⟨1, -14, "mol²/L²"⟩` |
`scene.facts := ["ab-nong-do-hcl", "ab-nong-do-naoh", "ab-the-tich-nuoc", "ab-tich-so-ion-nuoc"]`. Labels cannot contain `{q:…}` (the renderer does not substitute it in labels): use label variables, e.g. label text `Thể tích dung dịch HCl ({c}) thêm vào` / `Volume of HCl solution ({c}) added`, and in the scene `ctx.t('acid-label', { c: ctx.fmt(ctx.fact('ab-nong-do-hcl')) })`.

Captions (delete the "illustration, not a real measurement" sentences):
- anh-sang vi: `Chọn môi trường và hướng đi của tia sáng, rồi đổi góc tới. Các góc tính đúng theo định luật khúc xạ n₁·sin i = n₂·sin r với chiết suất thật; độ sáng tia phản xạ tính theo công thức Fresnel (kiến thức ngoài sách giáo khoa, chỉ để hình sát thực tế).` (+ en)
- axit-bazo vi: `Cốc có {q:ab-the-tich-nuoc} nước. Kéo hai thanh trượt để thêm dung dịch axit HCl và bazơ NaOH ({q:ab-nong-do-hcl} mỗi loại). pH tính theo pH = −log[H⁺] từ lượng chất thật còn dư. Số hạt trong hình là số mol thu nhỏ lại: 30 hạt cho mỗi mili mol.` (+ en). Relabel `ro-ph` to `pH` (both languages). New labels (both languages): anh-sang `ro-crit` (Góc giới hạn / Critical angle), `ro-nocrit` (không có: ánh sáng đi vào môi trường chiết quang hơn / none: light enters a denser medium), `ro-v` (Tốc độ ánh sáng trong môi trường / Speed of light in the medium), `ro-refl` (Phần ánh sáng bị phản xạ / Share of light reflected), `fmt-pct` (`{v} %`), `fmt-ms` (`{v} m/s`); axit-bazo `ro-h` (Nồng độ H⁺ / H⁺ concentration), `fmt-molL` (`{v} mol/L`), `fmt-ml` (`{v} mL`), `ro-total` (Thể tích dung dịch / Solution volume).

## B. `assets/sim/optics.js` (angles in radians; `n` are plain numbers)
```js
export function refract(n1, n2, th1)          // -> { tir, th2 }  (th2 = asin(n1 sin th1 / n2), or null when n1 sin th1 / n2 >= 1)
export function criticalAngle(n1, n2)         // asin(n2 / n1) when n1 > n2, else null
export function fresnelR(n1, n2, th1)         // unpolarised: (Rs + Rp) / 2, 1 when total reflection
//   Rs = ((n1 cos th1 - n2 cos th2) / (n1 cos th1 + n2 cos th2))², Rp = ((n1 cos th2 - n2 cos th1) / (n1 cos th2 + n2 cos th1))²
export const speedInMedium = (c, n) => c / n;
```
## C. `assets/sim/acidbase.js` (SI-like units: volumes in litres, concentrations mol/L)
```js
export function mix({ cA, VA, cB, VB, V0, Kw })
// nH = cA*VA; nOH = cB*VB; V = V0 + VA + VB; x = (nH - nOH) / V   (net strong-acid excess, may be negative)
// H = (x + Math.sqrt(x*x + 4*Kw)) / 2 ; pH = -Math.log10(H) ; OH = Kw / H
// -> { nH, nOH, V, x, H, OH, pH }
export function litmus(pH)   // t in [0,1]: clamp((pH - 4.5) / (8.3 - 4.5), 0, 1); 0 = red, 0.5 = purple, 1 = blue (the real transition range of litmus)
```
The scene converts mL to L (`× 1e-3`, a unit conversion, not a fact).

## D. Tests (numbers from `_k.mjs`)
`optics.test.mjs` with `media` from the dataset (`air` = key `khong-khi`, `water` = `nuoc`, `glass` = `thuy-tinh`, `diamond` = `kim-cuong`; use `.n.value`): air→water at 30° gives `th2` equal to `asin(nAir·sin30°/nWater)` and `Math.round(th2·180/π)` equals `fact('kx-vi-du').value`; `Math.round(criticalAngle(nWater, nAir)·180/π)` equals `fact('pxtp-goc-gioi-han').value`; critical angles in order diamond < glass < water; `refract(nWater, nAir, 60°).tir === true` and `refract(nWater, nAir, 40°).tir === false`; Snell holds for random angles and all three media (`|n1 sin θ1 − n2 sin θ2| < 1e-12`); `fresnelR(nAir, nGlass, 0)` equals `((nGlass − nAir)/(nGlass + nAir))²` within 1e-12; `fresnelR(nWater, nAir, criticalAngle(...)) === 1` within 1e-9 and `fresnelR(…, 80°) === 1` when total; `fresnelR` at the Brewster angle `atan(n2/n1)` equals `Rs/2` within 1e-9; `speedInMedium(fact('kx-van-toc-as').value, nWater)` is within 0.1 % of 2.256e8.
`acidbase.test.mjs` with `cA = fact('ab-nong-do-hcl').value`, `cB = fact('ab-nong-do-naoh').value`, `V0 = fact('ab-the-tich-nuoc').value × 1e-3`, `Kw = fact('ab-tich-so-ion-nuoc').value`: no additions → `pH` within 1e-9 of 7 and `Math.round(pH) === fact('ab-ph-trung-tinh').value`; `VA = 10 mL`, `VB = 0` → `pH` within 1e-3 of `−log10(cA·0.010 / (V0 + 0.010))`; equal volumes (10 mL, 10 mL) → `pH` within 1e-9 of 7 for any equal volume 0 to 20 mL; `pH(VA = a, VB = b) + pH(VA = b, VB = a)` within 1e-9 of 14 (equal concentrations); `pH` strictly increases as `VB` increases (0 to 20 mL, step 0.1 mL, `VA` fixed 10 mL); `H · OH` within 1e-12 relative of `Kw`; `litmus(3) === 0`, `litmus(12) === 1`, `litmus(6.4)` within 1e-9 of 0.5.

## E. Scenes
### anh-sang-khuc-xa
Keep the composition. Replace the inline Snell code by `refract`; add the three readouts (`ro-crit` when `n1 > n2` else `ro-nocrit`; `ro-v` for the medium the light is in at the incident side or refracted side, whichever you label (say which in the label: "Tốc độ ánh sáng trong môi trường đã chọn"); `ro-refl` = `fresnelR × 100`). Ray look: reflected ray opacity `max(0.12, R)`, refracted ray opacity `max(0.25, 1 − R)` (visual floors, comment them). `ctx.sound.tick()` once when a user change makes the ray flip into total reflection (not on first draw). Medium block, boundary and normal use `ctx.plastic`; rays stay `MeshBasicMaterial` (unlit beams). Air/medium tint colours stay a local lookup keyed by medium key. No `n` literal anywhere: use `m.n.value`.
### axit-bazo-muoi
- Sliders: acid volume and base volume, both 0 to 20 mL, `step: 0.1`, `digits: 1`, `unit: ' mL'`. State in mL; `mix` gets litres.
- Counts: `PER_MMOL = 30` (local layout constant). Pools: H⁺ = `round(30·max(nH − nOH, 0)·1e3)` (n in mol → mmol), OH⁻ analogous, water formed = `round(30·min(nH, nOH)·1e3)`, Na⁺ = `round(30·nOH·1e3)`, Cl⁻ = `round(30·nH·1e3)`; each pool capped at 60 (the slider range guarantees ≤ 60; keep `Math.min`).
- Readouts: `ro-ph` = `ctx.num(pH, 2)`, `ro-h` = `ctx.sci(H, 3)` in mol/L, `ro-total` = `ctx.num(V × 1000, 1)` mL, `ro-litmus` (3 words from `t`: `< 0.33` red, `> 0.67` blue, else purple; existing keys `litmus-red/blue/purple`), `ro-note` (existing note keys: `note-acid` when `pH < 6.95`, `note-base` when `pH > 7.05`, `note-neutral` when both volumes > 0 and in between, `note-water` when both are 0).
- Liquid level = `2 × V / V0` world units high (V0 from the fact, V the total volume; the beaker is 3 units tall so it never overflows within the slider range).
- Litmus strip colour: `t` from `litmus(pH)`; `t < 0.5` lerp red→purple by `t·2`, else purple→blue by `(t−0.5)·2`; colours `palette.bad`, `0x7c3aed` (purple, local constant), `palette.electron`.
- Beaker: keep the procedural wire cylinder (`ctx.edges` or the existing `EdgesGeometry` lines in `palette.ink`) and translucent liquid (`ctx.plastic(electron-ish water colour, { opacity: 0.35 })`); `ctx.loadModel('beaker')` at mount; when it arrives, scale to height 3.2, place its base at the beaker base, make every material see-through (`m.transparent = true; m.opacity = 0.35; m.depthWrite = false`), remove the wire cylinder, `ctx.requestRender()`. Particles: `ctx.plastic` materials per pool. `ctx.contactShadow` under the beaker.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node --test tests/sim/optics.test.mjs tests/sim/acidbase.test.mjs \
  && node scripts/check.mjs --only anh-sang-khuc-xa,axit-bazo-muoi
```
Expected `# fail 0`, `CHECK PASSED (6 pages)`. `grep -n 'không phải phép đo thật\|not a real measurement\|7 - 0.7' Knowledge/Data/Lessons/AxitBazoMuoi.lean web/static/assets/scenes/axit-bazo-muoi.js` prints nothing.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons and scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
