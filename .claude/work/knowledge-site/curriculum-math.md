# Curriculum Math: the sixth course, Toán học / Mathematics (16 lessons)

Status: plan for release 3, math addendum. Written by the architect; the coordinator commits it. Companions: `sow-r3-00f-math-registry.md` (shared Lean, site support, theorem registry), `sow-r3-31..37` (lesson SOWs), `curriculum-r3.md` (the format copied here), `brief-r3.md` (common brief, plus the math overrides in `sow-r3-00f` section 9).

## 1. Decisions in one page

- A new course **Toán học / Mathematics**, `Subject.toan`, routes `/toan-hoc/` and `/en/math/`, **16 lessons**, plan total becomes 71 + 16 = 87. Stages: s1 6 lessons, s2 5, s3 5.
- **Audience and tone** (owner rule): adults and curious people of every age. Plain, respectful, concrete. No childish framing (no "bé", no cartoon wording), no exam drills, no "ghi nhớ để thi".
- **No textbook language on the page** (owner rule): no "SGK", "sách giáo khoa", "textbook", no lớp or bài numbers in any reader-facing text. `Source` records (`{ subject := .toan, lop := 6..12 }`) stay in Lean as internal provenance and are never rendered. The pre-2016 Vietnamese math programme (lớp 6 to 12, chương trình 2006) is used only to decide scope and order. Where a lesson goes past it, the source is an `ext` citation (also internal). Because of this rule the "Phần mở rộng ngoài sách giáo khoa" sentence of `brief-r3.md` section 3 is **not** used in math lessons.
- **Lean is the natural fit.** Every lesson has 1 to 3 real Lean theorems (core Lean only: `decide`, `decide +kernel`, `omega`, `simp`, `grind`, `induction`; no Mathlib, `lakefile.toml` has no `require`). The page shows a block "Đã kiểm chứng bằng Lean / Checked in Lean" with the theorem's statement, taken from the theorem's own type by the elaborator `thm%`, so the statement cannot drift from the proof. Design in `sow-r3-00f-math-registry.md` section 4. Every statement in the SOWs was compiled in Lean 4.37 on 2026-12-16.
- **Numbers on the page come from Lean facts** (exact integers or decimals as `Quantity`, unit `""` when dimensionless); everything else a scene shows is computed from them by a pure sim module with a node test. Rational results (such as 5/6) are shown as numerator and denominator computed by the sim; Lean states them in integer cross-multiplied form (no ℚ in core Lean).
- Every lesson: Three.js scene with at least two controls and readouts, sim module `web/static/assets/sim/math-<name>.js`, test `tests/sim/math-<name>.test.mjs`. Sim module names carry the `math-` prefix (existing: `series.js`, `pendulum.js`, ...).
- Fact prefixes are three letters starting with `m` (`msn-`, `mps-`, ... `mtp-`), disjoint from every existing two-letter prefix.
- **Stage rule.** `order` 1 to 16 is the position in the course; stage never decreases (s1 for 1 to 6, s2 for 7 to 11, s3 for 12 to 16).

## 2. Course table

