# SOW R3-00c: learning core (guided steps, live formulas, scene state API)

Read first: `conviction.md`, `plan-r3.md` (sections 2 and 3), `brief-r3.md` (including its appendix "Guided steps and formulas"), `ux-audit-r3.md`, `plan-r2.md` sections 3, 4, 9 (runner and look rules). Owner request (verbatim): "cho anh UI/UX và guideline tốt hơn, và có playground để người đọc tự khám phá và hiểu thêm về logic."

This SOW gives every lesson (a) **Khám phá có hướng dẫn**: 3 to 5 predict-try-understand steps with machine-checked goals, and (b) a **live formula panel** whose numbers are proved by Lean. It also adds the scene state API that the playground (SOW 00d) and the UI polish (SOW 00e) build on.

Binding rules from the owner (apply to every string this SOW adds):
- Audience: adults and curious people of every age. Respectful, plain, never childish (no "bé", no cute narration, no emoji, no exclamation marks in instructions). The Goozz look stays.
- Reader-facing text never mentions textbooks, school books, grades, "SGK", "sách giáo khoa", "textbook", "lớp N". `Source` records stay in Lean as internal provenance. Lean (new rule L-TXT) and `check.mjs` both enforce this on the new text.
- Nothing may enumerate subjects by literal: a sixth course (Toán, `Subject.toan`) is being planned by another architect (sow-r3-00f) and must slot in by adding one row to the course table, with no code edit.

## 0. Order, owned files, hooks

**Runs after:** `sow-r3-00-registry.md` (done) and `sow-r3-00b-site-courses.md`. **Must land before:** every lesson wave (W1 to W5) and before SOW 00d and 00e. **No lesson SOW may run concurrently**: this SOW edits the shared Lean files and the 14 original lessons.

`export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer` for every command.

### 0.1 Files you own (create or edit)
Lean:
- `Knowledge/Basic.lean` (new types, section A; insert the block between `Label` and `Scene`; add `state` to `Scene`, `guide` and `formulas` to `Lesson`; every new field has a default so the 57 stubs and the other lessons still compile)
- NEW `Knowledge/Expr.lean` (evaluation, JSON of the AST, number to JSON, selftest cases), NEW `Knowledge/Goal.lean` (goal key extraction), `Knowledge/Check.lean` (`learnErrors`), `Main.lean` (export)
- the 14 original lesson files `Knowledge/Data/Lessons/{AdnDiTruyen,AnhSangKhucXa,AxitBazoMuoi,BangTuanHoan,ChatBanDanVaChip,ChuyenDongVaLuc,DayHoatDongHoaHoc,DienTu,DongDienVaDienTro,KimLoaiDanDienVaChatTro,LienKetHoaHoc,NangLuong,NguyenTuElectron,TeBao}.lean`

JS and site:
- NEW `web/static/assets/js/{expr.js,goal.js,formula.js,guide.js,learn.js}`; edit `web/static/assets/js/{scene-runner.js,lesson.js,format.js}`
- the 14 scenes in `web/static/assets/scenes/` that belong to the lessons above
- `web/templates/lesson.html`, `web/templates/home.html` (only to add the hook slots of 0.2 and, in lesson.html, the guide, formula and readout containers), NEW `web/static/assets/css/learn.css`
- `scripts/render.mjs`, `scripts/check.mjs`, `scripts/review.mjs` (add guide and formulas to what is reviewed), NEW `scripts/lib/{common.mjs,courses.mjs,learn.mjs}` and the empty hook stubs `scripts/lib/{playground.mjs,polish.mjs,check-play.mjs,check-polish.mjs}`
- tests: NEW `tests/sim/{expr,goal,formula-agreement,guide,format-sig}.test.mjs`, NEW `tests/fixtures/goal-vectors.json`, edit `tests/sim/format.test.mjs` only if `format.js` exports change

**Handover:** when this SOW is accepted, `web/templates/*`, `style.css` and `scene-runner.js` stay frozen for 00d. SOW 00e takes over `style.css` and the templates; nobody edits `scene-runner.js` after this SOW except through a new SOW.

### 0.2 Refactor first: shared helpers and hooks (pure refactor, then verify nothing changed)
1. `scripts/lib/common.mjs`: move out of `render.mjs` and export `UI` merge helper `mergeUI`, `esc`, `txt`, `inline`, `quantityText`, `fill`, `readTemplate`, `dataJson` (the scene page JSON builder; extended in section F), `lessonUrl`, `homeUrl`, `courseUrl`, `minutes`, `altLinks`, `langSwitch`, `soundToggle`, `artImg`. `render.mjs` imports them. Run `node scripts/render.mjs --selftest` and diff `dist` before and after (`diff -r`, expect no difference except new files).
2. `scripts/lib/courses.mjs`: the **single course table**. Find every enumeration of subjects (`grep -n "SUBJECTS\|COURSE_SLUG\|BADGE_CLASS\|UI.subject\|courseName" scripts web`) and replace it by one array `COURSES = [{ key, slug: {vi, en}, tone, name: {vi, en}, shape }, ...]` (`tone` is a Goozz token name: `info`, `reward`, `success`, `accent`, `primary`, `secondary`, ...; `shape` one of `circle square diamond triangle hexagon` for colour-blind-safe markers in the knowledge map). Export `courseOf(key)`, `courseKeys()`. If sow-r3-00f has already created a table, extend it with `tone` and `shape` instead of creating another. From now on no file may contain a literal list of subjects (acceptance greps for it).
3. Hook contract in `render.mjs` (the three hook modules are `learn.mjs` (yours, real), `playground.mjs` (00d), `polish.mjs` (00e); the last two are created now as stubs):
```js
// each hook module may export any of:
export const ui = { vi: { play: {...} }, en: { play: {...} } };   // deep-merged into UI; use only your own namespace (learn / play / polish)
export function layoutSlots(k, lang, kind, subject) { return {}; } // kind: 'home' | 'course' (subject = course key) | 'lesson' (subject = course key) | 'play'; returns slot name -> html
export function lessonSlots(k, lesson, lang) { return {}; }      // extra slots of the lesson page
export function pages(k, { staticDir, lang }) { return []; }     // [{ file: 'san-choi/index.html', html, url }]
export function sitemapUrls(k) { return []; }
export function selftest(k, { out, need, read }) {}             // called by `render.mjs --selftest` after the pages were written to the temp dir; use need(cond, msg)
```
`fill()` receives `{ ...DEFAULT_SLOTS, ...hookSlots }` where `DEFAULT_SLOTS` has `HEAD_EXTRA`, `SCRIPTS_EXTRA`, `NAV_EXTRA`, `STAGE_TOOLS`, `HOME_PROMO`, `ONBOARD`, `LESSON_TOP`, `LESSON_BOTTOM` all set to `''`. Add these slots to `lesson.html` and `home.html` at the obvious places (`HEAD_EXTRA` before `</head>`, `NAV_EXTRA` inside `.site-nav`, `SCRIPTS_EXTRA` before `</body>`, `STAGE_TOOLS` inside the stage toolbar of the lesson, `HOME_PROMO` after the course cards, `ONBOARD` right after `<main id="main">`, `LESSON_TOP` between the lesson head and the stage, `LESSON_BOTTOM` after the self-check section). `pages()` output is written by `writePages` and counted; `sitemapUrls()` is appended to the sitemap. The same pattern for `check.mjs`: it imports `checkPage(page, info)` and `extraUrls(k)` from `lib/check-play.mjs` and `lib/check-polish.mjs` (stubs return nothing) and `lib/learn.mjs`'s own `checkPage`; `info = { kind: 'home'|'course'|'lesson'|'play-hub'|'lab'|'map'|'formulas', slug, lang, profile }`.
4. Dead link rule: a hook that adds a link (nav, promo) must add the page it links to in the same SOW; `check.mjs` already fails broken internal links.

## A. Lean types (`Knowledge/Basic.lean`)

All verified to compile on `leanprover/lean4:v4.37.0` (prototype in `/tmp/claude-0/s/849508895067/scratchpad/T3.lean`, reuse it). Insert before `structure Scene`:

