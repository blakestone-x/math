import PairExact
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
omit [DecidableEq A] in
theorem pairSum_small {f : A→A→ℝ} (hf : Harmonic f) (S : Finset A) (hs : S.card≤1) :
    pairSum f S=0 := by
  unfold pairSum
  apply Finset.sum_eq_zero
  intro x hx
  apply Finset.sum_eq_zero
  intro y hy
  have hxy := Finset.card_le_one.mp hs x hx y hy
  subst y
  exact hf.2.1 x
theorem pairAverage_zero_small (E : Finset A) {f : A→A→ℝ} (hf : Harmonic f) (hk : Eᶜ.card≤1) (x y : A) :
    pairAverage E f x y=0 := by
  by_cases hxy : x=y
  · subst y
    exact (pairAverage_harmonic E hf).2.1 x
  by_cases hx : x∈E
  · by_cases hy : y∈E
    · rw [pairAverage_inside E hf hx hy hxy,pairSum_small hf _ hk,zero_div]
    · rw [(pairAverage_harmonic E hf).1 x y,pairAverage_cross E hf hy hx]
      have he : (∑ z∈Eᶜ,f y z)=0 := by
        apply Finset.sum_eq_zero
        intro z hz
        have he := Finset.card_le_one.mp hk y (Finset.mem_compl.mpr hy) z hz
        subst z
        exact hf.2.1 y
      rw [he,neg_zero,zero_div]
  · by_cases hy : y∈E
    · rw [pairAverage_cross E hf hx hy]
      have he : (∑ z∈Eᶜ,f x z)=0 := by
        apply Finset.sum_eq_zero
        intro z hz
        have he := Finset.card_le_one.mp hk x (Finset.mem_compl.mpr hx) z hz
        subst z
        exact hf.2.1 x
      rw [he,neg_zero,zero_div]
    · exfalso
      exact hxy (Finset.card_le_one.mp hk x (Finset.mem_compl.mpr hx) y (Finset.mem_compl.mpr hy))
end CaputoPair

#print axioms CaputoPair.pairSum_small
#print axioms CaputoPair.pairAverage_zero_small
