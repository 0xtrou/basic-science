import Knowledge.All
namespace Knowledge
open Data

def datasetNames : List String :=
  ["elements", "activitySeries", "resistivity", "media", "solutions", "reactions", "codons", "isotopes", "specificHeats", "standardPotentials", "equations", "places", "planets"]

def dupes (xs : List String) : List String := xs.eraseDups.filter fun x => xs.count x > 1

def tableTexts (t : Table) : List Text := t.caption :: t.header ++ t.rows.flatten
def sectionTexts (s : Section) : List Text :=
  s.heading :: s.paras ++ s.bullets ++ (s.table.map tableTexts).getD []
def lessonTexts (l : Lesson) : List Text :=
  [l.description, l.lead, l.scene.alt, l.scene.altLong, l.scene.caption] ++ l.scene.labels.map (·.text) ++
  l.core ++ l.sections.flatMap sectionTexts ++ l.confusions ++ l.selfCheck.flatMap fun qa => [qa.q, qa.a]

/-- `{q:fact-id}` placeholders inside a string (the renderer substitutes the formatted number). -/
def qRefs (s : String) : List String :=
  ((s.splitOn "{q:").drop 1).map fun p => (p.splitOn "}").head!

def acyclicAux : Nat → List Concept → List Id → Bool
  | 0, remaining, _ => remaining.isEmpty
  | fuel + 1, remaining, done =>
    let (ready, rest) := remaining.partition fun c => c.prereqs.all (done.contains ·)
    if ready.isEmpty then rest.isEmpty else acyclicAux fuel rest (done ++ ready.map (·.id))

def acyclic (cs : List Concept) : Bool := acyclicAux (cs.length + 1) cs []

def lopOk (s : Subject) (lop : Nat) : Bool :=
  match s with
  | .ly => 6 ≤ lop && lop ≤ 12
  | .hoa => 8 ≤ lop && lop ≤ 12
  | .sinh => 6 ≤ lop && lop ≤ 12
  | .toan | .dia => 6 ≤ lop && lop ≤ 12
  | .luongtu => lop == 0  -- no textbook of its own: only extension sources

/-- A source is a textbook place (`lopOk`) or an extension with a citation (`lop = 0`). -/
def srcOk (s : Source) : Bool :=
  match s.ext with
  | some t => s.lop == 0 && !t.isEmpty
  | none => lopOk s.subject s.lop

def textErr (tag : String) (t : Text) : List String :=
  if t.ok then [] else [tag ++ "thiếu bản dịch (vi hoặc en rỗng): " ++ (if t.vi.isEmpty then t.en else t.vi)]

def conceptErrors : List String :=
  (dupes (allConcepts.map (·.id))).map (s!"concept id trùng: " ++ ·) ++
  (if acyclic allConcepts then [] else ["đồ thị tiên quyết có chu trình"]) ++
  allConcepts.flatMap fun c =>
    c.prereqs.flatMap (fun p =>
      match allConcepts.find? (·.id == p) with
      | none => [s!"concept {c.id}: prereq không tồn tại: {p}"]
      | some d =>
        if d.stage.toNat ≤ c.stage.toNat then []
        else [s!"concept {c.id}: prereq {p} thuộc giai đoạn muộn hơn"]) ++
    textErr s!"concept {c.id}: " c.name ++ textErr s!"concept {c.id}: " c.summary ++
    (if c.sources.isEmpty then [s!"concept {c.id}: thiếu sources"] else []) ++
    c.sources.flatMap fun s =>
      (if srcOk s then [] else [s!"concept {c.id}: nguồn không hợp lệ"]) ++
      (if s.bai.isSome == s.baiTitle.isSome then [] else [s!"concept {c.id}: bai và baiTitle phải đi cùng nhau"]) ++
      (s.baiTitle.map (textErr s!"concept {c.id}: ")).getD []

def factErrors : List String :=
  (dupes (allFacts.map (·.id))).map (s!"fact id trùng: " ++ ·) ++
  allFacts.flatMap fun f =>
    (if allConcepts.any (·.id == f.concept) then [] else [s!"fact {f.id}: concept không tồn tại: {f.concept}"]) ++
    textErr s!"fact {f.id}: " f.statement ++
    f.sources.flatMap fun s => if srcOk s then [] else [s!"fact {f.id}: nguồn không hợp lệ"]

def planOf (slug : String) : Option PlanEntry := plan.find? (·.slug == slug)

