# SOW R3-34: Toán học, "Phương trình bậc hai", "Lũy thừa và logarit", "Dãy số và cấp số" (wave M2)

Read, in this order: `brief-r3.md`, `sow-r3-00f-math-registry.md` (sections 4 and 9 are binding), this file. Registry, plan rows, concepts and stubs already exist. The Vietnamese text is binding; you write the English side (faithful translation, same numbers, same `{q:id}` markers). Tone: adults, plain and respectful; no textbook words, no grade numbers on the page.

Sources: `toan (lop : Nat)` and `ext (c : String)` as in SOW 33. Extension citation for this SOW: none required (all content is in the programme scope). `Hardy` is not used here.
May link to: the 14 originals, `do-luong-va-don-vi`, and inside this SOW the earlier lesson (11 may link 10, 12 may link 10 and 11). Lesson 10 may link `chuyen-dong` only if the original lesson slug exists (check `Plan.lean`; use the slug of the lesson teaching `chuyen-dong`, not a guess). **Do not link lessons of SOWs 31, 32, 33, 35, 36**: SOW 37 adds those and the physics/chemistry links.

## Files you own
`Knowledge/Data/Lessons/PhuongTrinhBacHai.lean`, `LuyThuaVaLogarit.lean`, `DaySoVaCapSo.lean`; `web/static/assets/scenes/phuong-trinh-bac-hai.js`, `luy-thua-va-logarit.js`, `day-so-va-cap-so.js`; `web/static/assets/sim/math-quadratic.js`, `math-exponent.js`, `math-sequence.js`; `tests/sim/math-quadratic.test.mjs`, `math-exponent.test.mjs`, `math-sequence.test.mjs`.

