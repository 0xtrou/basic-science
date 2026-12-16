# SOW R3-35: Toán học, "Tổ hợp và xác suất", "Thống kê và phân phối" (wave M2)

Read, in this order: `brief-r3.md`, `sow-r3-00f-math-registry.md` (sections 4 and 9 are binding), this file. Registry, plan rows, concepts and stubs already exist. The Vietnamese text is binding; you write the English side (faithful translation, same numbers, same `{q:id}` markers). Tone: adults, plain and respectful; no textbook words, no grade numbers on the page.

Sources: `toan (lop : Nat)` and `ext (c : String)` as in SOW 33. Extension citations (internal, never rendered):
- `Feller = "Feller, W. (1968). An Introduction to Probability Theory and Its Applications, Vol. 1, 3rd ed. Wiley."`
- `Ross = "Ross, S. (2019). A First Course in Probability, 10th ed. Pearson."`
May link to: the 14 originals, `do-luong-va-don-vi` (lesson 14 uses it as cross-course prerequisite), and inside this SOW lesson 14 may link lesson 13. **Do not link lessons of SOWs 31 to 34 or 36**: SOW 37 adds those and the `xac-suat` link to the Lượng tử course.

## Files you own
`Knowledge/Data/Lessons/ToHopVaXacSuat.lean`, `ThongKeVaPhanPhoi.lean`; `web/static/assets/scenes/to-hop-va-xac-suat.js`, `thong-ke-va-phan-phoi.js`; `web/static/assets/sim/math-probability.js`, `math-statistics.js`; `tests/sim/math-probability.test.mjs`, `math-statistics.test.mjs`.
`math-statistics.js` imports `math-probability.js` (same SOW, same implementer).