def lessonErrors : List String :=
  (dupes (allLessons.map (·.slug))).map (s!"lesson trùng: " ++ ·) ++
  allLessons.flatMap fun l =>
    let tag := s!"lesson {l.slug}: "
    let planErr := match planOf l.slug with
      | none => [tag ++ "không có trong plan"]
      | some p =>
        l.concepts.flatMap fun cid =>
          match allConcepts.find? (·.id == cid) with
          | none => [tag ++ s!"concept không tồn tại: {cid}"]
          | some c =>
            (if c.stage.toNat ≤ p.stage.toNat then [] else [tag ++ s!"concept {cid} thuộc giai đoạn muộn hơn bài"]) ++
            c.prereqs.flatMap fun pre =>
              match allLessons.find? (·.concepts.contains pre) with
              | none => []
              | some pl =>
                match planOf pl.slug with
                | some pp =>
                  let ok := if pp.subject == p.subject then pp.order ≤ p.order else pp.stage.toNat ≤ p.stage.toNat
                  if ok then [] else [tag ++ s!"tiên quyết {pre} nằm ở bài sau"]
                | none => []
    planErr ++
    (match lessonConcepts.find? (·.1 == l.slug) with
     | some (_, cs) =>
       if cs.all l.concepts.contains && l.concepts.all cs.contains then []
       else [tag ++ s!"concepts phải đúng như bản đồ bài-concept: {cs}"]
     | none => []) ++
    (if l.concepts.isEmpty then [tag ++ "phải có ít nhất 1 concept"] else []) ++
    (if 3 ≤ l.core.length && l.core.length ≤ 5 then [] else [tag ++ "core phải có 3 đến 5 ý"]) ++
    (if l.sections.isEmpty then [tag ++ "thiếu sections"] else []) ++
    (if l.confusions.isEmpty then [tag ++ "thiếu Dễ nhầm"] else []) ++
    (if 2 ≤ l.selfCheck.length && l.selfCheck.length ≤ 3 then [] else [tag ++ "Tự kiểm tra phải có 2 đến 3 câu"]) ++
    (if (40 ≤ l.description.vi.length && l.description.vi.length ≤ 155) &&
        (40 ≤ l.description.en.length && l.description.en.length ≤ 155) then []
     else [tag ++ "description (vi và en) phải dài 40 đến 155 ký tự"]) ++
    (if l.scene.alt.vi.length ≤ 140 && l.scene.alt.en.length ≤ 140 then [] else [tag ++ "scene.alt dài quá 140 ký tự"]) ++
    (match l.mnemonic with
     | none => []
     | some m => if m == activityMnemonic then [] else [tag ++ "mnemonic phải là Data.activityMnemonic"]) ++
    (dupes (l.scene.labels.map (·.key))).map (fun k => tag ++ s!"label trùng: {k}") ++
    l.scene.data.flatMap (fun d => if datasetNames.contains d then [] else [tag ++ s!"dataset không tồn tại: {d}"]) ++
    l.scene.facts.flatMap (fun id =>
      match allFacts.find? (·.id == id) with
      | none => [tag ++ s!"scene.facts: fact không tồn tại: {id}"]
      | some f => if f.quantity.isSome then [] else [tag ++ s!"scene.facts: fact {id} không có quantity"]) ++
    (dupes l.scene.facts).map (fun id => tag ++ s!"scene.facts trùng: {id}") ++
    (lessonTexts l).flatMap (fun t =>
      textErr tag t ++
      (if qRefs t.vi == qRefs t.en then [] else [tag ++ "{q:...} ở hai ngôn ngữ phải giống nhau: " ++ t.vi]) ++
      (qRefs t.vi).flatMap fun r =>
        match allFacts.find? (·.id == r) with
        | some f => if f.quantity.isSome then [] else [tag ++ "{q:" ++ r ++ "} không có quantity"]
        | none => [tag ++ "{q:" ++ r ++ "} không tồn tại"])

/-! Dataset checks: the logic of the domain. -/

def idxOf (sym : String) : Option Nat := activitySeries.findIdx? (·.symbol == sym) |>.map id