| # | slug | vi | en | stage | concepts | wave SOW |
|---|---|---|---|---|---|---|
| 1 | `so-nguyen-va-so-nguyen-to` | Số nguyên và số nguyên tố | Integers and prime numbers | s1 | `so-nguyen`, `uoc-boi`, `so-nguyen-to` | 31 |
| 2 | `phan-so-va-phan-tram` | Phân số, số thập phân và phần trăm | Fractions, decimals and percentages | s1 | `phan-so`, `so-thap-phan`, `ti-le-phan-tram` | 31 |
| 3 | `bieu-thuc-va-phuong-trinh` | Biểu thức và phương trình bậc nhất | Expressions and linear equations | s1 | `bieu-thuc-dai-so`, `phuong-trinh-bac-nhat` | 31 |
| 4 | `ham-so-bac-nhat-va-do-thi` | Hàm số bậc nhất và đồ thị | Linear functions and graphs | s1 | `toa-do-mat-phang`, `ham-so-bac-nhat`, `he-phuong-trinh` | 32 |
| 5 | `goc-tam-giac-va-dien-tich` | Góc, tam giác và diện tích | Angles, triangles and area | s1 | `goc`, `tam-giac`, `dien-tich-hinh` | 32 |
| 6 | `dinh-ly-pytago` | Định lý Pytago | The Pythagorean theorem | s1 | `dinh-ly-pytago`, `so-vo-ti` | 32 |
| 7 | `tam-giac-dong-dang` | Tam giác đồng dạng | Similar triangles | s2 | `dong-dang`, `dinh-ly-thales` | 33 |
| 8 | `duong-tron-va-so-pi` | Đường tròn và số π | The circle and π | s2 | `duong-tron`, `so-pi`, `goc-noi-tiep` | 33 |
| 9 | `luong-giac` | Lượng giác | Trigonometry | s2 | `ti-so-luong-giac`, `duong-tron-luong-giac` | 33 |
| 10 | `phuong-trinh-bac-hai` | Phương trình bậc hai và parabol | Quadratic equations and parabolas | s2 | `phuong-trinh-bac-hai`, `parabol` | 34 |
| 11 | `luy-thua-va-logarit` | Lũy thừa và logarit | Powers and logarithms | s2 | `luy-thua`, `logarit`, `ham-mu` | 34 |
| 12 | `day-so-va-cap-so` | Dãy số và cấp số | Sequences and series | s3 | `cap-so-cong`, `cap-so-nhan`, `gioi-han-day` | 34 |
| 13 | `to-hop-va-xac-suat` | Tổ hợp và xác suất | Counting and probability | s3 | `quy-tac-dem-to-hop`, `xac-suat-co-dien`, `luat-so-lon` | 35 |
| 14 | `thong-ke-va-phan-phoi` | Thống kê và phân phối chuẩn | Statistics and the normal distribution | s3 | `thong-ke-mo-ta`, `do-phan-tan`, `phan-phoi-chuan` | 35 |
| 15 | `dao-ham` | Đạo hàm | The derivative | s3 | `gioi-han`, `dao-ham` | 36 |
| 16 | `tich-phan` | Tích phân | The integral | s3 | `tong-riemann`, `tich-phan` | 36 |

Counts: 16 lessons, 41 concepts. Fact counts per lesson 7 to 10 (the SOWs list them).

## 3. Concept graph (new, 41 concepts; the binding `lessonConcepts` rows are in `sow-r3-00f` section 6)

Format: id | vi | en | stage | prerequisites | internal provenance (lớp; `bài` is not recorded because it was not verified; `ext` = beyond the programme, citation in the SOW).

