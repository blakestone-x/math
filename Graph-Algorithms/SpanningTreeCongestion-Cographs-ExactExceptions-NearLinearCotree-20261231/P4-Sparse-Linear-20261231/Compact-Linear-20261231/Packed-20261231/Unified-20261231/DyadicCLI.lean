import Concise
open Compact.Engine
def lineR (j : Nat) (e : Nat × Report) :=
  let z := e.2
  String.intercalate "," ([j,e.1,z.ticks,z.bulk,z.forks,z.closed,z.front,z.hits.length].map toString)
def showR (s : Runs) :=
  String.intercalate " " ([toString (lastR s).limit,toString (countsR s),toString (workR s)] ++
    s.flatMap (fun a => a.2.trace.map (lineR a.1)))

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
    let mode::body := (line.trim.splitOn " ").filter (· != "") | throw (IO.userError "missing mode")
    if mode == "RUN" || mode == "SHORT" then
      let some x := parse body | throw (IO.userError "bad decomposition")
      let t := if mode == "SHORT" then concise x else runAll x
      IO.println (toString t.storage ++ " " ++ toString (charge t) ++ " " ++ showR t.rows)
    else
      let some j := mode.toNat? | throw (IO.userError "bad exponent")
      let v::args := body | throw (IO.userError "missing limit")
      let some k := v.toNat? | throw (IO.userError "bad limit")
      let some x := parse args | throw (IO.userError "bad decomposition")
      let z := probeR x j k
      let costs := bill (indexRate x j ((tower x j).headD [])) x 0
      IO.println (lineR j (k,z) ++ " " ++ String.intercalate "," (costs.map toString))
