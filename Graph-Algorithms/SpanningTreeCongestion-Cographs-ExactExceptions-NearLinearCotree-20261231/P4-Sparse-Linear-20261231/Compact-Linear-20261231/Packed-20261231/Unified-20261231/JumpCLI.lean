import WordJump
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


def fmt (j k : Nat) (s : Sample) :=
  String.intercalate "," ([j,k,s.yes.toNat,s.slots,s.forks,s.ticks].map toString)

def line (x : Input) :=
  let r := quick x
  let t := (compile x).2
  let out := [toString r.limit,toString r.jumps,toString (nodes t)]
  String.intercalate " " (out ++ r.tests.map fun a => fmt a.1 a.2.1 a.2.2)

def old (x : Input) :=
  let s := adaptive x
  String.intercalate " " (toString (value s) :: s.flatMap (fun a =>
    a.2.log.map (fun b => fmt a.1 b.1 b.2)))

def directions : Nat → Code → List Nat
| 0,_ | _+1,.slot _ => []
| n+1,t =>
  let p := choose t
  p.1.toNat :: directions n p.2

def phaseLine (x : Input) :=
  let a := adaptivePhase x
  let s := wordSolver x
  let t := (compile x).2
  let ds := directions (bitsR x+1) t
  let d := String.join (ds.map toString)
  let out := [a.limit,s.limit,(pivot x).toNat,phases (bitsR x+1) t,
              passes (bitsR x+1) t,visits a,nodes t]
  String.intercalate " " (out.map toString ++ ["b"++d] ++
    a.tests.map (fun z => fmt z.1 z.2.1 z.2.2))

def main : IO Unit := do
  let stdin ← IO.getStdin
  repeat
    let lineIn ← stdin.getLine
    if lineIn.isEmpty then break
    let mode::body := (lineIn.trim.splitOn " ").filter (· != "") | throw (IO.userError "missing mode")
    let some x := parse body | throw (IO.userError "bad decomposition")
    match mode with
    | "PHASE" => IO.println (phaseLine x)
    | "JUMP" => IO.println (line x)
    | "PACKET" => IO.println (old x)
    | _ => throw (IO.userError "mode")