```lean
/-- Formula expression tree. Numbers are exact decimals `m * 10^e`; evaluation is in `Float` (see `Expr.lean`).
    No physical constant may appear as a literal: constants are facts (rule L-MAGIC). -/
inductive Expr where
  | num (m : Int) (e : Int := 0)
  | var (name : String)
  | neg (a : Expr)
  | add (a b : Expr) | sub (a b : Expr) | mul (a b : Expr) | div (a b : Expr)
  | pow (a : Expr) (n : Nat)
  | sqrt (a : Expr) | log10 (a : Expr)
  | sind (a : Expr) | cosd (a : Expr) | asind (a : Expr)    -- degrees in, degrees out
  | max (a b : Expr) | min (a b : Expr)
  deriving Repr, Inhabited
instance : Add Expr := ⟨.add⟩
instance : Sub Expr := ⟨.sub⟩
instance : Mul Expr := ⟨.mul⟩
instance : Div Expr := ⟨.div⟩
instance : Neg Expr := ⟨.neg⟩
instance : OfNat Expr n := ⟨.num n 0⟩
instance : HPow Expr Nat Expr := ⟨.pow⟩
def Expr.v (n : String) : Expr := .var n
/-- pi to 16 digits: the only allowed non-trivial literal. -/
def Expr.pi : Expr := .num 3141592653589793 (-15)

/-- A control value: number `m * 10^e` or a choice option. -/
inductive SVal where
  | n (m : Int) (e : Int := 0)
  | s (v : String)
  deriving Repr, BEq

/-- Where a formula variable gets its value. -/
inductive FSrc where
  | fact (id : Id) (exp10 : Int := 0)               -- fact value * 10^exp10 (unit conversion, e.g. mm² to m² = -6)
  | state (key : String) (exp10 : Int := 0)         -- a slider key of the scene * 10^exp10
  | choice (key : String) (cases : List (String × Expr))  -- value depends on the option of a choice key; cases = exactly its options
  | calc (e : Expr)                                  -- computed from variables declared earlier in the same formula
  | result (formula : Id)                            -- result of an earlier formula of the same lesson
  deriving Repr

structure FVar where
  name : String            -- ascii identifier [A-Za-z][A-Za-z0-9_]*
  sym : String             -- display symbol: "ρ"
  label : Text             -- "điện trở suất" (ignored when hidden)
  unit : String            -- display unit after conversion, SI: "Ω·m"
  src : FSrc
  hidden : Bool := false   -- helper variable: not shown in the substituted line or the legend
  deriving Repr

structure FExample where   -- an extra worked case; Lean proves it, the agreement test replays it in JS
  set : List (String × SVal)
  expect : Quantity        -- result rounded to the digits you quote
  deriving Repr

structure Formula where
  id : Id                  -- global: "f-" prefix, unique across lessons
  title : Text
  resultSym : String
  resultLabel : Text
  resultUnit : String
  expr : Expr              -- right-hand side; the symbolic line is printed from it, never typed
  vars : List FVar
  digits : Nat := 3        -- significant digits of the displayed result
  signed : Bool := false   -- print an explicit + for positive results
  appliesWhen : Option String := none   -- goal grammar over control keys; panel greys out when false
  whenNote : Option Text := none        -- required when appliesWhen is some
  sceneKey : Option String := none      -- a number readout of the scene that shows the same quantity
  sceneTolPct : Nat := 0                -- allowed scene-vs-formula difference in percent (0 means 1e-6 relative)
  expectFact : Option Id := none        -- a fact whose quantity must equal the default result when rounded to its last digit
  examples : List FExample := []
  note : Option Text := none            -- stated limits ("approximation for small angles")
  deriving Repr

inductive KKind where
  | slider | choice | number | flag
  deriving Repr, BEq

/-- A named value the scene exposes. Controls (slider, choice) can be set by goals' witnesses, shared links and tests;
    readouts (number, flag) are written by the scene and can only be read. -/
structure StateKey where
  key : String             -- [a-z][A-Za-z0-9]*, not `near`, `true`, `false`
  kind : KKind
  label : Text
  unit : String := ""
  lo : Quantity := ⟨0, 0, ""⟩          -- slider
  hi : Quantity := ⟨0, 0, ""⟩
  step : Quantity := ⟨1, 0, ""⟩
  init : SVal := .n 0                  -- slider and choice: the default; readouts: ignored
  options : List String := []          -- choice
  optional : Bool := false             -- readout that may be absent (e.g. no refracted ray)
  deriving Repr

def StateKey.slider (key : String) (label : Text) (unit : String) (lo hi step init : Int) (e : Int := 0) : StateKey :=
  { key, kind := .slider, label, unit, lo := ⟨lo, e, unit⟩, hi := ⟨hi, e, unit⟩, step := ⟨step, e, unit⟩, init := .n init e }
def StateKey.choice (key : String) (label : Text) (options : List String) (init : String) : StateKey :=
  { key, kind := .choice, label, options, init := .s init }
def StateKey.number (key : String) (label : Text) (unit : String) (optional := false) : StateKey :=
  { key, kind := .number, label, unit, optional }
def StateKey.flag (key : String) (label : Text) : StateKey := { key, kind := .flag, label }

structure Choice where
  text : Text
  ok : Bool := false       -- exactly one per question
  deriving Repr, ToJson
structure Predict where
  q : Text
  choices : List Choice
  deriving Repr, ToJson

structure Step where
  id : String              -- s1..s5, unique in the lesson
  title : Text             -- 3 to 6 words, imperative ("Gấp đôi lực kéo")
  instruction : Text       -- what to do on the model, with the numbers to set
  predict : Option Predict := none
  goal : String            -- grammar of section C; false in the default state, true in the witness state
  witness : List (String × SVal)   -- control settings that make the goal true (used by "Cho tôi xem" and by the tests)
  why : Text               -- the explanation shown on success; may use {q:fact} and {r:formula}
  hint : Option Text := none
  timed : Bool := false    -- goal depends on time (a readout that grows); tests wait up to 15 s
  deriving Repr
```
In `Scene` add `state : List StateKey := []`. In `Lesson` add `guide : List Step := []` and `formulas : List Formula := []`. Helpers to write the long formulas (also in `Basic.lean`):
```lean
def FVar.fact (name sym : String) (label : Text) (unit id : Id) (e : Int := 0) (hidden := false) : FVar :=
  { name, sym, label, unit, src := .fact id e, hidden }
/-- hidden fact variables `<name>_<option>` plus the visible variable that picks one by the choice key. -/
def FVar.pick (name sym : String) (label : Text) (unit key : String) (opts : List (String × Id)) : List FVar :=
  opts.map (fun (o, id) => FVar.fact s!"{name}_{o.replace "-" "_"}" sym ⟨"", ""⟩ unit id (hidden := true)) ++
  [{ name, sym, label, unit, src := .choice key (opts.map fun (o, _) => (o, Expr.var s!"{name}_{o.replace "-" "_"}")) }]
```
JSON (export shapes; write `ToJson` instances by hand for `Expr`, `SVal`, `FSrc`, `KKind`, `StateKey`, `FVar`, `Formula`; derive for `Choice`, `Predict`, and by hand for `Step` because `witness` becomes an object):
- `Expr` as S-expressions: `["num", 1.68e-8]`, `["var","rho"]`, `["neg",a]`, `["add"|"sub"|"mul"|"div"|"max"|"min",a,b]`, `["pow",a,2]`, `["sqrt"|"log10"|"sind"|"cosd"|"asind",a]`. The number is `m*10^e` as an exact `JsonNumber` (as `Quantity.toJsonNumber` does).
- `SVal`: a JSON number or a string. `witness`: `{ "len": 2, "mat": "cu" }`.
- `FSrc`: `{"k":"fact","id":"rho-cu","e10":0,"value":1.68e-8}` (Lean adds the fact's `value` so the page needs no fact table), `{"k":"state","key":"area","e10":0}`, `{"k":"choice","key":"mat","cases":{"cu":["var","rhoCu"], ...}}`, `{"k":"calc","e":<expr>}`, `{"k":"result","id":"f-dien-tro"}`.
- `StateKey`: `{"key":"len","kind":"slider","label":{vi,en},"unit":"×","min":1,"max":4,"step":1,"init":1}`, `{"key":"mat","kind":"choice","options":[...],"init":"cu"}`, `{"key":"R","kind":"number","unit":"Ω","optional":false}`, flag likewise. Slider numbers are plain JSON numbers.
- `Formula`: all fields, plus Lean-computed `leanDefault` (result at the default state, or `null`), `leanExamples` (`[{set, result}]`), and in each `Step` a `results` object `{ "<formulaId>": number }` = the result of every formula of the lesson at defaults overridden by the witness (or `null` when the formula does not apply or is undefined there).
- `Lesson`: `guide` (steps), `formulas`; `scene.state`.

## B. Evaluation in Lean (`Knowledge/Expr.lean`)

```lean
def Quantity.toFloat (q : Quantity) : Float :=
  let m := Float.ofScientific q.mantissa.natAbs (q.exp10 < 0) q.exp10.natAbs
  if q.mantissa < 0 then -m else m
```
- `Expr.eval (env : String → Option Float) : Expr → Option Float`: `none` on a missing variable and on domain errors (division by zero, `sqrt` of a negative, `log10` of a non-positive number, `asind` outside [-1, 1], non-finite result). `sind`, `cosd` convert degrees with pi = 3.141592653589793. `pow a n` by repeated multiplication (not `Float.pow`).
- `Formula.run (k : lookups) (state : String → Option SVal) (done : List (Id × Float))`: resolves `vars` in order (`fact` from `allFacts`, `state` from the state function, `choice` by evaluating the case of the chosen option with the variables so far, `calc`, `result` from `done`), then evaluates `expr`. Returns `Option Float`.
- Defaults: `defaultState lesson` = every slider and choice key at its `init`. `runAll lesson state` runs the formulas of the lesson in order.
- Number to JSON must **not** use `JsonNumber.fromFloat?` (verified: it truncates `1.68e-8` to `0`). Use this (verified in `T2.lean`, 15 significant digits):
```lean
def Float.toJ (x : Float) : Json :=
  if x == 0 || x.isNaN || x.isInf then Json.num 0 else
  let a := x.abs
  let e : Int := (Float.floor (Float.log10 a)).toInt64.toInt
  let sc : Float := a / Float.exp (Float.log 10 * Float.ofInt (e - 14))
  let mi : Int := sc.round.toUInt64.toNat
  let mi := if x < 0 then -mi else mi
  if e - 14 ≤ 0 then Json.num ⟨mi, (14 - e).toNat⟩ else Json.num ⟨mi * 10 ^ (e - 14).toNat, 0⟩
```
  It carries about 12 to 13 correct digits; the agreement tests use relative tolerance `1e-9`. `null` for `none`.
- `exprSelftest : List (Expr × List (String × Float))`: 14 small expressions that together use **every** operator (including `pow`, `max`, `min`, `sind`, `cosd`, `asind`, `log10`, `sqrt`, `neg`, `sub`) with fixed variable values. `Main.lean` exports them under `"_selftest": [{ "expr": ..., "env": {...}, "result": ... }]`. `render.mjs` must drop `_selftest` when copying `knowledge.json` to `dist`.
- `Knowledge/Goal.lean`: `def goalKeys (s : String) : List String` returns the identifiers of a goal string outside single quotes, excluding the function name `near`. `#guard goalKeys "a > 1 && b = 'x y' && near(c, 2, 0.1)" == ["a", "b", "c"]`. Also `def goalWellFormed (s : String) : Bool` (balanced parentheses and quotes, length ≤ 200). The **full grammar** is parsed and type-checked by `goal.js` in the JS tests (section E); Lean checks only keys and balance, so the grammar lives in exactly one implementation.

## C. Goal grammar (JS `goal.js`, one implementation; no `eval`, no `new Function`)

```
goal   := or
or     := and ( '||' and )*
and    := not ( '&&' not )*
not    := '!' not | atom
atom   := '(' or ')' | near | cmp
near   := 'near' '(' key ',' number ',' number ')'      // |key - target| <= tolerance
cmp    := key op value
op     := '>' | '>=' | '<' | '<=' | '=' | '!='
value  := number | string
number := '-'? digits ( '.' digits )?                    // no exponent
string := "'" [^']* "'"
key    := [A-Za-z][A-Za-z0-9_]*
```
Semantics: slider and number keys are numbers, choice keys are strings, flags are the numbers 0 and 1. `=` and `!=` on numbers use `abs(a-b) <= 1e-9 * max(1, abs(b))`. A comparison whose key is currently absent (an optional readout with no value) is `false`; `!` of it is `true`. Precedence `!` > `&&` > `||`. Maximum length 200 characters, maximum 12 comparisons.

API of `goal.js` (pure ES module, no DOM):
```js
parseGoal(src)                 // -> { ast, keys: Set<string> }   throws GoalError { message, pos }
evalGoal(ast, state)           // -> boolean (missing key: comparison is false)
evalGoalStrict(ast, state)     // -> true | false | null (null when a key is missing)
checkGoal(ast, decl)           // -> string[] of problems against the scene declaration:
                               //    unknown key; string compared with a number key; number compared with a choice key;
                               //    string value not in options; slider threshold outside [min, max];
                               //    `=` with a value that is not on the slider's step grid
```
`tests/fixtures/goal-vectors.json` holds at least 40 vectors `{ goal, state, expect: true|false|"error" }` covering precedence, parentheses, `!`, `near`, strings with spaces, absent keys, numeric equality tolerance, every error type (empty string, unclosed quote, `a >`, `1 > a`, `a > b` (key on the right), `a == 1`, exponent `1e3`, 13 comparisons, 201 characters, `eval(1)`). `goal.test.mjs` runs them and also a fuzz of 500 random byte strings that must either parse or throw `GoalError` (never any other exception, never hang).

## D. Check rules (`Knowledge/Check.lean`, `learnErrors`, appended to `errors`; messages in Vietnamese like the existing ones)

Per lesson `l` (tag `lesson <slug>: `):
- **L-STATE** `scene.state`: keys unique, match `[a-z][A-Za-z0-9]*`, not `near`/`true`/`false`; sliders have `lo < hi`, `step > 0`, `lo ≤ init ≤ hi`, `init` on the step grid; choices have 2 or more options, unique, `init` among them; labels non-empty in both languages; if `scene.state` is non-empty it must contain at least one control. A lesson with `guide` or `formulas` must declare `scene.state` (a lesson with no controls cannot be guided).
- **L-GUIDE** if `guide` is non-empty: 3 to 5 steps; ids unique; every text non-empty in both languages; `title` ≤ 40 characters, `instruction` ≤ 220, `why` ≤ 400, `hint` ≤ 220, each `Predict.q` ≤ 220, each choice text ≤ 90 (per language); `predict`, when present, has 2 to 4 choices and exactly one `ok`; at least one step of the lesson has a `predict`; `goal` passes `goalWellFormed`; every key of `goalKeys goal` is declared in `scene.state`; `witness` keys are controls, every number lies in `[lo, hi]`, every string is an option, and every control key that occurs in the goal and is a control appears in the witness; when **every** key of the goal is a control, Lean evaluates the goal on `defaultState` and on the witness state with a tiny evaluator and requires false and true respectively (the JS test repeats this with the full parser for all goals).
- **L-MARK** markers `{q:fact}` as before; new marker `{r:formula-id}` allowed only in `why`, `hint`, `Predict.q`: the formula exists in the lesson, appears identically in both languages, and the formula has a defined result at the step's witness state (also with `appliesWhen` true). `{r:...}` is forbidden elsewhere.
- **L-FORM** if `formulas` is non-empty: 1 to 3 formulas; ids start with `f-` and are globally unique; titles and labels non-empty (hidden vars may have empty labels); variable names unique, identifiers; each `Expr.var` refers to a variable declared **before** use inside `calc` / `choice` cases and to a declared variable in `expr`; `fact` sources name a fact with a quantity; `state` sources name a **slider** key; `choice` sources name a choice key and have cases for **exactly** its options; `result` sources name an earlier formula of the lesson; `appliesWhen` is well formed over declared keys and `whenNote` is present; `sceneKey` names a `number` readout; `resultUnit` and var units are strings (no unit algebra is attempted: **unit mismatches are not detected, except** the rule below).
- **L-UNIT** for `fact` and `state` sources with `exp10 = 0`: the unit of the fact (or of the key) must equal the variable's unit string; with `exp10 ≠ 0` the units may differ (the author converts; this catches forgotten conversions).
- **L-MAGIC** `Expr.num` literals may only be: integers with absolute value ≤ 12 and exponent 0, `1` with any exponent (a power of ten, used for unit conversion), `0.5` (`⟨5, -1⟩`), and `Expr.pi`. Anything else (e.g. `9.8`, `3e8`, `1.68e-8`) fails: constants must be facts.
- **L-EVAL** on the default state every formula has a defined, finite result; `expectFact`, if present, has a quantity and `abs(result - fact.value) ≤ 0.5 * 10^(fact.exp10) * 1.000001`; every `FExample` has valid control settings and `abs(result - expect.value) ≤ 0.5 * 10^(expect.exp10) * 1.000001`; every formula referenced by a `{r:}` marker is defined at that step.
- **L-TXT** none of the new texts (guide, formulas titles, labels, notes, state labels) may contain (case-insensitive) `sgk`, `sách giáo khoa`, `textbook`, `school book`, or `lớp ` followed by a digit, or an emoji (code points ≥ U+1F000 or U+2600 to U+27BF except the arrows and maths symbols used in formulas).
- **Release (`releaseErrors`)**: every written lesson has `guide` (3 to 5 steps) and `scene.state` declaring at least one control. `formulas` stay optional (a lesson without a quantity the scene computes needs none; do not invent one).

Negative tests (record them in the report, do not commit the broken code): goal with an undeclared key; two correct choices; goal true at the default state; a literal `9.8` in an `Expr`; a `choice` source missing an option; a unit mismatch with `exp10 = 0`; a `{r:}` in the vi text only; a goal containing `sgk`. Each must make `lake build` or `lake exe export` fail with the matching message.

## E. JS modules

All are pure ES modules except `guide.js`, `learn.js`; `expr.js`, `goal.js`, `formula.js` import nothing from the DOM so `render.mjs` and `node --test` import them directly.

### E.1 `expr.js`
```js
evalExpr(ast, env)               // number | null  (same domain rules as Lean; env: name -> number)
exprVars(ast)                    // Set<string>
printExpr(ast, { name, mode })   // string. name(varName) -> display text; mode 'sym' uses " · " for products, 'num' uses " × ";
                                 // division " / "; parentheses by precedence (add/sub 1, mul/div 2, neg 3, pow 4; the right operand of sub and div
                                 // is parenthesised at equal precedence); functions print √( ), log₁₀( ), sin( ), cos( ), arcsin( ), max( ), min( ); pow prints a superscript (² ³ ⁴ ...)
```
In `'num'` mode a negative substituted value is wrapped in parentheses; a variable is replaced by `valueText + ' ' + unit` (the caller builds that text).

### E.2 `format.js` (add, keep the others)
`formatSig(v, sig = 3, lang = 'en', { signed = false } = {})`: like `formatSci` but trailing zeros of the fractional part are removed (`10` not `10,0`; `3,36`; `0,04`), `1,68 × 10⁻⁸` for small or large values (reuse the exponent rule of `formatSci`), uses the U+2212 minus, a `+` when `signed` and positive. `format-sig.test.mjs`: at least 12 cases in both languages (zero, 10, 3.36, 0.04, 1.68e-8, 4.2e11, -1, signed +1, 6, 22.09 with 3 digits, 100 with 3 digits, 0.0399999999 with 3 digits).

### E.3 `formula.js`
```js
resolveFormula(formula, state, results = {}, overrides = {})   // -> { values: {name: number|null}, result: number|null, applies: boolean, missing: string[] }
                                               // overrides: { varName: number } replaces that variable's value (any source) - used by the formula explorer
resolveAll(formulas, state, overrides = {})    // -> { [formulaId]: resolved } in order, feeding each result to the `result` sources of the next ones
formatFormula(formula, resolved, lang)         // -> { symbolic, substituted, resultText, legend: [{sym, label, valueText, unit, source: 'fact'|'control'|'calc'}] }
```
`state` is the object `handle.state()` returns (controls only are read). `resolveFormula` walks `vars` in order exactly like `Formula.run` in Lean (`choice`: evaluate the case of `state[key]`; unknown option gives `null`). `formatFormula.symbolic` is `resultSym + ' = ' + printExpr(expr, sym)`, `substituted` is `resultSym + ' = ' + printExpr(expr, num)` with hidden variables replaced transitively (a visible variable whose source is `choice` shows the chosen helper's value), `resultText` is `formatSig(result, digits, lang, {signed}) + ' ' + resultUnit`. Target output for dong-dien at the defaults (vi): symbolic `R = ρ · l / S`, substituted `R = 1,68 × 10⁻⁸ Ω·m × 10 m / 5 × 10⁻⁸ m²`, result `3,36 Ω`. (Note: the area is `0,05 mm² = 5 × 10⁻⁸ m²`; the sample in the owner's message had a typo.)

### E.4 `guide.js` (UI behaviour; the HTML is rendered at build time, section G)
State machine per step: `todo` → `current` (first step not done) → `predicted` (after "Chốt dự đoán") → `done`.
1. The prediction block (if any) is shown first. Choices are native radios in a `fieldset` with a `legend` (the question); the button "Chốt dự đoán" is disabled until one is selected (arrow keys only move the selection; Enter or the button commits). After commit the choices are disabled and the reader's pick is stored.
2. The goal is **armed** at commit: if the goal is already true at that moment, show the note "Mô hình đang ở đúng trạng thái này; hãy đổi sang giá trị khác rồi quay lại" and arm only after the goal has been false once. With no prediction, the goal is armed from the moment the step becomes current.
3. While armed, `handle.onChange` re-evaluates the goal (throttled to one evaluation per animation frame; for `timed` steps also once per 250 ms from a timer while the page is visible). On true: mark `done` (latched: leaving the state does not undo it), reveal the `why` panel, say whether the prediction matched ("Dự đoán của bạn đúng." / "Dự đoán chưa khớp, và đó là chỗ đáng học." plus "Đáp án: ..."), announce "Bước N hoàn thành" in the polite live region, play `ctx.sound.success` only when the sound toggle is on and motion is not reduced, advance the current step. Steps may also be opened manually (any order): an opened step that is not current is evaluated the same way.
4. Buttons per step: "Gợi ý" (appears after 20 s or after one wrong prediction, shows `hint`), "Cho tôi xem" (appears 45 s after the step became current; calls `handle.set` for each witness entry, then the normal goal evaluation marks the step done with `assisted: true`; the why panel says "Bạn đã dùng 'Cho tôi xem'"). "Làm lại các bước" in the card footer clears the lesson's progress after a `confirm`-style inline two-click button (no `window.confirm`).
5. Completion: header becomes "Bạn đã xong phần khám phá" and a button "Đánh dấu đã học" that clicks `#mark-done` when it is not pressed (reuses `course.js`), plus the existing next-lesson link.
6. **Persistence** in `localStorage` key `kn-guide`: `{ "v": 1, "lessons": { "<slug>": { "s1": { "pick": 1, "ok": true, "done": true, "assisted": false, "t": 1734300000 } } } }`. Reads are wrapped in try/catch, unknown versions are ignored (start empty), at most 200 lessons kept (drop the oldest by `t`). Never stores free text. A reload restores states and shows the why panels of done steps.
7. **No scene** (`handle === null`, WebGL missing or scene failure): the card still renders; each step shows its instruction and predict block, and instead of a goal an "Tôi đã thử" button marks the step done. The formula panel works at the default state. A line explains why ("Hình 3D không chạy trên thiết bị này").
8. **Accessibility**: steps are an `<ol>`; each step header is a `<button aria-expanded aria-controls>` inside an `h3`; the current step has `aria-current="step"`; done steps carry a visually hidden "Đã xong"; the live region is `role="status" aria-live="polite"` and receives one message per event (never per slider tick); all controls reachable by Tab in reading order, focus moves to the why panel heading (`tabindex="-1"`) on success only when the reader used the keyboard; targets ≥ 44 px (Goozz default); text contrast from tokens only; the `gz-motion-pop` class is added only when `!matchMedia('(prefers-reduced-motion: reduce)').matches`; no auto-scrolling when reduced motion is on, smooth scroll otherwise.
9. No-JS: the server HTML shows every step expanded with instruction, choices as a plain list (correct one not marked) and `why` inside the step. Because `why` would spoil the prediction when JS runs, CSS hides `.guide__why` by default and a `<noscript><style>.guide__why{display:block!important}</style></noscript>` in the guide block reveals it without JS.

### E.5 `learn.js` (entry used by `lesson.js`)
```js
export function initLearn(page, handle)                 // = initFormulas + initGuide; page: the parsed #lesson-data; handle: scene handle or null
export function initFormulas(page, handle, root = document)   // panel only (the lab page of SOW 00d uses this one)
export function initGuide(page, handle, root = document)
```
Builds the formula engine (updates the panel on every `handle.onChange` where a control key changed, throttled to one frame; announces the result to the panel's polite live region at most once per 800 ms after the last change), builds the guide, wires `STAGE_TOOLS` links, and exposes `window.knLearn = { steps(), formulas(), formula(id) }` (read-only snapshots used by `check.mjs`; never mutate page state from it). `lesson.js` becomes:
```js
const handle = await runScene(canvas, url, page);   // handle or null
initLearn(page, handle);
```

## F. Runner API (`scene-runner.js`) and scene retrofit

`runScene` resolves to a **handle** (or `null` when the scene falls back) once mounted:
```js
handle = {
  keys,                      // the declared keys (page.state)
  state(),                   // frozen snapshot { key: number|string } of every key currently set
  get(key),                  // value or undefined
  set(key, value),           // control keys only; validates (slider: clamp to [lo,hi] and round to the step; choice: must be an option); runs the scene's own onInput/onChange and updates the control UI; returns true when applied
  reset(),                   // every control back to its init
  onChange(cb),              // cb(snapshot, changedKeys) after each frame in which a value changed, and synchronously after set(); returns an unsubscribe function
  ready,                     // Promise resolved after the first rendered frame
};
canvas.knScene = handle;     // debug and test hook
```
Scene-side API:
- `ctx.ui.slider({ key, label, min, max, step, value, unit, digits, onInput })` and `ctx.ui.buttons({ key, label, options, value, onChange })`: `key` is **required** when the page declares `state`; the runner checks it against the declaration (same kind, same min, max, step, same options in the same order, same initial value) and throws (the scene falls back and `check.mjs` fails on the console error). The returned object gains `set(v)` that updates the UI **and** calls the handler (today `set` only updates the UI).
- `ctx.expose(key, { live } = {})` returns `{ set(v) }` where `v` is a finite number, a boolean (stored as 1 or 0) or `null` (key absent). The key must be declared as `number` or `flag`. Setting the same value again is free. `live` is ignored (reserved).
- After the first frame the runner verifies that every declared **non-optional** key has been registered or set; if not it logs `console.error('[scene] key never set: ' + key)`.
- Values written every frame (for example `heat`) are allowed; notifications are batched per frame; consumers throttle.
- Readouts host: the runner now locates its DOM hosts by `data-role` inside the nearest `[data-lab]` ancestor (`canvas`, `controls`, `readouts`, `labels`, `fallback`) instead of `.stage` class names, so SOW 00d and 00e can rearrange the layout. `ctx.ui.readout` appends to `[data-role=readouts]` (create it inside `[data-role=controls]` when the page has none). Keep `live: true` readouts throttled: update `aria-live` text at most once per second.
- **Camera auto-fit** (audit #1): `ctx.fit(objectOrBox, { margin = 0.12, keepDirection = true })` moves the camera along its current direction so the bounding box fills the frame minus the margin; the runner calls it once after mount on `scene` when the scene did not call `ctx.fit` or set `camera.position` itself, and again on resize (debounced). Scenes that place the camera themselves keep it (that is what today's 14 do): review each of the 14 and either remove the manual camera in favour of `ctx.fit(group)` or add `ctx.fit` after it, then look at the screenshots. Content must fill about 70 percent of the shorter canvas side.
- **Label de-overlap** (audit #4): after projection, labels are sorted by y and nudged down by 22 px (at most 3 times) when their boxes overlap; labels stay inside the frame horizontally (clamp using their measured width).
- **Keyboard orbit** (audit #17): `ctx.orbit()` sets `canvas.tabIndex = 0`, `canvas.setAttribute('aria-roledescription', ...)` is not needed (keep `role="img"`); call `controls.listenToKeyEvents(canvas)`; add a `:focus-visible` ring through `learn.css`.
- The runner keeps working when `page.state` is empty (stubs, lessons not yet retrofitted): keys are then optional and the handle exposes `keys: []`.

**Retrofit of the 14 scenes** (section K gives the exact keys): add `key` to each control, `ctx.expose(...)` for the listed readouts, keep every existing behaviour, then verify with `check.mjs --only <slug>` and a screenshot per scene. Control labels are shortened while you are there: at most 28 characters, no parentheses, unit only in the `unit` field (audit #11); scene `labels` keys stay, only text changes (both languages).

## G. Page data, HTML and CSS

### G.1 Page JSON (`#lesson-data`)
Extend `common.dataJson`: `state` (declaration), `formulas` (with Lean's `leanDefault`), `guide: [{ id, goal, witness, timed, correct }]` (`correct` = index of the ok choice or `-1`), `ui: { learn: <strings for JS> }`. The existing keys (`lang`, `labels`, `data`, `facts`) stay. Keep the script-safe escaping. The JSON is the same shape for the lab page of SOW 00d.

### G.2 Server-rendered blocks (`scripts/lib/learn.mjs`, the hook `lessonSlots`)
`lesson.html` gets, between the head and the lesson sections (exact spot: a wrapper `<div class="lab" data-lab>` around the stage figure, `LESSON_TOP`, the guide and the formulas; the stage figure keeps its controls; the sections below are unchanged):
```html
<section class="guide gz-card" id="kham-pha" aria-labelledby="h-kham-pha" data-guide>...</section>
<section class="formulas gz-card" id="cong-thuc" aria-labelledby="h-cong-thuc" data-formulas>...</section>
```
Both are omitted when the lesson has no `guide` / `formulas`. The "In this lesson" TOC (`tocHtml` in render) gains `Khám phá` (`#kham-pha`) and `Công thức` (`#cong-thuc`) entries after the 3D view when present, in both templates (sidebar and dialog).

Guide markup per step (vi shown; all strings through `ui.learn.*`):
```html
<li class="guide__step" id="step-s1" data-step="s1" data-state="todo">
  <h3 class="guide__title"><button type="button" aria-expanded="false" aria-controls="step-s1-body"><span class="guide__no">1</span><span>Gấp đôi lực kéo</span><span class="gz-sr-only"> (chưa làm)</span></button></h3>
  <div class="guide__body" id="step-s1-body">
    <p class="guide__instr">Đặt F = 20 N ...</p>
    <fieldset class="guide__predict"><legend>Lực tăng từ 10 N lên 20 N ...</legend>
      <label class="gz-radio"><input type="radio" name="p-s1" value="0"> Không đổi</label> ...
      <button type="button" class="gz-button gz-button--primary gz-button--sm" data-act="lock" disabled>Chốt dự đoán</button></fieldset>
    <p class="guide__wait" role="status"></p>
    <div class="guide__why" tabindex="-1"><h4>Vì sao</h4><p>...</p></div>
  </div></li>
```
Use the real Goozz markup for `gz-radio`, `gz-progress`, `gz-badge`, `gz-button` (read `web/static/vendor/goozz/goozz.css` for the exact structure; do not invent classes). Progress: `gz-progress` with `role="progressbar"` and text "2/4 bước". The correct answer is **not** marked in the HTML. `{q:}` and `{r:}` markers in `why`, `hint` and `Predict.q` are substituted by `common.inline` at build time (`{r:f-id}` becomes `formatSig(step.results[f-id], formula.digits, lang, {signed}) + ' ' + formula.resultUnit`).

Formula markup per formula:
```html
<article class="formula" data-formula="f-dien-tro">
  <h3>Điện trở của dây dẫn</h3>
  <p class="formula__sym">R = ρ · l / S</p>
  <p class="formula__num">R = 1,68 × 10⁻⁸ Ω·m × 10 m / 5 × 10⁻⁸ m²</p>
  <p class="formula__res">= <strong>3,36 Ω</strong></p>
  <p class="formula__note" hidden></p>
  <details class="formula__vars"><summary>Trong đó</summary><dl><dt>ρ</dt><dd>điện trở suất, 1,68 × 10⁻⁸ Ω·m (dữ liệu bài học)</dd> ...</dl></details>
  <p class="gz-sr-only" role="status" aria-live="polite"></p>
</article>
```
The default-state text is produced at build time by the **same** `formula.js` (imported in Node), so first paint equals what JS computes; JS only updates it. Values in the substituted line that came from a control get a subtle token-coloured underline and, on hover or focus of the legend entry, the matching slider is highlighted (`data-key` match). When `appliesWhen` is false the article gets `data-applies="false"`, the numbers are greyed (`opacity` through a token, never below AA contrast: use the muted text token) and the note (`whenNote`) is shown.

### G.3 `learn.css` (only tokens, no hex)
Classes `.guide`, `.guide__*`, `.formulas`, `.formula*`, the focus ring for the canvas and the `@media (prefers-reduced-motion: reduce)` block for the new components. It contains **no layout rule for `.lab`, `.stage` or the controls** (those live in `style.css`, owned by SOW 00e); the guide and formulas are plain full-width cards that stack under the stage, with `columns: 2` at container width >= 60rem (guide left, formulas right) as the only placement rule. `learn.css` is linked from `HEAD_EXTRA` of the lesson page (and loaded by 00d's lab page).

### G.4 UI strings (`lib/learn.mjs` exports `ui`; vi given, write en as faithful translation)
`learn.guideTitle` Khám phá có hướng dẫn · `guideIntro` Đoán trước, thử trên mô hình, rồi xem vì sao. · `stepCount` {n}/{total} bước · `predictLabel` Dự đoán của bạn · `lock` Chốt dự đoán · `tryNow` Bây giờ hãy thử trên mô hình · `waiting` Đang chờ bạn thử · `alreadySet` Mô hình đang ở đúng trạng thái này; hãy đổi sang giá trị khác rồi quay lại. · `whyTitle` Vì sao · `predRight` Dự đoán của bạn đúng. · `predWrong` Dự đoán chưa khớp, và đó là chỗ đáng học. · `answerWas` Đáp án: {a} · `hint` Gợi ý · `showMe` Cho tôi xem · `assisted` Bạn đã dùng "Cho tôi xem". · `restart` Làm lại các bước · `restartSure` Bấm lần nữa để xóa tiến độ · `allDone` Bạn đã xong phần khám phá. · `markDone` Đánh dấu đã học · `manual` Tôi đã thử · `noScene` Hình 3D không chạy trên thiết bị này; các bước dưới đây vẫn đọc được. · `stepDone` Bước {n} hoàn thành · `srDone` (đã xong) · `srTodo` (chưa làm) · `formulasTitle` Công thức trực tiếp · `formulasIntro` Con số thay đổi cùng các thanh điều khiển. · `legend` Trong đó · `fromFact` dữ liệu bài học · `fromControl` thanh điều khiển · `fromCalc` tính từ các đại lượng trên · `notApplies` Công thức này không áp dụng ở trạng thái hiện tại.

## H. `check.mjs` additions (`lib/learn.mjs` `checkPage`, hooked as in 0.2)
For every written lesson page, both languages, desktop and the reduced-motion mobile profile:
1. If the lesson has `guide`: `#kham-pha` exists with the right number of `li.guide__step`; the correct choice is not marked in the HTML (no `data-correct`, no `checked`); every radio has a label; `canvas.knScene` exists when the scene is `ready`.
2. **Goal discipline**: in the page, for each step import `/assets/js/goal.js`, parse the goal, assert it is **false** in the initial state (`handle.state()` after `ready`). Then apply the witness with `handle.set` (a step that is `timed` waits up to 15 s; with reduced motion the readouts are drawn at t = 2 s, so a timed goal must hold at t = 2 s: check this in the reduced-motion profile) and assert the goal is **true**. Then `handle.reset()`.
3. **UI flow** on the first step that has a prediction: select a wrong choice, lock it, apply the witness, the step shows `data-state="done"` and the why panel is visible and contains the "Dự đoán chưa khớp" text; reload the page; the step is still done (persistence); `localStorage.kn-guide` is valid JSON with `v: 1`. Clear storage afterwards.
4. **Formula panel**: the SSR text of every formula equals what `window.knLearn.formula(id)` returns at the default state; after applying each step's witness the panel result text equals `formatSig(step.results[id])` and for formulas with `sceneKey` the scene value (`handle.get(sceneKey)`) agrees with the formula result within `max(1e-6 relative, sceneTolPct percent)` at the default state and at every witness (skip when `appliesWhen` is false or the scene value is absent).
5. Page text contains none of: `sgk`, `sách giáo khoa`, `textbook` (the coordinator's global rule already covers it; keep one test on the guide text), no emoji in the guide.
6. Zero console errors and warnings of the `[scene]` family; `key never set` counts as an error.
7. Guide and formula components in dark (Lantern) mode: assert the computed contrast of `.guide__why` text and `.formula__num` against their background ≥ 4.5 using the same helper the existing contrast check uses.
Report `N pages` as before; the new checks are per page, they do not add pages.

## I. Tests (`npm test`)
- `expr.test.mjs`: evaluator vectors for each operator and each domain error; precedence and parenthesisation of `printExpr` (at least 20 cases: `a - (b - c)`, `a / (b * c)`, `-(a + b)`, `x^2` superscripts); the `_selftest` cases from `build/knowledge.json` (JS result equals Lean result within `1e-9` relative).
- `goal.test.mjs`: section C.
- `formula-agreement.test.mjs`: for every lesson with formulas, using only `build/knowledge.json`: (1) every `fact` source's embedded `value` equals the fact's quantity times `10^e10`; (2) JS result at the default state equals `leanDefault` within `1e-9` relative; (3) every `leanExamples[i]` replayed in JS; (4) every `step.results[fid]` replayed in JS; (5) `expectFact` and `examples.expect` rounding; (6) no formula references a variable that is undefined in JS (`missing` empty); (7) the number of `_selftest` operators covered includes all 15.
- `guide.test.mjs`: for every lesson with a guide: `parseGoal` and `checkGoal` accept every goal; when all goal keys are known offline (controls plus the `sceneKey` readouts of formulas, evaluated through `resolveFormula`), the goal is `false` at the default state and `true` at the witness (strict evaluation); steps with unknown offline keys are listed as "browser only" in the test output (the browser check of section H covers them); witness values valid; ids unique; `{r:}` markers resolve.
- `format-sig.test.mjs`: section E.2.

## J. Authoring rules for guided steps and formulas (binding for the 14 retrofits and for every later lesson; the lesson SOWs refer to this section)
1. **3 to 5 steps**. Step 1 is the easiest and the most visible effect; the last step is the one that corrects a confusion listed in `confusions`. Every step teaches one idea that the `core` list states.
2. **Predict first**: at least half of the steps (and always at least one) carry a prediction with 2 to 4 choices, exactly one correct, plausible wrong answers that mirror real misconceptions (never silly ones). Phrase the question with the numbers to be changed, never with the result. Numbers in the question or choices that are derived (ratios) must be present in a formula `examples` entry or come from `{r:}`/`{q:}`.
3. **Goals are about the scene state, not about clicks**: use control keys (and a readout key when the result matters, such as `tir = 1`). A goal must be false at the default state and reachable through the controls only. Prefer exact grid values for sliders (`F = 20`) and thresholds for readouts (`heat >= 4`); a time-dependent goal is `timed` and must already hold at t = 2 s (reduced motion).
4. **Why**: state the reason (cause), then the numbers, with at least one `{q:...}` or `{r:...}` marker whenever the scene shows a number; one to three sentences; no exam phrasing; mention the confusion it clears when it applies.
5. **Instruction**: one sentence with the exact settings ("Đặt F = 20 N, giữ m = 2 kg"). Controls are named exactly as their labels.
6. **Hint**: optional, one sentence that narrows the search without giving the setting.
7. **Formulas** only for quantities the scene computes or shows; 1 to 3 per lesson; every constant is a fact; every control used in a formula is a slider or choice key of the scene; the displayed unit is SI unless the fact already uses another unit (`°`, `mol/L`); state approximations in `note` (never claim exactness the scene does not have); one `sceneKey` per formula whenever the scene shows the same quantity.
8. **Tone**: adult, calm, concrete; no praise adjectives ("tuyệt vời"), no exclamation marks, no emoji, no mention of textbooks or grades; vi first with textbook terminology, en a faithful translation (same numbers, same markers); decimal comma in vi comes from the formatter, never typed inside Lean strings except in prose where `{q:}` is not used.
9. **Accessibility of content**: step titles and instructions make sense without seeing the canvas (say what changes: "bóng đèn sáng yếu đi").

## K. Retrofit of the 14 lessons (exact content)

For each lesson: **State** = `scene.state` entries (control keys and exposed readouts; option values are exactly those the scene uses today), **Formulas**, **Steps**. Vietnamese texts are binding (copy; fix only typos and report them); write the English side yourself. `g` below means a goal; `w` a witness; all steps' `why` use the marker syntax of the build. Facts already exist (no new facts): `rho-ag rho-cu rho-au rho-al rho-fe` and `n-khong-khi n-nuoc n-thuy-tinh n-kim-cuong` are the generated dataset facts. Only the listed keys are declared (do not declare more).

Reference implementation, dong-dien (write the others in the same style). In `DongDienVaDienTro.lean`:
```lean
open Knowledge.Expr in
def fDienTro : Formula := {
  id := "f-dien-tro", title := ⟨"Điện trở của dây dẫn", "Resistance of a wire"⟩
  resultSym := "R", resultLabel := ⟨"điện trở", "resistance"⟩, resultUnit := "Ω"
  expr := v "rho" * v "l" / v "S"
  vars := FVar.pick "rho" "ρ" ⟨"điện trở suất", "resistivity"⟩ "Ω·m" "mat"
            [("ag","rho-ag"),("cu","rho-cu"),("au","rho-au"),("al","rho-al"),("fe","rho-fe")] ++ [
    FVar.fact "L0" "l₀" ⟨"", ""⟩ "m" "dt-day-dai" (hidden := true),
    { name := "len", sym := "k", label := ⟨"", ""⟩, unit := "", src := .state "len", hidden := true },
    { name := "l", sym := "l", label := ⟨"chiều dài dây", "wire length"⟩, unit := "m", src := .calc (v "len" * v "L0") },
    FVar.fact "S0" "S₀" ⟨"", ""⟩ "mm²" "dt-day-tiet-dien" (hidden := true),
    { name := "area", sym := "k", label := ⟨"", ""⟩, unit := "", src := .state "area", hidden := true },
    { name := "S", sym := "S", label := ⟨"tiết diện", "cross-section"⟩, unit := "m²",
      src := .calc (v "area" * v "S0" * .num 1 (-6)) } ]
  sceneKey := some "R"
  examples := [{ set := [("len", .n 2)], expect := ⟨672, -2, "Ω"⟩ }]
}
```
(`FVar.fact "S0" ...` has unit `mm²` and `exp10 = 0`: its unit equals the fact's unit, so L-UNIT passes; the conversion to m² is the `1 × 10⁻⁶` in the `calc`, allowed by L-MAGIC.)

### K1. `chuyen-dong-va-luc` (scene `chuyen-dong-va-luc.js`)
State: slider `F` "Lực kéo F" N 0..20 step 1 init 10 · slider `m` "Khối lượng m" kg 1..10 step 1 init 2 · choice `fric` "Ma sát" options `none`,`some` init `none` · number `fr` (N), `fnet` (N), `a` (m/s²), all set in `rebuild()` from the `cart` result.
Formulas:
- `f-ma-sat` "Lực ma sát trượt": `Fms = μ · m · g`; vars `mu0` fact `cd-hsms` (unit "", hidden), `mu` choice `fric` (`none` → `.num 0`, `some` → `v "mu0"`) sym μ label "hệ số ma sát", `m` state `m` kg, `g` fact `luc-g` m/s²; result N, digits 3; `sceneKey := some "fr"`.
- `f-gia-toc` "Gia tốc của xe": `a = max(0, F − Fms) / m`; vars `F` state `F` N, `Fms` result `f-ma-sat` (sym `Fms`, label "lực ma sát"), `m` state `m` kg; result m/s², digits 3; `sceneKey := some "a"`; `note` "Xe chỉ chuyển động khi lực kéo lớn hơn lực ma sát trượt tối đa."
Steps:
- **s1** title "Gấp đôi lực kéo" · instr "Đặt F = 20 N, giữ m = 2 kg, tắt ma sát, rồi xem gia tốc." · predict "Lực kéo tăng từ 10 N lên 20 N, khối lượng giữ nguyên. Gia tốc của xe sẽ…" choices: "Không đổi" / "Tăng gấp đôi" ✓ / "Tăng gấp bốn" · g `F = 20 && m = 2 && fric = 'none'` · w F 20, m 2, fric none · why "Gia tốc a = F / m = {r:f-gia-toc} (lúc đầu, với F = 10 N, là một nửa giá trị này). Lực tăng gấp đôi thì gia tốc tăng gấp đôi: gia tốc tỉ lệ thuận với lực."
- **s2** "Gấp đôi khối lượng" · "Đặt F = 10 N, m = 4 kg, ma sát tắt." · predict "Khối lượng tăng từ 2 kg lên 4 kg, lực kéo giữ nguyên 10 N. Gia tốc sẽ…" "Giảm một nửa" ✓ / "Không đổi" / "Tăng gấp đôi" · g `F = 10 && m = 4 && fric = 'none'` · w F 10, m 4, fric none · why "a = F / m = {r:f-gia-toc}: vật nặng gấp đôi, với cùng một lực, chỉ tăng tốc bằng một nửa. Khối lượng đo mức độ 'khó thay đổi vận tốc' của vật."
- **s3** "Bật ma sát" · "Bật ma sát, đặt m = 2 kg và kéo F = 3 N." · predict "Ma sát trượt tối đa lên xe 2 kg là {r:f-ma-sat}. Kéo bằng 3 N thì xe…" "Chạy chậm dần đều" / "Đứng yên" ✓ / "Chạy lùi" · g `fric = 'some' && m = 2 && F = 3 && a = 0` · w fric some, m 2, F 3 · why "Lực ma sát tối đa μ·m·g = {r:f-ma-sat} lớn hơn lực kéo 3 N, nên hợp lực bằng 0 và a = 0. Lực kéo phải thắng ma sát thì vật mới chuyển động." · hint "So lực kéo với lực ma sát tối đa."
- **s4** "Vừa đủ để chạy" · "Có ma sát, m = 5 kg. Tăng F từng nấc 1 N cho tới khi xe bắt đầu chạy." · predict "Lực kéo nguyên (N) nhỏ nhất để xe 5 kg bắt đầu chạy là…" "5 N" / "8 N" / "10 N" ✓ / "20 N" · g `fric = 'some' && m = 5 && F <= 10 && a > 0` · w fric some, m 5, F 10 · why "Ma sát tối đa là {r:f-ma-sat}. F = 10 N chỉ vượt hơn 9,8 N một chút, nên a = (10 − 9,8) / 5 = {r:f-gia-toc}: xe nhích đi rất chậm." (the formula `f-ma-sat` result at this witness is 9.8 N.)

### K2. `nang-luong` (scene `nang-luong.js`)
State: slider `amp` "Biên độ" ° 15..80 step 5 init 60 · choice `fric` "Ma sát không khí" `none`,`some` init `none` · number `period` (s, `optional := true`, from the measured period in `rebuild`), `E0` (J, `sim.E0`, in `rebuild`), `heat` (J, `s.Q`, every frame), `etot` (J, `s.Ep + s.Ek + s.Q`, every frame).
Formulas:
- `f-chu-ki` "Chu kì con lắc đơn (góc nhỏ)": `T = 2π √(L / g)`: expr `2 * Expr.pi * sqrt (L / g)` (`.sqrt`), vars `L` fact `nl-con-lac-dai` m, `g` fact `luc-g` m/s²; result s; `sceneKey := some "period"`, `sceneTolPct := 14`; `note` "Chỉ chính xác với biên độ nhỏ; biên độ lớn làm chu kì thật dài hơn một chút (ô Chu kì của mô hình đo trực tiếp)."
- `f-nang-luong` "Năng lượng ban đầu": `E₀ = m · g · L · (1 − cos θ)`; vars `m` fact `nl-con-lac-khoi-luong` kg, `g`, `L`, `theta` state `amp` °; result J; `sceneKey := some "E0"`; examples `[amp 60 → 147 × 10⁻¹ J, amp 80 → 243 × 10⁻¹ J]` (the sim gives 14.70 and 24.29: use `⟨147,-1,"J"⟩` and `⟨243,-1,"J"⟩`, rounding half-unit tolerance applies).
Steps:
- **s1** "Biên độ nhỏ" · "Tắt ma sát, hạ biên độ xuống 15° và đọc ô Chu kì." · predict "Biên độ giảm từ 60° xuống 15°. Chu kì dao động sẽ…" "Giảm còn khoảng một nửa" / "Hầu như không đổi (chỉ chênh vài phần trăm)" ✓ / "Tăng gấp đôi" · g `amp = 15 && fric = 'none'` · w amp 15, fric none · why "Công thức T = 2π√(L/g) = {r:f-chu-ki} không chứa biên độ; mô hình đo ra chỉ chênh vài phần trăm so với giá trị này. Chu kì do chiều dài và gia tốc rơi tự do quyết định, không do độ lệch ban đầu (khi góc nhỏ)."
- **s2** "Kéo xa hơn" · "Tắt ma sát, đặt biên độ 80°." · predict "Biên độ tăng từ 60° lên 80°. Năng lượng ban đầu E₀ sẽ…" "Tăng tỉ lệ với góc, khoảng 1,3 lần" / "Tăng nhiều hơn tỉ lệ với góc, khoảng 1,65 lần" ✓ / "Không đổi" · g `amp = 80 && fric = 'none'` · w amp 80, fric none · why "E₀ = m·g·L·(1 − cos θ) = {r:f-nang-luong}. Độ cao của vật phụ thuộc cos θ chứ không tỉ lệ với góc, nên khi góc lớn, thêm một chút góc thêm nhiều năng lượng."
- **s3** "Ma sát biến cơ năng thành nhiệt" · "Bật ma sát (biên độ 60°) và chờ vài giây; nhìn cột nhiệt và ô Tổng." · predict "Có lực cản không khí, con lắc dao động tắt dần. Phần cơ năng mất đi…" "Biến mất hoàn toàn" / "Biến thành nhiệt, tổng năng lượng không đổi" ✓ / "Trở lại thành thế năng ở lần sau" · g `fric = 'some' && amp = 60 && heat >= 4` · w fric some, amp 60 · timed true · why "Tổng thế năng, động năng và nhiệt vẫn bằng E₀ = {r:f-nang-luong}: lực cản không làm mất năng lượng mà chuyển nó thành nhiệt." 
- **s4** "Không ma sát: tổng không đổi" · "Tắt ma sát, đặt biên độ 30° và so cột thế năng với cột động năng." · predict "Khi con lắc đi xuống điểm thấp nhất, tổng thế năng và động năng…" "Giảm dần" / "Không đổi" ✓ · g `fric = 'none' && amp = 30` · w fric none, amp 30 · why "Tổng luôn bằng E₀ = {r:f-nang-luong} ở biên độ 30°: thế năng giảm bao nhiêu thì động năng tăng bấy nhiêu (bảo toàn cơ năng khi không có ma sát)."

### K3. `dong-dien-va-dien-tro` (scene `dong-dien-va-dien-tro.js`)
State: choice `mat` "Vật liệu dây" `ag,cu,au,al,fe` init `cu` · slider `u` "Hiệu điện thế U" V 0..12 step 1 init 6 · slider `len` "Chiều dài dây" × 1..4 step 1 init 1 · slider `area` "Tiết diện dây" × 1..4 step 1 init 1 · number `R` (Ω), `I` (A), `P` (W) written in `recalc()`.
Formulas: `f-dien-tro` (reference above), `f-om` "Định luật Ôm": `I = U / R`, vars `U` state `u` V, `R` result `f-dien-tro` (label "điện trở", unit Ω), result A, `sceneKey I`; `f-cong-suat` "Công suất": `P = U · I`, vars `U`, `I` result `f-om`, result W, `sceneKey P`.
Steps:
- **s1** "Dây dài gấp đôi" · "Chọn đồng, đặt chiều dài ×2, giữ tiết diện ×1." · predict "Dây dài gấp đôi, cùng vật liệu, cùng tiết diện. Điện trở của dây…" "Giảm một nửa" / "Không đổi" / "Tăng gấp đôi" ✓ · g `mat = 'cu' && len = 2 && area = 1` · w mat cu, len 2, area 1 · why "R = ρ·l / S = {r:f-dien-tro}: l tăng gấp đôi nên R tăng gấp đôi. Electron phải đi qua đoạn đường dài hơn."
- **s2** "Dây dày gấp đôi" · "Chọn đồng, chiều dài ×1, tiết diện ×2." · predict "Dây dày gấp đôi (tiết diện gấp đôi). Điện trở…" "Giảm một nửa" ✓ / "Không đổi" / "Tăng gấp đôi" · g `mat = 'cu' && len = 1 && area = 2` · w mat cu, len 1, area 2 · why "S gấp đôi nên R = {r:f-dien-tro}, bằng một nửa: dây dày cho nhiều electron đi qua cùng lúc."
- **s3** "Vàng có dẫn điện không?" · "Chọn vàng, giữ kích thước ×1 và U = 6 V." · predict "Dây vàng cùng kích thước dây đồng. So với đồng, điện trở của nó…" "Vô cùng lớn vì vàng là chất trơ" / "Lớn hơn đồng khoảng 1,5 lần" ✓ / "Nhỏ hơn đồng" · g `mat = 'au' && len = 1 && area = 1 && u = 6` · w mat au, len 1, area 1, u 6 · why "Vàng có ρ = {q:rho-au}, đồng có {q:rho-cu}, nên R = {r:f-dien-tro}, chỉ lớn hơn đồng khoảng 1,45 lần. 'Trơ' nghĩa là khó phản ứng hóa học, không phải không dẫn điện."
- **s4** "Sắt dẫn kém hơn nhiều" · "Chọn sắt, giữ kích thước ×1." · predict "Dây sắt cùng kích thước dây đồng. Điện trở của nó lớn hơn đồng khoảng…" "1,2 lần" / "6 lần" ✓ / "100 lần" · g `mat = 'fe' && len = 1 && area = 1` · w mat fe, len 1, area 1 · why "ρ của sắt là {q:rho-fe}, nên R = {r:f-dien-tro}; với U = 6 V cường độ chỉ còn I = {r:f-om}."
- **s5** "Công suất theo U²" · "Chọn đồng, kích thước ×1, đặt U = 12 V." · predict "Tăng hiệu điện thế từ 6 V lên 12 V trên cùng dây đồng. Công suất tỏa nhiệt P…" "Gấp đôi" / "Gấp bốn" ✓ / "Không đổi" · g `mat = 'cu' && len = 1 && area = 1 && u = 12` · w mat cu, len 1, area 1, u 12 · why "I = U / R cũng tăng gấp đôi và P = U·I = {r:f-cong-suat}, gấp bốn lúc 6 V: công suất tỉ lệ với U²."

### K4. `kim-loai-dan-dien-va-chat-tro` (scene `kim-loai-dan-dien-va-chat-tro.js`)
State: choice `mat` "Chất" `ag,cu,au,al,fe,ar` init `au` · slider `volt` "Hiệu điện thế U" V 0..10 step 1 init 5 · number `rho` (Ω·m, `optional := true`, absent for `ar`), `drift` (relative drift speed in units where copper at 1 V is 1: `driftSpeed({ rho, rhoRef: rho_cu, U: volt })` with `k = 1`; `0` for `ar`).
Formulas: `f-troi` "Tốc độ trôi tương đối của electron": `d = U · ρCu / ρ`; vars `U` state `volt` V, `rhoCu` fact `rho-cu` (hidden), `rho` via `FVar.pick` over `mat` for `ag cu au al fe` and, for `ar`, the case `v "rhoCu"` as a placeholder (never shown: `appliesWhen := some "mat != 'ar'"`, `whenNote` "Khí agon không có electron tự do, nên không có tốc độ trôi."); result unit "" (label "so với đồng ở 1 V"), digits 3, `sceneKey := some "drift"`. Because `pick` builds cases from fact ids only, build this one `choice` by hand (the `ar` case is an `Expr`). `f-ti-so` "Điện trở suất của sắt so với đồng": `r = ρFe / ρCu`, vars facts `rho-fe`, `rho-cu` (Ω·m), result unit "", digits 1, `expectFact := some "kl-sat-gap-dong"`.
Steps:
- **s1** "Kim loại nào tốt nhất?" · "Chọn bạc và so ô Điện trở suất với các kim loại khác." · predict "Trong năm kim loại (bạc, đồng, vàng, nhôm, sắt), kim loại dẫn điện tốt nhất là…" "Vàng" / "Đồng" / "Bạc" ✓ / "Sắt" · g `mat = 'ag'` · w mat ag · why "Bạc có điện trở suất thấp nhất, {q:rho-ag}, thấp hơn đồng ({q:rho-cu}). Đồng đứng thứ hai nhưng rẻ hơn nhiều nên được dùng làm dây điện."
- **s2** "Vàng có electron tự do" · "Chọn vàng và đặt U = 10 V." · predict "Vàng có electron tự do không, và dẫn điện kém đồng nhiều không?" "Không có electron tự do nên không dẫn điện" / "Có electron tự do, dẫn điện kém đồng chút ít" ✓ / "Dẫn điện tốt hơn bạc" · g `mat = 'au' && volt = 10` · w mat au, volt 10 · why "Vàng là kim loại nên có các electron tự do. Với U = 10 V, tốc độ trôi tương đối là {r:f-troi}, còn đồng ở cùng hiệu điện thế là 10: vàng dẫn điện kém đồng chút ít, không phải không dẫn."
- **s3** "Sắt cản electron nhiều" · "Chọn sắt và đặt U = 10 V." · predict "So với đồng, electron trong sắt trôi chậm hơn khoảng…" "1,2 lần" / "6 lần" ✓ / "100 lần" · g `mat = 'fe' && volt = 10` · w mat fe, volt 10 · why "Điện trở suất của sắt gấp đồng {r:f-ti-so} lần (dữ liệu bài học nêu khoảng {q:kl-sat-gap-dong} lần), nên với cùng U electron trôi chậm hơn khoảng ngần ấy lần."  (`{r:f-ti-so}` evaluates at the witness: result 6 with 1 digit.)
- **s4** "Khí trơ không có electron tự do" · "Chọn khí agon." · predict "Agon là một 'khí trơ'. Nó có dẫn điện như kim loại không?" "Có, vì 'trơ' nghĩa là không cản electron" / "Không, vì không có electron tự do" ✓ · g `mat = 'ar'` · w mat ar · why "'Trơ' chỉ nói về phản ứng hóa học. Mỗi electron của agon gắn chặt với nguyên tử của nó, nên không có dòng điện trôi (tốc độ bằng 0). Vàng cũng 'trơ' về hóa học nhưng vẫn dẫn điện rất tốt: hai điều đó không liên quan."

### K5. `anh-sang-khuc-xa` (scene `anh-sang-khuc-xa.js`)
State: choice `med` "Môi trường" `nuoc,thuy-tinh,kim-cuong` init `nuoc` · choice `dir` "Chiều tia sáng" `in,out` init `in` · slider `angle` "Góc tới" ° 0..85 step 1 init 30 · number `r` (°, optional, absent under total reflection), `crit` (°, optional), flag `tir`, number `refl` (%), `v` (m/s).
Formulas (n of air from fact `n-khong-khi`, medium from `FVar.pick ... "med" [("nuoc","n-nuoc"),("thuy-tinh","n-thuy-tinh"),("kim-cuong","n-kim-cuong")]`):
- `f-snell` "Định luật khúc xạ": `θ₂ = arcsin(n₁ · sin θ₁ / n₂)` = `asind (n1 * sind t1 / n2)`; `n1` fact `n-khong-khi`, `n2` pick, `t1` state `angle` °; result °, digits 3; `appliesWhen := some "dir = 'in'"`, `whenNote` "Công thức dùng cho tia đi từ không khí vào môi trường (chọn Vào)."; `sceneKey := some "r"`; `expectFact := none`; example `[med nuoc, angle 30 → 22 °]` is **not** allowed with digits 2 (22.09): use `⟨2209,-2,"°"⟩`.
- `f-gioi-han` "Góc giới hạn": `θc = arcsin(n_kk / n)`; vars `n1` fact `n-khong-khi`, `n2` pick; result °; `appliesWhen := some "dir = 'out'"`; `sceneKey := some "crit"`; `expectFact` none.
- `f-van-toc` "Tốc độ ánh sáng trong môi trường": `v = c / n`; vars `c` fact `kx-van-toc-as` m/s, `n2` pick; result m/s; `sceneKey := some "v"`.
Steps:
- **s1** "Từ không khí vào nước" · "Chọn Nước, chiều Vào, góc tới 45°." · predict "Tia sáng đi từ không khí vào nước. Khi vào nước, nó bị bẻ…" "Ra xa pháp tuyến" / "Lại gần pháp tuyến" ✓ / "Đi thẳng, không bị bẻ" · g `med = 'nuoc' && dir = 'in' && angle = 45` · w med nuoc, dir in, angle 45 · why "θ₂ = arcsin(n₁·sin θ₁ / n₂) = {r:f-snell}, nhỏ hơn 45°: tia bị bẻ lại gần pháp tuyến vì ánh sáng chậm đi trong nước (v = {r:f-van-toc})."
- **s2** "Kim cương bẻ mạnh hơn" · "Chọn Kim cương, chiều Vào, góc tới 45°." · predict "Cùng góc tới 45°, kim cương (n = {q:n-kim-cuong}) bẻ tia sáng…" "Ít hơn nước" / "Mạnh hơn nước" ✓ / "Như nước" · g `med = 'kim-cuong' && dir = 'in' && angle = 45` · w med kim-cuong, dir in, angle 45 · why "θ₂ = {r:f-snell}, nhỏ hơn nhiều so với ở nước: chiết suất càng lớn, tia càng bị bẻ về phía pháp tuyến."
- **s3** "Phản xạ toàn phần" · "Chọn Nước, chiều Ra, tăng góc tới quá góc giới hạn." · predict "Ánh sáng đi từ nước ra không khí với góc tới 60°. Điều gì xảy ra?" "Phần lớn ló ra không khí, bị bẻ xa pháp tuyến" / "Không có tia ló, ánh sáng phản xạ toàn bộ" ✓ / "Ánh sáng bị nước hấp thụ" · g `med = 'nuoc' && dir = 'out' && angle >= 49 && tir = 1` · w med nuoc, dir out, angle 60 · hint "Góc giới hạn hiện ở ô Góc giới hạn." · why "Góc giới hạn θc = arcsin(n_kk / n) = {r:f-gioi-han}. Góc tới lớn hơn θc thì không có góc khúc xạ nào thỏa định luật, nên toàn bộ ánh sáng phản xạ lại (phản xạ toàn phần)."
- **s4** "Vì sao kim cương lấp lánh" · "Chọn Kim cương, chiều Ra, góc tới 30°." · predict "Góc giới hạn của kim cương so với nước (khoảng {q:pxtp-goc-gioi-han})…" "Lớn hơn" / "Nhỏ hơn nhiều" ✓ · g `med = 'kim-cuong' && dir = 'out' && angle >= 25 && tir = 1` · w med kim-cuong, dir out, angle 30 · why "Với kim cương θc = {r:f-gioi-han}, nhỏ hơn nhiều so với nước: nhiều tia bên trong bị phản xạ toàn phần liên tiếp trước khi thoát ra, tạo vẻ lấp lánh."

### K6. `axit-bazo-muoi` (scene `axit-bazo-muoi.js`)
State: slider `a` "Axit HCl thêm vào" mL 0..20 step 0.1 init 0 (use `StateKey.slider ... (e := -1)` with `lo 0 hi 200 step 1 init 0`) · slider `b` "Bazơ NaOH thêm vào" mL same · number `pH`, `H` (mol/L), `V` (mL) written where the scene sets its readouts.
Formulas:
- `f-du` "Nồng độ H⁺ dư": `x = (cA·VA − cB·VB) / V`, vars `cA` fact `ab-nong-do-hcl` mol/L, `cB` fact `ab-nong-do-naoh` mol/L, `V0` fact `ab-the-tich-nuoc` with `exp10 = -3` unit "L" (hidden), `VA` state `a` `exp10 -3` unit "L", `VB` state `b` `exp10 -3` unit "L", `V` calc `V0 + VA + VB` (label "thể tích dung dịch"); result unit "mol/L", `signed := true`, digits 3; `note` "Dương: còn axit dư; âm: còn bazơ dư."
- `f-ph` "Độ pH": `pH = −log₁₀( (x + √(x² + 4 Kw)) / 2 )`; vars `x` result `f-du`, `Kw` fact `ab-tich-so-ion-nuoc` mol²/L²; result unit "" digits 3; `sceneKey := some "pH"`; `note` "Tính cả sự điện li của nước; ở mức bazơ dư lớn, hai dạng viết của công thức cho cùng kết quả (mô hình dùng dạng ổn định số)."
Steps: s1 "Thêm axit vào nước": "Kéo thanh Axit tới 5 mL, giữ Bazơ ở 0." · predict "Nước tinh khiết có pH 7. Thêm 5 mL axit HCl 0,1 mol/L vào 100 mL nước, pH sẽ vào khoảng…" "6" / "2 đến 3" ✓ / "0" · g `a = 5 && b = 0` · w a 5, b 0 · why "Nồng độ H⁺ dư x = {r:f-du}, nên pH = −log₁₀[H⁺] = {r:f-ph}. Vài mL axit đã kéo pH từ 7 xuống hơn 4 đơn vị: thang pH là thang loga, mỗi đơn vị là một hệ số 10."
- **s2** "Trung hòa" · "Đặt Axit = 10 mL và Bazơ = 10 mL." · predict "Trộn lượng axit mạnh và bazơ mạnh bằng nhau (cùng nồng độ). Dung dịch có pH…" "Dưới 7" / "Đúng 7" ✓ / "Trên 7" · g `a >= 5 && near(pH, 7, 0.1)` · w a 10, b 10 · why "Số mol H⁺ bằng số mol OH⁻ nên x = {r:f-du}: chỉ còn nước và muối NaCl, pH = {r:f-ph}. Muối của axit mạnh và bazơ mạnh có tính trung tính."
- **s3** "Dư bazơ" · "Đặt Axit = 0 mL, Bazơ = 5 mL." · predict "Thêm 5 mL bazơ NaOH 0,1 mol/L vào 100 mL nước. pH sẽ vào khoảng…" "11 đến 12" ✓ / "7" / "2" · g `a = 0 && b = 5` · w a 0, b 5 · why "Bây giờ OH⁻ dư: x = {r:f-du} (âm nghĩa là dư bazơ) và pH = {r:f-ph}. Axit và bazơ đối xứng nhau quanh pH 7."
- **s4** "Gần điểm trung hòa" · "Đặt Axit = 10 mL và Bazơ = 9,9 mL." · predict "Chỉ còn thiếu 0,1 mL bazơ so với điểm trung hòa. pH sẽ…" "Vẫn rất gần 7 (từ 6,9 đến 7,1)" / "Còn khoảng 4" ✓ / "Khoảng 1" · g `a = 10 && b = 9.9` · w a 10, b 9.9 · why "Chỉ còn x = {r:f-du} mol dư mỗi lít nên pH = {r:f-ph}. Quanh điểm trung hòa, pH thay đổi rất nhanh: một chút bazơ nữa sẽ đưa pH về 7 và xa hơn."

### K7. `dien-tu` (scene `dien-tu.js`)
State: choice `move` "Nam châm" `swing,still` init `swing` · slider `speed` "Tốc độ đung đưa" × 0..3 step 0.5 init 1.5 (`lo 0 hi 30 step 5 init 15`, `e := -1`). No readouts, no formulas (the scene shows relative units; do not invent an equation).
Steps: **s1** "Nam châm đứng yên" · "Chọn Đứng yên và xem đèn." · predict "Nam châm nằm yên trong lòng cuộn dây. Đèn nối với cuộn dây sẽ…" "Sáng đều vì có từ trường" / "Tắt" ✓ · g `move = 'still'` · w move still · why "Từ trường mạnh nhưng không đổi, nên từ thông qua cuộn dây không đổi và không có suất điện động cảm ứng. Điều quyết định là từ thông biến thiên, không phải sự có mặt của từ trường."
**s2** "Đung đưa nhanh hơn" · "Chọn Đung đưa và đặt tốc độ 3." · predict "Tốc độ đung đưa tăng từ 1,5 lên 3 (gấp đôi). Suất điện động cực đại…" "Giữ nguyên" / "Tăng gấp đôi" ✓ / "Giảm một nửa" · g `move = 'swing' && speed = 3` · w move swing, speed 3 · why "Từ thông biến thiên nhanh gấp đôi nên suất điện động cực đại cũng gấp đôi (3 / 1,5 = 2); đèn sáng rõ hơn."
**s3** "Gần như đứng yên" · "Giữ Đung đưa, hạ tốc độ xuống 0,5." · predict "Với tốc độ 0,5 (bằng một phần ba lúc đầu), đèn…" "Sáng như cũ" / "Mờ đi rõ rệt" ✓ · g `move = 'swing' && speed <= 0.5` · w move swing, speed 0.5 · why "Từ thông biến thiên chậm nên suất điện động chỉ bằng khoảng một phần ba so với lúc đầu: dòng điện cảm ứng tỉ lệ với tốc độ biến thiên của từ thông."

### K8. `nguyen-tu-electron` (scene `nguyen-tu-electron.js`)
State: slider `z` "Số proton Z" (unit "") 1..18 step 1 init 11 · choice `mode` "Trạng thái" `neutral,lose,gain` init `neutral` · number `outer` (electrons in the outermost occupied shell), `charge` (in units of e; the same number the scene prints as ion charge) written in `rebuild()`.
Formulas: `f-dien-tich` "Điện tích của hạt": `q = Z − e`; vars `Z` state `z` (unit ""), `delta` choice `mode` (`neutral` → `.num 0`, `lose` → `.num (-1)`, `gain` → `.num 1`) hidden, `e` calc `min 18 (max 0 (Z + delta))` label "số electron", result unit "e", `signed := true`, digits 1, `sceneKey := some "charge"`.
Steps: **s1** "Lớp ngoài cùng của clo" · "Đặt Z = 17, trạng thái Trung hòa." · predict "Clo (Z = 17) xếp electron theo lớp 2, 8, rồi phần còn lại. Lớp ngoài cùng có…" "5 electron" / "7 electron" ✓ / "8 electron" · g `z = 17 && mode = 'neutral' && outer = 7` · w z 17, mode neutral · why "17 = 2 + 8 + 7: lớp 1 chứa tối đa 2, lớp 2 tối đa 8, phần còn lại nằm ở lớp 3. Thiếu 1 electron là đủ 8, nên clo dễ nhận thêm 1 electron."
**s2** "Natri nhường electron" · "Đặt Z = 11 và chọn Mất 1 electron." · predict "Nguyên tử natri (Z = 11) mất 1 electron. Điện tích của ion tạo thành…" "−1" / "0" / "+1" ✓ · g `z = 11 && mode = 'lose' && outer = 8` · w z 11, mode lose · why "Số proton vẫn là 11 nhưng electron chỉ còn 10: q = Z − e = {r:f-dien-tich}. Na⁺ có lớp ngoài cùng 8 electron, bền như khí hiếm neon."
**s3** "Clo nhận electron" · "Đặt Z = 17 và chọn Nhận 1 electron." · predict "Nguyên tử clo nhận thêm 1 electron. Lớp ngoài cùng của ion có…" "7 electron" / "8 electron" ✓ · g `z = 17 && mode = 'gain' && outer = 8` · w z 17, mode gain · why "q = Z − e = {r:f-dien-tich}: Cl⁻ có 18 electron xếp 2, 8, 8 như agon, nên rất bền."
**s4** "Khí hiếm: đủ sẵn" · "Đặt Z = 10, trạng thái Trung hòa." · predict "Nguyên tử nào có sẵn lớp ngoài cùng đủ 8 electron và không cần nhường hay nhận?" "Natri (Z = 11)" / "Neon (Z = 10)" ✓ / "Clo (Z = 17)" · g `z = 10 && mode = 'neutral' && outer = 8` · w z 10, mode neutral · why "Neon có 2 + 8 = 10 electron; lớp ngoài cùng đã đủ 8 nên điện tích q = {r:f-dien-tich} và nó gần như không phản ứng: đó là lý do khí hiếm được gọi là khí trơ."

### K9. `bang-tuan-hoan` (scene `bang-tuan-hoan.js`)
State: choice `view` "Làm nổi bật" `none,p2,p3,g1,g2,g7,g8` init `none` · number `count` (how many elements are lit; 0 for `none`). No formulas.
Steps: **s1** "Chu kì 3" · "Chọn Chu kì 3." · predict "Trong 18 nguyên tố đầu, chu kì 3 gồm bao nhiêu nguyên tố?" "2" / "8" ✓ / "18" · g `view = 'p3' && count = 8` · w view p3 · why "Chu kì 3 gồm từ natri đến agon: 8 nguyên tố, đều có 3 lớp electron. Số lớp electron bằng số thứ tự của chu kì."
**s2** "Nhóm IA" · "Chọn Nhóm IA." · predict "Liti và natri cùng nhóm IA. Điểm chung của chúng là…" "Cùng số proton" / "Cùng 1 electron ở lớp ngoài cùng" ✓ / "Cùng số lớp electron" · g `view = 'g1' && count = 3` · w view g1 · why "Hiđro, liti và natri đều có 1 electron ở lớp ngoài cùng. Số thứ tự nhóm A bằng số electron lớp ngoài cùng, nên liti và natri (kim loại kiềm) có tính chất hóa học tương tự."
**s3** "Nhóm VIIA" · "Chọn Nhóm VIIA." · predict "Flo và clo (nhóm VIIA) cần thêm mấy electron để lớp ngoài cùng đủ 8?" "1" ✓ / "2" / "7" · g `view = 'g7' && count = 2` · w view g7 · why "Lớp ngoài cùng của chúng có 7 electron, thiếu 1 để đủ 8: vì vậy chúng rất dễ nhận 1 electron và phản ứng mạnh."
**s4** "Nhóm VIIIA" · "Chọn Nhóm VIIIA." · predict "Vì sao các nguyên tố nhóm VIIIA hầu như không phản ứng?" "Lớp ngoài cùng đã đủ electron" ✓ / "Chúng có rất ít proton" / "Chúng đều ở thể rắn" · g `view = 'g8' && count = 3` · w view g8 · why "Heli (2 electron) và neon, agon (8 electron) đã có lớp ngoài cùng đầy, nên không cần nhường hay nhận electron: chúng là các khí hiếm, trơ về hóa học."

### K10. `chat-ban-dan-va-chip` (scene `chat-ban-dan-va-chip.js`)
State: choice `mode` "Chế độ xem" `pure,n,p,chip` init `pure`.
Formulas: `f-ti-so` "Chênh lệch điện trở suất": `r = ρSi / ρKL` with facts `cbd-rho-si` and `cbd-rho-kl` (Ω·m), result unit "", digits 1, `note` "Các giá trị đại diện cho kim loại và silic tinh khiết, không phải một vật liệu cụ thể." (A formula with no control input: it is displayed once, constant. That is intended.)
Steps: **s1** "Pha tạp loại n" · "Chọn Loại n." · predict "Pha thêm photpho (5 electron lớp ngoài) vào tinh thể silic (4 electron lớp ngoài). Chất mới có thêm…" "Electron tự do" ✓ / "Lỗ trống" / "Proton" · g `mode = 'n'` · w mode n · why "Mỗi nguyên tử photpho dùng 4 electron để liên kết với silic, còn thừa 1 electron tự do: tạo bán dẫn loại n (negative, mang điện âm)."
**s2** "Pha tạp loại p" · "Chọn Loại p." · predict "Pha thêm bo (3 electron lớp ngoài) vào silic. Chỗ thiếu electron được gọi là…" "Lỗ trống" ✓ / "Ion" / "Nơtron" · g `mode = 'p'` · w mode p · why "Bo thiếu 1 electron so với liên kết của silic, tạo một chỗ trống mà electron lân cận có thể nhảy vào: dòng điện được tải bởi các 'lỗ trống' mang điện dương (loại p)."
**s3** "Ghép lại thành chip" · "Chọn Chip." · predict "Một con chip hiện đại chứa…" "Một transistor" / "Rất nhiều transistor, tới hàng tỉ" ✓ · g `mode = 'chip'` · w mode chip · why "Các vùng loại n và p được ghép thành diode và transistor; hàng tỉ transistor nhỏ như vậy nằm trên một mảnh silic, nên độ dẫn điện của silic được điều khiển bằng pha tạp và điện áp."

### K11. `day-hoat-dong-hoa-hoc` (scene `day-hoat-dong-hoa-hoc.js`)
State: choice `metal` "Kim loại" `Mg,Zn,Fe,Cu,Ag,Au` init `Zn` · choice `sol` "Dung dịch" `hcl,feso4,cuso4,agno3` init `hcl` · slider `time` "Thời gian" % 0..100 step 1 init 60 · flag `reacts` (1 when the scene shows a reaction for the current pair). No formulas.
Steps: **s1** "Vàng và axit" · "Chọn Vàng và dung dịch axit HCl." · predict "Thả vàng vào axit HCl loãng. Có khí hiđro thoát ra không?" "Có" / "Không" ✓ · g `metal = 'Au' && sol = 'hcl' && reacts = 0` · w metal Au, sol hcl · why "Vàng đứng sau hiđro trong dãy hoạt động nên không đẩy được hiđro ra khỏi axit: không có phản ứng. Vàng trơ về hóa học, nhưng điều đó không liên quan đến việc dẫn điện."
**s2** "Magie phản ứng mạnh" · "Chọn Magie, dung dịch HCl, thời gian 60 % trở lên." · predict "Thả magie vào axit HCl loãng. Điều gì xảy ra?" "Không có gì" / "Bọt khí hiđro nổi lên" ✓ · g `metal = 'Mg' && sol = 'hcl' && reacts = 1 && time >= 50` · w metal Mg, sol hcl, time 60 · why "Magie đứng trước hiđro trong dãy: Mg + 2HCl → MgCl₂ + H₂↑. Kim loại đứng trước hiđro đẩy được hiđro ra khỏi axit."
**s3** "Đồng đẩy bạc" · "Chọn Đồng, dung dịch AgNO₃, thời gian 80 % trở lên." · predict "Nhúng thanh đồng vào dung dịch bạc nitrat. Bạc kim loại có bám lên không?" "Có" ✓ / "Không" · g `metal = 'Cu' && sol = 'agno3' && reacts = 1 && time >= 80` · w metal Cu, sol agno3, time 100 · why "Đồng đứng trước bạc trong dãy: Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag↓. Kim loại đứng trước đẩy kim loại đứng sau ra khỏi dung dịch muối."
**s4** "Đồng và muối sắt" · "Chọn Đồng và dung dịch FeSO₄." · predict "Nhúng thanh đồng vào dung dịch sắt(II) sunfat. Điều gì xảy ra?" "Sắt bám lên đồng" / "Không phản ứng" ✓ · g `metal = 'Cu' && sol = 'feso4' && reacts = 0` · w metal Cu, sol feso4 · why "Đồng đứng sau sắt trong dãy hoạt động nên không đẩy được sắt ra khỏi muối. Chiều của phản ứng do vị trí trong dãy quyết định."

### K12. `lien-ket-hoa-hoc` (scene `lien-ket-hoa-hoc.js`)
State: choice `mode` "Loại liên kết" `ion,cov` init `ion` · slider `value` "Tiến trình" % 0..100 step 1 init 0. No readouts, no formulas.
Steps: **s1** "Liên kết ion" · "Chọn Ion và kéo tiến trình tới 100 %." · predict "Natri nhường 1 electron cho clo. Sau đó hai nguyên tử mang điện…" "Cả hai trung hòa" / "Natri dương, clo âm" ✓ / "Natri âm, clo dương" · g `mode = 'ion' && value >= 100` · w mode ion, value 100 · why "Natri mất electron thành ion Na⁺, clo nhận electron thành ion Cl⁻; hai ion trái dấu hút nhau bằng lực tĩnh điện, đó là liên kết ion."
**s2** "Góp chung electron" · "Chọn Cộng hóa trị và kéo tiến trình tới 50 %." · predict "Trong phân tử nước, các electron dùng chung thuộc về…" "Chỉ nguyên tử oxi" / "Cả hai nguyên tử góp chung" ✓ · g `mode = 'cov' && value >= 50` · w mode cov, value 50 · why "Ở liên kết cộng hóa trị các nguyên tử không nhường hẳn electron mà dùng chung từng cặp; không tạo thành ion."
**s3** "Hình dạng phân tử nước" · "Kéo tiến trình tới 100 % ở chế độ Cộng hóa trị." · predict "Phân tử nước H₂O có dạng…" "Đường thẳng" / "Gấp khúc" ✓ · g `mode = 'cov' && value >= 100` · w mode cov, value 100 · why "Góc H–O–H là {q:lk-nuoc-goc}, không phải 180°: các cặp electron không liên kết của oxi đẩy làm phân tử gấp khúc, điều này giải thích nhiều tính chất của nước."

### K13. `te-bao` (scene `te-bao.js`)
State: choice `kind` "Loại tế bào" `animal,plant` init `animal` · choice `part` "Bộ phận" `none,membrane,nucleus,mito,chloro,ribo,wall` init `none`. No formulas.
Steps: **s1** "Nhân tế bào" · "Chọn Nhân." · predict "Bộ phận nào chứa ADN và điều khiển hoạt động của tế bào?" "Màng tế bào" / "Nhân" ✓ / "Ribôxôm" · g `part = 'nucleus'` · w part nucleus · why "Nhân chứa vật chất di truyền (ADN) và điều khiển hoạt động sống của tế bào."
**s2** "Động vật không có lục lạp" · "Chọn tế bào động vật và bộ phận Lục lạp." · predict "Tế bào động vật có lục lạp không?" "Có" / "Không" ✓ · g `kind = 'animal' && part = 'chloro'` · w kind animal, part chloro · why "Lục lạp thực hiện quang hợp; động vật không tự quang hợp, nên tế bào động vật không có lục lạp."
**s3** "Thành tế bào thực vật" · "Chọn tế bào thực vật và bộ phận Thành tế bào." · predict "Điểm nào có ở tế bào thực vật mà tế bào động vật không có?" "Nhân" / "Thành tế bào và lục lạp" ✓ / "Ty thể" · g `kind = 'plant' && part = 'wall'` · w kind plant, part wall · why "Thành tế bào giữ hình dạng cho tế bào thực vật, còn lục lạp giúp quang hợp: hai đặc điểm phân biệt thực vật với động vật."
**s4** "Ty thể ở khắp nơi" · "Chọn tế bào động vật và bộ phận Ty thể." · predict "Ty thể có ở loại tế bào nào?" "Chỉ động vật" / "Chỉ thực vật" / "Cả hai loại" ✓ · g `kind = 'animal' && part = 'mito'` · w kind animal, part mito · why "Mọi tế bào nhân thực, cả động vật lẫn thực vật, đều cần ty thể để lấy năng lượng từ chất dinh dưỡng thông qua hô hấp tế bào."

### K14. `adn-di-truyen` (scene `adn-di-truyen.js`)
State: slider `unzip` "Tách mạch" % 0..100 step 1 init 0 (scene `state.p`) · choice `view` "Chế độ xem" `all,pairs` init `all`. No readouts.
Formulas: `f-buoc-xoan` "Bước xoắn của ADN": `p = n · h`, vars `n` fact `adn-cap-moi-vong` (unit "", label "số cặp bazơ mỗi vòng"), `h` fact `adn-khoang-cach-cap` nm (label "khoảng cách giữa hai cặp"), result nm, digits 2, `expectFact := some "adn-buoc-xoan"`.
Steps: **s1** "Tách đôi hai mạch" · "Kéo Tách mạch tới 100 %." · predict "Khi hai mạch của ADN tách ra để nhân đôi, mỗi mạch…" "Bị phân hủy" / "Làm khuôn để tổng hợp mạch mới" ✓ · g `unzip >= 100` · w unzip 100 · why "Nhờ nguyên tắc bổ sung (A–T, G–C), mỗi mạch cũ quy định trình tự mạch mới: hai phân tử ADN con giống hệt ADN mẹ, mỗi phân tử giữ lại một mạch cũ."
**s2** "Cặp G–C bền hơn" · "Chọn Cặp bazơ." · predict "Cặp bazơ nào liên kết chắc hơn?" "A–T (2 liên kết hiđro)" / "G–C (3 liên kết hiđro)" ✓ · g `view = 'pairs'` · w view pairs · why "G–C có 3 liên kết hiđro, A–T chỉ có 2, nên tách một cặp G–C cần nhiều năng lượng hơn tách một cặp A–T. Tỉ lệ G–C trong một đoạn ADN vì vậy ảnh hưởng đến độ bền của đoạn đó."
**s3** "Một vòng xoắn" · "Chọn Cặp bazơ và tách mạch tới 50 %." · predict "Một vòng xoắn của ADN (10 cặp bazơ) dài…" "0,34 nm" / "3,4 nm" ✓ / "34 nm" · g `view = 'pairs' && unzip >= 50` · w view pairs, unzip 50 · why "Mỗi cặp cách nhau {q:adn-khoang-cach-cap} và một vòng có {q:adn-cap-moi-vong} cặp, nên bước xoắn = {r:f-buoc-xoan}, khớp với {q:adn-buoc-xoan} đã đo."

## L. Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release || true       # the 14 originals must not appear in the missing list; wave lessons will
lake exe export
node scripts/render.mjs --selftest
node scripts/render.mjs
npm test
node scripts/check.mjs                  # all pages; report the page count
grep -rnE "'(ly|hoa|sinh|dia|luongtu)'" scripts/lib web/static/assets/js | grep -v courses.mjs    # prints nothing (no literal subject lists outside the course table)
grep -rniE "sgk|sách giáo khoa|textbook" Knowledge/Data/Lessons dist --include=*.lean --include=*.html | grep -v "Source\|sources"   # prints nothing in reader-facing text
```
Expected: `lake build` clean; negative tests of section D recorded; `# fail 0`; `CHECK PASSED (N pages)` with the same N as before (no new pages); `dist/bai/dong-dien-va-dien-tro/index.html` contains the line `R = 1,68 × 10⁻⁸ Ω·m × 10 m / 5 × 10⁻⁸ m²` and `= <strong>3,36 Ω</strong>`; `dist/en/lesson/dong-dien-va-dien-tro/index.html` contains `R = 1.68 × 10⁻⁸ Ω·m × 10 m / 5 × 10⁻⁸ m²`.

**Screenshots** (Playwright, built `dist` through a local static server; Chromium with `--use-gl=swiftshader`; viewports 1280x800 and 390x844; light and one dark; save to `/tmp/claude-0/s/849508895067/scratchpad/r3c/<slug>-<w>-<scheme>-<state>.png`): for `dong-dien-va-dien-tro`, `anh-sang-khuc-xa` and `axit-bazo-muoi`: (a) initial; (b) step 1 predicted and done (why visible); (c) after the witness of the last step, formula panel visible. For every one of the 14 scenes one initial screenshot at both widths to confirm the camera auto-fit fills the canvas and labels do not overlap. Look at each image; report what you saw.

## M. Report back
Files changed (grouped), tails of `lake build`, `npm test`, `check.mjs`; the negative-test results; screenshot paths; every deviation, every typo fixed in the Vietnamese text, every goal or formula you could not satisfy (with the measured values), and the list of numbers in `why`, predictions and choices that are not covered by a `{q:}` or `{r:}` marker or a formula example (for the coordinator's review pass).