| id | vi | en | st | prereqs | provenance |
|---|---|---|---|---|---|
| so-nguyen | Số nguyên | Integers | s1 | - | lớp 6 |
| uoc-boi | Ước, bội, ƯCLN và BCNN | Divisors, multiples, GCD and LCM | s1 | so-nguyen | lớp 6 |
| so-nguyen-to | Số nguyên tố | Prime numbers | s1 | uoc-boi | lớp 6 |
| phan-so | Phân số | Fractions | s1 | uoc-boi | lớp 6, 7 |
| so-thap-phan | Số thập phân | Decimals | s1 | phan-so | lớp 6 |
| ti-le-phan-tram | Tỉ lệ và phần trăm | Ratio and percentage | s1 | phan-so | lớp 6, 7 |
| bieu-thuc-dai-so | Biểu thức đại số | Algebraic expressions | s1 | phan-so | lớp 7, 8 |
| phuong-trinh-bac-nhat | Phương trình bậc nhất | Linear equations | s1 | bieu-thuc-dai-so | lớp 8 |
| toa-do-mat-phang | Tọa độ trên mặt phẳng | Coordinates in the plane | s1 | so-nguyen | lớp 7 |
| ham-so-bac-nhat | Hàm số bậc nhất | Linear functions | s1 | toa-do-mat-phang, phuong-trinh-bac-nhat, chuyen-dong (Vật lý) | lớp 7, 9 |
| he-phuong-trinh | Hệ hai phương trình bậc nhất | Systems of two linear equations | s1 | ham-so-bac-nhat | lớp 9 |
| goc | Góc | Angles | s1 | so-nguyen | lớp 6, 7 |
| tam-giac | Tam giác | Triangles | s1 | goc | lớp 7 |
| dien-tich-hinh | Chu vi và diện tích | Perimeter and area | s1 | tam-giac | lớp 8 |
| dinh-ly-pytago | Định lý Pytago | Pythagorean theorem | s1 | dien-tich-hinh | lớp 7, 8 |
| so-vo-ti | Số vô tỉ và căn bậc hai | Irrational numbers and square roots | s1 | dinh-ly-pytago, so-thap-phan | lớp 7, 9 |
| dong-dang | Tam giác đồng dạng | Similar triangles | s2 | tam-giac, ti-le-phan-tram | lớp 8 |
| dinh-ly-thales | Định lý Ta-lét | Thales' theorem (intercept theorem) | s2 | dong-dang | lớp 8 |
| duong-tron | Đường tròn | The circle | s2 | goc | lớp 6, 9 |
| so-pi | Số π | The number π | s2 | duong-tron, so-vo-ti | lớp 9 |
| goc-noi-tiep | Góc nội tiếp | Inscribed angle | s2 | duong-tron, tam-giac | lớp 9 |
| ti-so-luong-giac | Tỉ số lượng giác | Trigonometric ratios | s2 | dong-dang, dinh-ly-pytago | lớp 9 |
| duong-tron-luong-giac | Đường tròn lượng giác | The unit circle | s2 | ti-so-luong-giac, duong-tron | lớp 10 |
| phuong-trinh-bac-hai | Phương trình bậc hai | Quadratic equations | s2 | phuong-trinh-bac-nhat, so-vo-ti | lớp 9 |
| parabol | Parabol | Parabola | s2 | phuong-trinh-bac-hai, ham-so-bac-nhat | lớp 9 |
| luy-thua | Lũy thừa | Powers | s2 | so-nguyen, do-luong (Vật lý) | lớp 6, 7 |
| logarit | Logarit | Logarithms | s2 | luy-thua | lớp 12 |
| ham-mu | Hàm số mũ và tăng theo cấp số nhân | Exponential functions and growth | s2 | luy-thua, ham-so-bac-nhat | lớp 12 |
| cap-so-cong | Cấp số cộng | Arithmetic sequences | s3 | ham-so-bac-nhat | lớp 11 |
| cap-so-nhan | Cấp số nhân | Geometric sequences | s3 | luy-thua, phan-so | lớp 11 |
| gioi-han-day | Giới hạn của dãy số | Limit of a sequence | s3 | cap-so-nhan | lớp 11 |
| quy-tac-dem-to-hop | Quy tắc đếm và tổ hợp | Counting rules and combinations | s3 | so-nguyen | lớp 11 |
| xac-suat-co-dien | Xác suất cổ điển | Classical probability | s3 | quy-tac-dem-to-hop, phan-so | lớp 11 |
| luat-so-lon | Luật số lớn | Law of large numbers | s3 | xac-suat-co-dien | ext (Feller) |
| thong-ke-mo-ta | Trung bình, trung vị và yếu vị | Mean, median and mode | s3 | phan-so, do-luong (Vật lý) | lớp 10 |
| do-phan-tan | Phương sai và độ lệch chuẩn | Variance and standard deviation | s3 | thong-ke-mo-ta | lớp 10 |
| phan-phoi-chuan | Phân phối chuẩn | The normal distribution | s3 | do-phan-tan, xac-suat-co-dien | ext (Ross) |
| gioi-han | Giới hạn của hàm số | Limit of a function | s3 | gioi-han-day, ham-so-bac-nhat | lớp 11 |
| dao-ham | Đạo hàm | The derivative | s3 | gioi-han, phuong-trinh-bac-hai, chuyen-dong (Vật lý) | lớp 11 |
| tong-riemann | Tổng Riemann | Riemann sums | s3 | gioi-han, cap-so-cong | ext (Stewart) |
| tich-phan | Tích phân | The integral | s3 | tong-riemann, dao-ham | lớp 12 |

Cross-course prerequisites (shown on the page with the Vật lý badge): `ham-so-bac-nhat`, `dao-ham` need `chuyen-dong` (lesson `chuyen-dong-va-luc`, order 2, s1); `luy-thua`, `thong-ke-mo-ta` need `do-luong` (lesson `do-luong-va-don-vi`, order 1, s1, wave W1). All four are s1, so the stage rule holds for every math lesson.

Reverse links (Vật lý uses Toán), added later by SOW 37 and SOW 30, never by physics SOWs: `luong-giac` to `song-va-am-thanh`; `phuong-trinh-bac-hai` to `chuyen-dong-va-luc`; `dao-ham` and `tich-phan` to `chuyen-dong-va-luc` and `nang-luong`; `luy-thua-va-logarit` to `axit-bazo-muoi` (pH) and `hat-nhan-va-phong-xa`; `xac-suat` to the Lượng tử course; `thong-ke` to `do-luong-va-don-vi`.

