import FWSatRank

noncomputable section
open scoped Matrix

namespace FactorWidthSaturation
open Matrix
open scoped Matrix
open Module
variable {n J : Type*} [Fintype n] [Fintype J]

theorem rank_pos_of_nonzero (A : Matrix n n ℝ) (h : A≠0) : 0<A.rank := by
  by_contra! hr
  have hz : A.rank=0 := by omega
  rw [Matrix.rank_eq_finrank_span_cols,Submodule.finrank_eq_zero] at hz
  apply h
  ext a b
  have hh : A.col b ∈ Submodule.span ℝ (Set.range A.col) := Submodule.subset_span (Set.mem_range_self b)
  rw [hz] at hh
  exact congrFun ((Submodule.mem_bot ℝ).mp hh) a

theorem saturation_nonzero_rank_five (Q : Matrix n J ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal)
    (hw : ∀ l,FactorWidth.width (fun a=>Q a l)≤k)
    (minimal : ∀ r (R : Matrix n (Fin r) ℝ), R*Rᵀ=A →
      (∀ l,FactorWidth.width (fun a=>R a l)≤k) → 2*Fintype.card J≤r)
    (hA : A≠0) : 5≤A.rank :=
  saturation_rank_at_least_five Q A k hQ hw minimal (rank_pos_of_nonzero A hA)

end FactorWidthSaturation

#print axioms FactorWidthSaturation.rank_pos_of_nonzero
#print axioms FactorWidthSaturation.saturation_nonzero_rank_five
