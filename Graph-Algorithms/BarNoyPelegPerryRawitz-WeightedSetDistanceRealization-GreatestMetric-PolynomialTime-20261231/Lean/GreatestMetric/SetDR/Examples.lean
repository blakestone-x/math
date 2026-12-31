import SetDR.Prune

namespace SetDR

def diagnosticFour (p : OrderedPair 4) : Finset Dist :=
  if p.val.1=p.val.2 then {0}
  else if p.val.2.val=p.val.1.val+1 then {1}
  else if p.val.1.val=0 ∧ p.val.2.val=3 then {2,4}
  else {1,4}

def diagnosticImpossible (p : OrderedPair 3) : Finset Dist :=
  if p.val.1=p.val.2 then {0}
  else if p.val.2.val=p.val.1.val+1 then {1} else {4}

def diagnosticInfinity (p : OrderedPair 3) : Finset Dist :=
  if p.val.1=p.val.2 then {0}
  else if p.val.2.val=2 then {⊤}
  else {((1/2 : ℚ) : Dist)}

def showResult {n : ℕ} : MatrixResult n → String × List (List Dist)
  | .no => ("NO",[])
  | .exhausted => ("EXHAUSTED",[])
  | .yes d => ("YES",List.ofFn fun i => List.ofFn fun j => d i j)

-- Ordinary execution diagnostics only; no native_decide proof dependency.
#eval showResult (solveMatrix diagnosticFour symmetricKey)
#eval showResult (solveMatrix diagnosticImpossible symmetricKey)
#eval showResult (solveMatrix diagnosticInfinity symmetricKey)

end SetDR
