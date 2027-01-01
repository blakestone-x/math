import BPZ.Limit
import Mathlib.NumberTheory.Primorial
open scoped BigOperators Topology
open Filter Asymptotics
namespace BPZ
noncomputable section
theorem theta_bound (t : ℕ) : theta t ≤ Real.log 4*t := by
  have h : theta t = Real.log (primorial t) := by
    unfold theta primorial
    rw [Nat.cast_prod, Real.log_prod]
    intro p hp
    have hprime := (Finset.mem_filter.mp hp).2
    exact_mod_cast hprime.ne_zero
  rw [h, mul_comm (Real.log 4), ← Real.log_pow]
  exact Real.log_le_log (by exact_mod_cast primorial_pos t) (by exact_mod_cast primorial_le_four_pow t)
theorem eventually_gap {A : ℝ} (hA : 0 < A) :
    ∀ᶠ n : ℕ in atTop, ∀ t : ℕ, (t:ℝ) ≤ A*Real.log n → t^2 < n := by
  have hb : 0 < 1/(2*A^2) := by positivity
  have h := (tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    ((Real.isLittleO_pow_log_id_atTop (n:=2)).bound hb)
  filter_upwards [eventually_ge_atTop (1:ℕ), eventually_log_large 0, h] with n hn hlog h t ht
  change ‖(Real.log (n:ℝ))^2‖ ≤ (1/(2*A^2))*‖(id (n:ℝ))‖ at h
  rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), id_eq, Real.norm_eq_abs, abs_of_nonneg (Nat.cast_nonneg n)] at h
  have hsq : (t:ℝ)^2 ≤ (A*Real.log n)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ (t:ℝ)+A*Real.log n by positivity)]
  have hmul := mul_le_mul_of_nonneg_left h (sq_nonneg A)
  have hApos : A ≠ 0 := ne_of_gt hA
  have hrewrite : A^2*(1/(2*A^2)*n)=(n:ℝ)/2 := by field_simp
  rw [hrewrite] at hmul
  have hn' : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
  exact_mod_cast (show (t:ℝ)^2 < n by nlinarith)
def Good (n t : ℕ) : Prop := ∃ J : Finset ℕ, 0 ∈ J ∧
  (∀ j ∈ J, j ≤ t) ∧ IsSquare (shiftProd n J)
theorem eventually_no_log_window {C : ℕ → ℝ} (hC : ∀ k, 0 ≤ C k)
    (hM : MovingEstimate C) (A : ℝ) (hA : 0<A) :
    ∀ᶠ n : ℕ in atTop, ¬IsSquare n → ∀ t : ℕ, (t:ℝ) ≤ A*Real.log n → ¬Good n t := by
  obtain ⟨L,hL⟩ := exists_nat_gt (Real.log 4*A+4)
  have hlog4 : 0 ≤ Real.log 4 := Real.log_nonneg (by norm_num)
  have hL3 : 3 ≤ L := by
    by_contra h
    have hh : (L:ℝ) < 3 := by exact_mod_cast (show L < 3 by omega)
    nlinarith
  have hfinite : ∀ᶠ n : ℕ in atTop, ∀ k ∈ Finset.range (L+1), ∀ t : ℕ,
      (t:ℝ) ≤ A*Real.log n → error C k n t ≤ (1/4)*Real.log n :=
    (Filter.eventually_all_finset _).2 fun k _ => eventually_error_small hC k hA (by norm_num)
  filter_upwards [eventually_ge_atTop (2:ℕ), eventually_log_large 1, eventually_gap hA, hfinite] with n hn hlog hgap herr
  intro hns t ht hg
  obtain ⟨K,hz,hK,hs⟩ := hg
  have Hbig : theta t < ((L:ℝ)-5/2)*Real.log n-error C L n t := by
    have hh := herr L (by simp) t ht
    have hth := (theta_bound t).trans (mul_le_mul_of_nonneg_left ht hlog4)
    have hmul : (Real.log 4*A+4)*Real.log n < (L:ℝ)*Real.log n :=
      mul_lt_mul_of_pos_right hL (by linarith)
    nlinarith
  have Hsmall : ∀ k : ℕ, 3 ≤ k → k < L → error C k n t < ((k:ℝ)-5/2)*Real.log n := by
    intro k hk hkL
    have hh := herr k (by simp; omega) t ht
    have hkR : (3:ℝ) ≤ k := by exact_mod_cast hk
    nlinarith
  exact finite_exclusion hM hn hL3 Hbig Hsmall (hgap t ht) hns hz hK hs
theorem good_exists (n : ℕ) : ∃ t, Good n t := by
  by_cases h : n=0
  · subst n; refine ⟨0,{0},by simp,by simp,?_⟩; exact ⟨0,by simp [shiftProd]⟩
  · refine ⟨3*n,{0,3*n},by simp,?_,?_⟩
    · intro j hj; simp at hj; rcases hj with rfl|rfl <;> omega
    · refine ⟨2*n,?_⟩
      rw [shiftProd,Finset.prod_insert (by simp; omega : 0 ∉ ({3*n}:Finset ℕ)), Finset.prod_singleton,Nat.add_zero]
      ring
local instance (n : ℕ) : DecidablePred (Good n) := Classical.decPred _
def tMin (n : ℕ) : ℕ := Nat.find (good_exists n)
theorem good_tMin (n : ℕ) : Good n (tMin n) := Nat.find_spec (good_exists n)
theorem tMin_le {n t : ℕ} (hg : Good n t) : tMin n ≤ t := Nat.find_min' (good_exists n) hg
/-- Literal eventual divergence of the minimal square-subset interval along nonsquares. -/
theorem logarithmic_spacing {C : ℕ → ℝ} (hC : ∀ k, 0 ≤ C k) (hM : MovingEstimate C) :
    ∀ A : ℝ, ∀ᶠ n : ℕ in atTop, ¬IsSquare n →
      A < (tMin n : ℝ)/Real.log n := by
  intro A
  let B := max A 1
  have hB : 0<B := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  filter_upwards [eventually_no_log_window hC hM B hB, eventually_log_large 1] with n h hn hns
  have hb : B*Real.log n < (tMin n:ℝ) := by
    by_contra! hle
    exact h hns (tMin n) hle (good_tMin n)
  exact (le_max_left A 1).trans_lt ((lt_div_iff₀ (by linarith : 0<Real.log n)).2 hb)
end
end BPZ

#print axioms BPZ.theta_bound
#print axioms BPZ.eventually_gap
#print axioms BPZ.Good
#print axioms BPZ.eventually_no_log_window
#print axioms BPZ.good_exists
#print axioms BPZ.tMin
#print axioms BPZ.good_tMin
#print axioms BPZ.tMin_le
#print axioms BPZ.logarithmic_spacing
