# SOW R3-33: Toán học, "Tam giác đồng dạng", "Đường tròn và số π", "Lượng giác" (wave M1)

Read, in this order: `brief-r3.md`, `sow-r3-00f-math-registry.md` (sections 4 and 9 are binding: theorem registry and math overrides), this file. Registry, plan rows, concepts and stubs already exist. The Vietnamese text is binding; you write the English side (faithful translation, same numbers, same `{q:id}` markers). Tone: adults, plain and respectful; no textbook words, no grade numbers on the page.

Sources: `private def toan (lop : Nat) : Source := { subject := .toan, lop }`; `private def ext (c : String) : Source := { subject := .toan, lop := 0, ext := some c }` with `Hardy = "Hardy, G. H. and Wright, E. M. (1979). An Introduction to the Theory of Numbers, 5th ed. Oxford University Press."`.
May link to: the 14 originals, `do-luong-va-don-vi`; inside this SOW lesson 8 may link lesson 7, lesson 9 may link lessons 7 and 8. **Do not link to lessons of SOW 31 or 32** (same wave): SOW 37 adds those and the link from `luong-giac` to `song-va-am-thanh`.

## Files you own
`Knowledge/Data/Lessons/TamGiacDongDang.lean`, `DuongTronVaSoPi.lean`, `LuongGiac.lean`; `web/static/assets/scenes/tam-giac-dong-dang.js`, `duong-tron-va-so-pi.js`, `luong-giac.js`; `web/static/assets/sim/math-similar.js`, `math-circle.js`, `math-trig.js`; `tests/sim/math-similar.test.mjs`, `math-circle.test.mjs`, `math-trig.test.mjs`.