## 4. Lesson cards

Each card: summary; prerequisites; core ideas; the facts (ids; values are in the SOW); scene; Lean theorems; sim and test; provenance. The full text outline (vi), the exact fact table, the scene spec and the test cases are in the SOW named in the table of section 2.

#### 1. `so-nguyen-va-so-nguyen-to`: Số nguyên và số nguyên tố / Integers and prime numbers (s1)
- Prerequisite lessons: none. Provenance: lớp 6 (Số học), plus `ext` Hardy and Wright for the statement that factorisation is unique.
- Core ideas: negative numbers extend counting; divisors, multiples, GCD and LCM (gcd × lcm = product); every number is a product of primes in exactly one way; 25 primes below 100; 2 is the only even prime.
- Facts: `msn-nguyen-to-100` 25, `msn-nguyen-to-chan` 2, `msn-phan-tich-360` 360, `msn-ucln-12-18` 6, `msn-bcnn-12-18` 36, `msn-tich-ucln-bcnn` 216, `msn-nhiet-do-am` -10 °C.
- Scene: Eratosthenes grid of 100 cubes that the user sieves step by step, with a factor readout, and Euclid's algorithm drawn as squares cutting a rectangle (the last square's side is the GCD).
- Lean: primes below 100 count to 25 (`decide +kernel`); gcd × lcm = a·b for all a, b (core lemma); the only even prime below 300 is 2.
- Sim and test: `sim/math-numtheory.js`, `tests/sim/math-numtheory.test.mjs`; SOW 31.

#### 2. `phan-so-va-phan-tram`: Phân số, số thập phân và phần trăm / Fractions, decimals and percentages (s1)
- Prerequisite lessons: lesson 1 (`uoc-boi`). Provenance: lớp 6, 7.
- Core ideas: a fraction is a part of a whole; add with a common denominator (the LCM); a fraction is a decimal that stops or repeats (1/7 repeats every 6 digits); a percentage is a fraction of 100; percentages do not undo each other (100 down 20 % then up 20 % is 96).
- Facts: `mps-mau-chung-2-3` 6, `mps-tong-tu` 5, `mps-tong-mau` 6, `mps-chu-ki-1-7` 6, `mps-gia-goc` 100, `mps-giam` 20 %, `mps-tang` 20 %, `mps-gia-cuoi` 96.
- Scene: two fraction bars and their sum bar on a common grid (sim gives numerators, LCM, reduced sum), a long-division tower that shows the repeating block, and a percent staircase 100 to 80 to 96.
- Lean: 1/2 + 1/3 = 5/6 as cross-multiplication; period of 1/7 is exactly 6 (`decide +kernel`); 100 × 80% × 120% = 96.
- Sim and test: `sim/math-fraction.js`; SOW 31.

#### 3. `bieu-thuc-va-phuong-trinh`: Biểu thức và phương trình bậc nhất / Expressions and linear equations (s1)
- Prerequisite lessons: lesson 2. Provenance: lớp 7, 8.
- Core ideas: a letter stands for a number you do not know yet; an equation is a balance; the same operation on both sides keeps the solution; one, none or infinitely many solutions; word problems become equations (two cars meeting).
- Facts: `mpt-ve-trai-vd` 11, `mpt-nghiem-vd` 4, `mpt-khoang-cach` 120 km, `mpt-van-toc-1` 40 km/h, `mpt-van-toc-2` 20 km/h, `mpt-thoi-gian-gap` 2 h, `mpt-vo-so-nghiem` (none).
- Scene: a balance scale with blocks "x" and unit weights; moves "subtract/divide both sides" keep the beam level; a trial slider for x tilts the beam.
- Lean: 2x + 3 = 11 if and only if x = 4 (`omega`); equal operations keep equality; 120 = (40 + 20) × 2.
- Sim and test: `sim/math-equation.js`; SOW 31.

