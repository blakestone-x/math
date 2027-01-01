import PairResidue
open Matrix
open scoped BigOperators

namespace GraphPair
open PowerSeries
variable {J : Type*} [Fintype J] [DecidableEq J]
variable {K : Type*} [CommRing K]
variable (V : J → Type*) [∀ j, Fintype (V j)]
def vanishingRecurrence (dist : J → ℕ)
    (γ : ∀ j, V j → PowerSeries K)
    (M : ∀ j k, V j → V k → PowerSeries K) : Prop :=
  (∀ j, 0 < dist j → ∀ v, γ j v = X * ∑ k : J, ∑ w : V k, M j k v w * γ k w) ∧
  (∀ j k, dist k + 1 < dist j → ∀ v w, M j k v w = 0)
theorem coeff_mul_zero_of_low {f g : PowerSeries K} {n : ℕ}
    (hg : ∀ i≤n, coeff i g=0) : coeff n (f*g)=0 := by
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  intro p hp
  rw [hg p.2 (by have h := Finset.mem_antidiagonal.mp hp; omega),mul_zero]
omit [DecidableEq J] in
theorem mixed_component_vanishing
    (dist : J → ℕ) (γ : ∀ j, V j → PowerSeries K) (M : ∀ j k, V j → V k → PowerSeries K)
    (h : vanishingRecurrence V dist γ M) :
    ∀ n j (v : V j), n < dist j → coeff n (γ j v)=0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro j v hj
    rw [h.1 j (by omega) v]
    cases n with
    | zero => exact coeff_zero_X_mul _
    | succ n =>
      rw [show n+1=n+1 by rfl,← pow_one (X : PowerSeries K),coeff_X_pow_mul]
      simp only [map_sum]
      apply Finset.sum_eq_zero
      intro k _
      apply Finset.sum_eq_zero
      intro w _
      by_cases hk : dist k ≤ n
      · rw [h.2 j k (by omega) v w,zero_mul,map_zero]
      · exact coeff_mul_zero_of_low (fun i hi => ih i (by omega) k w (by omega))
omit [DecidableEq J] in
theorem mixed_component_factor
    (dist : J → ℕ) (γ : ∀ j, V j → PowerSeries K) (M : ∀ j k, V j → V k → PowerSeries K)
    (h : vanishingRecurrence V dist γ M) (j : J) (v : V j) :
    (X : PowerSeries K)^(dist j) ∣ γ j v :=
  X_pow_dvd_iff.mpr (fun n hn => mixed_component_vanishing V dist γ M h n j v hn)
theorem coeff_mul_leading {f g : PowerSeries K} {n : ℕ}
    (hg : ∀ i<n, coeff i g=0) : coeff n (f*g)=coeff 0 f*coeff n g := by
  rw [coeff_mul]
  apply Finset.sum_eq_single (0,n)
  · intro p hp hn
    rw [hg p.2 (by have h := Finset.mem_antidiagonal.mp hp; rcases p with ⟨a,b⟩; simp at h hn ⊢; omega),mul_zero]
  · intro h
    exact (h (Finset.mem_antidiagonal.mpr (by simp))).elim
end GraphPair

#print axioms GraphPair.vanishingRecurrence
#print axioms GraphPair.coeff_mul_zero_of_low
#print axioms GraphPair.mixed_component_vanishing
#print axioms GraphPair.mixed_component_factor
#print axioms GraphPair.coeff_mul_leading
