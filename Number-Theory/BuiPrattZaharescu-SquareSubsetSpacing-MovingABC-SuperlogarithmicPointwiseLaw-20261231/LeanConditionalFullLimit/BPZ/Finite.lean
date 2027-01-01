import BPZ.Radical
open scoped BigOperators
namespace BPZ
noncomputable section
theorem two_factor_gap {n j : ℕ} (hn : 0 < n) (hj : 0 < j)
    (hsq : IsSquare (n*(n+j))) : n ≤ j^2 := by
  obtain ⟨r,hr⟩ := hsq
  have hr' : (r : ℤ)^2 = (n : ℤ)*(n+j) := by exact_mod_cast (by simpa [pow_two] using hr.symm : r^2=n*(n+j))
  have hn' : 0 < (n : ℤ) := by exact_mod_cast hn
  have hj' : 0 < (j : ℤ) := by exact_mod_cast hj
  have h0 : 0 ≤ (r : ℤ) := by positivity
  have hlt : 2*(r:ℤ) < 2*n+j := by
    by_contra! hh
    have := mul_nonneg (show 0 ≤ 2*(r:ℤ)-(2*n+j) by omega) (show 0 ≤ 2*(r:ℤ)+(2*n+j) by omega)
    nlinarith
  have hmul := mul_nonneg (show 0 ≤ 2*(n:ℤ)+j-2*r-1 by omega) (show 0 ≤ 2*(n:ℤ)+j+2*r by omega)
  have hgap : (n:ℤ) ≤ (j:ℤ)^2 := by nlinarith
  exact_mod_cast hgap
theorem log_shiftProd_le {n t : ℕ} {J : Finset ℕ} (hn : 0 < n)
    (ht : ∀ j ∈ J, j ≤ t) :
    Real.log (shiftProd n J) ≤ (J.card : ℝ) * Real.log (n+t) := by
  unfold shiftProd
  rw [Nat.cast_prod, Real.log_prod (fun j _ => by positivity)]
  calc
    _ ≤ ∑ j ∈ J, Real.log (↑n+↑t) := Finset.sum_le_sum fun j hj =>
      Real.log_le_log (by positivity) (by exact_mod_cast Nat.add_le_add_left (ht j hj) n)
    _ = _ := by simp
theorem log_shiftProd_le_expanded {n t : ℕ} {J : Finset ℕ} (hn : 0 < n)
    (ht : ∀ j ∈ J, j ≤ t) :
    Real.log (shiftProd n J) ≤ (J.card : ℝ) * (Real.log n + Real.log (1+(t:ℝ)/n)) := by
  refine (log_shiftProd_le hn ht).trans_eq ?_
  congr 1
  rw [← Real.log_mul (by positivity) (by positivity)]
  congr 1
  field_simp
/-- The precise uniform fixed-degree moving-form bound after specializing to shift products. -/
def MovingEstimate (C : ℕ → ℝ) : Prop :=
  ∀ (n t : ℕ) (J : Finset ℕ), 2 ≤ n → 3 ≤ J.card →
  0 ∈ J → (∀ j ∈ J, j ≤ t) →
  ((J.card:ℝ)-1-1/4)*Real.log n - C J.card*(1+J.card*Real.log (1+(t:ℝ))) ≤ logRad (shiftProd n J)
def error (C : ℕ → ℝ) (k n t : ℕ) : ℝ :=
  2*C k*(1+k*Real.log (1+(t:ℝ))) + k*Real.log (1+(t:ℝ)/n)
theorem subcollection_lower {C : ℕ → ℝ} (hM : MovingEstimate C)
    {n t : ℕ} {J : Finset ℕ} (hn : 2 ≤ n) (hk : 3 ≤ J.card)
    (hz : 0 ∈ J) (ht : ∀ j ∈ J, j ≤ t) :
    ((J.card:ℝ)-5/2)*Real.log n - error C J.card n t ≤ logSingle (shiftProd n J) := by
  have h1 := hM n t J hn hk hz ht
  have h2 := logRad_bound (shiftProd n J)
  have h3 := log_shiftProd_le_expanded (show 0<n by omega) ht
  unfold error
  linarith
