import BPZ.Main
open scoped BigOperators Topology
open Filter
namespace BPZ
noncomputable section
def radical (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors, p
def singles (m : ℕ) : ℕ := ∏ p ∈ singlePrimes m, p
theorem logRad_literal (m : ℕ) : logRad m = Real.log (radical m) := by
  unfold logRad radical
  rw [Nat.cast_prod, Real.log_prod]
  intro p hp
  exact_mod_cast (Nat.prime_of_mem_primeFactors hp).ne_zero
theorem logSingle_literal (m : ℕ) : logSingle m = Real.log (singles m) := by
  unfold logSingle singles
  rw [Nat.cast_prod, Real.log_prod]
  intro p hp
  exact_mod_cast (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1).ne_zero
theorem good_iff_subset (n t : ℕ) : Good n t ↔
    ∃ J : Finset ℕ, J ⊆ Finset.Icc 1 t ∧ IsSquare (n*shiftProd n J) := by
  constructor
  · rintro ⟨K,hz,hK,h⟩
    refine ⟨K.erase 0,?_,?_⟩
    · intro j hj
      have hmem := Finset.mem_erase.mp hj
      exact Finset.mem_Icc.mpr ⟨by omega, hK j hmem.2⟩
    · have he : shiftProd n K = n*shiftProd n (K.erase 0) := by
        conv_lhs => rw [← Finset.insert_erase hz]
        simp [shiftProd, Finset.prod_insert (Finset.notMem_erase _ _)]
      rwa [← he]
  · rintro ⟨J,hJ,h⟩
    have hz : 0 ∉ J := by intro h0; have := (Finset.mem_Icc.mp (hJ h0)).1; omega
    refine ⟨insert 0 J,Finset.mem_insert_self _ _,?_,?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl|hj
      · omega
      · exact (Finset.mem_Icc.mp (hJ hj)).2
    · simpa [shiftProd,Finset.prod_insert hz] using h
theorem tMin_zero_iff (n : ℕ) : tMin n = 0 ↔ IsSquare n := by
  constructor
  · intro h
    have hh := good_tMin n
    rw [h,good_iff_subset] at hh
    obtain ⟨J,hJ,hQ⟩ := hh
    have hh : J = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro j hj
      have := Finset.mem_Icc.mp (hJ hj)
      omega
    simpa [hh,shiftProd] using hQ
  · intro h
    apply Nat.eq_zero_of_le_zero
    apply tMin_le
    rw [good_iff_subset]
    exact ⟨∅,Finset.empty_subset _, by simpa [shiftProd] using h⟩
/-- Full literal moving-radical input, stated directly in terms of the integer radical. -/
def MovingLiteral (C : ℕ → ℝ) : Prop :=
  ∀ (n t : ℕ) (J : Finset ℕ), 2 ≤ n → 3 ≤ J.card →
  0 ∈ J → (∀ j ∈ J, j ≤ t) →
  ((J.card:ℝ)-1-1/4)*Real.log n - C J.card*(1+J.card*Real.log (1+(t:ℝ))) ≤ Real.log (radical (shiftProd n J))
theorem conditional_full_limit {C : ℕ → ℝ} (hC : ∀ k, 0 ≤ C k) (hM : MovingLiteral C) :
    ∀ A : ℝ, ∀ᶠ n : ℕ in atTop, ¬IsSquare n →
      A < (tMin n : ℝ)/Real.log n := by
  apply logarithmic_spacing hC
  intro n t J hn hk hz ht
  rw [logRad_literal]
  exact hM n t J hn hk hz ht
end
end BPZ

#print axioms BPZ.radical
#print axioms BPZ.singles
#print axioms BPZ.logRad_literal
#print axioms BPZ.logSingle_literal
#print axioms BPZ.good_iff_subset
#print axioms BPZ.tMin_zero_iff
#print axioms BPZ.MovingLiteral
#print axioms BPZ.conditional_full_limit