---
## Lesson 13: `to-hop-va-xac-suat` (Toán, s3, module `ToHopVaXacSuat`)
Concepts `quy-tac-dem-to-hop`, `xac-suat-co-dien`, `luat-so-lon`. Fact prefix `mxs-`.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mxs-xuc-xac-2 | xac-suat-co-dien | Gieo hai con xúc xắc có 6 × 6 = 36 kết quả như nhau về khả năng. | 36 0 "" | toan 11 |
| mxs-tong-7 | xac-suat-co-dien | Trong 36 kết quả đó có 6 kết quả cho tổng bằng 7, nên xác suất được tổng 7 là 6/36 = 1/6. | 6 0 "" | toan 11 |
| mxs-hang-10 | quy-tac-dem-to-hop | Tung một đồng xu 10 lần có 2¹⁰ = 1024 chuỗi sấp ngửa khác nhau (quy tắc nhân). | 1024 0 "" | toan 11 |
| mxs-poker-52-5 | quy-tac-dem-to-hop | Chọn 5 lá từ bộ bài 52 lá (không tính thứ tự) có C(52, 5) = 2 598 960 cách. | 2598960 0 "" | toan 11 |
| mxs-sinh-nhat-nguoi | xac-suat-co-dien | Trong một phòng có 23 người, xác suất có hai người trùng ngày sinh vượt 50 % (23 là số người nhỏ nhất làm được điều đó, bỏ qua ngày 29/2 và giả sử 365 ngày đều khả dĩ như nhau). | 23 0 "" | toan 11, ext Ross |
| mxs-sinh-nhat-xs | xac-suat-co-dien | Với 23 người xác suất đó là khoảng 50,7 %. | 507 -1 % | toan 11, ext Ross |
| mxs-luat-so-lon | luat-so-lon | Gieo càng nhiều lần thì tần suất của một kết quả càng gần xác suất lý thuyết của nó (luật số lớn). | none | ext Feller |
`scene.facts`: `mxs-xuc-xac-2, mxs-tong-7, mxs-hang-10, mxs-poker-52-5, mxs-sinh-nhat-nguoi, mxs-sinh-nhat-xs`.
**Lean theorems** (compiled; copy verbatim, helpers included; pick claims as listed):
```lean
def fac : Nat → Nat | 0 => 1 | n+1 => (n+1) * fac n
theorem poker : fac 52 / (fac 5 * fac 47) = 2598960 := by decide +kernel
def C : Nat → Nat → Nat | _, 0 => 1 | 0, _+1 => 0 | n+1, k+1 => C n k + C n (k+1)
theorem row_sum : ∀ n < 12, ((List.range (n+1)).map (C n)).sum = 2^n := by decide +kernel
def fall (n : Nat) : Nat → Nat | 0 => 1 | k+1 => fall n k * (n - k)
theorem birthday : 2 * fall 365 23 < 365^23 ∧ 365^22 < 2 * fall 365 22 := by decide +kernel
theorem dice7 : (((List.range 6).flatMap fun a => (List.range 6).filter fun b => a + b + 2 == 7).length) = 6 := by decide
```
Claims (three): (1) `dice7` "Lean đếm trực tiếp: trong 36 cặp (a; b) có đúng 6 cặp cho a + b = 7." (2) `poker` "C(52, 5) = 52! ÷ (5! · 47!) = 2 598 960." (3) `birthday` "Với 23 người, số cách để mọi ngày sinh khác nhau (365 · 364 · ... · 343) nhỏ hơn một nửa số cách có thể (365²³), còn với 22 người thì lớn hơn một nửa: 23 là ngưỡng nhỏ nhất vượt 50 %." `row_sum` stays unclaimed; quote it in the Pascal section as "Lean đã kiểm cho các hàng đầu của tam giác Pascal" with no claim (claim count at most three). If `birthday` takes more than 30 s to compile, report it and keep the statement.
**Core ideas (vi):** 1. Quy tắc nhân: nếu một việc có m cách và việc kế tiếp có n cách thì cả hai có m × n cách: 10 lần tung đồng xu cho {q:mxs-hang-10} chuỗi. 2. Tổ hợp C(n, k): chọn k trong n, không tính thứ tự; chọn 5 lá trong 52 có {q:mxs-poker-52-5} cách; các số C(n, k) xếp thành tam giác Pascal. 3. Xác suất cổ điển = số kết quả thuận lợi ÷ số kết quả như nhau về khả năng: hai xúc xắc có {q:mxs-xuc-xac-2} kết quả, {q:mxs-tong-7} trong đó cho tổng 7, nên xác suất 1/6. 4. Nghịch lý ngày sinh: chỉ cần {q:mxs-sinh-nhat-nguoi} người đã có xác suất {q:mxs-sinh-nhat-xs} trùng ngày sinh; trực giác hay đánh giá thấp vì ta đếm cặp (23 người có 253 cặp). 5. Luật số lớn: kết quả ngắn hạn lộn xộn, dài hạn ổn định ({q:mxs-luat-so-lon}).
**Lead:** "Xác suất bắt đầu bằng việc đếm: muốn biết một chuyện có khả năng đến đâu, trước hết phải biết có bao nhiêu cách nó xảy ra."
**Sections:** "Đếm bằng quy tắc nhân"; "Tổ hợp và tam giác Pascal"; "Xác suất cổ điển" (bảng tổng hai xúc xắc 2 đến 12 có 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1 kết quả: từ sim, chỉ số 6 là fact); "Nghịch lý ngày sinh"; "Luật số lớn" (gieo nhiều lần: tần suất tổng 7 tiến tới 1/6; giải thích rằng 'sau nhiều lần mặt ngửa thì lần sau dễ sấp hơn' là sai).
**Confusions:** (1) "Đồng xu không có trí nhớ: sau 5 lần ngửa, lần sau vẫn 1 : 1." (2) "Luật số lớn nói về tần suất, không nói rằng số lần ngửa sẽ bằng số lần sấp." (3) "Hai xúc xắc: tổng 7 dễ ra hơn tổng 2 vì có nhiều cách hơn, không phải vì 7 'may mắn'."
**Self-check:** (1) Có 3 áo và 4 quần: bao nhiêu bộ? (12.) (2) C(5, 2)? (10.) (3) Gieo một xúc xắc: xác suất ra số chẵn? (1/2.)
**Scene `to-hop-va-xac-suat`**: three modes.
- *Xúc xắc*: a 6 × 6 grid of cells (die A on one axis, die B on the other) coloured by the sum (a ramp), the 6 cells with sum 7 highlighted in `accent`; a histogram of the 11 sums on the right (bar height = number of cells); button "Gieo" (one roll, highlights a cell) and "Gieo 1000 lần" with a seeded generator (seed field fixed in the scene at 42); a second bar series for the observed frequency of each sum; readout of observed frequency of sum 7 against 1/6.
- *Tam giác Pascal*: rows 0 to 12 as bars (row slider "Hàng n" 0 to 12, default 5); readouts C(n, k) for the hovered or selected k (slider "k"), the row sum equals 2ⁿ.
- *Ngày sinh*: a curve of the probability of a shared birthday against group size 1 to 60 (computed), a vertical marker at the slider "Số người" 1 to 60 (default `mxs-sinh-nhat-nguoi`), a horizontal line at 50 %; readout of the exact value at the marker.
Labels (vi): `mode-dice` "Xúc xắc"; `mode-pascal` "Tam giác Pascal"; `mode-birthday` "Ngày sinh"; `roll` "Gieo"; `roll1000` "Gieo 1000 lần"; `reset` "Xóa"; `die-a` "Xúc xắc A"; `die-b` "Xúc xắc B"; `sum-count` "Tổng {s}: {c} trong 36 kết quả"; `observed` "Đã gieo {n} lần, tổng 7 xuất hiện {f}"; `theory` "Lý thuyết: 1/6 = {x}"; `row` "Hàng n"; `k` "k"; `choose` "C({n}, {k}) = {v}"; `rowsum` "Tổng hàng = {v} = 2^{n}"; `people` "Số người"; `shared` "Xác suất trùng ngày sinh: {p}"; `half` "50 %". Caption: slider ranges, the seed, colours and bar scales are scene choices; counts, frequencies and probabilities are computed. alt: "Lưới 36 kết quả của hai xúc xắc, tam giác Pascal và đường cong xác suất trùng ngày sinh."
**Sim `math-probability.js`**: `choose(n, k)` (exact integer up to n = 60, otherwise `null`); `pascalRow(n)`; `diceSumCounts() -> { 2: 1, ..., 12: 1 }`; `birthdayProb(people, days = 365)` (probability that at least two share); `rollDice(seed, n) -> number[]` (sums of two dice using `mulberry32`); `runningProportion(values, predicate) -> number[]`.
**Test `math-probability.test.mjs`**: sum of `diceSumCounts()` equals `fact('mxs-xuc-xac-2').value` and its entry 7 equals `fact('mxs-tong-7').value`; `2 ** 10` equals `fact('mxs-hang-10').value`; `choose(52, 5)` equals `fact('mxs-poker-52-5').value` (exact integer); `sum(pascalRow(n)) === 2 ** n` for n 0..30 and `choose(n, k) === choose(n, n - k)`; `birthdayProb(23)` is within 0.001 of 0.5073 and rounds (3 decimals, percent) to `fact('mxs-sinh-nhat-xs').value / 10`... stated precisely: `Math.round(birthdayProb(23) * 1000)` equals `fact('mxs-sinh-nhat-xs').value`; `birthdayProb(22) < 0.5 < birthdayProb(23)` and the smallest n with `birthdayProb(n) > 0.5` equals `fact('mxs-sinh-nhat-nguoi').value`; with `mulberry32` seed 42, `rollDice(42, 20000)` gives a running proportion of sum 7 within 0.012 of 1/6 at the end, and the first 20 values are identical across two calls (determinism); `runningProportion` is within 0.05 of 1/6 for at least 90 % of prefixes longer than 5000.
**Guided steps and formula panel (placeholder).** Formulas: `số cách = m × n`; `C(n, k) = n! / (k!(n − k)!)`; `P = thuận lợi / tất cả`; `P(trùng) = 1 − (365 · 364 · ... ) / 365ⁿ`. Candidate steps: (1) xem lưới 36 ô; (2) đếm ô có tổng 7; (3) gieo 1000 lần và xem tần suất; (4) sang Pascal; (5) sang ngày sinh, kéo đến 23.

