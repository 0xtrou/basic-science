# SOW R2-07: motion and energy scenes, exact

Lessons 5 and 6. Read `plan-r2.md` sections 4, 6 (rows `nang-luong`, `chuyen-dong-va-luc`) and 9 (standard procedure) first.

## Files you own
`Knowledge/Data/Lessons/NangLuong.lean`, `Knowledge/Data/Lessons/ChuyenDongVaLuc.lean`, `web/static/assets/scenes/nang-luong.js`, `web/static/assets/scenes/chuyen-dong-va-luc.js`, `web/static/assets/sim/pendulum.js`, `web/static/assets/sim/cart.js`, `tests/sim/pendulum.test.mjs`, `tests/sim/cart.test.mjs`.

## A. Lean: new facts (add to the `facts` list of the file named; `sources := []` unless you are sure of the lớp)
`NangLuong.lean` (concept `nang-luong`):
| id | statement vi / en | quantity |
|---|---|---|
| `nl-con-lac-dai` | Con lắc trong hình có dây dài 3 m. / The pendulum in the picture has a 3 m string. | `⟨3, 0, "m"⟩` |
| `nl-con-lac-khoi-luong` | Quả nặng của con lắc trong hình có khối lượng 1 kg. / The weight of the pendulum in the picture has a mass of 1 kg. | `⟨1, 0, "kg"⟩` |
| `nl-con-lac-can` | Khi bật ma sát, lực cản làm vận tốc giảm với hệ số 0,25 mỗi giây (lực cản tỉ lệ với vận tốc). / With friction on, drag slows the swing at a rate of 0.25 per second (drag proportional to speed). | `⟨25, -2, "s⁻¹"⟩` |

`ChuyenDongVaLuc.lean` (concept `luc`):
| id | statement vi / en | quantity |
|---|---|---|
| `cd-hsms` | Hệ số ma sát giữa xe và đường ray trong hình là 0,2. / The friction coefficient between the cart and the track in the picture is 0.2. | `⟨2, -1, ""⟩` |
| `cd-duong-ray` | Đường ray trong hình dài 10 m. / The track in the picture is 10 m long. | `⟨10, 0, "m"⟩` |

In each lesson's `scene`, add `facts := [...]` after `data`: nang-luong `["luc-g", "nl-con-lac-dai", "nl-con-lac-khoi-luong", "nl-con-lac-can"]`; chuyen-dong `["luc-g", "cd-hsms", "cd-duong-ray"]`.

Captions (replace the sentence that says "không phải mô phỏng chính xác / not an exact simulation"; keep the first sentence about the controls):
- nang-luong vi: `Quả nặng 1 kg treo dây dài 3 m, chuyển động tính từ phương trình của con lắc. Ba cột là thế năng, động năng và nhiệt; cộng lại luôn bằng năng lượng lúc đầu. Ma sát ở đây là lực cản đơn giản, tỉ lệ với vận tốc.` en: `A 1 kg weight on a 3 m string, moving according to the pendulum's equation of motion. The three bars are potential energy, kinetic energy and heat; together they always add up to the starting energy. Friction here is a simple drag proportional to speed.` (Use `{q:nl-con-lac-dai}` and `{q:nl-con-lac-khoi-luong}` instead of typing 3 m and 1 kg in both languages.)
- chuyen-dong vi: `Kéo thanh trượt để đổi lực kéo và khối lượng, rồi bật hoặc tắt ma sát. Số liệu tính theo F = m·a với đơn vị thật (N, kg, m/s², m). Xe chỉ to dần theo khối lượng cho dễ nhìn.` en equivalently.
Remove "(minh họa)" style hedges from labels only if the label is now exact. Keep every label key used by the scenes. Add label keys you need (`ro-t` time, `ro-period` period, `ro-sum` total, `fmt-s` `{v} s`) in both languages.

## B. `assets/sim/pendulum.js` (pure ES module)
```js
// state y = [theta, omega, Q]; theta'' = -(g/L) sin(theta) - gamma*omega ; Q' = gamma*m*L^2*omega^2
export function simulate({ g, L, m, theta0, gamma, duration, h = 1 / 240 })   // theta0 in radians, released at rest
  // -> { h, n, theta: Float64Array, omega: Float64Array, Q: Float64Array, E0 }   (n = Math.ceil(duration / h) + 1 samples, index i is t = i*h)
export function sample(sim, t)   // linear interpolation, t clamped to [0, duration] -> { theta, omega, Ep, Ek, Q, E0 }
//   Ep = m g L (1 - cos theta), Ek = 0.5 m L^2 omega^2, E0 = m g L (1 - cos theta0)
export function period(sim)       // measured: twice the time at which omega first returns to zero (omega is 0 at t = 0, becomes negative at once, then crosses to positive at the far turning point: find that crossing by linear interpolation between samples); null if none
```
RK4 with the fixed step `h`. Q starts at 0.