/-- Finite conditional exclusion with explicit thresholds, for any interval width. -/
theorem finite_exclusion {C : ℕ → ℝ} (hM : MovingEstimate C)
    {n t L : ℕ} (hn : 2 ≤ n) (hL : 3 ≤ L)
    (hbig : theta t < ((L:ℝ)-5/2)*Real.log n-error C L n t)
    (hsmall : ∀ k : ℕ, 3 ≤ k → k < L → error C k n t < ((k:ℝ)-5/2)*Real.log n)
    (hgap : t^2 < n) (hns : ¬IsSquare n)
    {K : Finset ℕ} (hz : 0 ∈ K) (ht : ∀ j ∈ K, j ≤ t) :
    ¬ IsSquare (shiftProd n K) := by
  intro hs
  by_cases hKL : L ≤ K.card
  · have hK0 := Finset.card_erase_of_mem hz
    have hbound : L-1 ≤ (K.erase 0).card := by omega
    obtain ⟨J,hJ,hc⟩ := Finset.exists_subset_card_eq hbound
    let S := insert 0 J
    have hnJ : 0 ∉ J := fun h => (Finset.notMem_erase 0 K) (hJ h)
    have hS : S ⊆ K := Finset.insert_subset hz (hJ.trans (Finset.erase_subset _ _))
    have hSc : S.card = L := by rw [Finset.card_insert_of_notMem hnJ,hc]; omega
    have hlow := subcollection_lower hM hn (hSc ▸ hL : 3 ≤ S.card)
      (Finset.mem_insert_self 0 J) (fun j hj => ht j (hS hj))
    have hhigh := logSingle_confined (show 0<n by omega) hS ht hs
    rw [hSc] at hlow
    linarith
  · have hcard : K.card < L := by omega
    by_cases hk3 : 3 ≤ K.card
    · have hlow := subcollection_lower hM hn hk3 hz ht
      rw [logSingle_square hs] at hlow
      linarith [hsmall K.card hk3 hcard]
    · have hpos : 0 < K.card := Finset.card_pos.mpr ⟨0,hz⟩
      have hcases : K.card=1 ∨ K.card=2 := by omega
      rcases hcases with h1|h2
      · have he : K = {0} := by
          obtain ⟨a,ha⟩ := Finset.card_eq_one.mp h1
          rw [ha] at hz ⊢
          simp at hz
          simp [hz]
        rw [he] at hs
        exact hns (by simpa [shiftProd] using hs)
      · have he := Finset.card_erase_of_mem hz
        rw [h2] at he
        obtain ⟨j,hj⟩ := Finset.card_eq_one.mp he
        have hmem : j ∈ K.erase 0 := by rw [hj]; simp
        have hj0 : 0 < j := by have := (Finset.mem_erase.mp hmem).1; omega
        have hK : K = insert 0 {j} := by rw [← hj, Finset.insert_erase hz]
        rw [hK, shiftProd, Finset.prod_insert (by simp; omega : 0 ∉ ({j}:Finset ℕ)),Finset.prod_singleton, Nat.add_zero] at hs
        have hgapj := two_factor_gap (show 0<n by omega) hj0 hs
        have hjt := ht j (Finset.mem_of_mem_erase hmem)
        have := Nat.pow_le_pow_left hjt 2
        omega
end
end BPZ

#print axioms BPZ.two_factor_gap
#print axioms BPZ.log_shiftProd_le
#print axioms BPZ.log_shiftProd_le_expanded
#print axioms BPZ.MovingEstimate
#print axioms BPZ.error
#print axioms BPZ.subcollection_lower
#print axioms BPZ.finite_exclusion
