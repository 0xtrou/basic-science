# SOW R3-31: Toán học, "Số nguyên và số nguyên tố", "Phân số, số thập phân và phần trăm", "Biểu thức và phương trình bậc nhất" (wave M1)

Read, in this order: `brief-r3.md`, `sow-r3-00f-math-registry.md` (sections 4 and 9 are binding for you: the theorem registry and the math overrides), this file. Registry, plan rows, concepts and stubs already exist (SOW 00f). The Vietnamese text below is binding; you write the English side as a faithful translation (same meaning, same numbers, same `{q:id}` markers). Tone: adults, plain and respectful, no textbook words, no grade numbers anywhere reader-facing.

Sources: `private def toan (lop : Nat) : Source := { subject := .toan, lop }`; `private def ext (c : String) : Source := { subject := .toan, lop := 0, ext := some c }` with `Hardy = "Hardy, G. H. and Wright, E. M. (1979). An Introduction to the Theory of Numbers, 5th ed. Oxford University Press."`.
May link to: the 14 originals (for example `[Chuyển động và lực](lesson:chuyen-dong-va-luc)`), `do-luong-va-don-vi` if its SOW is accepted; inside this SOW lesson 2 may link lesson 1, lesson 3 may link lessons 1 and 2. No other math lesson.

## Files you own
`Knowledge/Data/Lessons/SoNguyenVaSoNguyenTo.lean`, `PhanSoVaPhanTram.lean`, `BieuThucVaPhuongTrinh.lean` (same folder); `web/static/assets/scenes/so-nguyen-va-so-nguyen-to.js`, `phan-so-va-phan-tram.js`, `bieu-thuc-va-phuong-trinh.js`; `web/static/assets/sim/math-numtheory.js`, `math-fraction.js`, `math-equation.js`; `tests/sim/math-numtheory.test.mjs`, `math-fraction.test.mjs`, `math-equation.test.mjs`.

---
## Lesson 1: `so-nguyen-va-so-nguyen-to` (Toán, s1, module `SoNguyenVaSoNguyenTo`)
Concepts `so-nguyen`, `uoc-boi`, `so-nguyen-to` (exactly). Fact prefix `msn-`.

| id | concept | statement (vi) | quantity (mantissa exp10 unit) | sources |
|---|---|---|---|---|
| msn-nhiet-do-am | so-nguyen | Số nguyên gồm các số đếm, số 0 và số đối của chúng; số âm đo những lượng nằm dưới mốc, ví dụ nhiệt độ −10 °C. | -10 0 °C | toan 6 |
| msn-ucln-12-18 | uoc-boi | Ước chung lớn nhất của 12 và 18 là 6. | 6 0 "" | toan 6 |
| msn-bcnn-12-18 | uoc-boi | Bội chung nhỏ nhất của 12 và 18 là 36. | 36 0 "" | toan 6 |
| msn-tich-ucln-bcnn | uoc-boi | Tích ƯCLN × BCNN bằng tích hai số: 6 × 36 = 12 × 18 = 216. | 216 0 "" | toan 6 |
| msn-nguyen-to-100 | so-nguyen-to | Có đúng 25 số nguyên tố không vượt quá 100. | 25 0 "" | toan 6 |
| msn-nguyen-to-chan | so-nguyen-to | 2 là số nguyên tố chẵn duy nhất; mọi số nguyên tố khác đều lẻ. | 2 0 "" | toan 6 |
| msn-phan-tich-360 | so-nguyen-to | Mọi số lớn hơn 1 phân tích được thành tích các số nguyên tố theo đúng một cách (không kể thứ tự): 360 = 2³ · 3² · 5. | 360 0 "" | toan 6, ext Hardy |
`scene.facts`: `msn-ucln-12-18, msn-bcnn-12-18, msn-nguyen-to-100, msn-phan-tich-360`. `scene.data` empty.

**Lean theorems** (compiled in Lean 4.37; copy verbatim; the helper is a plain `def`):
```lean
def isPrimeB (n : Nat) : Bool := 2 ≤ n && (List.range n).all fun d => d < 2 || n % d != 0
theorem primes_to_100 : ((List.range 101).filter isPrimeB).length = 25 := by decide +kernel
theorem gcd_lcm_product : ∀ a b : Nat, Nat.gcd a b * Nat.lcm a b = a * b := Nat.gcd_mul_lcm
theorem even_prime_below_300 : ∀ n < 300, isPrimeB n = true → n % 2 = 0 → n = 2 := by decide +kernel
```
Claims (note vi): (1) `primes_to_100`: "Lean đếm: có đúng 25 số nguyên tố từ 0 đến 100. Ở đây \"n là số nguyên tố\" được kiểm bằng phép thử: n ≥ 2 và n không chia hết cho số nào từ 2 đến n − 1." (2) `gcd_lcm_product`: "Với mọi cặp số tự nhiên a, b: ƯCLN(a, b) × BCNN(a, b) = a × b." (3) `even_prime_below_300`: "Với mọi n < 300: nếu n là số nguyên tố và chẵn thì n = 2."