#### 4. `ham-so-bac-nhat-va-do-thi`: Hàm số bậc nhất và đồ thị / Linear functions and graphs (s1)
- Prerequisite lessons: lesson 3; cross-course `chuyen-dong-va-luc` (constant velocity graph). Provenance: lớp 7, 9.
- Core ideas: coordinates name every point by two numbers; y = ax + b draws a straight line; a is the slope (rise per step), b where it crosses the y axis; two lines meet in one point, never (parallel) or everywhere (same line); distance = velocity × time is a line through the origin.
- Facts: `mhs-toa-do-goc` (none), `mhs-he-so-goc` 2, `mhs-tung-do-goc` 1, `mhs-van-toc` 5 m/s, `mhs-giao-x` 2, `mhs-giao-y` 3, `mhs-song-song` (none).
- Scene: a coordinate plane with two lines (sliders a₁, b₁, a₂, b₂), slope triangle, exact intersection point; second mode: a car's distance-time line with the slope equal to the speed.
- Lean: the lines y = x + 1 and y = -x + 5 meet only at (2, 3) (`omega`); parallel lines never meet; slope is the same everywhere.
- Sim and test: `sim/math-linear.js`; SOW 32.

#### 5. `goc-tam-giac-va-dien-tich`: Góc, tam giác và diện tích / Angles, triangles and area (s1)
- Prerequisite lessons: lesson 1 (numbers only). Provenance: lớp 6, 7, 8.
- Core ideas: a full turn is 360°, a right angle 90°; triangle angles add to 180° (cut off the corners and line them up); an n-gon splits into n − 2 triangles so its angles add to (n − 2)·180°; triangle area is half base times height, and the shoelace formula gives the area from coordinates.
- Facts: `mgc-vong` 360 °, `mgc-vuong` 90 °, `mgc-tong-tam-giac` 180 °, `mgc-tong-luc-giac` 720 °, `mgc-day` 6 cm, `mgc-cao` 4 cm, `mgc-dien-tich` 12 cm².
- Scene: a triangle whose vertex C is moved by sliders; its three angle arcs and a "tear off the corners" animation lining them into a straight line; a polygon mode with a fan of n − 2 triangles.
- Lean: polygon angle sum grows by 180° with each extra side (`omega`); a hexagon sums to 720°; the shoelace formula gives twice the area, 24, for the triangle (0,0), (6,0), (2,4) (`decide`).
- Sim and test: `sim/math-polygon.js`; SOW 32.

#### 6. `dinh-ly-pytago`: Định lý Pytago / The Pythagorean theorem (s1)
- Prerequisite lessons: lesson 5. Provenance: lớp 7, 8, 9; `ext` Hardy and Wright (primitive triples).
- Core ideas: in a right triangle the square on the long side equals the sum of the squares on the other two; a rearrangement of four triangles shows why; whole-number triples (3, 4, 5), (5, 12, 13) and how Euclid's recipe makes all of them; √2, the diagonal of a unit square, is not a fraction.
- Facts: `mpy-345` 25, `mpy-5-12-13` 169, `mpy-day-12-nut` 12, `mpy-bo-ba-100` 16, `mpy-can-2` 1.41421 (SOW 32).
- Scene: a right triangle with squares on its sides (unit tiles when the sides are whole numbers) and a rearrangement slider that moves four triangles between the two classic pictures.
- Lean: 3² + 4² = 5²; (a+b)² = 2ab + c² whenever a² + b² = c² (the algebra of the picture proof, `grind`); Euclid's formula gives a triple for all m < 20, n < m; no fraction a/b with b < 100 squares to 2.
- Sim and test: `sim/math-pythagoras.js`; SOW 32.

#### 7. `tam-giac-dong-dang`: Tam giác đồng dạng / Similar triangles (s2)
- Prerequisite lessons: lessons 5, 6, 2. Provenance: lớp 8.
- Core ideas: same angles means same shape; sides scale by k, perimeter by k, area by k²; Thales' parallel-line theorem; measuring a tree with a pole and shadows.
- Facts: `mdd-goc-goc` (none), `mdd-ti-so` 2, `mdd-dien-tich-goc` 6 cm², `mdd-dien-tich-phong` 24 cm², `mdd-coc-cao` 2 m, `mdd-bong-coc` 3 m, `mdd-bong-cay` 12 m, `mdd-cao-cay` 8 m, `mdd-thales` (none). Full table in SOW 33.
- Scene: two triangles with a scale slider (side, perimeter and area readouts), and a sun, pole and tree scene with a sun-elevation slider and a tree-height slider that shows the shadow ratio is the same.
- Lean: scaling a Pythagorean triple keeps it Pythagorean; area scales by k² (`grind`); 2 × 12 = 3 × 8.
- Sim and test: `sim/math-similar.js`; SOW 33.