---
## Lesson 10: `phuong-trinh-bac-hai` (Toán, s2, module `PhuongTrinhBacHai`)
Concepts `phuong-trinh-bac-hai`, `parabol`. Fact prefix `mbh-`.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mbh-nghiem-1 | phuong-trinh-bac-hai | Phương trình x² − 5x + 6 = 0 có nghiệm thứ nhất x = 2. | 2 0 "" | toan 9 |
| mbh-nghiem-2 | phuong-trinh-bac-hai | Nghiệm thứ hai của x² − 5x + 6 = 0 là x = 3. | 3 0 "" | toan 9 |
| mbh-delta-vd | phuong-trinh-bac-hai | Với x² − 5x + 6 = 0 biệt thức Δ = b² − 4ac = 25 − 24 = 1. | 1 0 "" | toan 9 |
| mbh-quy-tac-delta | phuong-trinh-bac-hai | Δ > 0: hai nghiệm; Δ = 0: một nghiệm kép; Δ < 0: không có nghiệm thực. | none | toan 9 |
| mbh-dinh | parabol | Đồ thị y = ax² + bx + c là một parabol; đỉnh ở x = −b/(2a), là điểm cao nhất (a < 0) hoặc thấp nhất (a > 0). | none | toan 9 |
| mbh-van-toc-nem | parabol | Ném một quả bóng thẳng lên với vận tốc đầu 20 m/s. | 20 0 m/s | toan 9 |
| mbh-g-tron | parabol | Để tính nhẩm ta làm tròn gia tốc rơi tự do thành 10 m/s² (giá trị chính xác hơn là 9,8 m/s²), nên độ cao là h = 20t − 5t². | 10 0 m/s² | toan 9 |
| mbh-thoi-gian-bay | parabol | Bóng trở lại mặt đất sau 4 s (nghiệm t = 0 và t = 4 của 20t − 5t² = 0). | 4 0 s | toan 9 |
| mbh-do-cao-max | parabol | Độ cao lớn nhất là 20 m, đạt ở t = 2 s (đỉnh parabol). | 20 0 m | toan 9 |
`scene.facts`: `mbh-nghiem-1, mbh-nghiem-2, mbh-delta-vd, mbh-van-toc-nem, mbh-g-tron, mbh-thoi-gian-bay, mbh-do-cao-max`. The rounded g is flagged in the statement itself and in a section note; do not silently replace it with 9,8.
**Lean theorems** (compiled; copy verbatim):
```lean
theorem complete_square_identity : ∀ a b c x : Int, 4*a*(a*x^2 + b*x + c) = (2*a*x + b)^2 - (b^2 - 4*a*c) := by intro a b c x; grind
theorem roots_56 : ∀ x : Int, x^2 - 5*x + 6 = 0 → x = 2 ∨ x = 3 := by
  intro x h
  have : (x - 2) * (x - 3) = 0 := by grind
  rcases Int.mul_eq_zero.mp this with h | h <;> omega
theorem ball_max : ∀ t : Int, 20*t - 5*t^2 ≤ 20 := by
  intro t; have h : 0 ≤ (t - 2) ^ 2 := Int.sq_nonneg (t-2)
  grind
theorem ball_ground : 20 * 4 - 5 * 4^2 = 0 := by decide
```
Claims: (1) "Hoàn phương: 4a(ax² + bx + c) = (2ax + b)² − (b² − 4ac). Vế phải là một bình phương trừ Δ, nên phương trình có nghiệm khi và chỉ khi Δ ≥ 0: đây là gốc của công thức nghiệm." (2) "x² − 5x + 6 = 0 với x nguyên chỉ có hai nghiệm là 2 và 3." (3) "Với độ cao 20t − 5t² (t nguyên), bóng không bao giờ cao hơn 20 m, và 20·4 − 5·4² = 0: sau 4 s bóng chạm đất." Name `ball_ground` may be merged into claim (3) as a second `thm%` only if you keep the claim count at most three: use `ball_max` for claim (3) and mention `ball_ground` in the lesson text without a claim.
**Core ideas (vi):** 1. Phương trình bậc hai ax² + bx + c = 0 (a ≠ 0). 2. Biệt thức Δ = b² − 4ac quyết định số nghiệm: với x² − 5x + 6 = 0 có Δ = {q:mbh-delta-vd}, hai nghiệm {q:mbh-nghiem-1} và {q:mbh-nghiem-2}; nghiệm là x = (−b ± √Δ) / 2a. 3. Đồ thị là parabol: a quyết định mở lên hay xuống, c là điểm cắt trục tung, đỉnh ở x = −b/2a. 4. Ném bóng lên với vận tốc {q:mbh-van-toc-nem}: h = 20t − 5t² (dùng g tròn {q:mbh-g-tron}); bóng chạm đất sau {q:mbh-thoi-gian-bay} và lên cao nhất {q:mbh-do-cao-max}. 5. Số nghiệm chính là số lần parabol cắt trục hoành.
**Lead:** "Quả bóng ném lên rồi rơi xuống vẽ nên một parabol, và phương trình bậc hai cho biết nó chạm đất lúc nào, lên cao nhất bao nhiêu."
**Sections:** "Dạng của phương trình"; "Biệt thức và số nghiệm" (bảng ba trường hợp: Δ = 1, Δ = 0 với x² − 2x + 1, Δ = −3 với x² + x + 1; không cần fact cho hai ví dụ phụ: nêu bằng lời và để Lean/scene tính); "Parabol và đỉnh"; "Ném bóng" (nhấn mạnh g làm tròn: kết quả với 9,8 chỉ khác chút ít, **không** đưa số này vào như một fact).
**Confusions:** (1) "Δ < 0 không có nghĩa là phương trình hỏng, mà là parabol không chạm trục hoành." (2) "Đỉnh không phải lúc nào cũng ở x = 0." (3) "Hai nghiệm của bài ném bóng: t = 0 là lúc ném, không phải lúc chạm đất."
**Self-check:** (1) x² − 4 = 0? (x = 2 hoặc x = −2.) (2) Δ của x² + 2x + 5? (4 − 20 = −16, không có nghiệm thực.) (3) Ném lên với 30 m/s (g = 10): lên cao nhất bao nhiêu? (h = 30t − 5t², đỉnh t = 3, h = 45 m.)
**Scene `phuong-trinh-bac-hai`**: two modes.
- *Parabol*: axes and the graph of `y = ax² + bx + c` as a `THREE.Line` (x from −8 to 8, clamped y); sliders "a" (−3 to 3 step 0.1, default 1, skip 0 by nudging to 0.1), "b" (−10 to 10 step 0.5, default −5), "c" (−10 to 10 step 0.5, default 6); roots drawn as dots on the x axis when Δ ≥ 0, the vertex as a dot with a dashed vertical line. Readouts: the equation, Δ, the root(s) or "không có nghiệm thực", the vertex.
- *Ném bóng*: time on the horizontal axis of a side view; the height curve `20t − 5t²` and a sphere that moves along it with a button "Ném" (animation, 4 s of simulated time per 4 real seconds; slider "Thời gian t" 0 to 4 shows the frozen state); sliders "Vận tốc đầu" 5 to 30 m/s (default `mbh-van-toc-nem`). Readouts: "Chạm đất sau", "Cao nhất", t.
Labels (vi): `mode-parabola` "Parabol"; `mode-ball` "Ném bóng"; `a` "a"; `b` "b"; `c` "c"; `equation` "{a}x² + {b}x + {c} = 0"; `delta` "Δ = {x}"; `roots2` "Hai nghiệm: x = {x1} và x = {x2}"; `root1` "Nghiệm kép: x = {x}"; `root0` "Không có nghiệm thực"; `vertex` "Đỉnh: ({x}; {y})"; `v0` "Vận tốc đầu"; `throw` "Ném"; `time` "Thời gian t"; `flight` "Chạm đất sau: {t} s"; `peak` "Cao nhất: {h} m (ở t = {t} s)"; `g-note` "g làm tròn 10 m/s²". Caption: slider ranges and the drawing scale are scene choices; roots, vertex and flight numbers are computed. alt: "Parabol y = ax² + bx + c với nghiệm và đỉnh, và quả bóng ném lên vẽ một parabol theo thời gian."
**Sim `math-quadratic.js`**: `discriminant(a, b, c)`; `roots(a, b, c) -> number[]` (0, 1 or 2 values, ascending; for Δ = 0 one value); `vertex(a, b, c) -> { x, y }`; `evaluate(a, b, c, x)`; `ballHeight(v0, g, t) = v0·t − g·t²/2`; `flightTime(v0, g) = 2·v0/g`; `maxHeight(v0, g) = v0²/(2g)`.
**Test `math-quadratic.test.mjs`**: `discriminant(1, -5, 6)` equals `fact('mbh-delta-vd').value`; `roots(1, -5, 6)` equals `[fact('mbh-nghiem-1').value, fact('mbh-nghiem-2').value]`; with `v0 = fact('mbh-van-toc-nem').value`, `g = fact('mbh-g-tron').value`: `flightTime` equals `fact('mbh-thoi-gian-bay').value`, `maxHeight` equals `fact('mbh-do-cao-max').value`, `ballHeight(v0, g, 4)` is 0 and the vertex of the height curve is `(2, 20)`; for 300 seeded random `(a, b, c)` with `a ≠ 0` (`mulberry32(10)`): every returned root gives `|evaluate| < 1e-9 · (1 + |a|+|b|+|c|)`, the number of roots matches the sign of Δ, and `vertex.y` is `evaluate(vertex.x)` and no sample x in vertex ± 1 beats it (right direction by the sign of a); `roots(1, -2, 1)` has length 1; `roots(1, 1, 1)` has length 0.
**Guided steps and formula panel (placeholder).** Formulas: `Δ = b² − 4ac`; `x = (−b ± √Δ) / 2a`; `đỉnh: x = −b / 2a`; `h = v₀t − ½gt²`. Candidate steps: (1) xem x² − 5x + 6; (2) kéo c và xem nghiệm mất đi khi Δ < 0; (3) tìm đỉnh; (4) sang ném bóng; (5) tăng vận tốc đầu và đọc thời gian bay.