---
## Lesson 7: `tam-giac-dong-dang` (Toán, s2, module `TamGiacDongDang`)
Concepts `dong-dang`, `dinh-ly-thales`. Fact prefix `mdd-`.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mdd-goc-goc | dong-dang | Hai tam giác có hai cặp góc bằng nhau thì đồng dạng (góc thứ ba tự bằng nhau vì tổng ba góc là 180°). | none | toan 8 |
| mdd-ti-so | dong-dang | Phóng to một tam giác với tỉ số k = 2: mọi cạnh gấp đôi, các góc giữ nguyên. | 2 0 "" | toan 8 |
| mdd-dien-tich-goc | dong-dang | Tam giác có ba cạnh 3, 4, 5 (cm) có diện tích 6 cm². | 6 0 cm² | toan 8 |
| mdd-dien-tich-phong | dong-dang | Phóng gấp 2 thành tam giác 6, 8, 10 (cm) thì diện tích là 24 cm², gấp 2² = 4 lần chứ không phải 2 lần. | 24 0 cm² | toan 8 |
| mdd-coc-cao | dong-dang | Một cọc thẳng đứng cao 2 m. | 2 0 m | toan 8 |
| mdd-bong-coc | dong-dang | Bóng của cọc trên mặt đất dài 3 m. | 3 0 m | toan 8 |
| mdd-bong-cay | dong-dang | Cùng lúc đó, bóng của một cái cây dài 12 m. | 12 0 m | toan 8 |
| mdd-cao-cay | dong-dang | Chiều cao cái cây là 12 × 2 ÷ 3 = 8 m. | 8 0 m | toan 8 |
| mdd-thales | dinh-ly-thales | Một đường thẳng song song với một cạnh của tam giác và cắt hai cạnh còn lại chia hai cạnh đó thành các đoạn tỉ lệ. | none | toan 8 |
`scene.facts`: `mdd-ti-so, mdd-dien-tich-goc, mdd-dien-tich-phong, mdd-coc-cao, mdd-bong-coc, mdd-bong-cay, mdd-cao-cay`.
**Lean theorems** (compiled; copy verbatim):
```lean
theorem scaled_triple_still_pythagorean : ∀ a b c k : Int, a^2 + b^2 = c^2 → (k*a)^2 + (k*b)^2 = (k*c)^2 := by intro a b c k h; grind
theorem area_scales_by_k_squared : ∀ k b h : Int, (k*b) * (k*h) = k^2 * (b*h) := by intro k b h; grind
theorem shadow_proportion : 2 * 12 = 3 * 8 := by decide
```
Claims: (1) "Phóng tam giác vuông k lần: nếu a² + b² = c² thì (ka)² + (kb)² = (kc)². Tam giác phóng to vẫn là tam giác vuông." (2) "Đáy và chiều cao cùng nhân k thì tích đáy × cao nhân k²: diện tích tỉ lệ với bình phương của tỉ số đồng dạng." (3) "Lean kiểm tra phép tính của bài đo cây: 2 × 12 = 3 × 8 (cọc : bóng cọc = cây : bóng cây)."
**Core ideas (vi):** 1. Hai tam giác đồng dạng khi có cùng ba góc: cùng hình dạng, khác kích cỡ; hai cặp góc bằng nhau là đủ. 2. Các cạnh tương ứng có cùng tỉ số k; chu vi gấp k lần; diện tích gấp k² lần: tam giác 3 – 4 – 5 có diện tích {q:mdd-dien-tich-goc}, phóng với k = {q:mdd-ti-so} thành 6 – 8 – 10 có {q:mdd-dien-tich-phong}. 3. Định lý Ta-lét: đường song song với một cạnh chia hai cạnh kia theo cùng một tỉ lệ. 4. Đo gián tiếp: cùng một lúc, cọc cao {q:mdd-coc-cao} có bóng {q:mdd-bong-coc}, cái cây có bóng {q:mdd-bong-cay}, nên cây cao {q:mdd-cao-cay}. 5. Tỉ lệ bản đồ và mô hình thu nhỏ cũng là đồng dạng.
**Lead:** "Phóng to hay thu nhỏ một hình mà không làm méo nó là ý nghĩa của đồng dạng, và nhờ nó ta đo được cây cao hay núi cao chỉ bằng một cái cọc."
**Sections:** "Cùng hình, khác cỡ"; "Cạnh, chu vi và diện tích" (bảng k = 1, 2, 3: các cạnh 3–4–5, 6–8–10, 9–12–15; chu vi 12, 24, 36; diện tích 6, 24, 54 cm²: tính bằng ½ · đáy · cao; chú thích 24 = 6 × 2² và 54 = 6 × 3²); "Định lý Ta-lét" (đường song song cắt hai cạnh: AD/AB = AE/AC); "Đo cây bằng bóng" (ánh nắng song song nên hai tam giác vuông cọc và cây có cùng góc ở mặt đất: đồng dạng; 2/3 = h/12 nên h = {q:mdd-cao-cay}).
**Confusions:** (1) "Phóng to gấp đôi không làm diện tích gấp đôi mà gấp bốn (thể tích gấp tám)." (2) "Đồng dạng không có nghĩa là bằng nhau: bằng nhau là trường hợp tỉ số 1." (3) "Phép đo bằng bóng chỉ đúng khi hai bóng đo cùng một lúc trên mặt đất bằng, vì khi đó góc mặt trời như nhau."
**Self-check:** (1) Hai tam giác đồng dạng tỉ số 3: diện tích gấp mấy lần? (9.) (2) Que dài 1 m có bóng 0,75 m; cùng lúc cột điện có bóng 9 m: cột cao bao nhiêu? (12 m.) (3) Tam giác có góc 40° và 70° có đồng dạng với tam giác có góc 70° và 70° không? (Không: tam giác thứ nhất có góc thứ ba 70°, ba góc 40°, 70°, 70° và tam giác thứ hai 70°, 70°, 40°: có, **chúng đồng dạng**; write the answer as "Có: cả hai đều có các góc 40°, 70°, 70°".)
**Scene `tam-giac-dong-dang`**: two modes.
- *Phóng to*: on a flat board the original triangle with sides 3, 4, 5 (units are cm; right angle at the origin) in the `primary` colour and a copy scaled by the slider "Tỉ số k" (0.5 to 3 step 0.25, default `mdd-ti-so`) in `accent`, sharing the right-angle corner and drawn behind each other with ink outlines; beside them two stacked bars: a length bar of height k (relative to the original = 1) and an area bar of height k² (relative to 1). Readouts: the three sides, perimeter (×k), area (×k²), e.g. "Diện tích: 6 → 24 cm²".
- *Đo cây bằng bóng*: a ground plane, a pole of height `mdd-coc-cao`, a tree (trunk cylinder and a plastic crown) whose height is the slider "Chiều cao cây" (1 to 20 m, default `mdd-cao-cay`), and a sun direction given by the slider "Góc mặt trời" (15° to 75°, default `atan(mdd-coc-cao / mdd-bong-coc)` computed from the facts; the label shows the value); shadows are thin dark slabs on the ground, with length `height / tan(elevation)`; a dashed ray from each top to its shadow tip. Readouts: "Bóng cọc", "Bóng cây", and the estimate "Cây cao ≈ cọc × bóng cây ÷ bóng cọc = {v} m" computed from the two **measured shadows** (so it equals the true height for every setting).
Labels (vi): `mode-scale` "Phóng to"; `mode-shadow` "Đo cây bằng bóng"; `k` "Tỉ số k"; `sides` "Ba cạnh: {a}, {b}, {c} cm"; `perimeter` "Chu vi: {p} cm"; `area` "Diện tích: {s0} → {s1} cm²"; `bar-length` "Cạnh × k"; `bar-area` "Diện tích × k²"; `tree-h` "Chiều cao cây"; `sun` "Góc mặt trời"; `pole` "Cọc"; `tree` "Cây"; `shadow-pole` "Bóng cọc: {s} m"; `shadow-tree` "Bóng cây: {s} m"; `estimate` "Cây cao ≈ cọc × bóng cây ÷ bóng cọc = {h} m". Caption: slider ranges, the sun elevation and the drawing sizes are scene choices; all lengths, areas and shadows are computed. alt: "Tam giác 3-4-5 được phóng to với tỉ số k và cây, cọc cùng bóng của chúng dưới ánh mặt trời."
**Sim `math-similar.js`**: `scaleSides([a, b, c], k) -> [ka, kb, kc]`; `perimeter(sides)`; `heron(a, b, c) -> area`; `anglesFromSides(a, b, c) -> [A, B, C]` (degrees, law of cosines); `sameShape(s1, s2, tol)` (equal angles within `tol`); `shadowLength(h, elevationDeg) = h / tan(elevation)`; `elevationFromShadow(h, s) -> degrees`; `heightFromShadows(hPole, sPole, sTree) = hPole · sTree / sPole`; `thalesPoints(A, B, C, f) -> { D, E }` with `D = A + f(B − A)`, `E = A + f(C − A)` (points `{x, y}`).
**Test `math-similar.test.mjs`**: `scaleSides([3,4,5], fact('mdd-ti-so').value)` is `[6,8,10]`; `heron(3,4,5)` equals `fact('mdd-dien-tich-goc').value` and `heron(6,8,10)` equals `fact('mdd-dien-tich-phong').value`; their ratio is `k²`; for 200 seeded random triangles and k in 0.5..3 (`mulberry32(9)`): sides scale by k, perimeter by k, `heron` by k² (1e-9 relative), angles unchanged (`sameShape` true); `shadowLength(fact('mdd-coc-cao').value, elevationFromShadow(2, fact('mdd-bong-coc').value))` equals `fact('mdd-bong-coc').value`; `heightFromShadows(fact('mdd-coc-cao').value, fact('mdd-bong-coc').value, fact('mdd-bong-cay').value)` equals `fact('mdd-cao-cay').value`; for 200 seeded (tree height, elevation) pairs the estimate returns the tree height within 1e-9 relative; `thalesPoints` gives `D`, `E` with `DE` parallel to `BC` (cross product of the direction vectors below 1e-12) and `|AD|/|AB| = |AE|/|AC| = f`.
**Guided steps and formula panel (placeholder).** Formulas: `a'/a = b'/b = c'/c = k`; `P' = k·P`; `S' = k²·S`; `AD/AB = AE/AC`; `chiều cao cây = chiều cao cọc × bóng cây ÷ bóng cọc`. Candidate steps: (1) xem tam giác 3 – 4 – 5; (2) đặt k = 2; (3) đọc cạnh, chu vi và diện tích; (4) sang cây và cọc; (5) kéo góc mặt trời, thấy hai bóng đổi nhưng tỉ lệ không đổi; (6) ước lượng chiều cao.

