import Knowledge.Check
open Knowledge

-- Runs at `lake build` time: any inconsistency aborts the build with the list of problems.
#eval show IO Unit from do
  unless errors.isEmpty do
    throw <| IO.userError ("\nKIỂM TRA DỮ LIỆU THẤT BẠI:\n" ++ "\n".intercalate (errors.map ("  - " ++ ·)))
