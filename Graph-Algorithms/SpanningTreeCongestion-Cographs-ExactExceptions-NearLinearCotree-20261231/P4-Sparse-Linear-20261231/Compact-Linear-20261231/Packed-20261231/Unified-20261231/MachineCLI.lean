import DirectoryCost
open Compact.Machine Compact.Packed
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

def trials (q : Nat) : IO Unit := do
  let table := init q
  let vals := [0,0,0,1,2,3,4,7,15,31,63,2^q,2^q+1,2^70+5]
  for i in [0:500] do
    let a := (List.range (i%33)).map fun j => vals[(i*7+j*j+3*j)%14]!
    let b := (List.range ((i/3)%25)).map fun j => vals[(i+5*j)%14]!
    let c := vals[i%14]! + i%5
    let z := payScan q table (stream q a) (stream q b) c
    unless (decode z.1,z.2) == scalar pay (a.zip b) c && z.1.length == rounds q a b do
      throw (IO.userError s!"scan {q} {i}")
  IO.println s!"q={q} cells={table.size} trials=500"

def portionLine (body : List String) : IO Unit := do
  let l::h::a::b::t := body.map String.toNat! | throw (IO.userError "window")
  let mut s := []
  for i in [0:(t.length-18)/4] do
    let j := 18+4*i
    s := Micro.mk (t[j]! == 1) t[j+1]! t[j+2]! t[j+3]! :: s
  let r := execute ⟨l,h,a,b⟩ s.reverse (fun i => t[i]?.getD 0)
  let status : Int := match r.stop with
    | .failed => -1
    | .found => r.used
    | .more => 0
  let v := (List.range 18).map r.colors ++ (List.range 9).map r.fills
  IO.println (toString status ++ " " ++ String.intercalate " " (v.map toString))

def main : IO Unit := do
  let stdin ← IO.getStdin
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    let mode::body := (line.trim.splitOn " ").filter (· != "") | throw (IO.userError "missing mode")
    if mode == "RUN" then
      let some x := parse body | throw (IO.userError "bad decomposition")
      let t := compute x
      IO.println (toString t.storage ++ " " ++ toString (charge t) ++ " " ++ showR t.rows)
    else if mode == "TINY" then portionLine body
    else if mode == "CHECK" then
      for q in [1,2,3,4,5,6,7,8,9,10,11,12] do trials q
      let inputs : List (Address 8 8) := (List.range 512).map fun i =>
        (⟨i/8%8,by omega⟩,⟨i%8,by omega⟩)
      let fn := fun a : Address 8 8 => a.1.val*8+a.2.val
      let m := batch id fn inputs
      unless m.misses == 64 && m.out == inputs.map fn do throw (IO.userError "directory")
      IO.println "radix requests=512 misses=64"
    else throw (IO.userError "mode")