**Core ideas (vi, binding):**
1. Số nguyên gồm các số đếm, số 0 và số đối của chúng. Số âm đo những lượng nằm dưới một mốc, như −10 °C hay độ sâu dưới mực nước biển.
2. Ước của một số là số chia hết được nó; bội là kết quả của phép nhân. ƯCLN và BCNN của hai số liên hệ với nhau: ƯCLN × BCNN = tích hai số.
3. Số nguyên tố chỉ có đúng hai ước là 1 và chính nó. Có {q:msn-nguyen-to-100} số nguyên tố không vượt quá 100, và 2 là số chẵn duy nhất trong chúng.
4. Mọi số lớn hơn 1 là tích các số nguyên tố theo đúng một cách: 360 = 2³ · 3² · 5. Vì thế số nguyên tố là "viên gạch" của mọi số.
5. Thuật toán Ơ-clít tìm ƯCLN bằng cách cắt hình chữ nhật thành các hình vuông: hình vuông cuối cùng có cạnh bằng ƯCLN.
**Lead:** "Số nguyên là những con số quen thuộc nhất, nhưng bên trong có một cấu trúc rất gọn: mọi số được ghép từ vài viên gạch gọi là số nguyên tố."
**Sections:**
- "Số âm: đi xuống dưới mốc": nhiệt độ −10 °C ({q:msn-nhiet-do-am}); trục số; so sánh −3 < −2; cộng và trừ trên trục số (đi sang phải hay sang trái).
- "Ước, bội, ƯCLN và BCNN" with a table of divisors of 12 and of 18 (caption "Ước của 12 và 18"; header: Số / Các ước; rows 12: 1, 2, 3, 4, 6, 12; 18: 1, 2, 3, 6, 9, 18) and the working: 18 = 1 × 12 + 6, 12 = 2 × 6 nên ƯCLN = {q:msn-ucln-12-18}; BCNN = 12 × 18 ÷ 6 = {q:msn-bcnn-12-18}; tích {q:msn-tich-ucln-bcnn}.
- "Số nguyên tố và rây Ơ-ra-tô-xten": cách gạch bội của 2, 3, 5, 7 (chỉ cần tới 7 vì 11² > 100); còn lại {q:msn-nguyen-to-100} số; vì sao chỉ cần thử tới √n; 2 là số chẵn duy nhất ({q:msn-nguyen-to-chan}); có vô hạn số nguyên tố (nêu một câu, không cần chứng minh).
- "Phân tích ra thừa số nguyên tố": 360 ÷ 2 = 180, ÷ 2 = 90, ÷ 2 = 45, ÷ 3 = 15, ÷ 3 = 5 nên 360 = 2³ · 3² · 5 ({q:msn-phan-tich-360}); dùng để tìm ƯCLN và BCNN.
**Confusions:** (1) "1 không phải là số nguyên tố, vì nó chỉ có một ước; 2 là số nguyên tố chẵn duy nhất." (2) "−3 nhỏ hơn −2: số âm càng xa 0 thì càng nhỏ." (3) "Số nguyên tố không phải là 'số lẻ': 9 và 15 lẻ nhưng không nguyên tố."
**Self-check:** (1) ƯCLN và BCNN của 12 và 18? (6 và 36, vì 12 × 18 ÷ 6.) (2) 91 có phải số nguyên tố không? (Không: 91 = 7 × 13.) (3) Phân tích 84 ra thừa số nguyên tố. (84 = 2² · 3 · 7.)
**Scene `so-nguyen-va-so-nguyen-to`**: two modes (buttons).
- *Rây*: a 10 × 10 board of 100 cubes (`InstancedMesh`, no outlines), numbered 1 to 100 by position (numbers shown only for the picked cell through a label; the grid itself is unlabelled to stay readable at 390 px). Colours by role: not yet examined (`muted`), prime (`good`), crossed-out composite (`bad`, lowered by 40 % in height), 1 (`muted` flat). Buttons "Bước tiếp" (processes the next prime p: crosses its new multiples from p²), "Chạy hết", "Đặt lại"; slider "Chọn số n" 2 to 100: the picked cube is lifted and outlined and a readout shows its factorisation `n = 2³ · 3² · 5` (or "n là số nguyên tố"). Readouts: "Đã tìm thấy k số nguyên tố"; after the last step "Tất cả: k số nguyên tố không vượt quá 100".
- *ƯCLN bằng hình vuông*: sliders "Số a" and "Số b" (1 to 60, defaults 12 and 18: scene choices equal to the lesson example); a flat rectangle of width a and height b built from the squares of `euclidSquares(a, b)` (thin boxes, each with its own colour from a cycle of palette roles, ink edges); the smallest square is outlined. Readouts: ƯCLN, BCNN, "a × b = ƯCLN × BCNN = p".
Facts used: the four in `scene.facts`. Labels (keys → vi): `mode-sieve` "Rây số nguyên tố"; `mode-gcd` "ƯCLN bằng hình vuông"; `step` "Bước tiếp"; `run` "Chạy hết"; `reset` "Đặt lại"; `pick` "Chọn số n"; `factor` "n = {f}"; `is-prime` "{n} là số nguyên tố"; `found` "Đã tìm thấy {k} số nguyên tố"; `total` "Tất cả: {k} số nguyên tố không vượt quá 100"; `a` "Số a"; `b` "Số b"; `gcd` "ƯCLN = {g}"; `lcm` "BCNN = {l}"; `identity` "a × b = ƯCLN × BCNN = {p}"; `prime` "Số nguyên tố"; `composite` "Hợp số"; `pending` "Chưa xét". Caption: the grid size and slider ranges are scene choices; every prime, factorisation, GCD and LCM shown is computed from the sim. alt (at most 140): "Bảng 100 số để rây số nguyên tố và hình chữ nhật cắt thành hình vuông để tìm ƯCLN."
**Sim `math-numtheory.js`** (pure, no imports): `gcd(a, b)`; `lcm(a, b)`; `isPrime(n)` (trial division to √n); `primesUpTo(n) -> number[]`; `sieveSteps(n) -> [{ p, crossed: number[] }]` (for each prime p with p² ≤ n in increasing order: the multiples of p from p² that no earlier step crossed); `sieveResult(n) -> boolean[]` (index 0 to n, true = prime); `factorize(n) -> [[p, e], ...]` for n ≥ 2; `euclidSquares(a, b) -> [{ x, y, side }]` (tiles the a-wide, b-tall rectangle with origin (0, 0): while the rest is not empty, if width ≥ height cut `floor(width/height)` squares of side `height` along x, else cut `floor(height/width)` squares of side `width` along y).
**Test `math-numtheory.test.mjs`**: `primesUpTo(100).length` equals `fact('msn-nguyen-to-100').value`; the only even prime in `primesUpTo(300)` equals `fact('msn-nguyen-to-chan').value`; `gcd(12, 18)` and `lcm(12, 18)` equal `fact('msn-ucln-12-18').value` and `fact('msn-bcnn-12-18').value`; `gcd(12,18) * lcm(12,18)` equals `fact('msn-tich-ucln-bcnn').value`; for all 1 ≤ a, b ≤ 60: `gcd * lcm === a * b`; `factorize(360)` is `[[2,3],[3,2],[5,1]]` and the product of `p ** e` returns `fact('msn-phan-tich-360').value`; for every n in 2 to 500 the product of the factorisation is n and every factor is prime; `sieveResult(500)` agrees with `isPrime` on every n; the union of all `crossed` lists of `sieveSteps(100)` plus `primesUpTo(100)` plus 1 covers 1 to 100 exactly once (disjoint); `euclidSquares(18, 12)` is `[{x:0,y:0,side:12},{x:12,y:0,side:6},{x:12,y:6,side:6}]`; for all 1 ≤ a, b ≤ 40 the squares' areas sum to `a * b` and the smallest side equals `gcd(a, b)`.
**Guided steps and formula panel (placeholder).** Not specified yet: SOW 00c's amendment of `brief-r3.md` defines the fields. Leave them out until it lands. Formulas to feed the panel: `ƯCLN(a, b) × BCNN(a, b) = a · b`; `n = p₁^e₁ · p₂^e₂ · …`; `a = q · b + r` (Euclid). Candidate guided steps: (1) chọn một số trên bảng; (2) gạch bội của 2; (3) gạch bội của 3; (4) đọc các số còn lại; (5) chuyển sang hình chữ nhật 18 × 12 và cắt hình vuông.

