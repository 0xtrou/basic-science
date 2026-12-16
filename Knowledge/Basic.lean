import Lean.Data.Json
open Lean

namespace Knowledge

/-- Ids are plain kebab-case strings, validated by `Knowledge.Check` (a typo fails the build).
    Strings, not enums, so that parallel data files can add ids without editing a shared type. -/
abbrev Id := String

inductive Subject where
  | ly | hoa | sinh | dia | luongtu | toan
  deriving Repr, BEq, DecidableEq, Inhabited, ToJson

inductive Stage where
  | s1 | s2 | s3
  deriving Repr, BEq, DecidableEq, Inhabited

def Stage.toNat : Stage → Nat
  | .s1 => 1
  | .s2 => 2
  | .s3 => 3

instance : ToJson Stage := ⟨fun s => toJson s.toNat⟩

/-- Every human-readable string exists in both languages. `Text.both` for language-neutral
    strings (symbols, formulas, numbers). The build fails if a side is empty. -/
structure Text where
  vi : String
  en : String
  deriving Repr, BEq, ToJson

def Text.both (s : String) : Text := ⟨s, s⟩
def Text.ok (t : Text) : Bool := !t.vi.isEmpty && !t.en.isEmpty

/-- Exact number `mantissa * 10^exp10` with a unit. No floating point anywhere. -/
structure Quantity where
  mantissa : Int
  exp10 : Int
  unit : String
  deriving Repr, BEq

def Quantity.toJsonNumber (q : Quantity) : JsonNumber :=
  if q.exp10 < 0 then ⟨q.mantissa, q.exp10.natAbs⟩
  else ⟨q.mantissa * (10 : Int) ^ q.exp10.toNat, 0⟩

instance : ToJson Quantity where
  toJson q := Json.mkObj
    [("mantissa", toJson q.mantissa), ("exp10", toJson q.exp10),
     ("unit", toJson q.unit), ("value", Json.num q.toJsonNumber)]

/-- Strictly less, for two quantities of the same unit (the caller checks the unit). -/
def Quantity.lt (a b : Quantity) : Bool :=
  let e := min a.exp10 b.exp10
  a.mantissa * (10 : Int) ^ (a.exp10 - e).toNat < b.mantissa * (10 : Int) ^ (b.exp10 - e).toNat

def Quantity.eq (a b : Quantity) : Bool := !a.lt b && !b.lt a

/-- A place in the pre-2016 Vietnamese textbooks (chương trình 2006).
    `bai` / `baiTitle` only when certain; otherwise `none`. NEVER invent them. -/
structure Source where
  subject : Subject
  lop : Nat
  bai : Option Nat := none
  baiTitle : Option Text := none
  /-- citation for knowledge beyond the pre-2016 textbooks; then `lop := 0` -/
  ext : Option String := none
  deriving Repr, ToJson

structure Concept where
  id : Id
  name : Text
  subject : Subject
  stage : Stage
  summary : Text
  prereqs : List Id := []
  sources : List Source
  deriving Repr, ToJson

structure Fact where
  id : Id
  concept : Id
  statement : Text
  quantity : Option Quantity := none
  sources : List Source := []
  deriving Repr, ToJson

structure Table where
  caption : Text
  header : List Text
  rows : List (List Text)
  deriving Repr, ToJson

structure Section where
  heading : Text
  paras : List Text := []
  bullets : List Text := []
  table : Option Table := none
  deriving Repr, ToJson

structure QA where
  q : Text
  a : Text
  deriving Repr, ToJson

/-- A UI/3D label for the scene. Scenes call `ctx.t(key, vars)`; `{name}` in the text is replaced by vars. -/
structure Label where
  key : String
  text : Text
  deriving Repr, ToJson

structure Scene where
  alt : Text
  altLong : Text
  caption : Text
  labels : List Label := []
  /-- names from `datasetNames` that are embedded in the page as `ctx.data` -/
  data : List String := []
  /-- ids of facts (with a `quantity`) the scene reads through `ctx.fact(id)` -/
  facts : List Id := []
  deriving Repr, ToJson

