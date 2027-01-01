import Cache
open Compact.Engine
def parse (tokens : List String) : Option Input := do
  let mut stack : List (Option Input) := []
  for tok in tokens do
    match tok with
    | "V" => stack := some .v :: stack
    | "E" => stack := none :: stack
    | "J" | "U" =>
      let some b :: some a :: rest := stack | none
      stack := some (.split (tok == "J") a b) :: rest
    | _ =>
      guard (tok.startsWith "T" || tok.startsWith "F")
      let k ← (tok.drop 1).toNat?
      guard (k ≥ 2)
      let h :: rest := stack | none
      stack := some (.spider (tok.startsWith "F") (k-2) h.isSome (h.getD .v)) :: rest
  let [some t] := stack | none
  return t

def main : IO Unit := do
  let stdin ← IO.getStdin
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    let cap::body := (line.trim.splitOn " ").filter (· != "") | throw (IO.userError "missing cap")
    let some t := parse body | throw (IO.userError "bad decomposition")
    if cap == "OPT" then
      let z := solve t
      let calls := entries z
      IO.println (String.intercalate " " ((z.limit::calls.length::total calls::z.final.hits).map toString))
    else
      let some T := cap.toInt? | throw (IO.userError "bad threshold")
      let z := cached t T
      IO.println (String.intercalate " " ((z.ticks::z.bulk::z.forks::z.hits).map toString))
