import Knowledge.All
namespace Knowledge
open Data

def datasetNames : List String :=
  ["elements", "activitySeries", "resistivity", "media", "solutions", "reactions"]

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
      (if lopOk s.subject s.lop then [] else [s!"concept {c.id}: lớp {s.lop} không hợp lệ"]) ++
      (if s.bai.isSome == s.baiTitle.isSome then [] else [s!"concept {c.id}: bai và baiTitle phải đi cùng nhau"]) ++
      (s.baiTitle.map (textErr s!"concept {c.id}: ")).getD []

def factErrors : List String :=
  (dupes (allFacts.map (·.id))).map (s!"fact id trùng: " ++ ·) ++
  allFacts.flatMap fun f =>
    (if allConcepts.any (·.id == f.concept) then [] else [s!"fact {f.id}: concept không tồn tại: {f.concept}"]) ++
    textErr s!"fact {f.id}: " f.statement ++
    f.sources.flatMap fun s => if lopOk s.subject s.lop then [] else [s!"fact {f.id}: lớp {s.lop} không hợp lệ"]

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
                | some pp => if pp.order ≤ p.order then [] else [tag ++ s!"tiên quyết {pre} nằm ở bài sau"]
                | none => []
    planErr ++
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

def datasetErrors : List String :=
  nameErrors ++ elementErrors ++ seriesErrors ++ physicsErrors ++ reactionErrors

def errors : List String :=
  conceptErrors ++ factErrors ++ lessonErrors ++ datasetErrors ++
  (dupes (plan.map (·.slug))).map ("plan trùng: " ++ ·)

/-- Extra rules for the release: everything is written. -/
def releaseErrors : List String :=
  plan.flatMap (fun p => if allLessons.any (·.slug == p.slug) then [] else [s!"thiếu bài: {p.slug}"]) ++
  allConcepts.flatMap fun c =>
    (if allLessons.any (·.concepts.contains c.id) then [] else [s!"concept {c.id} chưa có bài nào dạy"]) ++
    (if allFacts.any (·.concept == c.id) then [] else [s!"concept {c.id} chưa có fact nào"])

end Knowledge
