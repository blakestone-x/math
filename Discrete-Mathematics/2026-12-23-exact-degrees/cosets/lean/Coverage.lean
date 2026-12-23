import Counterexample

/-! The 49 disjoint left cosets miss precisely the element with label 276. -/
namespace Packing49
open scoped Pointwise

def missing : G := pt 23 0 0

private def lookup (x : G) : Bool :=
  if h : tag x < 49 then
    let i : Fin 49 := ⟨tag x, h⟩
    (block i).2.contains ((base i)⁻¹ * x)
  else x == missing

private theorem allLookups :
    ∀ (a : Fin 24) (b : Fin 3) (c : Fin 4), lookup (pt a b c) = true := by
  decide +kernel

theorem uncovered (x : G) :
    (∀ i, x ∉ base i • (subgroup i : Set G)) ↔ x = missing := by
  constructor
  · intro hx
    have e : lookup x = true := allLookups (show Fin 24 × Fin 3 from x.1).1
      (show Fin 24 × Fin 3 from x.1).2 x.2
    unfold lookup at e
    split at e
    · rename_i ht
      let i : Fin 49 := ⟨tag x, ht⟩
      exact (hx i (Set.mem_smul_set.mpr
        ⟨(base i)⁻¹ * x, List.contains_iff_mem.mp e, mul_inv_cancel_left _ _⟩)).elim
    · exact eq_of_beq e
  · rintro rfl i hi
    have h := separated i _ hi
    rw [show tag missing = 49 by decide +kernel] at h
    exact i.isLt.ne h.symm

theorem indexCounts :
    (Finset.univ.filter fun i => (subgroup i).index = 48).card = 47 ∧
    (Finset.univ.filter fun i => (subgroup i).index = 96).card = 1 ∧
    (Finset.univ.filter fun i => (subgroup i).index = 144).card = 1 := by
  simp only [actualIndex]
  decide +kernel

#print axioms uncovered
#print axioms indexCounts
end Packing49