def elementErrors : List String :=
  (if elements.map (·.z) == List.range' 1 elements.length then [] else ["elements: z phải liên tục từ 1"]) ++
  elements.flatMap fun e =>
    let t := s!"element {e.symbol}: "
    (if e.shells.sum == e.z then [] else [t ++ "tổng electron các lớp ≠ Z"]) ++
    (if e.shells.length == e.period then [] else [t ++ "số lớp ≠ chu kì"]) ++
    (if (e.shells.zip (List.range e.shells.length)).all (fun (n, i) => n ≤ [2, 8, 8].getD i 0) then [] else [t ++ "lớp vượt sức chứa 2, 8, 8"]) ++
    (if e.groupA == (if e.z == 2 then 8 else e.shells.getLast!) then [] else [t ++ "nhóm A ≠ số electron lớp ngoài cùng"]) ++
    (if e.column == (if e.groupA ≤ 2 then e.groupA else e.groupA + 10) then [] else [t ++ "cột sai"]) ++
    (if e.massNumber ≥ e.z then [] else [t ++ "số khối < Z"]) ++
    (if e.groupA == 8 then (if e.kind == .khiHiem then [] else [t ++ "nhóm VIIIA phải là khí hiếm"]) else []) ++
    (if e.groupA == 7 then (if e.kind == .halogen then [] else [t ++ "nhóm VIIA phải là halogen"]) else []) ++
    (if e.z != 1 && e.groupA == 1 then (if e.kind == .kiemKim then [] else [t ++ "nhóm IA (trừ H) phải là kim loại kiềm"]) else [])

def seriesErrors : List String :=
  let syms := activitySeries.map (·.symbol)
  (if syms == ["K", "Na", "Mg", "Al", "Zn", "Fe", "Pb", "H", "Cu", "Ag", "Au"] then [] else ["dãy hoạt động sai thứ tự"]) ++
  (if " ".intercalate (activitySeries.map (·.word)) == mnemonicPhrase then [] else ["câu nhớ không khớp dãy"]) ++
  (match idxOf "H" with
   | none => ["dãy thiếu H"]
   | some h =>
     ((List.range activitySeries.length).zip activitySeries).flatMap fun (i, e) =>
       if e.symbol == "H" then (if e.isMetal || e.displacesH then ["H phải isMetal=false, displacesH=false"] else [])
       else
         (if e.displacesH == decide (i < h) then [] else [s!"{e.symbol}: displacesH sai so với vị trí H"]) ++
         (if e.isMetal then [] else [s!"{e.symbol}: phải là kim loại"]) ++
         (if e.reactsColdWater == (e.symbol == "K" || e.symbol == "Na") then [] else [s!"{e.symbol}: reactsColdWater sai"])) ++
  (if activitySeries.any (fun e => e.symbol == "H" && e.testable) then ["H không được testable"] else [])

def ascending (xs : List Quantity) : Bool :=
  (xs.zip xs.tail).all fun (a, b) => a.unit == b.unit && a.lt b

def physicsErrors : List String :=
  (if ascending (resistivity.map (·.resistivity)) then [] else ["điện trở suất phải tăng dần"]) ++
  (if resistivity.findIdx? (·.key == "au") == some 2 then [] else ["vàng phải đứng thứ 3 về dẫn điện"]) ++
  (if resistivity.all (·.resistivity.unit == "Ω·m") then [] else ["đơn vị điện trở suất phải là Ω·m"]) ++
  (if ascending (media.map (·.n)) then [] else ["chiết suất phải tăng dần: không khí < nước < thủy tinh < kim cương"])

def reactionErrors : List String :=
  reactions.flatMap (fun r =>
    match idxOf r.metal, solutions.find? (·.key == r.solution) with
    | some m, some s =>
      match idxOf s.ion with
      | some i => if m < i then [] else [s!"phản ứng {r.metal}|{r.solution}: kim loại đứng sau, không xảy ra"]
      | none => [s!"solution {s.key}: ion không có trong dãy"]
    | _, _ => [s!"phản ứng {r.metal}|{r.solution}: tham chiếu sai"]) ++
  (activitySeries.filter (·.testable)).flatMap fun m =>
    solutions.flatMap fun s =>
      let should := match idxOf m.symbol, idxOf s.ion with
        | some a, some b => decide (a < b)
        | _, _ => false
      let has := reactions.any fun r => r.metal == m.symbol && r.solution == s.key
      if should == has then []
      else [s!"phản ứng {m.symbol}|{s.key}: dãy nói {should}, bảng phương trình có {has}"]

def nameErrors : List String :=
  elements.flatMap (fun e => textErr s!"element {e.symbol}: " e.name) ++
  activitySeries.flatMap (fun e => textErr s!"series {e.symbol}: " e.name) ++
  resistivity.flatMap (fun m => textErr s!"material {m.key}: " m.name) ++
  media.flatMap (fun m => textErr s!"medium {m.key}: " m.name) ++
  solutions.flatMap (fun m => textErr s!"solution {m.key}: " m.label) ++
  plan.flatMap (fun p => textErr s!"plan {p.slug}: " p.title ++ textErr s!"plan {p.slug}: " p.summary)

def codonErrors : List String :=
  let stops := (codons.filter (·.kind == .stop)).map (·.codon)
  let starts := (codons.filter (·.kind == .start)).map (·.codon)
  (if codons.length == 64 then [] else ["codons: phải có 64 bộ ba"]) ++
  (if (dupes (codons.map (·.codon))).isEmpty then [] else ["codons: bộ ba trùng"]) ++
  (if codons.all (fun c => c.codon.length == 3 && c.codon.toList.all (fun ch => ch == 'A' || ch == 'C' || ch == 'G' || ch == 'U')) then []
   else ["codons: mỗi bộ ba gồm 3 bazơ A, C, G, U"]) ++
  (if stops == ["UAA", "UAG", "UGA"] then [] else ["codons: bộ ba kết thúc phải là UAA, UAG, UGA"]) ++
  (if starts == ["AUG"] then [] else ["codons: bộ ba mở đầu phải là AUG"]) ++
  (if ((codons.filter (·.kind != .stop)).map (·.aa)).eraseDups.length == 20 then [] else ["codons: phải có đúng 20 axit amin"]) ++
  codons.flatMap fun c => textErr s!"codon {c.codon}: " c.name

def isotopeErrors : List String :=
  (dupes (isotopes.map (·.key))).map ("isotope key trùng: " ++ ·) ++
  isotopes.flatMap fun i =>
    let t := s!"isotope {i.key}: "
    (if i.halfLife.mantissa > 0 then [] else [t ++ "chu kì bán rã phải dương"]) ++
    (if i.halfLife.unit == "y" || i.halfLife.unit == "d" then [] else [t ++ "đơn vị phải là y hoặc d"]) ++
    (if i.z < i.massNumber then [] else [t ++ "Z phải nhỏ hơn số khối"]) ++
    textErr t i.name

def heatErrors : List String :=
  (if specificHeats.all (fun h => h.c.unit == "J/(kg·K)" && h.c.mantissa > 0) then [] else ["specificHeats: đơn vị J/(kg·K) và giá trị dương"]) ++
  (if (specificHeats.zip specificHeats.tail).all (fun (a, b) => b.c.lt a.c) then [] else ["specificHeats: phải giảm dần"]) ++
  (if specificHeats.head?.map (·.key) == some "nuoc" then [] else ["specificHeats: nước phải đứng đầu"]) ++
  specificHeats.flatMap fun h => textErr s!"specificHeat {h.key}: " h.name

def potentialErrors : List String :=
  (if potentials.map (·.symbol) == activitySeries.map (·.symbol) then [] else ["potentials: phải cùng thứ tự với dãy hoạt động"]) ++
  (if ascending (potentials.map (·.e0)) then [] else ["potentials: thế điện cực chuẩn phải tăng dần (dãy điện hóa trùng dãy hoạt động)"]) ++
  (if potentials.all (·.e0.unit == "V") then [] else ["potentials: đơn vị phải là V"]) ++
  (if potentials.any (fun p => p.symbol == "H" && p.e0.mantissa == 0) then [] else ["potentials: H phải có e0 = 0"]) ++
  (if potentials.all (fun p => p.atomicMass > 0 && p.ionCharge > 0) then [] else ["potentials: khối lượng nguyên tử và điện tích ion phải dương"]) ++
  potentials.flatMap fun p => textErr s!"potential {p.symbol}: " p.name

def equationErrors : List String :=
  (dupes (equations.map (·.key))).map ("equation key trùng: " ++ ·) ++
  equations.flatMap fun e =>
    let t := s!"equation {e.key}: "
    let side := e.lhs ++ e.rhs
    (if e.lhs.isEmpty || e.rhs.isEmpty then [t ++ "hai vế không được rỗng"] else []) ++
    (if side.all (·.1 ≥ 1) then [] else [t ++ "hệ số phải ≥ 1"]) ++
    (if side.all (fun (_, f) => !f.isEmpty && f.toList.all Char.isAlphanum && f.toList.all (·.toNat < 128)) then []
     else [t ++ "công thức chỉ gồm chữ cái và chữ số ASCII"]) ++
    textErr t e.name

/-- lat/lon all use exp10 = -2, so they are compared by mantissa in hundredths of a degree. -/
def inRange (q : Quantity) (lo hi : Int) : Bool := q.exp10 == -2 && q.unit == "°" && lo * 100 ≤ q.mantissa && q.mantissa ≤ hi * 100

def placeErrors : List String :=
  (dupes (places.map (·.key))).map ("place key trùng: " ++ ·) ++
  places.flatMap fun p =>
    let t := s!"place {p.key}: "
    (if inRange p.lat (-90) 90 then [] else [t ++ "vĩ độ phải trong [-90, 90] độ (đơn vị °)"]) ++
    (if inRange p.lon (-180) 180 then [] else [t ++ "kinh độ phải trong [-180, 180] độ (đơn vị °)"]) ++
    (if -12 ≤ p.utcOffset && p.utcOffset ≤ 14 then [] else [t ++ "múi giờ phải trong [-12, 14]"]) ++
    textErr t p.name

def planetErrors : List String :=
  (dupes (planets.map (·.key))).map ("planet key trùng: " ++ ·) ++
  (if planets.all (fun p => p.a.unit == "AU" && p.period.unit == "y") then [] else ["planets: đơn vị a là AU, chu kì là y"]) ++
  (if ascending (planets.map (·.a)) then [] else ["planets: bán trục lớn phải tăng dần"]) ++
  (if planets.any (fun p => p.key == "trai-dat" && p.a.eq ⟨1000, -3, "AU"⟩ && p.period.eq ⟨1000, -3, "y"⟩) then [] else ["planets: Trái Đất phải có a = 1,000 AU và T = 1,000 năm"]) ++
  planets.flatMap fun p => textErr s!"planet {p.key}: " p.name

def datasetErrors : List String :=
  nameErrors ++ elementErrors ++ seriesErrors ++ physicsErrors ++ reactionErrors ++
  codonErrors ++ isotopeErrors ++ heatErrors ++ potentialErrors ++ equationErrors ++ placeErrors ++ planetErrors

/-- The plan, per course: `order` runs 1, 2, 3, ... and the stage never goes down. The binding
    lesson-concept map must name real plan lessons and concepts. -/
def planErrors : List String :=
  [Subject.ly, .hoa, .sinh, .dia, .luongtu, .toan].flatMap (fun s =>
    let es := ((plan.filter (·.subject == s)).toArray.qsort (fun a b => a.order < b.order)).toList
    let tag := s!"plan {repr s}: "
    (if es.map (·.order) == List.range' 1 es.length then [] else [tag ++ "order phải là 1, 2, 3, ... liên tục trong môn"]) ++
    (if (es.zip es.tail).all (fun (a, b) => a.stage.toNat ≤ b.stage.toNat) then [] else [tag ++ "giai đoạn không được giảm dần theo order"])) ++
  lessonConcepts.flatMap (fun (slug, cs) =>
    (if plan.any (·.slug == slug) then [] else [s!"bản đồ bài-concept: bài không có trong plan: {slug}"]) ++
    cs.flatMap fun c => if allConcepts.any (·.id == c) then [] else [s!"bản đồ bài-concept: concept không tồn tại: {c}"]) ++
  (dupes (lessonConcepts.flatMap (·.2))).map ("bản đồ bài-concept: concept ở hai bài: " ++ ·)

def errors : List String :=
  conceptErrors ++ factErrors ++ lessonErrors ++ datasetErrors ++ planErrors ++
  (dupes (plan.map (·.slug))).map ("plan trùng: " ++ ·)

/-- A concept is pending while the lesson that will teach it (see `lessonConcepts`) is still a stub. -/
def pendingConcepts : List Id :=
  lessonConcepts.flatMap fun (slug, cs) => if allLessons.any (·.slug == slug) then [] else cs

def conceptTaughtErrors (c : Concept) : List String :=
  (if allLessons.any (·.concepts.contains c.id) then [] else [s!"concept {c.id} chưa có bài nào dạy"]) ++
  (if allFacts.any (·.concept == c.id) then [] else [s!"concept {c.id} chưa có fact nào"])

/-- Release rules (the site ships after every wave): they cover written lessons only;
    a concept whose lesson is still a stub is not an error. -/
def releaseErrors : List String :=
  allConcepts.flatMap fun c => if pendingConcepts.contains c.id then [] else conceptTaughtErrors c

/-- `--complete`: all planned lessons are written and every concept is taught. Fails until the last wave. -/
def completeErrors : List String :=
  plan.flatMap (fun p => if allLessons.any (·.slug == p.slug) then [] else [s!"thiếu bài: {p.slug}"]) ++
  allConcepts.flatMap fun c => if pendingConcepts.contains c.id then conceptTaughtErrors c else []

end Knowledge