---
## Lesson 2: `phan-so-va-phan-tram` (Toán, s1, module `PhanSoVaPhanTram`)
Concepts `phan-so`, `so-thap-phan`, `ti-le-phan-tram`. Fact prefix `mps-`. May link lesson 1 (`[Số nguyên và số nguyên tố](lesson:so-nguyen-va-so-nguyen-to)`) for "BCNN".

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mps-mau-chung-2-3 | phan-so | Để cộng 1/2 và 1/3 ta quy đồng về mẫu chung nhỏ nhất, là BCNN của 2 và 3, tức 6. | 6 0 "" | toan 6 |
| mps-tong-tu | phan-so | 1/2 + 1/3 = 3/6 + 2/6 = 5/6: tử số của tổng là 5. | 5 0 "" | toan 6 |
| mps-tong-mau | phan-so | Mẫu số của tổng 5/6 là 6. | 6 0 "" | toan 6 |
| mps-chu-ki-1-7 | so-thap-phan | Phân số 1/7 viết thành số thập phân vô hạn tuần hoàn 0,142857142857… với chu kì gồm 6 chữ số. | 6 0 "" | toan 6 |
| mps-gia-goc | ti-le-phan-tram | Một món hàng có giá gốc 100 (đơn vị tiền bất kì). | 100 0 "" | toan 7 |
| mps-giam | ti-le-phan-tram | Cửa hàng giảm giá 20 %. | 20 0 % | toan 7 |
| mps-tang | ti-le-phan-tram | Sau đó cửa hàng tăng giá 20 %. | 20 0 % | toan 7 |
| mps-gia-cuoi | ti-le-phan-tram | Giảm 20 % rồi tăng 20 % cho giá 96, không phải 100: 100 × 0,8 × 1,2 = 96. | 96 0 "" | toan 7 |
`scene.facts`: `mps-mau-chung-2-3, mps-tong-tu, mps-tong-mau, mps-chu-ki-1-7, mps-gia-goc, mps-giam, mps-tang, mps-gia-cuoi`.