---
## Lesson 8: `duong-tron-va-so-pi` (Toán, s2, module `DuongTronVaSoPi`)
Concepts `duong-tron`, `so-pi`, `goc-noi-tiep`. Fact prefix `mdt-`. May link lesson 7.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mdt-ban-kinh | duong-tron | Đường tròn ví dụ có bán kính 10 cm; mọi điểm trên nó cách tâm đúng 10 cm. | 10 0 cm | toan 9 |
| mdt-pi | so-pi | Tỉ số chu vi trên đường kính của mọi đường tròn đều là π ≈ 3,14159. | 314159 -5 "" | toan 9 |
| mdt-xap-xi-22-7 | so-pi | Phân số 22/7 ≈ 3,142857 là một xấp xỉ quen thuộc của π (Ác-si-mét chứng minh 223/71 < π < 22/7). | 3142857 -6 "" | toan 9, ext Hardy |
| mdt-96-duoi | so-pi | Đa giác đều 96 cạnh nội tiếp cho chu vi ÷ đường kính ≈ 3,14103, nhỏ hơn π. | 314103 -5 "" | toan 9, ext Hardy |
| mdt-96-tren | so-pi | Đa giác đều 96 cạnh ngoại tiếp cho chu vi ÷ đường kính ≈ 3,14271, lớn hơn π. | 314271 -5 "" | toan 9, ext Hardy |
| mdt-diem-luoi-r10 | so-pi | Trong đường tròn tâm O bán kính 10 có đúng 317 điểm nguyên (x; y) với x² + y² ≤ 100. | 317 0 "" | toan 9, ext Hardy |
| mdt-goc-nua-dt | goc-noi-tiep | Góc nội tiếp chắn nửa đường tròn là góc vuông. | 90 0 ° | toan 9 |
| mdt-goc-tam | goc-noi-tiep | Góc ở tâm lớn gấp 2 lần góc nội tiếp cùng chắn một cung. | 2 0 "" | toan 9 |
`scene.facts`: all eight.
**Lean theorems** (compiled; copy verbatim; `latticeCount` is a plain `def`):
```lean
/-- Integer points (x, y) with x² + y² ≤ r²: x and y run over −r..r, written as i − r and j − r with i, j in 0..2r. -/
def latticeCount (r : Nat) : Nat :=
  ((List.range (2*r+1)).map fun (i : Nat) =>
    ((List.range (2*r+1)).filter fun (j : Nat) => ((i : Int) - r)^2 + ((j : Int) - r)^2 ≤ (r : Int)^2).length).sum
theorem lattice_points_radius_10 : latticeCount 10 = 317 := by decide +kernel
theorem archimedes_integer_bounds : 223 * 7 < 22 * 71 ∧ 314159 * 7 < 22 * 100000 := by decide
theorem angle_in_semicircle : ∀ x y r : Int, x^2 + y^2 = r^2 → (-r - x) * (r - x) + (-y) * (-y) = 0 := by intro x y r h; grind
```
Claims: (1) "Lean đếm: đúng 317 cặp số nguyên (x; y) thỏa x² + y² ≤ 10², tức 317 ô vuông đơn vị có tâm là điểm nguyên nằm trong hình tròn bán kính 10." (2) "Lean kiểm tra hai bất đẳng thức giữa các phân số nguyên: 223/71 < 22/7 và 3,14159 < 22/7 (nhân chéo). Lean chỉ kiểm phần số học; π không có trong lõi của Lean." (3) "Định lý góc nội tiếp chắn nửa đường tròn ở dạng tọa độ: nếu (x; y) nằm trên đường tròn x² + y² = r² thì hai vectơ từ điểm đó tới hai đầu đường kính (−r; 0) và (r; 0) vuông góc với nhau (tích vô hướng bằng 0)."
**Core ideas (vi):** 1. Đường tròn là tập các điểm cách tâm một khoảng cố định (bán kính). Chu vi C = 2πr, diện tích S = πr². 2. π là tỉ số chu vi trên đường kính và nó như nhau cho mọi đường tròn: π ≈ {q:mdt-pi}; π không bằng phân số nào, 22/7 ≈ {q:mdt-xap-xi-22-7} chỉ là xấp xỉ. 3. Ác-si-mét kẹp π giữa chu vi của các đa giác đều nội tiếp và ngoại tiếp; với 96 cạnh được {q:mdt-96-duoi} < π < {q:mdt-96-tren}. 4. Đếm ô vuông cũng cho π: có {q:mdt-diem-luoi-r10} điểm nguyên trong hình tròn bán kính {q:mdt-ban-kinh}, và 317 ÷ 10² = 3,17 gần π; bán kính càng lớn càng gần. 5. Góc nội tiếp bằng một nửa góc ở tâm cùng chắn một cung (góc ở tâm gấp {q:mdt-goc-tam} lần); chắn nửa đường tròn thì là {q:mdt-goc-nua-dt}.
**Lead:** "Đường tròn là hình hoàn hảo nhất, và số π ẩn trong nó là một trong những con số xuất hiện ở khắp nơi trong khoa học."
**Sections:** "Chu vi, diện tích và π" (C = πd; bánh xe đường kính 0,5 m lăn một vòng được ≈ 1,57 m: compute as a consequence of {q:mdt-pi}, show working; diện tích: cắt hình tròn thành nhiều lát xếp lại gần thành hình chữ nhật cạnh πr và r); "Ác-si-mét kẹp π" (bảng n = 6, 12, 24, 48, 96 with only the sentence about 96 cạnh using facts; the other rows are NOT in the table: write "càng nhiều cạnh càng sát đường tròn"); "Đếm ô vuông" (lưới ô vuông, đếm các điểm nguyên trong hình tròn; N ≈ πr²); "Góc nội tiếp" (góc ở rìa so với góc ở tâm; đỉnh ở rìa nhìn một đường kính luôn dưới 90°: bằng chứng bằng tọa độ trong khung Lean).
**Confusions:** (1) "22/7 và 3,14 chỉ là xấp xỉ: π không bằng phân số nào và không có số thập phân hữu hạn nào." (2) "Bán kính gấp đôi thì chu vi gấp đôi nhưng diện tích gấp bốn." (3) "Góc nội tiếp có đỉnh trên đường tròn; đỉnh ở tâm là góc ở tâm."
**Self-check:** (1) Pizza đường kính 30 cm: chu vi gần đúng? (≈ 94,2 cm.) (2) Bán kính tăng gấp đôi thì diện tích tăng mấy lần? (4 lần.) (3) Góc ở tâm 80° chắn cung AB: góc nội tiếp chắn cung đó là bao nhiêu? (40°.)
**Scene `duong-tron-va-so-pi`**: three modes.
- *Đa giác*: a circle (thin torus ring, radius 2 world units) with the regular inscribed n-gon (thin extruded outline, `primary`) and the circumscribed n-gon (`accent`); slider "Số cạnh n" 3 to 96 (integer, default 6); readouts: lower bound `n·sin(π/n)`, upper bound `n·tan(π/n)` for (perimeter ÷ diameter), and "π ≈ 3,14159" from the fact; at n = 96 the readouts show the two facts' values.
- *Đếm ô*: a disc of radius r drawn as a ring; slider "Bán kính r" 1 to 30 (integer, default `mdt-ban-kinh`); all integer points with |x|, |y| ≤ r as small cubes (`InstancedMesh`, at most 61 × 61 = 3721), green inside the disc (x² + y² ≤ r²) and muted outside; readouts "Số điểm trong hình tròn N = 317", "N ÷ r² = 3,17" and "π ≈ 3,14159".
- *Góc nội tiếp*: a circle with fixed points A and B, sliders "Cung AB (góc ở tâm)" 20° to 180° and "Điểm P" 0° to 360° (P on the major arc; if P falls on the minor arc it is nudged to the major arc), a button "AB là đường kính" (sets 180°); the lines PA, PB and the centre O. Readouts: central angle, inscribed angle, "Góc ở tâm = 2 × góc nội tiếp", and "Góc nội tiếp = 90°" when AB is a diameter.
Labels (vi): `mode-polygon` "Đa giác"; `mode-lattice` "Đếm ô"; `mode-angle` "Góc nội tiếp"; `n` "Số cạnh n"; `lower` "Cận dưới (nội tiếp): {x}"; `upper` "Cận trên (ngoại tiếp): {x}"; `pi` "π ≈ {x}"; `r` "Bán kính r"; `count` "Số điểm trong hình tròn N = {n}"; `ratio` "N ÷ r² = {x}"; `arc` "Cung AB (góc ở tâm)"; `point-p` "Điểm P"; `diameter` "AB là đường kính"; `central` "Góc ở tâm: {x}°"; `inscribed` "Góc nội tiếp: {x}°"; `half` "Góc ở tâm = 2 × góc nội tiếp"; `right` "Góc nội tiếp = 90°". Caption: slider ranges, the drawn radii and the dot size are scene choices; bounds, counts and angles are computed. alt: "Đường tròn với đa giác nội và ngoại tiếp, lưới điểm nguyên trong hình tròn và góc nội tiếp."
**Sim `math-circle.js`**: `circumference(r)`, `area(r)`; `archimedes(n) -> { lower, upper }` (`n·sin(π/n)` and `n·tan(π/n)`, the bounds on perimeter ÷ diameter); `latticeCount(r)` (integer points with x² + y² ≤ r², by integer loops); `latticePoints(r) -> [[x, y, inside], ...]` for |x|, |y| ≤ r; `centralAngleDeg(a1, a2)` and `inscribedAngleDeg(a1, a2, p)` for three points given by their angles (degrees) on a circle (the inscribed angle at P between the chords to A and B, computed from the three points as vectors).
**Test `math-circle.test.mjs`**: `latticeCount(10)` equals `fact('mdt-diem-luoi-r10').value` and `latticeCount(100)` is 31417; for r = 10..30: `|latticeCount(r) / r² − π| < 0.1`; `Math.PI` is within 5e-6 of `fact('mdt-pi').value`; `archimedes(96).lower` and `.upper` round (5 decimals) to `fact('mdt-96-duoi').value` and `fact('mdt-96-tren').value`; `lower > 223/71` and `upper < 22/7`, and `22/7` rounds to `fact('mdt-xap-xi-22-7').value`; `archimedes(n).lower` increases and `.upper` decreases with n over n = 3..96, both bracket π; for 100 seeded random P on the major arc (`mulberry32(4)`): `inscribedAngleDeg` is half `centralAngleDeg` (ratio `fact('mdt-goc-tam').value`) within 1e-9, and is `fact('mdt-goc-nua-dt').value` when A and B are 180° apart; `circumference(1) / 2` equals `Math.PI`.
**Guided steps and formula panel (placeholder).** Formulas: `C = 2πr`; `S = πr²`; `n·sin(π/n) < π < n·tan(π/n)`; `N(r) ≈ πr²`; `góc ở tâm = 2 · góc nội tiếp`. Candidate steps: (1) 6 cạnh: π nằm giữa 3 và 3,46; (2) tăng n đến 96; (3) sang đếm ô, r = 10; (4) tăng r đến 30 và xem N ÷ r²; (5) sang góc nội tiếp, kéo P; (6) đặt AB là đường kính.