#### 8. `duong-tron-va-so-pi`: Đường tròn và số π / The circle and π (s2)
- Prerequisite lessons: lessons 5, 6. Provenance: lớp 9; `ext` for the lattice-count idea (Hardy and Wright).
- Core ideas: C = 2πr, A = πr²; π is the same for every circle; Archimedes squeezes π between polygons; counting grid squares inside a circle gives π too; the angle at the edge that sees a diameter is 90°.
- Facts: `mdt-pi` 3.14159, `mdt-ban-kinh` 10 cm, `mdt-diem-luoi-r10` 317, `mdt-xap-xi-22-7` 3.142857, `mdt-96-duoi` 3.14103, `mdt-96-tren` 3.14271, `mdt-goc-nua-dt` 90 °, `mdt-goc-tam` 2. Full table in SOW 33.
- Scene: a circle with an inscribed regular polygon (sides slider) and the perimeter-to-diameter ratio; a grid mode that colours the squares inside a circle and shows count / r²; an inscribed-angle mode.
- Lean: exactly 317 grid points satisfy x² + y² ≤ 10²; 223/71 < 22/7 and 3.14159 < 22/7 in integer form; Thales' theorem in coordinates (`grind`).
- Sim and test: `sim/math-circle.js`; SOW 33.

#### 9. `luong-giac`: Lượng giác / Trigonometry (s2)
- Prerequisite lessons: lessons 6, 7, 8. Provenance: lớp 9, 10.
- Core ideas: sin, cos, tan are side ratios of a right triangle, independent of size; the unit circle gives them for any angle; sin² + cos² = 1 is Pythagoras; unrolling the circle draws a wave; the height of a tower from a distance and an angle.
- Facts: `mlg-sin-30` 0.5, `mlg-sin-345` 0.6, `mlg-cos-345` 0.8, `mlg-goc-345` 36.87 °, `mlg-khoang-cach` 50 m, `mlg-goc-nhin` 30 °, `mlg-cao-thap` 28.87 m, `mlg-sin2-cos2` 1, `mlg-chu-ki` 360 °.
- Scene: the unit circle with an angle slider, the triangle, readouts of sin, cos, tan, and the sine curve traced beside it; a tower-height mode.
- Lean: 3² + 4² = 5²; the double-angle identity in integer form `(x² − y²)² + (2xy)² = (x² + y²)²` (`grind`); ratios do not change under scaling.
- Sim and test: `sim/math-trig.js`; SOW 33.

#### 10. `phuong-trinh-bac-hai`: Phương trình bậc hai và parabol / Quadratic equations and parabolas (s2)
- Prerequisite lessons: lessons 3, 4, 6; cross-course `chuyen-dong-va-luc`. Provenance: lớp 9.
- Core ideas: completing the square gives the formula; Δ = b² − 4ac decides 2, 1 or 0 real roots; the graph is a parabola with its vertex at x = −b/2a; a ball thrown upward follows one.
- Facts: `mbh-nghiem-1` 2, `mbh-nghiem-2` 3, `mbh-delta-vd` 1, `mbh-van-toc-nem` 20 m/s, `mbh-g-tron` 10 m/s², `mbh-thoi-gian-bay` 4 s, `mbh-do-cao-max` 20 m.
- Scene: a parabola with sliders a, b, c (roots, vertex, Δ marked) and a ball-throw mode where the 3D ball rises and falls along the same curve.
- Lean: 4a(ax² + bx + c) = (2ax + b)² − (b² − 4ac) (`grind`); the only integer roots of x² − 5x + 6 are 2 and 3; h(t) = 20t − 5t² never exceeds 20.
- Sim and test: `sim/math-quadratic.js`; SOW 34.

#### 11. `luy-thua-va-logarit`: Lũy thừa và logarit / Powers and logarithms (s2)
- Prerequisite lessons: lesson 1; cross-course `do-luong-va-don-vi` (powers of ten). Provenance: lớp 6, 7, 12.
- Core ideas: aᵐ⁺ⁿ = aᵐ·aⁿ; doubling thirty times passes a billion; the logarithm answers "which exponent?"; a log scale turns growth into a straight line (pH, decibels, Richter); compound interest and the rule of 72.
- Facts: `mlt-2-mu-10` 1024, `mlt-2-mu-30` 1073741824, `mlt-log-1000` 3, `mlt-von` 100, `mlt-lai-suat` 7 %, `mlt-quy-tac-72` 72, `mlt-ph-10-lan` 10.
- Scene: an exponential curve on a linear or logarithmic vertical axis, base and exponent sliders, and a compound-interest mode with doubling time against the rule of 72.
- Lean: aᵐ⁺ⁿ = aᵐ · aⁿ for all a, m, n; 2³⁰ = 1 073 741 824; 100 × 1.07¹⁰ lies between 196 and 197; log₂ 2³⁰ = 30.
- Sim and test: `sim/math-exponent.js`; SOW 34.