**Lean theorems:**
```lean
theorem frac_add_1_2_1_3 : (1 * 3 + 1 * 2) * 6 = 5 * (2 * 3) := by decide
theorem period_of_one_seventh : 10^6 % 7 = 1 ∧ ∀ k < 6, 0 < k → 10^k % 7 ≠ 1 := by decide +kernel
theorem down_then_up_percent : 100 * 80 * 120 = 96 * 10000 := by decide
```
Claims: (1) "Lean kiểm tra 1/2 + 1/3 = 5/6 ở dạng nhân chéo (không dùng số hữu tỉ): (1·3 + 1·2) · 6 = 5 · (2·3)." (2) "Lean chứng minh 10⁶ chia 7 dư 1 và không lũy thừa nào 10ᵏ (0 < k < 6) làm được điều đó: vì thế 1/7 lặp lại sau đúng 6 chữ số." (3) "Lean kiểm tra 100 × 80 % × 120 % = 96 dưới dạng số nguyên: 100 · 80 · 120 = 96 · 10 000."

**Core ideas (vi):** 1. Phân số là một phần của cái toàn thể: tử số đếm các phần, mẫu số cho biết cái toàn thể được chia thành bao nhiêu phần bằng nhau. 2. Chỉ cộng được các phần cùng cỡ, nên khi cộng phân số ta quy đồng về mẫu chung nhỏ nhất (BCNN của các mẫu): 1/2 + 1/3 = {q:mps-tong-tu}/{q:mps-tong-mau}. 3. Số thập phân là phân số viết bằng chữ số: hoặc dừng lại (1/4 = 0,25) hoặc lặp lại mãi (1/7 có chu kì {q:mps-chu-ki-1-7} chữ số). 4. Phần trăm là phân số có mẫu 100: 20 % = 20/100 = 1/5. 5. Các lần tăng giảm phần trăm không triệt tiêu nhau vì mỗi lần tính trên một số gốc khác: {q:mps-gia-goc} giảm {q:mps-giam} rồi tăng {q:mps-tang} còn {q:mps-gia-cuoi}.
**Lead:** "Phân số, số thập phân và phần trăm là ba cách viết cùng một ý: một phần của một cái toàn thể."
**Sections:** "Phân số là gì" (cái bánh chia phần; phân số bằng nhau 1/2 = 2/4 = 3/6; rút gọn bằng ƯCLN); "Cộng phân số" (ví dụ 1/2 + 1/3: quy đồng mẫu {q:mps-mau-chung-2-3}, 3/6 + 2/6 = 5/6; vì sao không được cộng tử với tử, mẫu với mẫu: 1/2 + 1/2 không bằng 2/4); "Số thập phân" (chia dài 1 ÷ 7: các số dư lặp lại sau tối đa 6 bước nên chu kì không vượt quá 6; 1/4, 1/8 dừng vì mẫu chỉ có thừa số 2 và 5); "Phần trăm" (20 % của 50; tăng 10 % là nhân 1,1); "Giảm rồi tăng" (bảng ba dòng: giá gốc 100; sau giảm 20 % là 80; sau tăng 20 % là 96, thiếu 4; vì sao: 20 % của 80 chỉ là 16).
**Confusions:** (1) "1/2 + 1/3 không phải 2/5: không cộng tử với tử và mẫu với mẫu." (2) "Giảm 20 % rồi tăng 20 % không về giá cũ." (3) "0,999… không khác 1 (xem bài Dãy số khi bài đó có)": **do not link** (not yet written); write only "0,999… bằng đúng 1; bài về dãy số sẽ giải thích" **without a link and without naming a lesson**. (4) "Phân số lớn hơn không nhất thiết có mẫu lớn hơn: 1/3 lớn hơn 1/5."
**Self-check:** (1) 1/4 + 1/6 bằng bao nhiêu? (5/12: mẫu chung 12, 3/12 + 2/12.) (2) Một món hàng giá 200 giảm 10 % rồi giảm thêm 10 %: giá cuối? (162, không phải 160.) (3) 1/13 có chu kì không quá bao nhiêu chữ số? (Không quá 12, vì chỉ có 12 số dư khác 0; thực tế là 6.)
**Scene `phan-so-va-phan-tram`**: three modes.
- *Cộng phân số*: sliders "Tử a" (0 to b), "Mẫu b" (1 to 12), "Tử c" (0 to d), "Mẫu d" (1 to 12), defaults 1/2 and 1/3 (scene choices); three horizontal bars of length 6 units (the sum bar of length 12 for 0 to 2): each bar is split into `denominator` equal slabs, the first `numerator` slabs coloured; the sum bar is split into `common` = lcm(b, d) slabs and shows the two addends stacked in different colours; readouts "a/b + c/d = n/d" (reduced), the common denominator, decimal and percent. Facts used for the default check only (the test).
- *Chia dài*: sliders "Tử p" (1 to 30) and "Mẫu q" (2 to 30); a row of 24 cubes, one per decimal digit, height proportional to the digit, the repeating block drawn in the `accent` colour and the non-repeating part in `muted`; readouts "p/q = 0,142857…", "Chu kì: k chữ số" or "Hữu hạn". Default p = 1, q = 7.
- *Phần trăm*: sliders "Giảm" 0 to 50 % and "Tăng" 0 to 50 % (defaults = `mps-giam`, `mps-tang`); three columns (heights from the sim): giá gốc (`mps-gia-goc`), sau khi giảm, sau khi tăng; readout the final price and the gap to the original.
Labels (vi): `mode-add` "Cộng phân số"; `mode-decimal` "Chia dài"; `mode-percent` "Phần trăm"; `num-a` "Tử a"; `den-b` "Mẫu b"; `num-c` "Tử c"; `den-d` "Mẫu d"; `sum` "{a}/{b} + {c}/{d} = {n}/{m}"; `common` "Mẫu chung nhỏ nhất: {l}"; `as-decimal` "Số thập phân: {x}"; `as-percent` "Phần trăm: {x} %"; `num-p` "Tử p"; `den-q` "Mẫu q"; `digits` "{p}/{q} = {x}"; `period` "Chu kì: {k} chữ số"; `finite` "Số thập phân hữu hạn"; `drop` "Giảm"; `rise` "Tăng"; `base` "Giá gốc"; `after-drop` "Sau khi giảm"; `after-rise` "Sau khi tăng"; `gap` "Chênh lệch so với giá gốc: {g}". Caption: slider ranges and the 24-digit window are scene choices; fractions, digits, periods and prices are computed. alt: "Thanh phân số để cộng 1/2 và 1/3, chia dài 1/7 và cột giá khi giảm rồi tăng 20 %."
**Sim `math-fraction.js`**: `reduce(n, d) -> {n, d}`; `add(a, b, c, d) -> {n, d, common}` (`common = lcm(b, d)` computed locally, no import needed); `toDecimal(n, d, count) -> { intPart, pre: number[], period: number[], digits: number[] }` (long division with remainder memo; `digits` = the first `count` digits after the point; `period = []` when it terminates); `periodLength(d) -> number` (period of 1/d); `percentChange(v, p) -> v * (1 + p / 100)`; `chain(v, [p1, p2, ...]) -> number[]` (v and the value after each change).
**Test `math-fraction.test.mjs`**: `add(1,2,1,3)` gives `n` = `fact('mps-tong-tu').value`, `d` = `fact('mps-tong-mau').value`, `common` = `fact('mps-mau-chung-2-3').value`; `reduce(6, 8)` is 3/4; for 300 seeded random (mulberry32(7)) cases with b, d in 1..12: `add` agrees with float a/b + c/d within 1e-12 and the result is in lowest terms; `periodLength(7)` equals `fact('mps-chu-ki-1-7').value`; `toDecimal(1,7,12).digits` is `[1,4,2,8,5,7,1,4,2,8,5,7]`; `toDecimal(1,4,4)` has `pre` `[2,5]` and `period` `[]`; `toDecimal(1,6,4)` has `pre` `[1]`, `period` `[6]`; for d in 2..60: `periodLength(d) <= d - 1`; the digits of `toDecimal(n, d, 40)` rebuild n/d within 1e-12; `chain(fact('mps-gia-goc').value, [-fact('mps-giam').value, fact('mps-tang').value])` ends at `fact('mps-gia-cuoi').value` (within 1e-9).
**Guided steps and formula panel (placeholder).** Formulas: `a/b + c/d = (a·d + c·b)/(b·d)`; `p % = p/100`; `giá mới = giá cũ × (1 ± p/100)`. Candidate steps: (1) chọn 1/2 và 1/3; (2) chia lại cả hai thanh thành 6 phần; (3) cộng các phần tô; (4) rút gọn; (5) đổi sang số thập phân; (6) thử giảm rồi tăng 20 %.

