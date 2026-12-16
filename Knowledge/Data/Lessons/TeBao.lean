import Knowledge.Basic
namespace Knowledge.Data.TeBao
open Knowledge

/-- Facts of lesson `te-bao`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := []

/-- `none` until the lesson SOW fills it in. -/
def lesson : Option Lesson := none

end Knowledge.Data.TeBao