#### 12. `day-so-va-cap-so`: Dãy số và cấp số / Sequences and series (s3)
- Prerequisite lessons: lessons 11, 2, 4. Provenance: lớp 11.
- Core ideas: Gauss' trick 1 + ... + 100 = 5050 (n(n+1)/2); a geometric series with ratio below 1 converges (1/2 + 1/4 + ... gets as close to 1 as you like); 0,999... = 1; Fibonacci numbers and the golden ratio.
- Facts: `mds-gauss-100` 5050, `mds-nua-10-so-hang` 1023, `mds-nua-mau` 1024, `mds-nine-gioi-han` 1, `mds-fib-10` 55, `mds-ti-le-vang` 1.61803.
- Scene: staircase of blocks paired into an n by (n+1) rectangle; halving squares inside a unit square with a ratio slider and a plot of partial sums converging or diverging.
- Lean: 2(1 + ... + n) = n(n+1); (2 − 1)(1 + 2 + ... + 2ⁿ⁻¹) + 1 = 2ⁿ; 0.99...9 (n nines) + 1/10ⁿ = 1; Cassini identity for Fibonacci numbers up to n = 25.
- Sim and test: `sim/math-sequence.js`; SOW 34.

#### 13. `to-hop-va-xac-suat`: Tổ hợp và xác suất / Counting and probability (s3)
- Prerequisite lessons: lessons 2, 1. Provenance: lớp 11; `ext` Feller, Ross (law of large numbers, birthday).
- Core ideas: multiply choices; combinations C(n, k) and Pascal's triangle; probability = favourable / possible; two dice make 36 equally likely outcomes, six of them sum to 7; the birthday paradox (23 people give a better than even chance); the law of large numbers (the share settles, the gap in counts does not).
- Facts: `mxs-xuc-xac-2` 36, `mxs-tong-7` 6, `mxs-poker-52-5` 2598960, `mxs-hang-10` 1024, `mxs-sinh-nhat-so-nguoi` 23, `mxs-sinh-nhat-xs` 50.73 %.
- Scene: a 6 by 6 outcome grid with a target-sum slider and a rolling histogram that converges to the exact bars; Pascal's triangle as bars; birthday curve.
- Lean: two dice sum to 7 in exactly 6 ways; C(52, 5) = 2 598 960; each row n < 12 of Pascal's triangle sums to 2ⁿ; 23 people already give probability above one half, 22 do not (exact integers).
- Sim and test: `sim/math-probability.js`; SOW 35.

#### 14. `thong-ke-va-phan-phoi`: Thống kê và phân phối chuẩn / Statistics and the normal distribution (s3)
- Prerequisite lessons: lesson 13; cross-course `do-luong-va-don-vi`. Provenance: lớp 10; `ext` Ross for the normal curve.
- Core ideas: mean as the balance point, median as the middle, one outlier moves the mean and not the median; standard deviation measures spread; a Galton board turns coin flips into a bell curve; 68, 95, 99.7 percent within 1, 2, 3 standard deviations.
- Facts: `mtk-trung-binh` 5, `mtk-trung-vi` 4.5, `mtk-do-lech-chuan` 2, `mtk-ngoai-lai-tb` 22, `mtk-ngoai-lai-tv` 3, `mtk-1-sigma` 68.3 %, `mtk-2-sigma` 95.4 %, `mtk-3-sigma` 99.7 %, `mtk-galton-hang` 10.
- Scene: a Galton board with seeded falling balls and the exact binomial curve on top; a seesaw mode where dragging a value shows mean and median.
- Lean: the squared deviations of 2, 4, 4, 4, 5, 5, 7, 9 sum to 8 × 4; row 10 of Pascal's triangle is symmetric; 1, 2, 3, 4, 100 sum to 5 × 22.
- Sim and test: `sim/math-statistics.js` (imports `math-probability.js`, same SOW); SOW 35.

