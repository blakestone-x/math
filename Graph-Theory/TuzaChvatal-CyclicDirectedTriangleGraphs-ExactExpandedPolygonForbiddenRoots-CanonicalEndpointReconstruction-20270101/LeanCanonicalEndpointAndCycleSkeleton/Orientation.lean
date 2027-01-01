import CardinalBounds
namespace TuzaCyclic
def runOrientation (runs:List ℕ) (s:ℤ) : ℤ := runs.foldl (fun q r=>(-1:ℤ)^r*q) s
theorem runOrientation_formula (runs:List ℕ) (s:ℤ) :
    runOrientation runs s=(-1:ℤ)^runs.sum*s := by
  induction runs generalizing s with
  | nil=>simp [runOrientation]
  | cons r runs ih=>
    rw [runOrientation,List.foldl_cons]
    change runOrientation runs ((-1:ℤ)^r*s)=_
    rw [ih,List.sum_cons,pow_add]
    ring
theorem orientation_closure_iff (runs:List ℕ) (s:ℤ) (hs:s≠0) :
    runOrientation runs s=s↔Even runs.sum := by
  rw [runOrientation_formula]
  constructor
  · intro h
    rcases Nat.even_or_odd runs.sum with he|ho
    · exact he
    · rw [ho.neg_one_pow] at h
      omega
  · intro h
    rw [h.neg_one_pow,one_mul]
end TuzaCyclic

#print axioms TuzaCyclic.runOrientation
#print axioms TuzaCyclic.runOrientation_formula
#print axioms TuzaCyclic.orientation_closure_iff