---
## Lesson 9: `luong-giac` (Toán, s2, module `LuongGiac`)
Concepts `ti-so-luong-giac`, `duong-tron-luong-giac`. Fact prefix `mlg-`. May link lessons 7 and 8.

| id | concept | statement (vi) | quantity | sources |
|---|---|---|---|---|
| mlg-sin-30 | ti-so-luong-giac | sin 30° = 1/2: trong nửa tam giác đều, cạnh đối góc 30° bằng nửa cạnh huyền. | 5 -1 "" | toan 9 |
| mlg-sin-345 | ti-so-luong-giac | Trong tam giác vuông 3 – 4 – 5, góc A đối diện cạnh 3 có sin A = 3/5 = 0,6. | 6 -1 "" | toan 9 |
| mlg-cos-345 | ti-so-luong-giac | Cùng góc A đó có cos A = 4/5 = 0,8. | 8 -1 "" | toan 9 |
| mlg-goc-345 | ti-so-luong-giac | Góc A của tam giác 3 – 4 – 5 xấp xỉ 36,87°. | 3687 -2 ° | toan 9 |
| mlg-khoang-cach | ti-so-luong-giac | Đứng cách chân một cái tháp 50 m. | 50 0 m | toan 9 |
| mlg-goc-nhin | ti-so-luong-giac | Nhìn lên đỉnh tháp dưới góc 30° so với mặt đất. | 30 0 ° | toan 9 |
| mlg-cao-thap | ti-so-luong-giac | Tháp cao 50 × tan 30° ≈ 28,87 m (bỏ qua chiều cao của mắt). | 2887 -2 m | toan 9 |
| mlg-sin2-cos2 | duong-tron-luong-giac | Trên đường tròn đơn vị, điểm ứng với góc θ có tọa độ (cos θ; sin θ), nên sin² θ + cos² θ = 1. | 1 0 "" | toan 10 |
| mlg-chu-ki | duong-tron-luong-giac | Sau mỗi vòng 360° các giá trị sin và cos lặp lại: sóng sin có chu kì 360°. | 360 0 ° | toan 10 |
`scene.facts`: all nine.
**Lean theorems** (compiled; copy verbatim):
```lean
theorem triple_345 : 3^2 + 4^2 = 5^2 := by decide
theorem double_angle_identity : ∀ x y : Int, (x^2 - y^2)^2 + (2*x*y)^2 = (x^2 + y^2)^2 := by intro x y; grind
theorem ratios_ignore_size : ∀ a c k : Nat, a * (k * c) = (k * a) * c := by intro a c k; grind
```
Claims: (1) "3² + 4² = 5²: tam giác 3 – 4 – 5 là tam giác vuông, và nhân với 25 thì (3/5)² + (4/5)² = 1, tức sin² A + cos² A = 1." (2) "Dạng số nguyên của công thức góc nhân đôi: nếu (cos θ; sin θ) = (x; y) ÷ c với x² + y² = c² thì (x² − y²; 2xy) ÷ c² là điểm của góc 2θ, vì (x² − y²)² + (2xy)² = (x² + y²)²." (3) "Phóng tam giác k lần: cạnh đối a thành ka, cạnh huyền c thành kc, nhưng a·(kc) = (ka)·c nên tỉ số a/c không đổi; vì thế sin, cos, tan chỉ phụ thuộc góc."
**Core ideas (vi):** 1. Trong tam giác vuông, tỉ số hai cạnh chỉ phụ thuộc góc nhọn, không phụ thuộc cỡ tam giác: sin = đối ÷ huyền, cos = kề ÷ huyền, tan = đối ÷ kề. 2. Với tam giác 3 – 4 – 5: sin A = {q:mlg-sin-345}, cos A = {q:mlg-cos-345}, góc A ≈ {q:mlg-goc-345}; nửa tam giác đều cho sin 30° = {q:mlg-sin-30}. 3. Đường tròn đơn vị: điểm ứng với góc θ có tọa độ (cos θ; sin θ), nên sin²θ + cos²θ = {q:mlg-sin2-cos2}, chính là định lý Pytago với cạnh huyền 1. 4. Cuộn đường tròn ra thành đường thẳng thì chiều cao của điểm vẽ nên sóng sin, lặp lại sau mỗi {q:mlg-chu-ki}. 5. Đo gián tiếp: đứng cách tháp {q:mlg-khoang-cach}, nhìn lên đỉnh dưới góc {q:mlg-goc-nhin}, ta tính được tháp cao {q:mlg-cao-thap}.
**Lead:** "Lượng giác biến một góc thành một con số, và nhờ đó đo được những thứ ta không với tới, như chiều cao của tháp hay độ rộng của sông."
**Sections:** "Tỉ số không phụ thuộc cỡ" (hai tam giác đồng dạng có cùng sin, cos, tan; bảng sin, cos, tan của tam giác 3 – 4 – 5 gồm 3/5, 4/5, 3/4); "Góc đặc biệt" (30°, 45°, 60° từ nửa tam giác đều và nửa hình vuông: sin 30° = {q:mlg-sin-30}); "Đường tròn đơn vị" (cos là hoành độ, sin là tung độ; các góc 0°, 90°, 180°, 270°; dấu theo góc phần tư; sin²θ + cos²θ = 1); "Từ vòng tròn đến sóng" (sin lặp lại sau {q:mlg-chu-ki}; nói bằng lời rằng đây cũng là hình dạng của sóng âm và sóng nước; **không link**); "Đo chiều cao tháp" (50 × tan 30° ≈ {q:mlg-cao-thap}; vì sao cần cộng chiều cao của mắt trong thực tế).
**Confusions:** (1) "sin, cos, tan là tỉ số cạnh, không phải 'phím trên máy tính'; máy tính phải đặt đúng chế độ độ (DEG) chứ không phải radian." (2) "tan 45° = 1 vì hai cạnh bằng nhau; tan 90° không xác định (cạnh kề bằng 0)." (3) "Tam giác to hơn không có sin lớn hơn: sin chỉ phụ thuộc góc."
**Self-check:** (1) Tam giác vuông có cạnh huyền 10 và cạnh đối góc A bằng 6: sin A? (0,6.) (2) Đứng cách cây 20 m nhìn ngọn dưới góc 45°: cây cao bao nhiêu (bỏ qua chiều cao mắt)? (20 m, vì tan 45° = 1.) (3) Vì sao sin²θ + cos²θ = 1? (Điểm (cos θ; sin θ) nằm trên đường tròn bán kính 1, tức là Pytago với cạnh huyền 1.)
**Scene `luong-giac`**: three modes.
- *Đường tròn đơn vị*: the unit circle (radius 2 world units, ring) with axes; slider "Góc θ" 0° to 360° step 1 (default 30°); the point P, the radius OP, the vertical leg (the sine) in `electron`-blue and the horizontal leg (the cosine) in `warn`-orange, the angle arc; to the right the sine curve over 0° to 360° as a `THREE.Line` with a moving dot at (θ, sin θ) and a dashed horizontal connector from P to the dot. Readouts: sin θ, cos θ, tan θ (or "không xác định" at 90° and 270°), "sin² θ + cos² θ = 1".
- *Tam giác vuông*: sliders "Góc A" 5° to 80° (default `mlg-goc-345`) and "Cạnh huyền" 1 to 10 (default 5); the right triangle with the right angle at the lower right; readouts of the opposite and adjacent sides and of sin, cos, tan **that do not change when only the hypotenuse changes**.
- *Đo chiều cao tháp*: sliders "Khoảng cách" 10 to 100 m (default `mlg-khoang-cach`) and "Góc nhìn" 5° to 80° (default `mlg-goc-nhin`); a tower (box) of the computed height, a person (small capsule) at the distance, the line of sight; readout "Tháp cao = khoảng cách × tan(góc) = 28,87 m".
Labels (vi): `mode-circle` "Đường tròn đơn vị"; `mode-triangle` "Tam giác vuông"; `mode-tower` "Đo chiều cao tháp"; `theta` "Góc θ"; `sin` "sin θ = {x}"; `cos` "cos θ = {x}"; `tan` "tan θ = {x}"; `tan-undefined` "tan θ không xác định"; `identity` "sin² θ + cos² θ = {x}"; `angle-a` "Góc A"; `hyp` "Cạnh huyền"; `opp` "Cạnh đối: {x}"; `adj` "Cạnh kề: {x}"; `dist` "Khoảng cách"; `look` "Góc nhìn"; `tower-h` "Tháp cao = khoảng cách × tan(góc) = {h} m"; `wave` "Sóng sin"; `cos-leg` "cos θ"; `sin-leg` "sin θ". Caption: slider ranges, the circle's drawn radius and the sine curve's scale are scene choices; all ratios and heights are computed. alt: "Đường tròn đơn vị với sin và cos của một góc, đường sin được vẽ ra, tam giác vuông và phép đo chiều cao tháp."
**Sim `math-trig.js`**: `sinDeg(d)`, `cosDeg(d)`, `tanDeg(d)` (degrees, `tanDeg` returns `null` at odd multiples of 90°); `unitPoint(d) -> { x, y }`; `ratiosFromSides(opp, adj) -> { hyp, sin, cos, tan, angleDeg }`; `heightFromAngle(distance, deg) = distance · tan`; `sineCurve(samples) -> [{ deg, y }]` from 0° to 360°.
**Test `math-trig.test.mjs`**: `sinDeg(30)` is within 1e-12 of `fact('mlg-sin-30').value`; `ratiosFromSides(3, 4)` has `sin` `fact('mlg-sin-345').value`, `cos` `fact('mlg-cos-345').value` (1e-12) and `angleDeg` within 0.005 of `fact('mlg-goc-345').value`; `heightFromAngle(fact('mlg-khoang-cach').value, fact('mlg-goc-nhin').value)` within 0.005 of `fact('mlg-cao-thap').value`; for every integer degree 0..360: `sin² + cos²` is within 1e-12 of `fact('mlg-sin2-cos2').value`; `sinDeg(x + fact('mlg-chu-ki').value)` equals `sinDeg(x)` (1e-9) for 50 seeded x; `unitPoint(90)` is `(0, 1)` within 1e-12; for 200 seeded (k, a, b): `ratiosFromSides(k·a, k·b)` equals `ratiosFromSides(a, b)` (sin, cos, tan within 1e-12); `tanDeg(45)` is 1, `tanDeg(90)` is `null`; `tanDeg(x)` equals `sinDeg(x) / cosDeg(x)`.
**Guided steps and formula panel (placeholder).** Formulas: `sin A = đối/huyền`; `cos A = kề/huyền`; `tan A = đối/kề`; `sin²θ + cos²θ = 1`; `chiều cao = khoảng cách × tan(góc nhìn)`. Candidate steps: (1) xem tam giác 3 – 4 – 5 và đọc sin A; (2) phóng to tam giác, sin không đổi; (3) sang đường tròn đơn vị, kéo θ; (4) quan sát đường sin được vẽ ra; (5) đo tháp 50 m, góc 30°.

---
## Acceptance (run all)
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
lake exe export
node scripts/render.mjs
node --test tests/sim/math-similar.test.mjs tests/sim/math-circle.test.mjs tests/sim/math-trig.test.mjs
node scripts/check.mjs --only tam-giac-dong-dang,duong-tron-va-so-pi,luong-giac
npm test
grep -rn "sách giáo khoa\|SGK\|textbook\|Lớp [0-9]" dist/bai/tam-giac-dong-dang dist/bai/duong-tron-va-so-pi dist/bai/luong-giac && echo FOUND || echo clean
```
Expected: no Lean error (the lattice theorem takes a few seconds: report the compile time); `--release` passes with your three lessons written; `# fail 0`; `CHECK PASSED`; `clean`. Screenshots (1280 and 390) of the three pages as in `brief-r3.md` section 6 and look: the lattice cubes visible at 390 px, the sine dot on the curve at the same angle as the circle point. Report as in `brief-r3.md` section 7, plus the Lean compile times and any theorem you had to change.