---
## Lesson 11: `luy-thua-va-logarit` (Toán, s2, module `LuyThuaVaLogarit`)
Concepts `luy-thua`, `logarit`, `ham-mu`. Fact prefix `mlt-`. May link lesson 10 and `do-luong-va-don-vi` (cross-course prerequisite, stage ≤ s2).

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mlt-2-mu-10 | luy-thua | 2¹⁰ = 1024: gấp đôi mười lần thì được hơn một nghìn lần. | 1024 0 "" | toan 11 |
| mlt-2-mu-30 | luy-thua | 2³⁰ = 1 073 741 824, hơn một tỉ. | 1073741824 0 "" | toan 11 |
| mlt-log-1000 | logarit | log₁₀ 1000 = 3, vì 10³ = 1000: logarit là số mũ cần có. | 3 0 "" | toan 11 |
| mlt-ph-10-lan | logarit | Mỗi khi đại lượng tăng 10 lần, logarit cơ số 10 của nó tăng đúng 1 đơn vị. | 10 0 "" | toan 11 |
| mlt-von | ham-mu | Gửi 100 (đơn vị tiền) với lãi kép. | 100 0 "" | toan 11 |
| mlt-lai-suat | ham-mu | Lãi suất 7 % mỗi năm, cộng vào vốn mỗi năm. | 7 0 % | toan 11 |
| mlt-sau-10-nam | ham-mu | Sau 10 năm số tiền là 100 × 1,07¹⁰ ≈ 196,7. | 1967 -1 "" | toan 11 |
| mlt-quy-tac-72 | ham-mu | Quy tắc 72: thời gian gấp đôi gần bằng 72 ÷ (lãi suất %) năm; với 7 % là khoảng 10,3 năm (đúng là 10,2 năm). | 72 0 "" | toan 11 |
`scene.facts`: all eight. The Vietnamese text must label 10,3 and 10,2 as computed in the scene or sim and not facts.
**Lean theorems** (compiled; copy verbatim):
```lean
theorem pow_add_law : ∀ a m n : Nat, a^(m+n) = a^m * a^n := Nat.pow_add
theorem two_pow_30 : 2^30 = 1073741824 := by decide
theorem compound_10 : 196 * 100^10 < 100 * 107^10 ∧ 100 * 107^10 < 197 * 100^10 := by decide +kernel
theorem log2_pow : Nat.log2 (2^30) = 30 := by decide +kernel
```
Claims: (1) "Quy tắc cộng số mũ: a^(m+n) = a^m · a^n với mọi số tự nhiên a, m, n." (2) "2³⁰ = 1 073 741 824, và log₂ của số đó (làm tròn xuống) đúng bằng 30." use `two_pow_30` for the claim text and mention `log2_pow` as a second claim only if the total stays at most three (this lesson uses `pow_add_law`, `two_pow_30`, `compound_10`; `log2_pow` stays in the file unclaimed or replaces `two_pow_30`: choose one, keep the claim sentence in line with the theorem you cite). (3) "1,07¹⁰ nằm giữa 1,96 và 1,97: 196 · 100¹⁰ < 100 · 107¹⁰ < 197 · 100¹⁰, tức 100 gửi 10 năm với 7 % thành khoảng 196,7."
**Core ideas (vi):** 1. Lũy thừa là nhân lặp: aⁿ; quy tắc aᵐ · aⁿ = aᵐ⁺ⁿ; gấp đôi liên tiếp: 2¹⁰ = {q:mlt-2-mu-10}, 2³⁰ = {q:mlt-2-mu-30}. 2. Logarit là phép ngược của lũy thừa: log₁₀ 1000 = {q:mlt-log-1000}; mỗi lần tăng {q:mlt-ph-10-lan} lần là thêm 1 đơn vị logarit, nên thang logarit nén những dãy số khổng lồ. 3. Hàm mũ mô tả tăng trưởng: vốn {q:mlt-von} với lãi {q:mlt-lai-suat} một năm thành {q:mlt-sau-10-nam} sau 10 năm. 4. Quy tắc {q:mlt-quy-tac-72}: ước lượng nhanh thời gian gấp đôi. 5. Mũ tăng chậm lúc đầu rồi vượt mọi đường thẳng.
**Lead:** "Lũy thừa và logarit là ngôn ngữ của những thứ tăng hay giảm theo cấp số nhân: tiền gửi lãi kép, dịch bệnh, độ pH, độ lớn của động đất."
**Sections:** "Lũy thừa"; "Số mũ âm và số mũ 0" (a⁰ = 1, a⁻ⁿ = 1/aⁿ, kèm lý do từ quy tắc cộng số mũ, không cần fact); "Logarit là số mũ"; "Lãi kép" (bảng năm 0, 1, 2, ..., 10 được tính bằng sim; ghi rõ là bảng tính, chỉ năm 10 là fact); "Quy tắc 72".
**Confusions:** (1) "Tăng 7 % mỗi năm không phải là tăng 70 % sau 10 năm: lãi cộng vào vốn nên 10 năm gần gấp đôi." (2) "log(a + b) không bằng log a + log b: logarit biến phép nhân thành phép cộng." (3) "Số mũ tăng 1 thì giá trị nhân lên, chứ không cộng thêm."
**Self-check:** (1) 2⁵ · 2³ = ? (2⁸ = 256.) (2) log₁₀ 100000 = ? (5.) (3) Lãi 9 % thì gấp đôi sau khoảng bao lâu theo quy tắc 72? (8 năm.)
**Scene `luy-thua-va-logarit`**: two modes.
- *Đường cong mũ*: the graph of `y = base^x` (x from 0 to 10) as a `THREE.Line`; slider "Cơ số" 1.1 to 3 (step 0.1, default 2); toggle "Trục tung: tuyến tính / logarit" (in log mode the same curve becomes a straight line: ticks at 1, 10, 100, ...); a draggable marker via slider "x" 0 to 10 with readouts `base^x` and `log_base(value)` (they return to x).
- *Lãi kép*: bars for years 0 to 20 of `von·(1 + r)^year` plus a dashed line for the simple-interest line `von·(1 + r·year)`; sliders "Lãi suất" 1 to 15 % (default `mlt-lai-suat`), "Số năm" 1 to 20 (default 10); a horizontal marker at 2×vốn and a readout of the doubling time (computed) next to the rule-of-72 estimate.
Labels (vi): `mode-curve` "Đường cong mũ"; `mode-interest` "Lãi kép"; `base` "Cơ số"; `axis-linear` "Tuyến tính"; `axis-log` "Logarit"; `x` "x"; `value` "{b}^{x} = {v}"; `logread` "log cơ số {b} của {v} = {x}"; `rate` "Lãi suất"; `years` "Số năm"; `balance` "Sau {n} năm: {v}"; `simple` "Lãi đơn: {v}"; `doubling` "Gấp đôi sau: {t} năm (tính chính xác)"; `rule72` "Quy tắc 72: {t} năm". Caption: ranges and axis scales are scene choices; powers, logs and balances are computed. alt: "Đường cong mũ trên trục tuyến tính và logarit, và biểu đồ cột lãi kép so với lãi đơn."
**Sim `math-exponent.js`**: `pow(b, x)`; `logBase(b, v) = ln v / ln b`; `compound(p, rPercent, years) = p·(1 + r/100)^years`; `simple(p, rPercent, years)`; `doublingTime(rPercent) = ln 2 / ln(1 + r/100)`; `rule72(rPercent) = 72 / r`.
**Test `math-exponent.test.mjs`**: `pow(2, 10)` equals `fact('mlt-2-mu-10').value`; `pow(2, 30)` equals `fact('mlt-2-mu-30').value`; `logBase(10, 1000)` equals `fact('mlt-log-1000').value` (1e-12); `logBase(10, 10·v) − logBase(10, v)` is 1 within 1e-12 for 50 seeded v (the factor is `fact('mlt-ph-10-lan').value`); `compound(fact('mlt-von').value, fact('mlt-lai-suat').value, 10)` rounds (1 decimal) to `fact('mlt-sau-10-nam').value`; `rule72(fact('mlt-lai-suat').value)` is `72/7` and `fact('mlt-quy-tac-72').value / 7` equals it; `doublingTime(7)` is within 0.1 of `rule72(7)`; for 200 seeded (b, x): `logBase(b, pow(b, x))` returns x within 1e-9 relative; `compound` exceeds `simple` for every year ≥ 2 with r > 0; `pow(a, m + n) = pow(a, m)·pow(a, n)` (1e-9 relative).
**Guided steps and formula panel (placeholder).** Formulas: `aᵐ · aⁿ = aᵐ⁺ⁿ`; `log_b(aⁿ) = n·log_b(a)`; `A = P(1 + r)ⁿ`; `thời gian gấp đôi ≈ 72 / r%`. Candidate steps: (1) 2¹⁰; (2) chuyển trục sang logarit và thấy đường thẳng; (3) sang lãi kép 7 %; (4) kéo số năm đến 10; (5) so với lãi đơn; (6) đọc quy tắc 72.

