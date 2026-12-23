import Lean
import Lean.Replay

open Lean

/-- Apply Lean's kernel replay to the complete local dependency list.
Load only the external imports into the starting environment. -/
def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  if args.isEmpty then throw (IO.userError "Expected at least one local module")
  let names := args.map String.toName
  let mut constants : Std.HashMap Name ConstantInfo := {}
  let mut deps : Array Import := #[]
  for n in names do
    let path ← findOLean n
    let (d,_) ← readModuleData path
    for i in d.imports do
      if !names.contains i.module && !deps.contains i then deps := deps.push i
    for c in d.constants do
      if constants.contains c.name then throw (IO.userError s!"Duplicate declaration {c.name}")
      constants := constants.insert c.name c
  IO.println s!"{names.length} local modules, {constants.size} declarations, {deps.size} external imports"
  let e ← importModules deps {}
  for (n, c) in constants do
    if e.contains n then throw (IO.userError s!"Already in environment {n}")
    if let .axiomInfo _ := c then throw (IO.userError s!"Unexpected local axiom {n}")
  let checked ← e.toKernelEnv.replay constants
  for name in ["Four.tight".toName, "Four.odd_case".toName, "Four.even_case".toName,
      "Four.no_four".toName, "Four.slack".toName, "Layers.sands".toName,
      "Layers.side".toName, "Layers.outside".toName, "Layers.stability".toName,
      "Layers.two_factors".toName, "Layers.layers".toName, "Layers.circulant".toName] do
    unless (checked.find? name).isSome do throw (IO.userError s!"Missing theorem {name}")
    IO.println s!"Replayed {name}"
