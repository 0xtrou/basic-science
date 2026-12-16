# SOW R3-36: Toán học, "Đạo hàm", "Tích phân" (wave M2)

Read, in this order: `brief-r3.md`, `sow-r3-00f-math-registry.md` (sections 4 and 9 are binding), this file. Registry, plan rows, concepts and stubs already exist. The Vietnamese text is binding; you write the English side (faithful translation, same numbers, same `{q:id}` markers). Tone: adults, plain and respectful; no textbook words, no grade numbers on the page.

Sources: `toan (lop : Nat)` as in SOW 33. Extension citation (internal, never rendered): `Stewart = "Stewart, J. (2015). Calculus: Early Transcendentals, 8th ed. Cengage."` used on facts that go beyond the programme scope (the left Riemann sum value and the Riemann-sum framing).
May link to: the 14 originals, `chuyen-dong` lesson (cross-course prerequisite of `dao-ham`: use the real slug from `Plan.lean`), and inside this SOW lesson 16 may link lesson 15. **Do not link lessons of SOWs 31 to 35 and do not link `nang-luong` or `chuyen-dong-va-luc` from here**: SOW 37 adds those links (read the originals' slugs in `Plan.lean` before SOW 37).

## Files you own
`Knowledge/Data/Lessons/DaoHam.lean`, `TichPhan.lean`; `web/static/assets/scenes/dao-ham.js`, `tich-phan.js`; `web/static/assets/sim/math-calculus.js` (shared by both lessons); `tests/sim/math-calculus.test.mjs`.

Common data: both lessons use the free-fall distance `s(t) = 5t²` metres (rounded g = 10 m/s², `s = ½gt²`; say so in the text, same flag as lesson 10) and the curve `y = x²` for the area story.

---
## Lesson 15: `dao-ham` (Toán, s3, module `DaoHam`)
Concepts `gioi-han`, `dao-ham`. Fact prefix `mdh-`.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mdh-do-doc-x3 | dao-ham | Đồ thị y = x² tại x = 3 có độ dốc 6 (đạo hàm của x² là 2x). | 6 0 "" | toan 11 |
| mdh-h-nho | gioi-han | Dùng khoảng cách h = 0,001 để tính độ dốc của đường cát tuyến. | 1 -3 "" | toan 11 |
| mdh-cat-tuyen | gioi-han | Độ dốc cát tuyến của y = x² từ x = 3 đến x = 3 + h với h = 0,001 là 6,001: rất sát 6. | 6001 -3 "" | toan 11 |
| mdh-he-so-roi | dao-ham | Vật rơi tự do (g làm tròn 10 m/s²) đi được s = 5t² mét sau t giây; gia tốc tương ứng là 10 m/s², tức vận tốc tăng 10 m/s sau mỗi giây. | 10 0 m/s² | toan 11 |
| mdh-thoi-diem | dao-ham | Xét thời điểm t = 2 s. | 2 0 s | toan 11 |
| mdh-van-toc-t2 | dao-ham | Vận tốc tức thời tại t = 2 s là đạo hàm s'(t) = 10t = 20 m/s. | 20 0 m/s | toan 11 |
| mdh-cuc-tri | dao-ham | Tại điểm cao nhất hoặc thấp nhất của một đường cong trơn, độ dốc (đạo hàm) bằng 0. | none | toan 12 |
`scene.facts`: `mdh-do-doc-x3, mdh-h-nho, mdh-cat-tuyen, mdh-he-so-roi, mdh-thoi-diem, mdh-van-toc-t2`. The word "gia tốc" appears in the physics course: use it as already defined there without defining it again.
**Lean theorems** (compiled; copy verbatim):
```lean
theorem sq_diff : ∀ x h : Int, (x+h)^2 - x^2 = h*(2*x+h) := by intro x h; grind
theorem cube_diff : ∀ x h : Int, (x+h)^3 - x^3 = h*(3*x^2+3*x*h+h^2) := by intro x h; grind
theorem fall_secant : ∀ h : Int, 5 * (2 + h)^2 - 5 * 2^2 = h * (20 + 5*h) := by intro h; grind
```
Claims: (1) `sq_diff` "(x + h)² − x² = h(2x + h): chia cho h được 2x + h, và khi h thu về 0 thì còn 2x: đạo hàm của x² là 2x." (2) `cube_diff` "(x + h)³ − x³ = h(3x² + 3xh + h²): chia cho h rồi cho h về 0 được 3x², đạo hàm của x³." (3) `fall_secant` "Với s = 5t²: 5(2 + h)² − 5·2² = h(20 + 5h); độ dốc trung bình trong khoảng h sau t = 2 là 20 + 5h, tiến tới 20 m/s khi h về 0."
**Core ideas (vi):** 1. Vận tốc trung bình là quãng đường chia thời gian; nếu thu khoảng thời gian về 0 ta được vận tốc tức thời (cái mà đồng hồ tốc độ hiển thị). 2. Trên đồ thị, vận tốc trung bình là độ dốc của đường cát tuyến nối hai điểm; khi hai điểm sát lại, cát tuyến thành tiếp tuyến. 3. Giới hạn là giá trị mà một đại lượng tiến tới khi h nhỏ dần: độ dốc cát tuyến của x² tại x = 3 với h = {q:mdh-h-nho} là {q:mdh-cat-tuyen}, tiến tới {q:mdh-do-doc-x3}. 4. Đạo hàm là độ dốc tiếp tuyến tại mỗi điểm: (x²)' = 2x, (x³)' = 3x². 5. Vật rơi: s = 5t² cho s' = 10t, nên tại t = {q:mdh-thoi-diem} vận tốc tức thời là {q:mdh-van-toc-t2}; vận tốc tăng đều {q:mdh-he-so-roi}. 6. Đạo hàm bằng 0 ở đỉnh: {q:mdh-cuc-tri}; đây là cách tìm điểm cao nhất mà không cần vẽ đồ thị.
**Lead:** "Đạo hàm trả lời câu hỏi 'tại đúng lúc này, mọi thứ đang thay đổi nhanh đến đâu'."
**Sections:** "Nhanh đến đâu tại một thời điểm"; "Cát tuyến và tiếp tuyến" (bảng h = 1, 0,1, 0,01, 0,001 cho x² tại 3: độ dốc 7, 6,1, 6,01, 6,001: tính bằng sim; chỉ dòng h = 0,001 là fact); "Quy tắc lũy thừa" (x², x³ bằng đại số: các đẳng thức Lean); "Vật rơi" (s = 5t², vận tốc 20 m/s tại t = 2; nhắc g làm tròn); "Đạo hàm bằng 0 và cực trị" (liên hệ lesson `phuong-trinh-bac-hai`: **không link ở đây**; nói bằng lời "đỉnh parabol" và SOW 37 thêm link).
**Confusions:** (1) "Đạo hàm không phải là chia cho 0: ta chia cho h rồi mới cho h về 0, và phép chia cho h được rút gọn trước." (2) "Đạo hàm bằng 0 chưa chắc là cực trị (y = x³ tại 0): cần xem dấu đạo hàm đổi thế nào." (3) "Độ dốc dương nghĩa là đang tăng, không nói là tăng nhanh hay chậm khi chưa so với các điểm khác."
**Self-check:** (1) Đạo hàm của x² tại x = 5? (10.) (2) s = 5t²: vận tốc tức thời tại t = 3 s? (30 m/s.) (3) Parabol y = −x² + 4x: đạo hàm −2x + 4 bằng 0 ở đâu? (x = 2, đỉnh.)
**Scene `dao-ham`**: two modes.
- *Cát tuyến*: the graph `y = x²` (x from −1 to 5) as a `THREE.Line`; a fixed point P at the slider "x₀" (0 to 4, default 3) and a second point Q at `x₀ + h` via the slider "h" on a logarithmic scale from 1 down to 0.001 (default 1); the secant line through P and Q (`accent`) and the tangent line at P (`primary`, dashed); readouts: the secant slope `2x₀ + h`, the tangent slope `2x₀`, and the difference. A button "h → 0" animates h from 1 to 0.001 over 3 s. The default x₀ = 3 and h = 0.001 reproduce the facts.
- *Vật rơi*: a vertical tower: a ball at height `H − 5t²` (H = 20 m), slider "Thời gian t" 0 to 2 s (default `mdh-thoi-diem`) and a play button; to the side the `s(t)` graph with the tangent at the current t and its slope shown as an arrow along the ball path scaled to the speed; readouts: distance fallen `5t²`, instantaneous speed `10t`.
Labels (vi): `mode-secant` "Cát tuyến"; `mode-fall` "Vật rơi"; `x0` "x₀"; `h` "h"; `to-zero` "h → 0"; `secant-slope` "Độ dốc cát tuyến: {x}"; `tangent-slope` "Độ dốc tiếp tuyến (đạo hàm): {x}"; `gap` "Chênh lệch: {x}"; `time` "Thời gian t"; `play` "Thả"; `fallen` "Đã rơi: {s} m"; `speed` "Vận tốc tức thời: {v} m/s"; `tangent` "Tiếp tuyến"; `secant` "Cát tuyến"; `g-note` "g làm tròn 10 m/s²". Caption: slider ranges, the tower height H = 20 m and the drawing scale are scene choices; slopes, distances and speeds are computed. alt: "Đường cát tuyến của y = x² tiến thành tiếp tuyến khi h nhỏ dần, và quả bóng rơi với vận tốc tức thời trên đồ thị quãng đường."
**Sim `math-calculus.js`** (shared with lesson 16): `slopeSecant(f, x, h) = (f(x+h) − f(x)) / h`; `derivative(f, x)` (central difference with `h = 1e-6`); `fallDistance(t, g = 10) = g·t²/2`; `fallSpeed(t, g = 10) = g·t`; `leftSum(f, a, b, n)`; `rightSum(f, a, b, n)`; `integralExact(name, a, b)` for the closed forms `x2: (b³ − a³)/3` and `linear` (see lesson 16).
**Test `math-calculus.test.mjs` (lesson 15 part)**: `slopeSecant(x => x*x, 3, fact('mdh-h-nho').value)` rounds (3 decimals) to `fact('mdh-cat-tuyen').value`; `derivative(x => x*x, 3)` equals `fact('mdh-do-doc-x3').value` within 1e-6; `fallSpeed(fact('mdh-thoi-diem').value, fact('mdh-he-so-roi').value)` equals `fact('mdh-van-toc-t2').value`; `derivative(t => fallDistance(t), 2)` equals `fact('mdh-van-toc-t2').value` within 1e-5; for 200 seeded (x, h) (h from 1e-4 to 1): `slopeSecant(x², x, h) − 2x` equals `h` within 1e-9, and `slopeSecant(x³, x, h) − 3x²` equals `3xh + h²` within 1e-6; the derivative of `−x² + 4x` is 0 at x = 2 and that is its maximum among 1000 samples.
**Guided steps and formula panel (placeholder).** Formulas: `độ dốc cát tuyến = (f(x + h) − f(x)) / h`; `(xⁿ)' = n·xⁿ⁻¹` for n = 2, 3 (state only what Lean verified); `s = ½gt²`; `v = s' = gt`. Candidate steps: (1) xem P và Q với h = 1; (2) bấm h → 0 và xem cát tuyến thành tiếp tuyến; (3) đọc độ dốc 6,001 rồi 6; (4) sang vật rơi; (5) kéo t đến 2 s và đọc 20 m/s.

---
## Lesson 16: `tich-phan` (Toán, s3, module `TichPhan`)
Concepts `tong-riemann`, `tich-phan`. Fact prefix `mtp-`. May link lesson 15.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mtp-n-100 | tong-riemann | Chia đoạn [0; 1] thành 100 dải hẹp để xấp xỉ diện tích dưới y = x². | 100 0 "" | toan 12, ext Stewart |
| mtp-tong-trai-100 | tong-riemann | Tổng các hình chữ nhật lấy chiều cao ở mép trái của mỗi dải là 0,32835, hơi nhỏ hơn diện tích thật. | 32835 -5 "" | toan 12, ext Stewart |
| mtp-dien-tich-x2 | tich-phan | Diện tích thật dưới y = x² từ 0 đến 1 là 1/3 ≈ 0,33333. | 33333 -5 "" | toan 12 |
| mtp-toc-do-deu | tich-phan | Một vật chạy với vận tốc không đổi 5 m/s. | 5 0 m/s | toan 12 |
| mtp-thoi-gian | tich-phan | Trong 8 giây. | 8 0 s | toan 12 |
| mtp-quang-duong | tich-phan | Quãng đường là diện tích hình chữ nhật dưới đồ thị vận tốc: 5 × 8 = 40 m. | 40 0 m | toan 12 |
| mtp-roi-2s | tich-phan | Vật rơi với v = 10t: diện tích dưới đồ thị vận tốc từ 0 đến 2 s là tam giác ½ · 2 · 20 = 20 m, đúng bằng 5t² tại t = 2 (g làm tròn 10 m/s²). | 20 0 m | toan 12 |
`scene.facts`: all seven. State in the text that tích phân là phép ngược của đạo hàm (nhờ đó 5t² có đạo hàm 10t và diện tích dưới 10t là 5t²).
**Lean theorems** (compiled; copy verbatim, helper included):
```lean
def sumSq : Nat → Nat | 0 => 0 | n+1 => sumSq n + (n+1)^2
theorem sumSq_f : ∀ n, 6 * sumSq n = n*(n+1)*(2*n+1) := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => simp [sumSq] at *; grind
theorem riemann_lt : ∀ n : Nat, 3 * (n * (2*n+1)) < 6 * (n+1)^2 := by intro n; grind
theorem area_fall : 5 * 2^2 = 20 := by decide
```
Re-compile exactly; if a proof breaks fix the proof and report it. Claims: (1) `sumSq_f` "1² + 2² + ... + n² = n(n + 1)(2n + 1)/6 với mọi n: công thức đóng cho tổng bình phương, nền của phép tính diện tích dưới y = x²." (2) `riemann_lt` "Bất đẳng thức nguyên tương ứng: tổng các hình chữ nhật chia n dải luôn nhỏ hơn diện tích thật 1/3 theo dạng n(2n + 1)·3 < 6(n + 1)² (nhân chéo)." Write the vi sentence to say what the statement is as a plain integer inequality and **do not claim more than it proves** (it does not prove convergence). (3) `area_fall` "5 · 2² = 20: quãng đường rơi sau 2 s, bằng diện tích tam giác dưới đồ thị vận tốc 10t."
**Core ideas (vi):** 1. Quãng đường bằng vận tốc nhân thời gian khi vận tốc không đổi: {q:mtp-toc-do-deu} × {q:mtp-thoi-gian} = {q:mtp-quang-duong}; đó là diện tích hình chữ nhật dưới đồ thị. 2. Khi vận tốc đổi, chia thời gian thành các dải hẹp, mỗi dải coi như không đổi rồi cộng: tổng Riemann; với {q:mtp-n-100} dải dưới y = x² ta được {q:mtp-tong-trai-100}. 3. Chia càng mịn, tổng tiến tới giá trị thật {q:mtp-dien-tich-x2}: đó là tích phân. 4. Vật rơi: diện tích dưới v = 10t từ 0 đến 2 s là {q:mtp-roi-2s}, khớp với s = 5t²; vậy tích phân của vận tốc cho quãng đường và đạo hàm của quãng đường cho vận tốc: hai phép ngược nhau. 5. Tích phân đo mọi thứ cộng dồn: diện tích, quãng đường, khối lượng, điện lượng.
**Lead:** "Tích phân cộng vô số mẩu nhỏ lại thành một tổng chính xác, và nó chính là phép ngược của đạo hàm."
**Sections:** "Diện tích dưới đồ thị vận tốc"; "Chia thành dải hẹp" (bảng n = 4, 10, 100: tổng trái và tổng phải của x² trên [0; 1] tính bằng sim; chỉ n = 100 trái là fact); "Giới hạn là diện tích thật" (1/3); "Đạo hàm và tích phân: hai chiều của một con đường" (v = 10t, s = 5t²).
**Confusions:** (1) "Tổng Riemann chỉ là xấp xỉ; tích phân là giới hạn của nó." (2) "Diện tích dưới trục hoành tính là âm khi quãng đường đi lùi." (3) "Tổng trái nhỏ hơn thật khi hàm đang tăng; tổng phải lớn hơn thật."
**Self-check:** (1) Xe chạy 60 km/h trong 2 giờ đi được? (120 km.) (2) Diện tích dưới v = 10t từ 0 đến 3 s? (½ · 3 · 30 = 45 m.) (3) Với x² trên [0; 1], tổng trái hay tổng phải lớn hơn diện tích thật? (Tổng phải.)
**Scene `tich-phan`**: two modes.
- *Diện tích dưới x²*: the graph `y = x²` on [0, 1] and `n` rectangles (instanced boxes, left edge heights), slider "Số dải n" with the stops 2, 4, 8, 10, 20, 50, 100 (default `mtp-n-100`; at most 100 instanced boxes), a toggle "Tổng trái / phải"; a bar to the right comparing the sum with the exact 1/3 and the error (`1/3 − sum`). Readouts: n, the sum with five decimals, the exact `0.33333`, the gap.
- *Vận tốc và quãng đường*: velocity graphs with a switch "Vận tốc đều 5 m/s" (rectangle, 8 s) and "Vật rơi v = 10t" (triangle, 0 to 2 s; slider "Thời gian t" 0 to 3 s default 2); the shaded area and the number `diện tích = quãng đường`, plus the matching position `5t²` read from the sim.
Labels (vi): `mode-area` "Diện tích dưới x²"; `mode-motion` "Vận tốc và quãng đường"; `n` "Số dải n"; `left` "Tổng trái"; `right` "Tổng phải"; `sum` "Tổng = {x}"; `exact` "Diện tích thật = 1/3 ≈ {x}"; `gap` "Còn thiếu: {x}"; `motion-const` "Vận tốc đều 5 m/s"; `motion-fall` "Vật rơi v = 10t"; `time` "Thời gian t"; `distance` "Quãng đường = diện tích = {s} m"; `check` "Và 5t² = {s} m". Caption: n values, ranges, the colours and the drawing scale are scene choices; sums, areas and distances are computed. alt: "Các hình chữ nhật dưới đồ thị y = x² và tam giác dưới đồ thị vận tốc của vật rơi, cho thấy tổng tiến tới diện tích thật."
**Sim `math-calculus.js`** (see lesson 15): `leftSum(f, a, b, n)`; `rightSum(f, a, b, n)`; `integralExact('x2', a, b) = (b³ − a³)/3`; `areaUnderVelocity(kind, T)` where `'const'` returns `5·T` (v = 5) and `'fall'` returns `5T²` (v = 10t, triangle `½·T·10T`).
**Test `math-calculus.test.mjs` (lesson 16 part)**: `leftSum(x => x*x, 0, 1, fact('mtp-n-100').value)` rounds (5 decimals) to `fact('mtp-tong-trai-100').value`; `integralExact('x2', 0, 1)` rounds (5 decimals) to `fact('mtp-dien-tich-x2').value`; `areaUnderVelocity('const', fact('mtp-thoi-gian').value)` equals `fact('mtp-quang-duong').value`; `areaUnderVelocity('fall', 2)` equals `fact('mtp-roi-2s').value`, equals `fallDistance(2)`; for n in `[2, 4, 8, 10, 20, 50, 100, 1000]`: `leftSum < 1/3 < rightSum`, `rightSum − leftSum` equals `1/n` within 1e-12 (since `f(1) − f(0) = 1`), and both converge (`|rightSum − 1/3| < 1/n`); the left-sum closed form `(n−1)(2n−1)/(6n²)` matches `leftSum` within 1e-12; for 100 seeded `(a, b)`: `rightSum(x², a, b, 1000)` is within 1e-2 of `integralExact('x2', a, b)`.
**Guided steps and formula panel (placeholder).** Formulas: `quãng đường = vận tốc × thời gian`; `tổng Riemann = Σ f(xᵢ)·Δx`; `∫₀¹ x² dx = 1/3`; `∫ v dt = s`, `s' = v`. Candidate steps: (1) vận tốc đều 5 m/s trong 8 s; (2) sang vật rơi và đọc diện tích tam giác; (3) sang x²: n = 4 rồi 10 rồi 100; (4) đổi sang tổng phải; (5) so với 1/3.

---
## Acceptance (run all)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
lake exe export
node scripts/render.mjs
node --test tests/sim/math-calculus.test.mjs
node scripts/check.mjs --only dao-ham,tich-phan
npm test
grep -rn "sách giáo khoa\|SGK\|textbook\|Lớp [0-9]" dist/bai/dao-ham dist/bai/tich-phan && echo FOUND || echo clean
```
Expected: no Lean error; `# fail 0`; `CHECK PASSED`; `clean`. Screenshots (1280 and 390) of both pages and look: at h = 0.001 the secant and tangent lines overlap; at n = 100 the rectangles are visible and the right edge matches the graph. Report as in `brief-r3.md` section 7, plus any theorem you had to change.
