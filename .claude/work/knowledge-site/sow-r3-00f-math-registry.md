# SOW R3-00f: Toán học registry (Subject, plan, concepts, stubs, theorem registry, site support)

Sequential, runs alone, **before the math lesson waves (SOW 31 to 36)**. Adds the sixth course `toan` (Toán học / Mathematics): 16 plan rows, 41 concepts, 16 stub lessons, the Lean theorem registry (`thm%`), and the site support (routes, card, badge, checks). Read `curriculum-math.md` first, then `plan-r3.md` section 2 and `sow-r3-00-registry.md`.

## 0. Assumed state (read before you start)

This SOW runs **after** these have landed in the checkout (verify each with the command shown; if one is false, stop and report):
- **SOW 00** (registry): `Subject` is `ly | hoa | sinh | dia | luongtu`; `Source.ext`; `srcOk`; `lessonConcepts` in `Knowledge/Data/Plan.lean`; `pendingConcepts`, `releaseErrors`, `completeErrors` in `Check.lean`; stubs for all 57 new lessons. Check: `grep -n "luongtu" Knowledge/Basic.lean Knowledge/Check.lean`, `grep -n "lessonConcepts" Knowledge/Data/Plan.lean`.
- **SOW 00b** (site for five courses): `scripts/render.mjs` has the five-course maps (`SUBJECTS`, `UI.*.subject`, `courseName`, `courseDesc`, `COURSE_SLUG`, `BADGE_CLASS`) and `scripts/check.mjs` has `COURSE_HREF` and `COURSE_SUBJECT` with `dia-ly`, `luong-tu`, `geography`, `quantum`. Check: `grep -n "dia-ly\|luong-tu" scripts/render.mjs scripts/check.mjs`.
- Owner rule commit `dbe8b08`: the page never shows textbook text or grades, `scripts/check.mjs` already fails a page that matches `sách giáo khoa|SGK|textbook`.
- `lakefile.toml` has **no** `require` (no Mathlib). `lean-toolchain` is `leanprover/lean4:v4.37.0`. Do not add a dependency.

If 00c (guided steps and formula panel), 00d (playground) and 00e (UX polish and docs) are being written or run at the same time, section 12 says which files are shared and how to keep each edit additive and easy to merge. **Recommended order: 00, 00b, 00c, 00d, 00e, then 00f**, so that 00f is a pure addition on top.

## 1. Files you own and files you only add to

New files (you own them entirely):
- `Knowledge/Thm.lean` (the theorem registry, section 4)
- 16 stub lessons `Knowledge/Data/Lessons/<Module>.lean` (section 9)