---
## Lesson 3: `bieu-thuc-va-phuong-trinh` (Toán, s1, module `BieuThucVaPhuongTrinh`)
Concepts `bieu-thuc-dai-so`, `phuong-trinh-bac-nhat`. Fact prefix `mpt-`. May link lessons 1 and 2.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mpt-ve-trai-vd | bieu-thuc-dai-so | Khi x = 4 thì biểu thức 2x + 3 có giá trị 11. | 11 0 "" | toan 7 |
| mpt-nghiem-vd | phuong-trinh-bac-nhat | Phương trình 2x + 3 = 11 có đúng một nghiệm: x = 4. | 4 0 "" | toan 8 |
| mpt-khoang-cach | phuong-trinh-bac-nhat | Hai xe cách nhau 120 km, chạy ngược chiều về phía nhau. | 120 0 km | toan 8 |
| mpt-van-toc-1 | phuong-trinh-bac-nhat | Xe thứ nhất chạy với vận tốc 40 km/h. | 40 0 km/h | toan 8 |
| mpt-van-toc-2 | phuong-trinh-bac-nhat | Xe thứ hai chạy với vận tốc 20 km/h. | 20 0 km/h | toan 8 |
| mpt-thoi-gian-gap | phuong-trinh-bac-nhat | Hai xe gặp nhau sau 2 giờ, vì 40t + 20t = 120 cho t = 2. | 2 0 h | toan 8 |
| mpt-vo-so-nghiem | phuong-trinh-bac-nhat | Phương trình 0·x = 0 nghiệm đúng với mọi x, còn 0·x = 5 không có nghiệm nào. | none | toan 8 |
`scene.facts`: `mpt-ve-trai-vd, mpt-nghiem-vd, mpt-khoang-cach, mpt-van-toc-1, mpt-van-toc-2, mpt-thoi-gian-gap`.
**Lean theorems:**
```lean
theorem solve_2x_plus_3 : ∀ x : Int, 2*x + 3 = 11 ↔ x = 4 := by intro x; omega
theorem same_on_both_sides : ∀ a b c : Int, a = b → a + c = b + c := by intro a b c h; omega
theorem cars_meet : 120 = (40 + 20) * 2 := by decide
```
Claims: (1) "Với mọi số nguyên x: 2x + 3 = 11 khi và chỉ khi x = 4 (nghiệm duy nhất)." (2) "Cộng cùng một số vào hai vế bằng nhau thì hai vế vẫn bằng nhau: lý do vì sao các phép biến đổi giữ nguyên nghiệm." (3) "Lean kiểm tra phép tính của bài toán hai xe: 120 = (40 + 20) × 2."
**Core ideas:** 1. Chữ như x đứng thay cho một số chưa biết; biểu thức 2x + 3 là một "cỗ máy": cho x vào, ra một số. 2. Phương trình hỏi: x bằng bao nhiêu thì hai vế bằng nhau? Nó như chiếc cân thăng bằng. 3. Làm như nhau ở hai vế (cộng, trừ, nhân, chia cho cùng một số khác 0) thì cân vẫn thăng bằng và nghiệm không đổi. 4. Phương trình bậc nhất có đúng một nghiệm, hoặc vô nghiệm, hoặc vô số nghiệm. 5. Bài toán chuyển động thành phương trình: hai xe cách {q:mpt-khoang-cach}, chạy ngược chiều với {q:mpt-van-toc-1} và {q:mpt-van-toc-2} gặp nhau sau {q:mpt-thoi-gian-gap}.
**Lead:** "Phương trình là cách đặt một câu hỏi chính xác: số nào làm hai vế bằng nhau."
**Sections:** "Chữ thay cho số" (2x + 3 tại x = 4 cho {q:mpt-ve-trai-vd}); "Chiếc cân thăng bằng" (2x + 3 = 11: bớt 3 ở cả hai vế được 2x = 8, chia đôi được x = {q:mpt-nghiem-vd}; thử lại); "Một, không có hay vô số nghiệm" (2x + 3 = 2x + 5 vô nghiệm; 2x + 3 = 2x + 3 nghiệm đúng với mọi x; {q:mpt-vo-so-nghiem} is a none-fact, cite in words only); "Từ lời văn đến phương trình" (hai xe: sau t giờ xe 1 đi 40t km, xe 2 đi 20t km, gặp nhau khi tổng bằng 120: 40t + 20t = 120 nên t = {q:mpt-thoi-gian-gap}; link `[Chuyển động và lực](lesson:chuyen-dong-va-luc)` for vận tốc).
**Confusions:** (1) "Dấu bằng là hai vế cân nhau, không phải 'hãy tính ra kết quả'." (2) "Chuyển vế đổi dấu thực chất là cộng hay trừ cùng một số ở cả hai vế." (3) "Chia cho số 0 thì không được: 0·x = 5 không giải được bằng cách chia."
**Self-check:** (1) Giải 3x − 5 = 10. (x = 5.) (2) Phương trình 4x + 1 = 4x + 7 có nghiệm không? (Không: trừ 4x ở hai vế còn 1 = 7, sai.) (3) Hai xe cách nhau 150 km, đi ngược chiều 50 km/h và 25 km/h: bao lâu gặp nhau? (2 giờ.)
**Scene `bieu-thuc-va-phuong-trinh`: "Cân thăng bằng".** The equation is `a·x + b = c·x + d`, coefficients integers 0 to 9 by sliders (defaults a = 2, b = 3, c = 0, d = 11: the lesson example, a scene choice). A beam on a pivot (box on a cone) with a pan at each end; a left pan holds `a` cubes marked x (all of the same weight `x`) and `b` small unit cubes; the right pan `c` x-cubes and `d` unit cubes. Slider "Thử x" 0 to 12 step 0.25 sets the weight of an x-cube; the beam tilts by `atan(tilt / 8)` (clamped to 20°) with `tilt = leftValue − rightValue`, and is level exactly when x is the solution. Buttons: "Bớt đơn vị ở cả hai vế" (subtracts min(b, d) from both), "Bớt x ở cả hai vế" (subtracts min(a, c) x-cubes from both), "Chia cả hai vế" (divides every coefficient by the largest common divisor greater than 1, disabled if none), "Đặt lại". Readouts: the equation as text (`2x + 3 = 0x + 11`), "Nghiệm: x = 4" (a fraction like 5/2 shown as `5/2 = 2,5`), or "Vô nghiệm" / "Vô số nghiệm", and the tilt in kg-free units ("Chênh lệch: 3"). Honest caption: weights are positive in the picture, so a negative solution is shown in the readout but the beam cannot level; slider ranges are scene choices. Labels (vi): `left` "Vế trái"; `right` "Vế phải"; `a` "Số khối x ở vế trái"; `b` "Số đơn vị ở vế trái"; `c` "Số khối x ở vế phải"; `d` "Số đơn vị ở vế phải"; `try-x` "Thử x"; `sub-const` "Bớt đơn vị ở cả hai vế"; `sub-x` "Bớt x ở cả hai vế"; `divide` "Chia cả hai vế"; `reset` "Đặt lại"; `equation` "{eq}"; `solution` "Nghiệm: x = {x}"; `none` "Vô nghiệm"; `all` "Vô số nghiệm"; `diff` "Chênh lệch: {t}"; `level` "Cân thăng bằng". alt: "Chiếc cân với các khối x và khối đơn vị ở hai bên: tìm x để cân thăng bằng."
**Sim `math-equation.js`**: `solve(a, b, c, d) -> { kind, x }` for `a·x + b = c·x + d` (`kind` is `'one'`, `'none'` or `'all'`; `x` is `{ n, d }` in lowest terms with `d > 0`, or `null`); `leftValue(a, b, x)`; `rightValue(c, d, x)`; `tilt(a, b, c, d, x)` = left − right; `applyBoth({a,b,c,d}, op, k)` with `op` in `'addConst'` (b and d plus k), `'addX'` (a and c plus k), `'mul'` (all four times k, k ≠ 0), `'div'` (all four divided by k, or `null` if any is not divisible); `describe({a,b,c,d}) -> string` (`"2x + 3 = 0x + 11"`); `meetTime(distance, v1, v2) = distance / (v1 + v2)`.
**Test `math-equation.test.mjs`**: `solve(2, 3, 0, 11)` is `{kind:'one', x:{n:4, d:1}}` and `x.n / x.d` equals `fact('mpt-nghiem-vd').value`; `leftValue(2, 3, 4)` equals `fact('mpt-ve-trai-vd').value`; `solve(2,3,2,5).kind === 'none'`, `solve(2,3,2,3).kind === 'all'`; `solve(3,1,1,6)` gives `{n:5, d:2}`; 400 seeded cases (coefficients 0..9, `mulberry32(11)`): when `kind === 'one'`, `tilt` at `x = n/d` is within 1e-9 of 0, and `applyBoth` with each op (valid k) leaves `solve` unchanged; `tilt` is positive for x larger than the solution when `a > c` and negative when `a < c`; `applyBoth(..., 'div', 5)` on `{2,3,0,11}` is `null`; `meetTime(fact('mpt-khoang-cach').value, fact('mpt-van-toc-1').value, fact('mpt-van-toc-2').value)` equals `fact('mpt-thoi-gian-gap').value`.
**Guided steps and formula panel (placeholder).** Formulas: `a·x + b = c·x + d ⇒ x = (d − b)/(a − c)`; `quãng đường = vận tốc × thời gian`. Candidate steps: (1) đặt phương trình 2x + 3 = 11; (2) bớt 3 ở cả hai vế; (3) chia cả hai vế cho 2; (4) đặt x = 4 vào cân để thử lại; (5) đổi hệ số để thấy "vô nghiệm".