## C. `assets/sim/cart.js`
```js
export function cart({ F, m, mu, g, trackLen, tMax = 6, pause = 0.6 })
// -> { fr, fNet, a, moving, tRun, at(t) }
// fr = mu*m*g; moving = F > fr; fNet = moving ? F - fr : 0; a = fNet / m;
// tRun = a > 0 ? Math.min(tMax, Math.sqrt(2 * trackLen / a)) : tMax;
// at(t): tau = t % (tRun + pause); tau = Math.min(tau, tRun); return { x: 0.5*a*tau*tau, v: a*tau, tau }
```
When `!moving` and `F > 0` the scene shows the static-friction message (existing label `fmt-static`).

## D. Tests (node:test; numbers from `./_k.mjs`)
`pendulum.test.mjs`: with `g = fact('luc-g').value`, `L = fact('nl-con-lac-dai').value`, `m = fact('nl-con-lac-khoi-luong').value`, `gamma = fact('nl-con-lac-can').value`:
1. gamma = 0, theta0 = 60° , duration 12 s: at every 0.05 s `|Ep + Ek + Q - E0| / E0 < 1e-6` and `|Q| < 1e-9`.
2. gamma = fact value, same: `|Ep + Ek + Q - E0| / E0 < 1e-6`; `Q` never decreases; `Q(12)` greater than 0.5·E0.
3. theta0 = 5°, gamma = 0: `period(sim)` within 0.3 % of `2π√(L/g)`.
4. theta0 = 60°: `period(sim)` within 0.3 % of `2π√(L/g)(1 + θ0²/16 + 11θ0⁴/3072)` (θ0 in radians).
5. `sample(sim, 0)` has `theta === theta0`, `omega === 0`, `Ek === 0`.
`cart.test.mjs` with `g`, `mu = fact('cd-hsms').value`, `trackLen = fact('cd-duong-ray').value`: F = 10, m = 2 → `fr` = 3.92 (±1e-9), `a` = 3.04, `at(1)` gives `x` = 1.52, `v` = 3.04; F = 3, m = 2 (below friction 3.92) → `moving === false`, `a === 0`, `at(5).x === 0`; mu = 0, F = 20, m = 1 → `a` = 20, `tRun` = `√(2·10/20)` = 1 s, `at(1).x` = 10, `at(1.3).x` is still 10 (pause hold), `at(1.6 + 0.2).x` is `0.5·20·0.2²` (restart).

## E. Scenes
Keep each scene's overall composition (pendulum with three bars; cart on a track with force, friction and velocity arrows). Required changes:
- Use `ctx.fact` and the pure modules; delete `G`, `L`, `M`, `MU`, `TRACK`, `CYCLE` constants. Pendulum geometry: 1 world unit = 1 m (string length `L` world units; keep the same frame fitting `fit()` logic). Cycle length 12 s stays as a local layout constant (it is a presentation time window, not a fact); the trajectory is precomputed in `rebuild()` with `simulate({..., duration: 12})` and read with `sample(sim, t % 12)`; the bars scale with `E0`. `update(0, t)` must show the right pose for the current controls (reduced motion).
- nang-luong readouts: `ro-wt`, `ro-wd`, `ro-heat` in J with `ctx.num(v, 1)`; add readout `ro-sum` (Ep + Ek + Q, always E0) and `ro-period` (measured, seconds). Add a contact shadow under the bob's lowest point and under each bar group is unnecessary; one `ctx.contactShadow` under the bob at y = the lowest bob height (re-position it each frame to follow the bob's x). Bob and bars: `ctx.plastic`, bars with `ctx.outline`.
- chuyen-dong-va-luc: forces, `a`, `v`, `x` shown in N, m/s², m/s, m with `ctx.num`, plus `ro-t` (s). Track length from the fact (10 world units = 10 m; the existing tick marks at every metre stay). Cart position `x` is real metres from the left end of the track (`xw = -trackLen/2 + x`). Cart: plastic body with `ctx.outline`, a `ctx.contactShadow` that follows it. Arrow lengths keep their present scale factors (visual only).
- Both scenes: no `AmbientLight`/`DirectionalLight`, no `scene.background`.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs \
  && node --test tests/sim/pendulum.test.mjs tests/sim/cart.test.mjs \
  && node scripts/check.mjs --only nang-luong,chuyen-dong-va-luc
```
Expected: `# fail 0`, `CHECK PASSED (6 pages)`. Also `grep -n 'mô phỏng chính xác\|not an exact simulation' Knowledge/Data/Lessons/NangLuong.lean Knowledge/Data/Lessons/ChuyenDongVaLuc.lean` prints nothing, and `grep -nE '9\.8|0\.2\b|Math\.PI \* 2' web/static/assets/scenes/nang-luong.js web/static/assets/scenes/chuyen-dong-va-luc.js` shows no physical constant.

## Do not touch
Runner, templates, CSS, `render.mjs`, `check.mjs`, other lessons or scenes, `Basic.lean`, `Check.lean`, `Datasets.lean`. Do not commit.
