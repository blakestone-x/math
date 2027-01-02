import FWSupport

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix

theorem coefficient_matrix_injective {K : Type*} [Field K] [CharZero K] :
    Function.Injective ((M.map (Int.castRingHom K)).mulVec) := by
  apply Matrix.mulVec_injective_iff_isUnit.mpr
  apply (Matrix.isUnit_iff_isUnit_det _).mpr
  apply isUnit_iff_ne_zero.mpr
  change ((Int.castRingHom K).mapMatrix M).det≠0
  rw [← RingHom.map_det]
  change (M.det:K)≠0
  exact Int.cast_ne_zero.mpr integer_det_nonzero

def coeffSum {K : Type*} [Ring K] (c : Fin 5 × Fin 3 → K) (a b : Fin 5) : K :=
  ∑ j : Fin 5 × Fin 3, (coefficient a b j.1 j.2:K)*c j

theorem coeffSum_injective {K : Type*} [Field K] [CharZero K]
    (c d : Fin 5 × Fin 3 → K)
    (h : ∀ a b : Fin 5,coeffSum c a b=coeffSum d a b) : c=d := by
  let e : Fin 5 × Fin 3 ≃ Fin 15 := finProdFinEquiv
  have hh : (M.map (Int.castRingHom K)) *ᵥ (c ∘ e.symm) = (M.map (Int.castRingHom K)) *ᵥ (d ∘ e.symm) := by
    funext i
    change (∑ j : Fin 15,(coefficient (upper i).1 (upper i).2 (e.symm j).1 (e.symm j).2:K)*c (e.symm j)) =
      ∑ j : Fin 15,(coefficient (upper i).1 (upper i).2 (e.symm j).1 (e.symm j).2:K)*d (e.symm j)
    calc
      _ = coeffSum c (upper i).1 (upper i).2 := Fintype.sum_equiv e.symm _ _ (fun _=>rfl)
      _ = coeffSum d (upper i).1 (upper i).2 := h _ _
      _ = _ := (Fintype.sum_equiv e.symm _ _ (fun _=>rfl)).symm
  have he := coefficient_matrix_injective hh
  funext j
  have h' := congrFun he (e j)
  simpa [Function.comp_def] using h'

end FactorWidth

#print axioms FactorWidth.coefficient_matrix_injective
#print axioms FactorWidth.coeffSum
#print axioms FactorWidth.coeffSum_injective