Shared files, edited **additively only** (a clearly marked region, nothing reordered or reformatted). Mark each Lean hunk with a comment `-- R3-00f` and each JS hunk with `// R3-00f`:
| file | what you add |
|---|---|
| `Knowledge/Basic.lean` | `import Knowledge.Thm`; `Subject.toan`; `structure Claim`; `Lesson.claims` (last field) |
| `Knowledge/Check.lean` | `lopOk .toan`; `.toan` in `planErrors` subjects; `mathErrors`; `errors` gets `++ mathErrors` |
| `Knowledge/Data/Plan.lean` | 16 plan rows; 16 `lessonConcepts` rows |
| `Knowledge/Data/Concepts.lean` | helpers `toan`, math citations; 41 concepts |
| `Knowledge/All.lean` | 16 imports, 16 `facts` terms, 16 `lesson` terms |
| `scripts/render.mjs` | `toan` in the five-course maps; `claimsHtml` and its call; UI strings |
| `scripts/check.mjs` | `toan-hoc` and `math` in the course maps; math page rules |
| `web/static/assets/css/style.css` | `.course-card--toan`, `.lean-claim` block, appended at the end |
| `tests/` | none (render's built-in self-test gets one assertion, section 10) |
Do not touch: `Main.lean`, `Verify.lean`, `Datasets.lean`, templates (`web/templates/*`), `scene-runner.js`, `course.js`, any existing lesson, scene or sim, `package.json`, `gen-images.mjs`, `review.mjs` (unless `grep -n "'sinh'\|\"sinh\"" scripts/review.mjs scripts/gen-images.mjs` finds a subject map, then add `toan` to it and say so).

## 2. `Basic.lean`

1. Add `import Knowledge.Thm` at the top (after the existing import).
2. `inductive Subject`: append `| toan` (keep the `deriving` line). Meaning: `toan` = Toán học / Mathematics.
3. Before `structure Lesson`, add:
```lean
-- R3-00f
/-- A theorem proved in Lean and shown on the page ("Đã kiểm chứng bằng Lean").
    `thm` comes from `thm% name` only (the constructor is private); `note` says in plain words what it means
    and states any bound ("với mọi m < 20"). -/
structure Claim where
  thm : ThmRef
  note : Text
  deriving Repr, ToJson
```
4. In `structure Lesson`, add as the **last** field (after `mnemonic` and after any field 00c added): `claims : List Claim := []`. The `deriving ToJson` then exports `claims` for every lesson (empty list for the old ones). Nothing else reads it except the renderer (section 10) and `mathErrors`.

## 3. Plan rows (`Plan.lean`)

Append 16 rows after the Lượng tử rows (rows stay grouped by subject). Format as today; `order` is the position in the course (1..16). Update the doc comment: "87 lessons: ... Toán học 16".
| ord | st | slug | title vi | title en | summary vi | summary en |
|---|---|---|---|---|---|---|
| 1 | s1 | so-nguyen-va-so-nguyen-to | Số nguyên và số nguyên tố | Integers and prime numbers | Số âm, ước và bội, và vì sao số nguyên tố là viên gạch của mọi số. | Negative numbers, divisors and multiples, and why primes are the building blocks of every number. |
| 2 | s1 | phan-so-va-phan-tram | Phân số, số thập phân và phần trăm | Fractions, decimals and percentages | Cộng phân số bằng mẫu chung; vì sao giảm 20 % rồi tăng 20 % không về giá cũ. | Adding fractions with a common denominator; why a 20 % drop then a 20 % rise does not undo itself. |
| 3 | s1 | bieu-thuc-va-phuong-trinh | Biểu thức và phương trình bậc nhất | Expressions and linear equations | Phương trình như chiếc cân thăng bằng: làm như nhau ở hai vế thì cân vẫn thăng bằng. | An equation is a balanced scale: do the same to both sides and it stays balanced. |
| 4 | s1 | ham-so-bac-nhat-va-do-thi | Hàm số bậc nhất và đồ thị | Linear functions and graphs | Mặt phẳng tọa độ, độ dốc của đường thẳng và điểm hai đường thẳng cắt nhau. | The coordinate plane, the slope of a line and where two lines cross. |
| 5 | s1 | goc-tam-giac-va-dien-tich | Góc, tam giác và diện tích | Angles, triangles and area | Ba góc của tam giác cộng lại 180°; đa giác n cạnh có tổng góc (n − 2)·180°. | The three angles of a triangle add to 180°; an n-sided polygon has angles summing to (n − 2)·180°. |
| 6 | s1 | dinh-ly-pytago | Định lý Pytago | The Pythagorean theorem | a² + b² = c²: vì sao đúng, bộ ba số nguyên và số không viết được thành phân số. | a² + b² = c²: why it holds, whole-number triples, and a number no fraction can write. |
| 7 | s2 | tam-giac-dong-dang | Tam giác đồng dạng | Similar triangles | Cùng hình dạng khác cỡ: đo chiều cao cây bằng bóng của nó. | Same shape, different size: measuring a tree's height from its shadow. |
| 8 | s2 | duong-tron-va-so-pi | Đường tròn và số π | The circle and π | Chu vi, diện tích, góc nội tiếp và cách ước lượng π bằng đa giác và bằng cách đếm ô. | Circumference, area, inscribed angles, and estimating π with polygons and by counting squares. |
| 9 | s2 | luong-giac | Lượng giác | Trigonometry | sin, cos, tan là tỉ số các cạnh tam giác vuông; đường tròn đơn vị mở ra dạng sóng. | sin, cos and tan are ratios of a right triangle's sides; the unit circle unrolls into a wave. |
| 10 | s2 | phuong-trinh-bac-hai | Phương trình bậc hai và parabol | Quadratic equations and parabolas | Biệt thức Δ cho biết có bao nhiêu nghiệm; quả bóng ném lên vẽ ra một parabol. | The discriminant Δ tells how many roots there are; a thrown ball traces a parabola. |
| 11 | s2 | luy-thua-va-logarit | Lũy thừa và logarit | Powers and logarithms | Tăng theo cấp số nhân, thang logarit và quy tắc 72 cho lãi kép. | Exponential growth, the logarithmic scale and the rule of 72 for compound interest. |
| 12 | s3 | day-so-va-cap-so | Dãy số và cấp số | Sequences and series | Tổng 1 + 2 + … + 100 của Gauss, cấp số nhân và vì sao 0,999… = 1. | Gauss's sum 1 + 2 + … + 100, geometric series and why 0.999… = 1. |
| 13 | s3 | to-hop-va-xac-suat | Tổ hợp và xác suất | Counting and probability | Đếm cách chọn, tam giác Pascal, nghịch lý ngày sinh và luật số lớn. | Counting choices, Pascal's triangle, the birthday paradox and the law of large numbers. |
| 14 | s3 | thong-ke-va-phan-phoi | Thống kê và phân phối chuẩn | Statistics and the normal distribution | Trung bình, trung vị, độ lệch chuẩn và đường cong hình chuông từ bảng Galton. | Mean, median, standard deviation and the bell curve from the Galton board. |
| 15 | s3 | dao-ham | Đạo hàm | The derivative | Độ dốc tại một điểm là giới hạn của độ dốc cát tuyến; vận tốc là đạo hàm của quãng đường. | The slope at a point is the limit of secant slopes; velocity is the derivative of position. |
| 16 | s3 | tich-phan | Tích phân | The integral | Diện tích dưới đường cong là tổng của các hình chữ nhật mỏng; quãng đường là diện tích dưới đồ thị vận tốc. | Area under a curve is a sum of thin rectangles; distance is the area under a velocity graph. |

### 3.1 `lessonConcepts` rows (append in `Plan.lean`, this is the binding map; each lesson SOW teaches exactly these)
```
("so-nguyen-va-so-nguyen-to", ["so-nguyen", "uoc-boi", "so-nguyen-to"]),
("phan-so-va-phan-tram", ["phan-so", "so-thap-phan", "ti-le-phan-tram"]),
("bieu-thuc-va-phuong-trinh", ["bieu-thuc-dai-so", "phuong-trinh-bac-nhat"]),
("ham-so-bac-nhat-va-do-thi", ["toa-do-mat-phang", "ham-so-bac-nhat", "he-phuong-trinh"]),
("goc-tam-giac-va-dien-tich", ["goc", "tam-giac", "dien-tich-hinh"]),
("dinh-ly-pytago", ["dinh-ly-pytago", "so-vo-ti"]),
("tam-giac-dong-dang", ["dong-dang", "dinh-ly-thales"]),
("duong-tron-va-so-pi", ["duong-tron", "so-pi", "goc-noi-tiep"]),
("luong-giac", ["ti-so-luong-giac", "duong-tron-luong-giac"]),
("phuong-trinh-bac-hai", ["phuong-trinh-bac-hai", "parabol"]),
("luy-thua-va-logarit", ["luy-thua", "logarit", "ham-mu"]),
("day-so-va-cap-so", ["cap-so-cong", "cap-so-nhan", "gioi-han-day"]),
("to-hop-va-xac-suat", ["quy-tac-dem-to-hop", "xac-suat-co-dien", "luat-so-lon"]),
("thong-ke-va-phan-phoi", ["thong-ke-mo-ta", "do-phan-tan", "phan-phoi-chuan"]),
("dao-ham", ["gioi-han", "dao-ham"]),
("tich-phan", ["tong-riemann", "tich-phan"])
```
(The preceding last row of the existing list needs its trailing comma added.)

## 4. The theorem registry (`Knowledge/Thm.lean`, new) and how a lesson uses it

### 4.1 Design in one paragraph
A lesson's key claims are **real Lean theorems written in the lesson's own Lean file**. The lesson references each by name with the term elaborator `thm% name`. At elaboration time (so at every `lake build`) `thm%` (a) resolves the name, (b) fails if it is not a theorem, (c) collects the axioms the proof uses and fails if it uses anything beyond `propext`, `Classical.choice`, `Quot.sound` (so `sorry` and `native_decide` are rejected), and (d) builds a `ThmRef` whose `statement` text is the **pretty-printed type of the theorem itself**. So the page cannot show a statement that differs from what Lean proved, a mistyped name fails the build, and an unproved theorem fails the build. `ThmRef`'s constructor is private, so a hand-written `⟨"name", "text"⟩` does not compile. The export (`build/knowledge.json`) carries `claims: [{thm: {name, statement}, note: {vi, en}}]` per lesson; the renderer prints the block "Đã kiểm chứng bằng Lean"; `check.mjs` checks the block is on the page. `Check.lean` adds the rules of section 5. This was prototyped and compiled in Lean 4.37 on 2026-12-16 (accepted: `decide`, `decide +kernel`, `omega`, `grind`, induction; rejected with the messages shown: `native_decide`, `sorry`, an unknown name, a non-theorem).

### 4.2 `Knowledge/Thm.lean` (write exactly this; it compiled as shown)
```lean
import Lean
open Lean Elab Term Meta

namespace Knowledge

/-- A theorem proved in Lean. Only `thm%` can build one (the constructor is private). -/
structure ThmRef where
  private mk ::
  name : String
  statement : String
  deriving Repr, ToJson

/-- `thm% name` is the `ThmRef` of the theorem `name`. Fails the build when `name` does not resolve, is not
    a theorem, or its proof depends on an axiom other than `propext`, `Classical.choice`, `Quot.sound`
    (`sorry` and `native_decide` are therefore refused). `statement` is the pretty-printed type. -/
elab "thm% " n:ident : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo n
  let some ci := (← getEnv).find? name | throwError "thm%: unknown constant {name}"
  unless ci matches .thmInfo _ do throwError "thm%: {name} is not a theorem"
  let axs ← collectAxioms name
  let bad := axs.filter fun a => a != ``propext && a != ``Classical.choice && a != ``Quot.sound
  unless bad.isEmpty do throwError "thm%: {name} depends on {bad}"
  let fmt ← ppExpr ci.type
  return mkApp2 (mkConst ``ThmRef.mk) (toExpr name.toString) (toExpr (fmt.pretty 10000))

end Knowledge
```
Add `Knowledge.Thm` to the `lean_lib` roots only if the library does not already glob `Knowledge.*` (it does: `[[lean_lib]] name = "Knowledge"` builds everything under it that is imported; importing it from `Basic.lean` is enough).

### 4.3 How a lesson file uses it (the shape every math SOW follows)
```lean
import Knowledge.Basic
namespace Knowledge.Data.DinhLyPytago
open Knowledge

-- 1. The theorems, proved in this file (core Lean only).
theorem pyth_345 : 3^2 + 4^2 = 5^2 := by decide
theorem pyth_area : ∀ a b c : Int, a^2 + b^2 = c^2 → (a + b)^2 = 2*a*b + c^2 := by intro a b c h; grind

-- 2. Facts and lesson, as in brief-r3 section 2, plus `claims`.
def facts : List Fact := [ ... ]
def lesson : Option Lesson := some {
  slug := "dinh-ly-pytago"
  ...
  claims := [
    { thm := thm% pyth_345,
      note := ⟨"Lean kiểm tra: 3² + 4² = 5².", "Lean checks: 3² + 4² = 5²."⟩ },
    { thm := thm% pyth_area,
      note := ⟨"Lean chứng minh phép tính đằng sau hình ghép: với mọi a, b, c nguyên mà a² + b² = c² thì (a + b)² = 2ab + c².",
               "Lean proves the algebra behind the picture proof: for all integers a, b, c with a² + b² = c², (a + b)² = 2ab + c²."⟩ } ]
}
end Knowledge.Data.DinhLyPytago
```
Rules for a lesson file:
- The theorems live in the lesson's own namespace; `thm%` resolves them there. The registry name is then `Knowledge.Data.<Module>.<theorem>`.
- Allowed tactics: `decide`, `decide +kernel` (kernel reduction, adds no axiom), `omega`, `simp`, `grind`, `induction`, term proofs, core lemmas (`Nat.pow_add`, `Nat.gcd_mul_lcm`). **Forbidden:** `native_decide`, `sorry`, `axiom`, `Classical` shortcuts. No Mathlib names (`norm_num`, `ring`, `Nat.Prime`, `Finset`, `ℚ`, `ℝ`): they do not exist in core. For rational statements use the integer cross-multiplied form; for primes use a Bool function over `List.range`; for real numbers (π, √2, sin) state only what core can prove (integer facts about them), and say so in `note`.
- A theorem about a bounded range must say so in its statement (`∀ m < 20, ...`) and in `note` ("với mọi m < 20"). The note never claims more than the statement.
- Helper `def`s (a Bool primality test, `sumTo`, `fib`, `C`, `fac`) are private to the lesson file and ordinary Lean; the page shows only the claim, the note and the name.
- 1 to 3 claims per lesson. Every claim should be something the lesson's text or scene is about (not a decoration).
- Each lesson SOW lists its theorems as complete Lean text that was compiled; copy them verbatim. If one fails to compile in the checkout, replace it by a bounded `decide +kernel` version of the same fact, keep the `note` honest, and report the change.

### 4.4 What the build proves, and the negative tests (run each on a scratch edit, then undo; report the messages)
1. Rename a theorem in a `thm%` call to a name that does not exist: `lake build` fails with `Unknown constant`.
2. Change a proof to `by native_decide`: fails with `thm%: <name> depends on [..._native.native_decide...]`.
3. Replace a proof by `sorry`: fails with `thm%: <name> depends on [sorryAx]`.
4. Point `thm%` at a def: fails with `is not a theorem`.
5. Remove all `claims` from a written math lesson: fails with `phải có 1 đến 3 định lý Lean`.
6. Write `{ thm := ⟨"x", "y"⟩, ... }`: fails with `Constructor for Knowledge.ThmRef is marked as private`.

## 5. `Check.lean` additions

1. `lopOk`: add `| .toan => 6 ≤ lop && lop ≤ 12`.
2. `planErrors`: the subject list becomes `[Subject.ly, .hoa, .sinh, .dia, .luongtu, .toan]`.
3. New, placed before `errors`:
```lean
-- R3-00f
/-- Words that must never reach a math page (owner rule 2026-12-16): textbook language and grade numbers. -/
def mathBanned : List String :=
  ["sách giáo khoa", "sgk", "textbook", "school book", "syllabus", "chương trình 2006", "pre-2016", "trước 2016", "bài số"] ++
  (List.range 7).flatMap fun i => [s!"lớp {i + 6}", s!"grade {i + 6}"]

def hasSub (s needle : String) : Bool := (s.splitOn needle).length > 1
def bannedHits (t : Text) : List String :=
  mathBanned.filter fun w => hasSub t.vi.toLower w || hasSub t.en.toLower w

def isMathLesson (l : Lesson) : Bool := (planOf l.slug).any (·.subject == .toan)

def mathErrors : List String :=
  let mathConcepts := allConcepts.filter (·.subject == .toan)
  mathConcepts.flatMap (fun c => (bannedHits c.name ++ bannedHits c.summary).map fun w => s!"concept {c.id}: không được nhắc \"{w}\"") ++
  (allFacts.filter fun f => mathConcepts.any (·.id == f.concept)).flatMap (fun f =>
    (bannedHits f.statement).map fun w => s!"fact {f.id}: không được nhắc \"{w}\"") ++
  (dupes ((allLessons.filter isMathLesson).flatMap (·.claims.map (·.thm.name)))).map ("claim trùng giữa các bài: " ++ ·) ++
  (allLessons.filter isMathLesson).flatMap fun l =>
    let tag := s!"lesson {l.slug}: "
    (if 1 ≤ l.claims.length && l.claims.length ≤ 3 then [] else [tag ++ "bài toán phải có 1 đến 3 định lý Lean (claims)"]) ++
    (if 2 ≤ l.scene.facts.length then [] else [tag ++ "scene.facts phải có ít nhất 2 fact (số trên trang đến từ Lean)"]) ++
    l.claims.flatMap (fun c =>
      textErr (tag ++ s!"claim {c.thm.name}: ") c.note ++
      (if c.thm.name.startsWith "Knowledge.Data." && !c.thm.statement.isEmpty then []
       else [tag ++ s!"claim {c.thm.name}: tên phải bắt đầu bằng Knowledge.Data. và phát biểu không rỗng"])) ++
    (dupes (l.claims.map (·.thm.name))).map (fun n => tag ++ s!"claim trùng: {n}") ++
    (lessonTexts l).flatMap fun t => (bannedHits t).map fun w => tag ++ s!"không được nhắc \"{w}\" trong bài toán"
```
`errors` gets `++ mathErrors` (one added term). Adapt names to what compiles (`Option.any`, `String.startsWith`, `toLower` exist in core); keep the behaviour. `lessonTexts` already contains description, lead, scene texts, core, sections, confusions, selfCheck; the claim notes are checked by `textErr` and the ban list is applied to the lesson texts only (not to the claim `statement`, which is Lean's own output).

## 6. `Concepts.lean`: 41 concepts

Add next to the other helpers (`private`):
```lean
private def toan (lop : Nat) : Source := { subject := .toan, lop }
private def citeHardy : String := "Hardy, G. H. and Wright, E. M. (1979). An Introduction to the Theory of Numbers, 5th ed. Oxford University Press."
private def citeFeller : String := "Feller, W. (1968). An Introduction to Probability Theory and Its Applications, Vol. 1, 3rd ed. Wiley."
private def citeRoss : String := "Ross, S. M. (2019). A First Course in Probability, 10th ed. Pearson."
private def citeStewart : String := "Stewart, J. (2015). Calculus: Early Transcendentals, 8th ed. Cengage Learning."
```
(`ext .toan citeX` gives the extension source; `toan 6` etc. the internal provenance. Neither is ever rendered.) Append the concepts to `concepts`, same record shape as the existing ones (`subject := .toan`). Names, stages, prerequisites and sources are in the table; the English name and summary are written by the implementer (faithful translation, standard mathematical terms). Concept ids that already exist elsewhere and are prerequisites: `chuyen-dong`, `do-luong` (Vật lý).

| id | vi name | en name | st | prereqs | sources | vi summary |
|---|---|---|---|---|---|---|
| so-nguyen | Số nguyên | Integers | s1 | - | toan 6 | Số tự nhiên, số đối của chúng và số 0; số âm đo lượng nhỏ hơn mốc. |
| uoc-boi | Ước, bội, ƯCLN và BCNN | Divisors, multiples, GCD and LCM | s1 | so-nguyen | toan 6 | Ước chung lớn nhất và bội chung nhỏ nhất; tích của chúng bằng tích hai số. |
| so-nguyen-to | Số nguyên tố | Prime numbers | s1 | uoc-boi | toan 6, ext .toan citeHardy | Số chỉ có hai ước là 1 và chính nó; mọi số phân tích được theo đúng một cách thành tích các số nguyên tố. |
| phan-so | Phân số | Fractions | s1 | uoc-boi | toan 6, toan 7 | Một phần của cái toàn thể; cộng phân số cần quy đồng mẫu số. |
| so-thap-phan | Số thập phân | Decimals | s1 | phan-so | toan 6 | Phân số viết bằng chữ số: hữu hạn hoặc tuần hoàn. |
| ti-le-phan-tram | Tỉ lệ và phần trăm | Ratio and percentage | s1 | phan-so | toan 6, toan 7 | Phần trăm là phân số có mẫu 100; các lần tăng giảm phần trăm không triệt tiêu nhau. |
| bieu-thuc-dai-so | Biểu thức đại số | Algebraic expressions | s1 | phan-so | toan 7, toan 8 | Chữ đại diện cho số chưa biết; giá trị của biểu thức thay đổi theo chữ. |
| phuong-trinh-bac-nhat | Phương trình bậc nhất | Linear equations | s1 | bieu-thuc-dai-so | toan 8 | Tìm giá trị của ẩn sao cho hai vế bằng nhau; làm như nhau ở hai vế thì nghiệm giữ nguyên. |
| toa-do-mat-phang | Tọa độ trên mặt phẳng | Coordinates in the plane | s1 | so-nguyen | toan 7 | Mỗi điểm có một cặp số (x; y) đo từ gốc O theo hai trục. |
| ham-so-bac-nhat | Hàm số bậc nhất | Linear functions | s1 | toa-do-mat-phang, phuong-trinh-bac-nhat, chuyen-dong | toan 7, toan 9 | y = ax + b có đồ thị là đường thẳng; a là độ dốc, b là tung độ gốc. |
| he-phuong-trinh | Hệ hai phương trình bậc nhất | Systems of two linear equations | s1 | ham-so-bac-nhat | toan 9 | Giao điểm của hai đường thẳng: một điểm, không có hoặc cả đường. |
| goc | Góc | Angles | s1 | so-nguyen | toan 6, toan 7 | Độ mở giữa hai tia; một vòng đầy là 360°, góc vuông 90°. |
| tam-giac | Tam giác | Triangles | s1 | goc | toan 7 | Ba góc của tam giác cộng lại 180°. |
| dien-tich-hinh | Chu vi và diện tích | Perimeter and area | s1 | tam-giac | toan 8 | Diện tích tam giác bằng nửa đáy nhân chiều cao; đa giác chia được thành tam giác. |
| dinh-ly-pytago | Định lý Pytago | The Pythagorean theorem | s1 | dien-tich-hinh | toan 7, toan 8, ext .toan citeHardy | Trong tam giác vuông, bình phương cạnh huyền bằng tổng bình phương hai cạnh góc vuông. |
| so-vo-ti | Số vô tỉ và căn bậc hai | Irrational numbers and square roots | s1 | dinh-ly-pytago, so-thap-phan | toan 7, toan 9 | √2 là độ dài đường chéo hình vuông cạnh 1 và không viết được thành phân số. |
| dong-dang | Tam giác đồng dạng | Similar triangles | s2 | tam-giac, ti-le-phan-tram | toan 8 | Cùng góc thì cùng hình dạng: cạnh tỉ lệ, diện tích tỉ lệ bình phương. |
| dinh-ly-thales | Định lý Ta-lét | Thales' theorem (intercept theorem) | s2 | dong-dang | toan 8 | Đường song song với một cạnh chia hai cạnh còn lại thành các đoạn tỉ lệ. |
| duong-tron | Đường tròn | The circle | s2 | goc | toan 6, toan 9 | Tập các điểm cách tâm một khoảng bằng bán kính. |
| so-pi | Số π | The number π | s2 | duong-tron, so-vo-ti | toan 9, ext .toan citeHardy | Tỉ số chu vi trên đường kính của mọi đường tròn; vô tỉ, xấp xỉ 3,14159. |
| goc-noi-tiep | Góc nội tiếp | Inscribed angle | s2 | duong-tron, tam-giac | toan 9 | Góc ở rìa chắn một cung bằng nửa góc ở tâm; chắn nửa đường tròn thì là góc vuông. |
| ti-so-luong-giac | Tỉ số lượng giác | Trigonometric ratios | s2 | dong-dang, dinh-ly-pytago | toan 9 | sin, cos, tan là tỉ số các cạnh của tam giác vuông, không phụ thuộc cỡ tam giác. |
| duong-tron-luong-giac | Đường tròn lượng giác | The unit circle | s2 | ti-so-luong-giac, duong-tron | toan 10 | Điểm ứng với góc θ trên đường tròn đơn vị có tọa độ (cos θ; sin θ). |
| phuong-trinh-bac-hai | Phương trình bậc hai | Quadratic equations | s2 | phuong-trinh-bac-nhat, so-vo-ti | toan 9 | Biệt thức Δ = b² − 4ac cho biết có hai, một hay không có nghiệm thực. |
| parabol | Parabol | Parabola | s2 | phuong-trinh-bac-hai, ham-so-bac-nhat | toan 9 | Đồ thị của y = ax² + bx + c; đỉnh ở x = −b/(2a). |
| luy-thua | Lũy thừa | Powers | s2 | so-nguyen, do-luong | toan 6, toan 7 | aⁿ là tích n thừa số a; aᵐ⁺ⁿ = aᵐ · aⁿ. |
| logarit | Logarit | Logarithms | s2 | luy-thua | toan 12 | log_a b là số mũ cần để a lũy thừa lên được b. |
| ham-mu | Hàm số mũ và tăng theo cấp số nhân | Exponential functions and growth | s2 | luy-thua, ham-so-bac-nhat | toan 12 | Đại lượng nhân lên cùng một hệ số sau mỗi bước, như lãi kép. |
| cap-so-cong | Cấp số cộng | Arithmetic sequences | s3 | ham-so-bac-nhat | toan 11 | Mỗi số hơn số trước một lượng không đổi; tổng n số đầu là n(a₁ + aₙ)/2. |
| cap-so-nhan | Cấp số nhân | Geometric sequences | s3 | luy-thua, phan-so | toan 11 | Mỗi số bằng số trước nhân với công bội q. |
| gioi-han-day | Giới hạn của dãy số | Limit of a sequence | s3 | cap-so-nhan | toan 11 | Dãy tiến gần một số tùy ý; tổng vô hạn của cấp số nhân có |q| < 1 là a/(1 − q). |
| quy-tac-dem-to-hop | Quy tắc đếm và tổ hợp | Counting rules and combinations | s3 | so-nguyen | toan 11 | Nhân các lựa chọn; C(n, k) là số cách chọn k trong n phần tử, không kể thứ tự. |
| xac-suat-co-dien | Xác suất cổ điển | Classical probability | s3 | quy-tac-dem-to-hop, phan-so | toan 11 | Xác suất bằng số kết quả thuận lợi chia số kết quả có thể, khi các kết quả đồng khả năng. |
| luat-so-lon | Luật số lớn | Law of large numbers | s3 | xac-suat-co-dien | ext .toan citeFeller | Tần suất tiến tới xác suất khi số lần thử tăng. |
| thong-ke-mo-ta | Trung bình, trung vị và yếu vị | Mean, median and mode | s3 | phan-so, do-luong | toan 10 | Ba cách nói "giá trị điển hình" của một bộ số. |
| do-phan-tan | Phương sai và độ lệch chuẩn | Variance and standard deviation | s3 | thong-ke-mo-ta | toan 10 | Đo mức các giá trị trải rộng quanh trung bình. |
| phan-phoi-chuan | Phân phối chuẩn | The normal distribution | s3 | do-phan-tan, xac-suat-co-dien | ext .toan citeRoss | Đường cong hình chuông; khoảng 68 %, 95 %, 99,7 % số liệu nằm trong 1, 2, 3 độ lệch chuẩn. |
| gioi-han | Giới hạn của hàm số | Limit of a function | s3 | gioi-han-day, ham-so-bac-nhat | toan 11 | Giá trị mà f(x) tiến tới khi x tiến tới một điểm. |
| dao-ham | Đạo hàm | The derivative | s3 | gioi-han, phuong-trinh-bac-hai, chuyen-dong | toan 11 | Độ dốc của tiếp tuyến: giới hạn của độ dốc cát tuyến; vận tốc là đạo hàm của quãng đường. |
| tong-riemann | Tổng Riemann | Riemann sums | s3 | gioi-han, cap-so-cong | ext .toan citeStewart | Xấp xỉ diện tích dưới đường cong bằng tổng các hình chữ nhật mỏng. |
| tich-phan | Tích phân | The integral | s3 | tong-riemann, dao-ham | toan 12 | Giới hạn của tổng Riemann; đạo hàm và tích phân là hai phép ngược nhau. |

Stage check: a concept's stage is at most its lesson's stage, a prerequisite's stage is at most the concept's. All hold (the lesson stages are in section 3). Cross-course prerequisites (`chuyen-dong`, `do-luong`) are s1.

## 7. `All.lean`

For each of the 16 modules below: one `import Knowledge.Data.Lessons.<Module>` line, one `Data.<Module>.facts ++` term in `allFacts` (before `Data.datasetFacts`), one `Data.<Module>.lesson` term in `allLessons` (append, mind the commas). Modules: SoNguyenVaSoNguyenTo, PhanSoVaPhanTram, BieuThucVaPhuongTrinh, HamSoBacNhatVaDoThi, GocTamGiacVaDienTich, DinhLyPytago, TamGiacDongDang, DuongTronVaSoPi, LuongGiac, PhuongTrinhBacHai, LuyThuaVaLogarit, DaySoVaCapSo, ToHopVaXacSuat, ThongKeVaPhanPhoi, DaoHam, TichPhan.

## 8. Datasets and `Main.lean`
No new dataset, no change to `Main.lean`. Math facts are ordinary facts with integer or decimal `Quantity` (unit `""` when dimensionless). `scene.data` of every math lesson is `[]`. `datasetNames` is untouched.

## 9. Stubs, and the math overrides of `brief-r3.md`

**Stubs.** Create the 16 files `Knowledge/Data/Lessons/<Module>.lean` from the stub shape of SOW 00 section F6 (`facts := []`, `lesson := none`), module = PascalCase of the slug words (listed in section 7). Stubs do not import `Knowledge.Thm`; a lesson SOW adds `import Knowledge.Basic` only (the `thm%` syntax is reached through `Basic`'s import of `Knowledge.Thm`; if `thm%` is not found in a lesson file add `import Knowledge.Thm`).

**Overrides that bind every math SOW (they supersede `brief-r3.md` where they differ):**
1. Audience: adults and curious people of every age; plain, respectful, concrete; no childish framing, no exam drills.
2. **No textbook language anywhere reader-facing** (lessons, facts, captions, scene labels, concept names). Do not write "Phần mở rộng ngoài sách giáo khoa" (brief section 3) in math lessons. `Source` records are internal. `mathErrors` and `check.mjs` enforce this.
3. Sources: `private def toan (lop : Nat) : Source := { subject := .toan, lop }` (lớp 6 to 12 only), and for extensions `private def ext (c : String) : Source := { subject := .toan, lop := 0, ext := some c }` with the citation strings from the SOW. No `bai`.
4. Every math lesson has 1 to 3 claims (section 4.3) and at least 2 facts in `scene.facts`.
5. Mnemonic: none. Dataset: none.
6. Units (exact strings): `""` (dimensionless), `%`, `°`, `cm`, `cm²`, `m`, `s`, `h`, `km`, `km/h`, `m/s`, `m/s²`, `°C`. A number in the prose that has a fact uses `{q:id}`; a number that is a plain consequence (a sum, a ratio) is shown as such with its working.
7. Sim modules are named `math-<name>.js`, tests `math-<name>.test.mjs`, in the usual folders; tests read every number from Lean through `_k.mjs` (`fact(id).value`). Every sim function listed in a SOW is exported with that name and argument order. Randomness only through `sim/rng.js` (`mulberry32`).
8. Scene: a scene shows nothing that is not computed from the sim and the facts. Defaults of sliders that repeat a lesson example (for example 12 and 18 for the GCD) are scene choices; the test asserts the sim reproduces the fact for those defaults. The caption says which ranges are scene choices.
9. Link rule: a math lesson links only to the 14 original lessons, W1 lessons (`do-luong-va-don-vi`), earlier lessons of the same wave group and its own pair. Cross-links to later math lessons and to later physics lessons are added by SOW 37.
10. **Guided steps and formula panel:** each lesson SOW has a placeholder section for the 00c amendment (see each SOW). Until the amendment of `brief-r3.md` lands, leave those fields out; the formulas and steps are listed there so that the amendment can be applied by a small follow-up.

## 10. Site support (`render.mjs`, `check.mjs`, CSS)

Apply the intent to whatever the files look like after 00b; do not rewrite what works. First list the places: `grep -n "luongtu\|dia-ly\|luong-tu\|geography\|quantum" scripts/render.mjs scripts/check.mjs web/static/assets/css/style.css`. **Every place that mentions `luongtu` or `quantum` needs a `toan`/`math` sibling.**

1. **Names and routes.** Vietnamese course name / English / vi route / en route: `toan`: **Toán học** / **Mathematics** / `/toan-hoc/` / `/en/math/`. Lesson URLs are unchanged in form (`/bai/<slug>/`, `/en/lesson/<slug>/`).
2. **`render.mjs`** (additive, each hunk marked `// R3-00f`):
   - `SUBJECTS`: append `'toan'`. `COURSE_SLUG`: `vi.toan = 'toan-hoc'`, `en.toan = 'math'`.
   - `UI.vi`: `subject.toan = 'Toán học'`; `courseName.toan = 'Khoá học Toán học'`; `courseDesc.toan = 'Số và phép tính, đại số, hình học, lượng giác, xác suất, thống kê và ý tưởng của đạo hàm, tích phân; mỗi bài có hình 3D để xoay và thử.'`; home card line `Từ số nguyên và phân số đến hình học, xác suất và giải tích` (use the same key the 00b cards use for Địa lý and Lượng tử).
   - `UI.en`: `subject.toan = 'Mathematics'`; `courseName.toan = 'Mathematics course'`; `courseDesc.toan = 'Numbers and arithmetic, algebra, geometry, trigonometry, probability, statistics and the ideas of the derivative and integral; each lesson has a 3D view to rotate and try.'`; home line `From integers and fractions to geometry, probability and calculus`.
   - `BADGE_CLASS.toan = 'destructive'` (the vendored Goozz variant in the danger colour; the other variants are taken: ly info, hoa reward, sinh success, dia accent, luongtu primary). Check contrast in light and dark Lantern; if the badge text fails AA, instead add `.gz-badge--toan { --face: var(--gz-danger); --fg: var(--gz-page); }` (existing tokens only, no new hex) and use `'toan'`.
   - Home grid: six cards fit the 1, 2, 3 column grid of 00b (3 + 3); make no layout change. If the intro sentence (`homeIntro`) names the courses or counts them, make it generic ("Các khoá học ngắn ... " / "Short courses ...") in both languages and report the new text.
   - **Claims block.** Add `claimsHtml(lesson, lang)` and call it where the lesson body is assembled: append its result to the `SECTIONS` slot string (so no template changes), after the last section; if 00c replaced `sectionsHtml`, append after whatever it returns. UI strings (both languages): `leanTitle` = `Đã kiểm chứng bằng Lean` / `Checked in Lean`; `leanHow` = `Lean là chương trình kiểm tra chứng minh toán học từng bước. Mệnh đề dưới đây đã được Lean chứng minh; nếu sai, trang này không thể được tạo ra.` / `Lean is a program that checks mathematical proofs step by step. The statement below was proved in Lean; if it were wrong, this page could not be built.`; `leanName` = `Tên định lý trong Lean` / `Theorem name in Lean`. Markup (return `''` when `lesson.claims` is missing or empty):
```html
<aside class="lean-claim gz-card" aria-labelledby="lean-claim-title">
  <h3 id="lean-claim-title">{leanTitle}</h3>
  <p class="lean-claim__how">{leanHow}</p>
  <ul class="lean-claim__list">
    <li><p>{note, inline() as the other texts}</p>
        <code class="lean-claim__stmt">{statement, escaped}</code>
        <small>{leanName}: <code>{name}</code></small></li>
  </ul>
</aside>
```
   The statement and name are text from Lean: always `esc()`-ed, never `inline()`-ed. Claims never reach the scene data JSON.
   - The built-in self-test of `render.mjs` (the fixture lessons near the end): add `claims` to one fixture lesson and assert `lean-claim` appears in its page and not in another's.
3. **`check.mjs`** (additive): add `toan-hoc` to `COURSE_HREF.vi` and `math` to `COURSE_HREF.en`; add `'toan-hoc': 'toan', math: 'toan'` to `COURSE_SUBJECT`. For every lesson page whose subject is `toan` also require: at least one `.lean-claim` element (and as many `li` as the lesson's `claims`, read from `build/knowledge.json`), and no match of `/\b[Ll]ớp \d+|\bGrade \d+|\bgrade \d+/` in the visible text. (The course's own counter "Bài 3/16" is the site's lesson number, not a textbook place, and stays.) The existing `textbook` rule already covers `sách giáo khoa|SGK|textbook`.
4. **CSS** (append at the end of `style.css`, marked `/* R3-00f */`): `.course-card--toan { --tone: var(--gz-danger); }`, and a `.lean-claim` block using only existing tokens: `margin-top: var(--gz-space-6)`; `.lean-claim__stmt { display: block; overflow-x: auto; padding: var(--gz-space-3); border: 2px solid var(--gz-outline); border-radius: var(--gz-radius-md, 0.5rem); background: var(--gz-surface); font-size: 0.95rem; white-space: pre-wrap; overflow-wrap: anywhere; }`; `.lean-claim__list { list-style: none; padding: 0; display: grid; gap: var(--gz-space-4); }`. Verify the tokens exist (`grep -o "\-\-gz-space-[0-9]*\|\-\-gz-radius[a-z-]*" web/static/vendor/goozz/goozz.css | sort -u`); use the nearest existing token otherwise.
5. `gen-images.mjs` needs no change (it uses the plan's English title and summary; the style is already the adult editorial one).

## 11. Acceptance

```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs
node -e "const k=require('./build/knowledge.json'); console.log(k.plan.length, k.concepts.length)"   # plan is the written lessons only; concepts must print 184
lake exe export --release                                    # must PASS (math lessons are stubs, hidden)
lake exe export --complete || true                           # must now name the 16 math lessons among the missing ones
npm test
node scripts/check.mjs --only chuyen-dong-va-luc
```
Expected: `lake build` green with 16 new stubs; `concepts` 184 (143 + 41); the `--release` export passes; `--complete` lists 16 more missing lessons; `# fail 0`; `CHECK PASSED`.
Then: (a) run the six negative tests of section 4.4 on a **scratch lesson** (temporarily give one stub a tiny real lesson with one claim, or use a throwaway `Knowledge/Data/Lessons/Scratch.lean` that you delete) and report each message; (b) with that scratch lesson in place (a `slug` in the plan, subject toan) check `node scripts/render.mjs` creates `dist/toan-hoc/index.html`, `dist/en/math/index.html`, that the home page has the new card, and that `grep -c "lean-claim" dist/bai/<slug>/index.html` is at least 1; delete the scratch lesson afterwards and rerun the acceptance block; (c) screenshots (Playwright, 1280 and 390 wide) of the home page with six cards and of `/toan-hoc/` if a scratch lesson exists; report the badge contrast. Report: files changed with line counts, the `concepts` number, the six messages, anything not obvious.

## 12. Ownership against SOW 00c, 00d, 00e (written in parallel)

| file | 00f | 00c (guided steps, formula panel) | 00d (playground) | 00e (UX polish, docs) |
|---|---|---|---|---|
| `Knowledge/Basic.lean` | `Subject.toan`, `Claim`, `Lesson.claims` (last field) | expected: new `Lesson` fields | no | no |
| `Knowledge/Check.lean` | `lopOk`, `planErrors`, `mathErrors` | expected: rules for its new fields | no | no |
| `Knowledge/Thm.lean`, 16 stubs | **only 00f** | no | no | no |
| `Plan.lean`, `Concepts.lean`, `All.lean` | **only 00f (after 00)** | no | no | no |
| `scripts/render.mjs` | course maps, `claimsHtml` (one function, one call) | steps and formula markup in the lesson body | maybe | maybe |
| `scripts/check.mjs` | course maps, math page rules | its page checks | its checks | maybe |
| `style.css` | block at the end | its block | its block | edits throughout |
| templates, `course.js`, `scene-runner.js`, docs | no | owns the lesson template | owns the runner | owns docs and README |
Rules: 00f never edits an existing line except to add a comma, a list element or a map key next to its siblings; every hunk is marked `R3-00f`; if a merge conflict appears in `render.mjs`, `check.mjs` or `style.css`, keep both sides (they are independent hunks). The docs (00e) should mention the theorem registry (`Knowledge/Thm.lean`, `thm%`) in the "adding a lesson" guide: tell the coordinator so the doc is updated after 00f.

## 13. Risks
1. `grind` and `decide +kernel` behaviour can change between Lean versions: every theorem was compiled on 4.37; the toolchain is pinned.
2. Statement text is Lean's pretty-printer output (`∀ (m : Nat), m < 20 → ...`), not school notation. Accepted: it is the honest statement; `note` carries the plain-language reading.
3. The theorem registry proves the **Lean statement**, not that the English note matches it: the note is reviewed by a human (the review pass).
4. Core Lean has no ℚ, ℝ, √, π, sin: those lessons claim only integer facts about them and the note says so.
5. `--complete` now means 87 lessons (the plan counts the math rows). The release gate of `plan-r3.md` section 7 changes accordingly (the plan addendum says how).