/-- Fixed by the plan (`Knowledge.Data.Plan`): order, slug, title, subject, stage, home-card summary. -/
structure PlanEntry where
  order : Nat
  slug : Id
  title : Text
  subject : Subject
  stage : Stage
  summary : Text
  deriving Repr, ToJson

/-- Vietnamese-only memory aid (not shown on the English pages). `pairs` = (word, symbol). -/
structure Mnemonic where
  phrase : String
  pairs : List (String × String)
  deriving Repr, BEq, ToJson

/-- Content written by a lesson SOW. The scene module is always `assets/scenes/<slug>.js`. -/
structure Lesson where
  slug : Id
  description : Text
  lead : Text
  concepts : List Id
  core : List Text
  sections : List Section
  confusions : List Text
  selfCheck : List QA
  scene : Scene
  /-- vi-only; the renderer shows it on the Vietnamese page and omits it on the English one -/
  mnemonic : Option Mnemonic := none
  deriving Repr, ToJson

/-! Structured datasets (shared; data in `Knowledge.Data.Datasets`). -/

inductive Kind where
  | hydro | kiemKim | kiemTho | kimLoai | aKim | phiKim | halogen | khiHiem
  deriving Repr, BEq, DecidableEq, Inhabited, ToJson

structure Element where
  z : Nat
  symbol : String
  name : Text
  /-- nguyên tử khối làm tròn (số khối) -/
  massNumber : Nat
  shells : List Nat
  groupA : Nat
  period : Nat
  column : Nat
  kind : Kind
  deriving Repr, ToJson

/-- One entry of the activity series, strongest first. H is included as the reference point. -/
structure SeriesEntry where
  symbol : String
  name : Text
  word : String
  isMetal : Bool
  reactsColdWater : Bool
  displacesH : Bool
  testable : Bool
  deriving Repr, ToJson

structure Material where
  key : String
  symbol : String
  name : Text
  resistivity : Quantity
  deriving Repr, ToJson

structure Medium where
  key : String
  name : Text
  n : Quantity
  deriving Repr, ToJson

structure Solution where
  key : String
  label : Text
  /-- symbol of the element a metal displaces from this solution -/
  ion : String
  deriving Repr, ToJson

structure Reaction where
  metal : String
  solution : String
  equation : String
  deriving Repr, ToJson

inductive CodonKind where
  | start | stop | coding
  deriving Repr, BEq, DecidableEq, Inhabited, ToJson

/-- RNA codon `UUU`..`GGG`; `aa` = three-letter symbol (`Met`) or `Stop`. -/
structure Codon where
  codon : String
  aa : String
  name : Text
  kind : CodonKind
  deriving Repr, ToJson

structure Isotope where
  key : String
  symbol : String          -- "C-14"
  name : Text
  z : Nat
  massNumber : Nat
  halfLife : Quantity      -- unit "y" or "d"
  mode : String            -- "β⁻", "α", "β⁻, γ"
  deriving Repr, ToJson

structure SpecificHeat where
  key : String
  name : Text
  c : Quantity             -- unit "J/(kg·K)"
  deriving Repr, ToJson

/-- Standard electrode potential at 25 °C for the couple `couple` (reduction). -/
structure Potential where
  symbol : String
  name : Text
  couple : String          -- "Zn²⁺/Zn", "2H⁺/H₂"
  e0 : Quantity            -- unit "V"
  atomicMass : Nat
  ionCharge : Nat
  deriving Repr, ToJson

/-- A chemical equation. Formulas are ASCII (`Al2O3`), no parentheses. `(coefficient, formula)`. -/
structure Equation where
  key : String
  name : Text
  lhs : List (Nat × String)
  rhs : List (Nat × String)
  deriving Repr, ToJson

/-- A named place on Earth. lat/lon in degrees (north and east positive), utcOffset in hours. -/
structure Place where
  key : String
  name : Text
  lat : Quantity        -- unit "°", e.g. 2103 with exp10 -2 = 21.03
  lon : Quantity        -- unit "°"
  utcOffset : Int       -- standard time offset, hours
  deriving Repr, ToJson

structure Planet where
  key : String
  name : Text
  a : Quantity          -- semi-major axis, unit "AU"
  period : Quantity     -- orbital period, unit "y"
  deriving Repr, ToJson

end Knowledge
