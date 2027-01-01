import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace BPZ
noncomputable section
def logRad (m : ℕ) : ℝ := ∑ p ∈ m.primeFactors, Real.log p
def singlePrimes (m : ℕ) : Finset ℕ := m.primeFactors.filter fun p => m.factorization p = 1
def logSingle (m : ℕ) : ℝ := ∑ p ∈ singlePrimes m, Real.log p
def theta (t : ℕ) : ℝ := ∑ p ∈ (Finset.range (t+1)).filter Nat.Prime, Real.log p
def shiftProd (n : ℕ) (J : Finset ℕ) : ℕ := ∏ j ∈ J, (n+j)
theorem shiftProd_pos {n : ℕ} (hn : 0 < n) (J : Finset ℕ) : 0 < shiftProd n J := by
  exact Finset.prod_pos fun j _ => by omega
theorem logRad_bound (m : ℕ) : 2 * logRad m ≤ Real.log m + logSingle m := by
  rw [Real.log_nat_eq_sum_factorization, Finsupp.sum, Nat.support_factorization]
  unfold logRad logSingle singlePrimes
  rw [Finset.mul_sum, Finset.sum_filter, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro p hp
  have hpos : 0 < m.factorization p := by
    have := (Finsupp.mem_support_iff.mp (show p ∈ m.factorization.support by simpa using hp))
    omega
  by_cases h : m.factorization p = 1
  · simp [h]; ring_nf; exact le_refl _
  · have htwo : (2 : ℝ) ≤ m.factorization p := by exact_mod_cast (show 2 ≤ m.factorization p by omega)
    simp [h]
    exact mul_le_mul_of_nonneg_right htwo (Real.log_natCast_nonneg _)
theorem prime_mem_single {n : ℕ} {J : Finset ℕ} {p : ℕ}
    (hn : 0 < n) (hp : p ∈ singlePrimes (shiftProd n J)) :
    ∃ j ∈ J, p ∣ n+j := by
  have hv := (Finset.mem_filter.mp hp).2
  unfold shiftProd at hv
  rw [Nat.factorization_prod_apply (fun j _ => by omega : ∀ j ∈ J, n+j ≠ 0)] at hv
  by_contra! h
  have hz : ∑ j ∈ J, (n+j).factorization p = 0 := Finset.sum_eq_zero fun j hj =>
    Nat.factorization_eq_zero_of_not_dvd (h j hj)
  omega
theorem square_fact_even {m : ℕ} (h : IsSquare m) (p : ℕ) : Even (m.factorization p) := by
  obtain ⟨r, rfl⟩ := h
  rw [← pow_two, Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
  exact ⟨r.factorization p, by omega⟩
theorem single_primes_square_empty {m : ℕ} (h : IsSquare m) : singlePrimes m = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro p hp
  have he := square_fact_even h p
  rw [(Finset.mem_filter.mp hp).2] at he
  norm_num at he
theorem logSingle_square {m : ℕ} (h : IsSquare m) : logSingle m = 0 := by
  simp [logSingle, single_primes_square_empty h]
theorem single_confined {n t : ℕ} {J K : Finset ℕ}
    (hn : 0 < n) (hsub : J ⊆ K) (ht : ∀ j ∈ K, j ≤ t)
    (hsq : IsSquare (shiftProd n K)) :
    singlePrimes (shiftProd n J) ⊆ (Finset.range (t+1)).filter Nat.Prime := by
  intro p hp
  have hprime := Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1
  obtain ⟨i,hi,hpi⟩ := prime_mem_single hn hp
  have hev := square_fact_even hsq p
  have hval := (Finset.mem_filter.mp hp).2
  have hf (A : Finset ℕ) : (shiftProd n A).factorization p =
      ∑ j ∈ A, (n+j).factorization p := Nat.factorization_prod_apply (fun j _ => by omega)
  rw [hf J] at hval
  rw [hf K, ← Finset.sum_sdiff hsub, hval] at hev
  have hrest : ∑ j ∈ K \ J, (n+j).factorization p ≠ 0 := by
    intro h; rw [h, zero_add] at hev; norm_num at hev
  have hex : ∃ j ∈ K \ J, p ∣ n+j := by
    by_contra! h; exact hrest (Finset.sum_eq_zero fun j hj => Nat.factorization_eq_zero_of_not_dvd (h j hj))
  obtain ⟨j,hj,hpj⟩ := hex
  have hjK := (Finset.mem_sdiff.mp hj).1
  have hne : i ≠ j := by intro he; subst i; exact (Finset.mem_sdiff.mp hj).2 hi
  have hbound : p ≤ t := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hdiv : p ∣ j-i := by
        simpa [Nat.add_sub_add_left] using Nat.dvd_sub hpj hpi
      exact (Nat.le_of_dvd (by omega) hdiv).trans (by have := ht j hjK; omega)
    · have hdiv : p ∣ i-j := by
        simpa [Nat.add_sub_add_left] using Nat.dvd_sub hpi hpj
      exact (Nat.le_of_dvd (by omega) hdiv).trans (by have := ht i (hsub hi); omega)
  simp [hprime, Nat.lt_succ_iff.mpr hbound]
theorem logSingle_confined {n t : ℕ} {J K : Finset ℕ}
    (hn : 0 < n) (hsub : J ⊆ K) (ht : ∀ j ∈ K, j ≤ t)
    (hsq : IsSquare (shiftProd n K)) : logSingle (shiftProd n J) ≤ theta t := by
  exact Finset.sum_le_sum_of_subset_of_nonneg (single_confined hn hsub ht hsq)
    (fun p _ _ => Real.log_natCast_nonneg p)
end
end BPZ

#print axioms BPZ.logRad
#print axioms BPZ.singlePrimes
#print axioms BPZ.logSingle
#print axioms BPZ.theta
#print axioms BPZ.shiftProd
#print axioms BPZ.shiftProd_pos
#print axioms BPZ.logRad_bound
#print axioms BPZ.prime_mem_single
#print axioms BPZ.square_fact_even
#print axioms BPZ.single_primes_square_empty
#print axioms BPZ.logSingle_square
#print axioms BPZ.single_confined
#print axioms BPZ.logSingle_confined
