import Knowledge
open Lean Knowledge

/-- `lake exe export [--release] [--complete] [out.json]`.
    `--release`: release rules for the written lessons. `--complete`: all planned lessons must be written. -/
def main (args : List String) : IO UInt32 := do
  let complete := args.contains "--complete"
  let release := args.contains "--release" || complete
  let out := (args.filter (fun a => a != "--release" && a != "--complete")).head?.getD "build/knowledge.json"
  let errs := errors ++ (if release then releaseErrors else []) ++ (if complete then completeErrors else [])
  unless errs.isEmpty do
    IO.eprintln ("KIỂM TRA THẤT BẠI:\n" ++ "\n".intercalate (errs.map ("  - " ++ ·)))
    return 1
  let lessons : List Json := allLessons.filterMap fun l =>
    (plan.find? (·.slug == l.slug)).map fun p => (toJson p).mergeObj (toJson l)
  let datasets := Json.mkObj
    [("elements", toJson Data.elements), ("activitySeries", toJson Data.activitySeries),
     ("resistivity", toJson Data.resistivity), ("media", toJson Data.media),
     ("solutions", toJson Data.solutions), ("reactions", toJson Data.reactions),
     ("codons", toJson Data.codons), ("isotopes", toJson Data.isotopes),
     ("specificHeats", toJson Data.specificHeats), ("standardPotentials", toJson Data.potentials),
     ("equations", toJson Data.equations), ("places", toJson Data.places), ("planets", toJson Data.planets)]
  let j := Json.mkObj
    [("plan", toJson (plan.filter fun p => allLessons.any (·.slug == p.slug))), ("concepts", toJson allConcepts),
     ("planTotals", Json.mkObj ([Subject.ly, .hoa, .sinh, .dia, .luongtu, .toan].map fun s =>
        ((toJson s).getStr?.toOption.getD "", toJson (plan.filter (·.subject == s)).length))),
     ("facts", toJson allFacts), ("lessons", Json.arr lessons.toArray), ("datasets", datasets)]
  if let some dir := (System.FilePath.mk out).parent then IO.FS.createDirAll dir
  IO.FS.writeFile out (j.pretty ++ "\n")
  IO.println s!"wrote {out} ({lessons.length} lessons)"
  return 0
