import Aff.Invariant
namespace Aff
open scoped BigOperators
open Equiv
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {I F K : Type*} [Fintype I] [DecidableEq I] [Field F] [Field K] [Module K F]

def diagZ (h : I → F) (T : Finset I) (i j : I) : F := if i = j ∧ i ∈ T then h i else 0

noncomputable def diagCoefficient (a : F) (h : I → F) (D : Finset I) : F :=
    a^(Dᶜ.card) * (Dᶜ.card.factorial : F) * ∏ i ∈ D, h i

theorem diagonal_partial_sum (S T : Finset I) (h : I → F) :
    (∑ f ∈ partialImages S, partialWeight S (diagZ h T) f) =
      if Sᶜ ⊆ T then ∏ i ∈ Sᶜ, h i else 0 := by
  classical
  let f₀ : {i : I // i ∉ S} → I := fun i => i.val
  have hmem : f₀ ∈ partialImages S := Finset.mem_image.mpr ⟨1,Finset.mem_univ _,rfl⟩
  rw [Finset.sum_eq_single f₀]
  · by_cases hST : Sᶜ ⊆ T
    · rw [if_pos hST]
      have H (i : {i : I // i ∉ S}) : diagZ h T i.val (f₀ i) = h i.val := by
        simp [diagZ,f₀,hST (Finset.mem_compl.mpr i.property)]
      simp_rw [partialWeight,H]
      exact (Finset.prod_subtype (p:=fun i : I => i ∉ S) Sᶜ (by simp) h).symm
    · rw [if_neg hST]
      obtain ⟨i,hi,hit⟩ := Finset.not_subset.mp hST
      exact Finset.prod_eq_zero (Finset.mem_univ ⟨i,Finset.mem_compl.mp hi⟩) (by simp [diagZ,hit,f₀])
  · intro f _ hf
    obtain ⟨i,hi⟩ := Function.ne_iff.mp hf
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [diagZ,Ne.symm hi,f₀] at *)
  · simp [hmem]

theorem diagonal_expansion (a : F) (h : I → F) (T : Finset I) :
    permanent (fun i j => a + diagZ h T i j) = ∑ D ∈ T.powerset, diagCoefficient a h D := by
  classical
  rw [exact_expansion]
  simp_rw [diagonal_partial_sum]
  let e : Finset I ≃ Finset I := ⟨compl,compl,compl_compl,compl_compl⟩
  rw [← Fintype.sum_equiv e _ _ (fun _ => rfl)]
  simp only [e,Equiv.coe_fn_mk,compl_compl,mul_ite,mul_zero]
  rw [← Finset.sum_filter]
  have H : (Finset.univ.filter (fun D : Finset I => D ⊆ T)) = T.powerset := by ext D; simp
  rw [H]
  rfl

-- If a Boolean-lattice cumulative sum vanishes on every subset, all its coefficients vanish.
theorem coefficient_detected {M : Type*} [AddCommGroup M] (D : Finset I) (c : Finset I → M)
    (h : ∀ T ⊆ D, ∑ U ∈ T.powerset, c U = 0) : c D = 0 := by
  induction hsize : D.card using Nat.strong_induction_on generalizing D with
  | h n ih =>
    have H := h D Finset.Subset.rfl
    rw [Finset.sum_eq_single D] at H
    · exact H
    · intro U hU hu
      have hs := Finset.mem_powerset.mp hU
      exact ih U.card (by rw [← hsize]; exact Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hs,hu⟩)) U (fun T hT => h T (hT.trans hs)) rfl
    · simp

theorem projected_diagonal_nonzero (ℓ : F →ₗ[K] K) (a : F) (h : I → F) (D : Finset I)
    (hn : ℓ (diagCoefficient a h D) ≠ 0) :
    ∃ T ⊆ D, ℓ (permanent (fun i j => a + diagZ h T i j)) ≠ 0 := by
  by_contra H
  push Not at H
  apply hn
  apply coefficient_detected D (fun U => ℓ (diagCoefficient a h U))
  intro T ht
  rw [← map_sum,← diagonal_expansion]
  exact H T ht

end Aff

#print axioms Aff.diagZ
#print axioms Aff.diagCoefficient
#print axioms Aff.diagonal_partial_sum
#print axioms Aff.diagonal_expansion
#print axioms Aff.coefficient_detected
#print axioms Aff.projected_diagonal_nonzero
