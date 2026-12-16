# SOW R2-02: scenes may declare Lean facts

Read `plan-r2.md` section 7, `Knowledge/Basic.lean` and `Knowledge/Check.lean`.

## Goal
A lesson's `scene` can list fact ids. The build fails if an id does not exist or has no `quantity`. (The renderer embeds them; that is SOW-03.)

## Changes (exactly two files)

1. `Knowledge/Basic.lean`, structure `Scene`: add one field after `data`:
```lean
  /-- ids of facts (with a `quantity`) the scene reads through `ctx.fact(id)` -/
  facts : List Id := []
```
`Id` is defined above `Scene` in the same file (it is, at the top). The default keeps all 14 existing lessons compiling unchanged. `deriving Repr, ToJson` already covers it: the field is exported as `scene.facts`.

2. `Knowledge/Check.lean`, in `lessonErrors`, next to the existing `l.scene.data.flatMap …` line add:
```lean
    l.scene.facts.flatMap (fun id =>
      match allFacts.find? (·.id == id) with
      | none => [tag ++ s!"scene.facts: fact không tồn tại: {id}"]
      | some f => if f.quantity.isSome then [] else [tag ++ s!"scene.facts: fact {id} không có quantity"]) ++
    (dupes l.scene.facts).map (fun id => tag ++ s!"scene.facts trùng: {id}") ++
```
Keep the `++` chain syntactically correct (the line after yours starts with `(lessonTexts l)…`). `dupes` is defined above in the same file.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build 2>&1 | tail -3          # no error
lake exe export && node -e "const k=require('./build/knowledge.json'); console.log(k.lessons.every(l=>Array.isArray(l.scene.facts)))"   # true
```
Negative tests (do them, then undo): in `Knowledge/Data/Lessons/NangLuong.lean` temporarily add `facts := ["nope"]` after `data := []` inside `scene := { … }` and confirm `lake build` fails with `scene.facts: fact không tồn tại: nope`; then use `facts := ["luc-g", "luc-g"]` and confirm the duplicate error; then `facts := ["luc-tac-dung"]` (a fact without quantity) and confirm the "không có quantity" error. Revert the lesson file to its original content (`git checkout Knowledge/Data/Lessons/NangLuong.lean`) and re-run `lake build` clean.

## Do not touch
Any other file. Do not commit.