---
## Lesson 12: `day-so-va-cap-so` (Toán, s3, module `DaySoVaCapSo`)
Concepts `cap-so-cong`, `cap-so-nhan`, `gioi-han-day`. Fact prefix `mds-`. May link lessons 10 and 11. Stage s3: its prerequisites in other lessons must be stage ≤ s3.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mds-gauss-100 | cap-so-cong | 1 + 2 + ... + 100 = 5050. | 5050 0 "" | toan 11 |
| mds-gauss-cap | cap-so-cong | Ghép các số thành 50 cặp, mỗi cặp (đầu + cuối) cùng có tổng 101: 50 × 101 = 5050. | 101 0 "" | toan 11 |
| mds-nua-10 | cap-so-nhan | 1/2 + 1/4 + ... + 1/1024 = 1023/1024, tử số là 1023. | 1023 0 "" | toan 11 |
| mds-nua-mau | cap-so-nhan | Mẫu số của tổng đó là 1024 = 2¹⁰. | 1024 0 "" | toan 11 |
| mds-gioi-han | gioi-han-day | Cộng mãi 1/2 + 1/4 + 1/8 + ... thì tổng tiến tới 1 nhưng không bao giờ vượt quá 1. | 1 0 "" | toan 11 |
| mds-chin-vo-han | gioi-han-day | 0,999... (chín lặp vô hạn) bằng đúng 1. | none | toan 11 |
| mds-fib-10 | gioi-han-day | Dãy Fibonacci 1, 1, 2, 3, 5, 8, ...: số hạng thứ 10 là 55. | 55 0 "" | toan 11, ext Hardy |
| mds-ti-le-vang | gioi-han-day | Tỉ số hai số Fibonacci liên tiếp tiến tới (1 + √5)/2 ≈ 1,61803. | 161803 -5 "" | toan 11, ext Hardy |
`scene.facts`: all eight. Add `private def Hardy` text as in SOW 33.
**Lean theorems** (compiled; copy verbatim, helpers included):
```lean
def sumTo : Nat → Nat | 0 => 0 | n+1 => sumTo n + (n+1)
theorem gauss : ∀ n, 2 * sumTo n = n * (n+1) := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => simp [sumTo]; grind
def geoSum (r : Nat) : Nat → Nat | 0 => 0 | n+1 => geoSum r n + r^n
theorem geo_half : ∀ n, (2-1) * geoSum 2 n + 1 = 2^n := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => simp [geoSum] at *; grind
def geo9 : Nat → Nat | 0 => 0 | n+1 => 10 * geo9 n + 9
theorem nines : ∀ n, geo9 n + 1 = 10 ^ n := by
  intro n; induction n with
  | zero => rfl
  | succ n ih => simp [geo9, Nat.pow_succ]; grind
def fib : Nat → Nat | 0 => 0 | 1 => 1 | n+2 => fib n + fib (n+1)
theorem cassini : ∀ n < 25, ((fib (n+1) : Int))^2 - (fib n : Int) * fib (n+2) = (-1)^n := by decide +kernel
```
The implementer must re-compile this block exactly (the `def`s are in `Knowledge.Data.Lessons.DaySoVaCapSo`); if any proof breaks, fix the proof, not the statement, and report what changed. Claims: (1) `gauss` "2 · (1 + 2 + ... + n) = n(n + 1) với mọi n: với n = 100 cho tổng 5050." (2) `geo_half` "(1/2 + ... ) dạng nguyên: 1 + 2 + 4 + ... + 2ⁿ⁻¹ + 1 = 2ⁿ, tức phần còn thiếu để đến 1 sau n bước là 1/2ⁿ." (3) `nines` "99...9 (n chữ số 9) + 1 = 10ⁿ: phần còn thiếu của 0,99...9 so với 1 là 1/10ⁿ, tiến về 0, nên 0,999... = 1." `cassini` stays in the file, and is quoted in the lesson only as "một đẳng thức đẹp mà Lean đã kiểm cho n < 25" with no claim.
**Core ideas (vi):** 1. Cấp số cộng: số hạng sau hơn số hạng trước một hiệu không đổi; tổng n số hạng bằng n × (đầu + cuối) / 2: 1 + ... + 100 = {q:mds-gauss-100} nhờ các cặp có tổng {q:mds-gauss-cap}. 2. Cấp số nhân: số hạng sau gấp trước một tỉ số không đổi; khi |tỉ số| < 1 tổng vô hạn hữu hạn: 1/2 + 1/4 + ... + 1/1024 = {q:mds-nua-10}/{q:mds-nua-mau}. 3. Giới hạn: tổng tiến tới {q:mds-gioi-han} mà không vượt; vì vậy 0,999... = 1 ({q:mds-chin-vo-han}). 4. Fibonacci: số hạng thứ 10 là {q:mds-fib-10}; tỉ số hai số liên tiếp tiến tới tỉ lệ vàng {q:mds-ti-le-vang}.
**Lead:** "Một dãy số là một danh sách có quy luật, và câu hỏi hay nhất về nó là: nếu đi mãi thì nó đi về đâu."
**Sections:** "Cấp số cộng và mẹo ghép cặp"; "Cấp số nhân"; "Giới hạn: đi mãi mà không vượt"; "Fibonacci và tỉ lệ vàng" (tỉ số 55/34, 89/55... tính bằng sim; chỉ giá trị giới hạn là fact).
**Confusions:** (1) "Tổng vô hạn không tự động là vô hạn: 1/2 + 1/4 + ... chỉ tiến tới 1." (2) "Nhưng không phải tổng vô hạn nào cũng hữu hạn: 1 + 1/2 + 1/3 + ... không tiến tới số nào." (state qualitatively, no fact) (3) "0,999... không 'gần bằng' 1, nó bằng 1: không có số nào nằm giữa."
**Self-check:** (1) 2 + 4 + 6 + ... + 20? (110.) (2) 1 + 1/3 + 1/9 + ... tiến tới? (3/2.) (3) 1/3 = 0,333...: nhân 3 hai vế thì được gì? (1 = 0,999....)
**Scene `day-so-va-cap-so`**: two modes.
- *Cầu thang Gauss*: columns of height 1..n (n slider 2 to 30, default 10) as boxes; a second copy flipped and stacked beside it to form a rectangle `n × (n+1)`; readouts: sum, `n(n+1)/2`, and a button "n = 100" showing the numbers 5050 and 101 without drawing 100 columns (the drawing stays at 30).
- *Chia đôi*: a unit square split repeatedly: slider "Số bước" 1 to 12 (default 10) and slider "Tỉ số" 0.1 to 0.9 (default 0.5) for the geometric ratio; boxes of area `r^k`, total filled area vs 1, and a readout of the remaining gap; at r = 0.5 and 10 steps the sum shows 1023/1024.
Labels (vi): `mode-gauss` "Cầu thang Gauss"; `mode-halve` "Chia đôi"; `n` "n"; `sum` "Tổng 1 + ... + n = {s}"; `formula` "n(n + 1) / 2 = {s}"; `n100` "n = 100"; `pairs` "{p} cặp, mỗi cặp {c}: {s}"; `steps` "Số bước"; `ratio` "Tỉ số"; `filled` "Đã tô: {x}"; `gap` "Còn thiếu: {x}"; `limit` "Giới hạn: {x}" (1/(1 − r) for the sum a₁/(1 − r) in the generalized case: define by the ratio: first term r, sum r/(1 − r)); `fib` "Fibonacci". Caption: ranges and the drawn units are scene choices; sums, gaps and limits are computed. alt: "Các cột 1 đến n ghép thành hình chữ nhật, và hình vuông được chia đôi liên tiếp với phần còn thiếu thu nhỏ dần."
Note on the second mode: with the "Tỉ số" slider the first term is r and the sum of k terms is `r(1 − r^k)/(1 − r)`; the default (r = 0.5) gives the facts' 1023/1024 at k = 10 and the limit r/(1 − r) = 1.
**Sim `math-sequence.js`**: `arithSum(first, last, n) = n·(first + last)/2`; `geoSumTerms(a1, r, k)`; `geoLimit(a1, r)` (null when `|r| ≥ 1`); `fibonacci(n)` (1-indexed, `fibonacci(1) = fibonacci(2) = 1`); `fibRatios(k) -> number[]` (ratios `F(i+1)/F(i)`); `partialSums(terms)`.
**Test `math-sequence.test.mjs`**: `arithSum(1, 100, 100)` equals `fact('mds-gauss-100').value` and `1 + 100` equals `fact('mds-gauss-cap').value`; `geoSumTerms(0.5, 0.5, 10) · 1024` equals `fact('mds-nua-10').value` and `1/0.5^10` equals `fact('mds-nua-mau').value`; `geoLimit(0.5, 0.5)` equals `fact('mds-gioi-han').value`; for 100 seeded (a1, r) with `|r| < 1`: partial sums converge to `geoLimit` (distance after 200 terms below 1e-9 relative to the scale); `geoLimit(1, 1)` is `null`; `fibonacci(10)` equals `fact('mds-fib-10').value`; the last of `fibRatios(40)` is within 1e-5 of `(1+√5)/2` and rounds to `fact('mds-ti-le-vang').value`; `fibonacci(n+1)² − fibonacci(n)·fibonacci(n+2)` alternates in sign (Cassini) for n = 1..30.
**Guided steps and formula panel (placeholder).** Formulas: `1 + 2 + ... + n = n(n+1)/2`; `a₁ + a₁r + ... + a₁rᵏ⁻¹ = a₁(1 − rᵏ)/(1 − r)`; `tổng vô hạn = a₁/(1 − r)` (|r| < 1); `Fₙ₊₂ = Fₙ + Fₙ₊₁`. Candidate steps: (1) cột 1 đến 10; (2) ghép hai cầu thang thành hình chữ nhật; (3) bấm n = 100; (4) sang chia đôi, tăng số bước đến 12; (5) kéo tỉ số về 0,9 và xem tổng đi về r/(1 − r).

---
## Acceptance (run all)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
lake exe export
node scripts/render.mjs
node --test tests/sim/math-quadratic.test.mjs tests/sim/math-exponent.test.mjs tests/sim/math-sequence.test.mjs
node scripts/check.mjs --only phuong-trinh-bac-hai,luy-thua-va-logarit,day-so-va-cap-so
npm test
grep -rn "sách giáo khoa\|SGK\|textbook\|Lớp [0-9]" dist/bai/phuong-trinh-bac-hai dist/bai/luy-thua-va-logarit dist/bai/day-so-va-cap-so && echo FOUND || echo clean
```
Expected: no Lean error (report compile times; `decide +kernel` blocks may take several seconds); `# fail 0`; `CHECK PASSED`; `clean`. Screenshots (1280 and 390) of the three pages and look: the log-axis toggle turns the exponential into a straight line; the 12-step halving does not leave stray boxes. Report as in `brief-r3.md` section 7, plus any theorem you had to change.