---
## Acceptance (run all)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
lake exe export
node scripts/render.mjs
node --test tests/sim/math-numtheory.test.mjs tests/sim/math-fraction.test.mjs tests/sim/math-equation.test.mjs
node scripts/check.mjs --only so-nguyen-va-so-nguyen-to,phan-so-va-phan-tram,bieu-thuc-va-phuong-trinh
npm test
grep -rn "sách giáo khoa\|SGK\|textbook\|Lớp [0-9]" dist/bai/so-nguyen-va-so-nguyen-to dist/bai/phan-so-va-phan-tram dist/bai/bieu-thuc-va-phuong-trinh && echo FOUND || echo clean
grep -c "lean-claim" dist/bai/so-nguyen-va-so-nguyen-to/index.html
```
Expected: no Lean error; `--release` passes (your three lessons must not appear as missing; the other 13 math lessons are hidden stubs); `# fail 0`; `CHECK PASSED (N pages)` with `N = 2 + 2 × 3` plus any course pages the checker adds (report N); `clean`; at least 1 `lean-claim`. Open the three pages in the screenshot run of `brief-r3.md` section 6 (1280 and 390) and look at them: the cubes of the sieve readable at 390 px, the beam level when x is the solution. Report as in `brief-r3.md` section 7, plus: the compile time of your Lean files, any theorem you had to change, and any English phrase you doubt.
