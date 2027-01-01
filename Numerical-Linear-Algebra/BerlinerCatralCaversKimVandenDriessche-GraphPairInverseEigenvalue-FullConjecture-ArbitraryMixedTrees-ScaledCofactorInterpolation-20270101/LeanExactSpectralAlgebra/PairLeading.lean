import PairDistance
open Matrix
open scoped BigOperators

namespace GraphPair
open PowerSeries
variable {J : Type*} [Fintype J] [DecidableEq J]
variable {K : Type*} [Field K]
variable (V : J → Type*) [∀ j, Fintype (V j)] [∀ j, DecidableEq (V j)]
omit [DecidableEq J] [∀ j, DecidableEq (V j)] in
theorem leading_parent_formula
    (dist : J → ℕ) (γ : ∀ j, V j → PowerSeries K) (M : ∀ j k, V j → V k → PowerSeries K)
    (h : vanishingRecurrence V dist γ M) (j p : J) (v : V j)
    (hp : dist p + 1 = dist j)
    (hothers : ∀ k, k≠p → dist k ≤ dist p → ∀ w, M j k v w=0) :
    coeff (dist j) (γ j v) = ∑ w : V p, coeff 0 (M j p v w)*coeff (dist p) (γ p w) := by
  rw [h.1 j (by omega) v,← hp,← pow_one (X : PowerSeries K),coeff_X_pow_mul]
  simp only [map_sum]
  rw [Finset.sum_eq_single p]
  · apply Finset.sum_congr rfl
    intro w _
    exact coeff_mul_leading (fun i hi => mixed_component_vanishing V dist γ M h i p w hi)
  · intro k _ hk
    apply Finset.sum_eq_zero
    intro w _
    by_cases hle : dist k ≤ dist p
    · rw [hothers k hk hle w,zero_mul,map_zero]
    · exact coeff_mul_zero_of_low (fun i hi => mixed_component_vanishing V dist γ M h i k w (by omega))
  · simp
omit [DecidableEq J] [∀ j, DecidableEq (V j)] in
theorem leading_nonzero
    (dist : J → ℕ) (γ : ∀ j, V j → PowerSeries K) (M : ∀ j k, V j → V k → PowerSeries K)
    (h : vanishingRecurrence V dist γ M) (parent : J→J) (ep : ∀ j, V (parent j))
    (hp : ∀ j, 0 < dist j → dist (parent j)+1=dist j)
    (ho : ∀ j, 0 < dist j → ∀ k, k ≠ parent j → dist k ≤ dist (parent j) → ∀ v w, M j k v w=0)
    (hroot : ∀ j, dist j=0 → ∀ v, coeff 0 (γ j v)≠0)
    (hcol : ∀ j, 0 < dist j → ∀ v, coeff 0 (M j (parent j) v (ep j))≠0)
    (hzero : ∀ j, 0 < dist j → ∀ v w, w≠ep j → coeff 0 (M j (parent j) v w)=0) :
    ∀ j v, coeff (dist j) (γ j v)≠0 := by
  intro j
  generalize he : dist j = n
  induction n using Nat.strong_induction_on generalizing j with
  | h n ih =>
    intro v
    by_cases hz : n=0
    · rw [hz]
      exact hroot j (he.trans hz) v
    · have hj : 0 < dist j := by omega
      have hpj := hp j hj
      have hformula := leading_parent_formula V dist γ M h j (parent j) v hpj (fun k hk hle w => ho j hj k hk hle v w)
      rw [← he,hformula,Finset.sum_eq_single (ep j)]
      · exact mul_ne_zero (hcol j hj v) (ih (dist (parent j)) (by omega) (parent j) rfl (ep j))
      · intro w _ hw
        rw [hzero j hj v w hw,zero_mul]
      · simp
end GraphPair

#print axioms GraphPair.leading_parent_formula
#print axioms GraphPair.leading_nonzero