#### 15. `dao-ham`: Đạo hàm / The derivative (s3)
- Prerequisite lessons: lessons 4, 10, 12; cross-course `chuyen-dong-va-luc`. Provenance: lớp 11.
- Core ideas: slope of a secant through two close points; as the gap h shrinks the slope settles on a number (the limit), the slope of the tangent; for x² it is 2x; velocity is the derivative of position; slope zero at a peak.
- Facts: `mdh-do-doc-x3` 6, `mdh-cat-tuyen-h` 0.001, `mdh-cat-tuyen` 6.001, `mdh-he-so-roi` 5 m/s², `mdh-thoi-diem` 2 s, `mdh-van-toc-t2` 20 m/s.
- Scene: a curve (x², x³ or the falling-body curve) with a point and a second point at distance h (log slider), the secant and tangent lines and readouts converging; a mode with a falling ball whose speed arrow is the slope of the position graph.
- Lean: (x + h)² − x² = h(2x + h) for all integers; the cubic version; 5(2 + h)² − 5·2² = h(20 + 5h).
- Sim and test: `sim/math-calculus.js`; SOW 36.

#### 16. `tich-phan`: Tích phân / The integral (s3)
- Prerequisite lessons: lesson 15, 12. Provenance: lớp 12; `ext` Stewart (Riemann sums).
- Core ideas: area under a curve as a sum of thin rectangles; more rectangles, closer to the truth (1/3 for x² from 0 to 1); distance travelled is the area under the speed graph; differentiating undoes integrating.
- Facts: `mtp-n-100` 100, `mtp-tong-trai-100` 0.32835, `mtp-dien-tich-x2` 0.33333, `mtp-toc-do-deu` 5 m/s, `mtp-thoi-gian` 8 s, `mtp-quang-duong` 40 m, `mtp-roi-2s` 20 m.
- Scene: a curve with n rectangles (left, right or midpoint rule), error readout; a speed-time graph whose shaded area equals the distance of the falling ball in 3D.
- Lean: 6(1² + ... + n²) = n(n+1)(2n+1) (`induction`, `grind`); the left sum with n pieces is always below 1/3 in integer form; 5 × 2² = 20.
- Sim and test: `sim/math-calculus.js` (owned with lesson 15); SOW 36.

## 5. Sources and what is verified

- Scope and order follow the pre-2016 Vietnamese programme (chương trình 2006): Số học 6, Đại số 7, 8, 9, 10, 11, Giải tích 11, 12, Hình học 6 to 12. This is internal planning knowledge only. **Verified:** nothing against a table of contents in this addendum; the lớp numbers in section 3 are from memory of the programme and flagged for the review pass; no bài numbers are recorded.
- Extension citations (internal, never rendered): Hardy and Wright (1979), An Introduction to the Theory of Numbers, 5th ed., Oxford University Press; Feller (1968), An Introduction to Probability Theory and Its Applications, Vol. 1, 3rd ed., Wiley; Ross (2019), A First Course in Probability, 10th ed., Pearson; Stewart (2015), Calculus: Early Transcendentals, 8th ed., Cengage. Exact strings are in the SOWs.
- Numbers computed or checked: 25 primes below 100, 16 primitive Pythagorean triples with hypotenuse at most 100, 317 grid points in the circle of radius 10, C(52, 5) = 2 598 960, birthday probabilities 0.4757 (22 people) and 0.5073 (23), 100 × 1.07¹⁰ = 196.7, left Riemann sum 0.32835 for n = 100, normal shares 68.27, 95.45, 99.73 percent, sin⁻¹ 0.6 = 36.87°. Each was recomputed with a script on 2026-12-16 and every Lean statement was compiled.
- Facts to review (risk list): the rounded g = 10 m/s² in lessons 10, 15, 16 is a stated simplification of the physics course's 9.8; the lớp numbers; the English renderings of Vietnamese terms (ƯCLN gcd, yếu vị mode); the claim that Gauss was ten years old is **not** used (unverified anecdote).

## 6. Counts check

Plan rows 16 (s1 6, s2 5, s3 5); concepts 41 (lesson 1: 3, 2: 3, 3: 2, 4: 3, 5: 3, 6: 2, 7: 2, 8: 3, 9: 2, 10: 2, 11: 3, 12: 3, 13: 3, 14: 3, 15: 2, 16: 2); total site after this addendum: 87 plan rows, 143 + 41 = 184 concepts.
