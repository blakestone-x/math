import WordBank
open Compact.Inside
open Compact.Engine Compact.Jump Compact.Machine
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


def replayP (x : Compact.Engine.Input) (b : Nat) : String :=
  let (s,m) := Compact.Ropes.replay x (wordBank (58*b+209) b (Nat.le_refl _))
  let out := [answerP s,m.asks,(show Compact.Inside.WordList (58*b+209) b from m.mem).data.length,m.jumps,m.resumed,m.mixed,m.forks]
  String.intercalate " " (out.map toString ++ s.flatMap fun a =>
    a.2.2.map fun z => String.intercalate "," ([a.1,z.1,z.2.toNat].map toString))

def main : IO Unit := do
  let stdin ← IO.getStdin
  repeat
    let lineIn ← stdin.getLine
    if lineIn.isEmpty then break
    let mode::body := (lineIn.trim.splitOn " ").filter (· != "") | throw (IO.userError "missing mode")
    let some x := parse body | throw (IO.userError "bad decomposition")
    let some b := mode.toNat? | throw (IO.userError "expected portion capacity")
    IO.println (replayP x b)