---
## Lesson 14: `thong-ke-va-phan-phoi` (Toán, s3, module `ThongKeVaPhanPhoi`)
Concepts `thong-ke-mo-ta`, `do-phan-tan`, `phan-phoi-chuan`. Fact prefix `mtk-`. May link lesson 13 and `do-luong-va-don-vi` (cross-course prerequisite).

Worked data set A (eight numbers): 2, 4, 4, 4, 5, 5, 7, 9. Data set B (five numbers with an outlier): 1, 2, 3, 4, 100.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mtk-trung-binh | thong-ke-mo-ta | Dãy 2, 4, 4, 4, 5, 5, 7, 9 có trung bình cộng bằng 5. | 5 0 "" | toan 10 |
| mtk-trung-vi | thong-ke-mo-ta | Trung vị của dãy đó (số ở giữa khi xếp tăng dần) là 4,5. | 45 -1 "" | toan 10 |
| mtk-yeu-vi | thong-ke-mo-ta | Yếu vị (giá trị xuất hiện nhiều nhất) của dãy đó là 4. | 4 0 "" | toan 10 |
| mtk-do-lech-chuan | do-phan-tan | Độ lệch chuẩn của dãy đó (chia cho n) bằng 2: phương sai là 4. | 2 0 "" | toan 10 |
| mtk-ngoai-lai-tb | thong-ke-mo-ta | Dãy 1, 2, 3, 4, 100 có trung bình cộng 22, bị một giá trị cực lớn kéo đi. | 22 0 "" | toan 10 |
| mtk-ngoai-lai-tv | thong-ke-mo-ta | Cũng dãy đó có trung vị 3, gần như không bị ảnh hưởng. | 3 0 "" | toan 10 |
| mtk-1-sigma | phan-phoi-chuan | Với phân phối chuẩn, khoảng 68,3 % giá trị nằm trong phạm vi 1 độ lệch chuẩn quanh trung bình. | 683 -1 % | toan 12, ext Ross |
| mtk-2-sigma | phan-phoi-chuan | Khoảng 95,4 % nằm trong 2 độ lệch chuẩn. | 954 -1 % | toan 12, ext Ross |
| mtk-3-sigma | phan-phoi-chuan | Khoảng 99,7 % nằm trong 3 độ lệch chuẩn. | 997 -1 % | toan 12, ext Ross |
| mtk-galton-hang | phan-phoi-chuan | Một bảng Galton 10 hàng: mỗi viên bi rẽ trái hoặc phải 10 lần, vị trí cuối theo phân phối nhị thức C(10, k)/1024. | 10 0 "" | toan 12, ext Ross |
`scene.facts`: all ten. Put `ext Ross` on the 68–95–99.7 and Galton facts only; state in the text that these percentages are rounded values of the normal distribution computed in the sim (erf), not measured.
**Lean theorems** (compiled; reuse `C` from lesson 13 by redefining it locally in this module with a different name `choose'` to avoid a clash: compile with the renamed helper):
```lean
theorem variance_ex : ([2,4,4,4,5,5,7,9].map fun (x : Int) => (x - 5)^2).sum = 8 * 4 := by decide
def choose' : Nat → Nat → Nat | _, 0 => 1 | 0, _+1 => 0 | n+1, k+1 => choose' n k + choose' n (k+1)
theorem galton_sym : ∀ k < 11, choose' 10 k = choose' 10 (10 - k) := by decide +kernel
theorem outlier : [1,2,3,4,100].sum = 5 * 22 := by decide
```
Claims: (1) `variance_ex` "Tổng bình phương độ lệch so với trung bình 5 là 32 = 8 × 4: phương sai (chia cho 8) bằng 4, độ lệch chuẩn bằng 2." (2) `galton_sym` "Bảng Galton 10 hàng đối xứng: số đường đi tới ô k bằng số đường đi tới ô 10 − k." (3) `outlier` "1 + 2 + 3 + 4 + 100 = 110 = 5 × 22: giá trị 100 một mình kéo trung bình lên 22."
**Core ideas (vi):** 1. Thống kê mô tả tóm một dãy số bằng vài con số: trung bình {q:mtk-trung-binh}, trung vị {q:mtk-trung-vi}, yếu vị {q:mtk-yeu-vi}. 2. Một giá trị cực đoan làm trung bình lệch rất nhiều ({q:mtk-ngoai-lai-tb}) nhưng trung vị gần như đứng yên ({q:mtk-ngoai-lai-tv}): dữ liệu có ngoại lai thì nhìn trung vị. 3. Độ phân tán: độ lệch chuẩn {q:mtk-do-lech-chuan} cho biết các giá trị thường cách trung bình bao xa. 4. Cộng nhiều thứ ngẫu nhiên nhỏ lại thì ra hình chuông: bảng Galton {q:mtk-galton-hang} hàng. 5. Quy tắc 68–95–99.7: {q:mtk-1-sigma}, {q:mtk-2-sigma}, {q:mtk-3-sigma}. 6. Trung bình nói gì về một nhóm nhưng không nói gì về một cá nhân (ngay cả hai nhóm cùng trung bình vẫn có thể rất khác nhau).
**Lead:** "Thống kê dạy ta nhìn một đám số đông mà không bị lừa bởi một con số duy nhất."
**Sections:** "Trung bình, trung vị, yếu vị"; "Ngoại lai"; "Độ lệch chuẩn" (cách tính từng bước cho dãy A: độ lệch −3, −1, −1, −1, 0, 0, 2, 4; bình phương 9, 1, 1, 1, 0, 0, 4, 16: tổng 32); "Bảng Galton và hình chuông"; "Quy tắc 68–95–99.7".
**Confusions:** (1) "Trung bình không phải là giá trị 'điển hình': với thu nhập, trung bình thường cao hơn trung vị." (2) "Độ lệch chuẩn lớn không có nghĩa là dữ liệu sai, mà là dữ liệu rộng." (3) "Quy tắc 68–95–99.7 chỉ đúng với dữ liệu có dạng chuông."
**Self-check:** (1) Trung bình của 10, 20, 30? (20.) (2) Trung vị của 1, 3, 5, 7? (4.) (3) Với dữ liệu hình chuông, trung bình 100, độ lệch chuẩn 15: khoảng 95 % nằm giữa mấy và mấy? (70 và 130.)
**Scene `thong-ke-va-phan-phoi`**: two modes.
- *Bảng Galton*: a board with 10 rows of pegs (small cylinders), a funnel, 11 bins; balls drop one by one (instanced meshes, seed fixed at 7), each deciding left or right per row; slider "Số bi" 100 to 2000 (default 500); the bin counts grow as bars; the exact binomial curve `n·C(10,k)/1024` overlaid as a line, plus the normal curve from the sample mean and standard deviation (toggle "Đường cong chuẩn"); readouts: mean and standard deviation of the observed positions, the share within ±1 σ.
- *Trung bình và trung vị*: a number line with the eight values of set A as dots; the mean marked with a triangle (`accent`) and the median with a bar (`primary`); a draggable outlier via the slider "Giá trị lớn nhất" 9 to 100 (default 9) replacing the last value; readouts of mean, median, standard deviation. At 100 with set B (button "Dãy B") the readouts show 22 and 3.
Labels (vi): `mode-galton` "Bảng Galton"; `mode-center` "Trung bình và trung vị"; `balls` "Số bi"; `drop` "Thả"; `reset` "Xóa"; `curve` "Đường cong chuẩn"; `binomial` "Đường nhị thức"; `obs-mean` "Trung bình quan sát: {x}"; `obs-sd` "Độ lệch chuẩn quan sát: {x}"; `within1` "Trong ±1σ: {p}"; `outlier` "Giá trị lớn nhất"; `set-a` "Dãy A"; `set-b` "Dãy B"; `mean` "Trung bình: {x}"; `median` "Trung vị: {x}"; `mode` "Yếu vị: {x}"; `sd` "Độ lệch chuẩn: {x}". Caption: ball counts, seed, colours and scales are scene choices; the statistics are computed. alt: "Bảng Galton với các viên bi tạo hình chuông và trục số với trung bình và trung vị của một dãy số."
**Sim `math-statistics.js`** (imports `choose` from `math-probability.js`): `mean(xs)`; `median(xs)`; `mode(xs)` (smallest value among ties); `variance(xs)` (divide by n); `stdDev(xs)`; `erf(x)` (Abramowitz and Stegun 7.1.26 is not accurate enough for the 3 decimals: use a series `2/√π · Σ (−1)ⁿ x^(2n+1) / (n!(2n+1))` for |x| ≤ 3 with 60 terms, no dependency); `normalWithin(k) = erf(k/√2)`; `galtonCounts(seed, balls, rows) -> number[]` (counts per bin using `mulberry32`); `binomialPmf(rows, k) = choose(rows, k) / 2^rows`.
**Test `math-statistics.test.mjs`**: with set A: `mean` equals `fact('mtk-trung-binh').value`, `median` equals `fact('mtk-trung-vi').value` (4.5), `mode` equals `fact('mtk-yeu-vi').value`, `variance` is 4 and `stdDev` equals `fact('mtk-do-lech-chuan').value`; with set B: `mean` equals `fact('mtk-ngoai-lai-tb').value` and `median` equals `fact('mtk-ngoai-lai-tv').value`; `Math.round(normalWithin(k) * 1000)` equals `fact('mtk-1-sigma').value`, `fact('mtk-2-sigma').value`, `fact('mtk-3-sigma').value` for k = 1, 2, 3; `erf(0) = 0`, `erf(10)` guard (the function clamps |x| > 3 to ±1 within 1e-4 or throws a documented error; state which); `sum(binomialPmf(10, k)) = 1` over k = 0..10 (1e-12) and symmetric; `galtonCounts(7, 2000, fact('mtk-galton-hang').value)` sums to 2000, is deterministic for the same seed, and its observed mean is within 0.15 of 5 and its standard deviation within 0.1 of `√(10/4) = 1.581`; the maximum of `|counts/2000 − binomialPmf|` is below 0.03.
**Guided steps and formula panel (placeholder).** Formulas: `trung bình = tổng / n`; `σ² = Σ(xᵢ − x̄)² / n`; `σ = √σ²`; `trong ±1σ ≈ 68,3 %`. Candidate steps: (1) xem dãy A và trung bình, trung vị; (2) kéo giá trị lớn nhất đến 100 và xem trung bình trượt đi; (3) sang bảng Galton; (4) thả 500 bi rồi 2000 bi; (5) bật đường cong chuẩn; (6) đọc phần trăm trong ±1σ.

---
## Acceptance (run all)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
lake exe export
node scripts/render.mjs
node --test tests/sim/math-probability.test.mjs tests/sim/math-statistics.test.mjs
node scripts/check.mjs --only to-hop-va-xac-suat,thong-ke-va-phan-phoi
npm test
grep -rn "sách giáo khoa\|SGK\|textbook\|Lớp [0-9]" dist/bai/to-hop-va-xac-suat dist/bai/thong-ke-va-phan-phoi && echo FOUND || echo clean
```
Expected: no Lean error (report compile times of `poker`, `birthday`, `row_sum`: if the full lesson file takes over 60 s, report it); `# fail 0`; `CHECK PASSED`; `clean`. Screenshots (1280 and 390) of both pages and look: the Galton balls land in bins and form a bell; the dice grid has exactly 6 highlighted cells. Report as in `brief-r3.md` section 7, plus any theorem you had to change.
