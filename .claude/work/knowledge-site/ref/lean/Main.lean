import Knowledge
open Lean Knowledge

/-- `lake exe export [--release] [out.json]` -/
def main (args : List String) : IO UInt32 := do
  let release := args.contains "--release"
  let out := (args.filter (· != "--release")).head?.getD "build/knowledge.json"
  let errs := errors ++ (if release then releaseErrors else [])
  unless errs.isEmpty do
    IO.eprintln ("KIỂM TRA THẤT BẠI:\n" ++ "\n".intercalate (errs.map ("  - " ++ ·)))
    return 1
  let lessons : List Json := allLessons.filterMap fun l =>
    (plan.find? (·.slug == l.slug)).map fun p => (toJson p).mergeObj (toJson l)
  let datasets := Json.mkObj
    [("elements", toJson Data.elements), ("activitySeries", toJson Data.activitySeries),
     ("resistivity", toJson Data.resistivity), ("media", toJson Data.media),
     ("solutions", toJson Data.solutions), ("reactions", toJson Data.reactions)]
  let j := Json.mkObj
    [("plan", toJson plan), ("concepts", toJson allConcepts),
     ("facts", toJson allFacts), ("lessons", Json.arr lessons.toArray), ("datasets", datasets)]
  if let some dir := (System.FilePath.mk out).parent then IO.FS.createDirAll dir
  IO.FS.writeFile out (j.pretty ++ "\n")
  IO.println s!"wrote {out} ({lessons.length} lessons)"
  return 0
