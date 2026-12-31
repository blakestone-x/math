import Amer.Conditional

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem large_good_mass (d : ℕ) (hm : d ≤ Fintype.card V) (S : Finset V) (mu : ℝ)
    (hmu : 0 < mu) (hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu) :
    (1/2:ℝ) ≤ event d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) := by
  classical
  have hsum : ∑ D : Finset V, (if ((D∩S).card:ℝ) ≤ 2*mu then 0 else U d D) ≤
      (∑ D : Finset V,U d D*((D∩S).card:ℝ))/(2*mu) := by
    rw [Finset.sum_div]
    apply Finset.sum_le_sum
    intro D _
    have hp := U_nonneg d D
    by_cases hD : ((D∩S).card:ℝ) ≤ 2*mu
    · simp [hD]; positivity
    · simp [hD]
      apply (le_div_iff₀ (by positivity : 0 < 2*mu)).mpr
      nlinarith [mul_nonneg hp (sub_nonneg.mpr (le_of_not_ge hD))]
  rw [source_first_moment d hm S] at hsum
  have hh : ∑ D : Finset V, (if ((D∩S).card:ℝ) ≤ 2*mu then 0 else U d D) =
      1 - event d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) := by
    rw [← U_total (V := V) d hm]
    unfold event
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro D _
    by_cases h : ((D∩S).card:ℝ) ≤ 2*mu <;> simp [h]
  rw [hh] at hsum
  have hbound : (S.card:ℝ)*d/Fintype.card V/(2*mu) ≤ 1/2 := by
    apply (div_le_iff₀ (by positivity : 0 < 2*mu)).mpr
    linarith
  linarith

theorem large_D_density (d : ℕ) (hm : d ≤ Fintype.card V) (S : Finset V) (mu : ℝ)
    (hmu : 0 < mu) (hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu) :
    density (conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu)) d 2 := by
  have h := large_good_mass d hm S mu hmu hmean
  convert condition_density d _ (1/2) (by norm_num) h using 1 <;> norm_num

theorem large_available (n k l d : ℝ) (mu a : ℝ)
    (hn : 0 < n) (hk : 0 < k) (hl : n/2 ≤ l)
    (hd : d < n/32) (hmu : mu ≤ k/32) (ha : a ≤ 2*mu) (ha0 : 0 ≤ a) :
    k/2 ≤ k-a ∧ l/2 ≤ l-(d-a) := by
  constructor <;> linarith

theorem large_preimage_X (n k z a d : ℝ) (hn : 0 < n) (hk : 0 < k)
    (hz : 0 < z) (hd : 0 ≤ d)
    (hmu : 1/4 < k*z/n) (ha : 0 ≤ a) (hab : a ≤ 2*(k*z/n)+1) :
    (4*a/k)*((n-d)/z) ≤ 24 := by
  have ha6 : a ≤ 6*(k*z/n) := by linarith
  have h1 : (4*a/k)*((n-d)/z) ≤ (4*a/k)*(n/z) := by
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact div_le_div_of_nonneg_right (by linarith) hz.le
  have h2 : (4*a/k)*(n/z) ≤ 24 := by
    have hh := (le_div_iff₀ hn).mp (show a/6 ≤ k*z/n by linarith)
    field_simp [hk.ne',hz.ne']
    nlinarith
  exact h1.trans h2

theorem large_preimage_Y (n l z d : ℝ) (hn : 0 < n)
    (hl : n/2 ≤ l) (hz : 0 < z) (hd : 0 ≤ d) :
    (4*z/l)*((n-d)/z) ≤ 8 := by
  have hl' : 0 < l := by linarith
  field_simp [hl'.ne',hz.ne']
  nlinarith [mul_nonneg hz.le hd,mul_nonneg hz.le (show 0 ≤ 2*l-n by linarith)]

theorem large_preimage_Z (n k l z a d : ℝ) (hn : 0 < n) (hk : 0 < k)
    (hl : n/2 ≤ l) (hz : 0 < z) (hd : 0 ≤ d) (hd' : d+1 ≤ n)
    (hmu : 1/4 < k*z/n) (ha : 0 ≤ a) (hab : a ≤ 2*(k*z/n)+1) :
    (8*a*(z+1)/(k*l))*((n-d)*(n-d-1)/(z*(z+1))) ≤ 96 := by
  have hl' : 0 < l := by linarith
  have ha6 : a ≤ 6*(k*z/n) := by linarith
  have h1 : (n-d)*(n-d-1) ≤ n*n := by
    exact mul_le_mul (by linarith) (by linarith) (by linarith) hn.le
  have h2 : 8*a*(z+1)/(k*l)*((n-d)*(n-d-1)/(z*(z+1))) ≤
      8*a*(z+1)/(k*l)*(n*n/(z*(z+1))) :=
    mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right h1 (by positivity)) (by positivity)
  have h3 : 8*a*(z+1)/(k*l)*(n*n/(z*(z+1))) ≤ 96 := by
    have ha' := (le_div_iff₀ hn).mp (show a/6 ≤ k*z/n by linarith)
    have hln : n ≤ 2*l := by linarith
    have hmul := mul_le_mul_of_nonneg_right hln (show 0 ≤ k*z by positivity)
    have hh : a*n*n ≤ 12*k*z*l := by
      have hm := mul_le_mul_of_nonneg_right ha' hn.le
      nlinarith
    field_simp [hk.ne',hl'.ne',hz.ne',show z+1 ≠ 0 by positivity]
    have hx := mul_le_mul_of_nonneg_right hh (show 0 ≤ z+1 by positivity)
    nlinarith
  exact h2.trans h3

end Amer
#print axioms Amer.large_good_mass
#print axioms Amer.large_D_density
#print axioms Amer.large_available
#print axioms Amer.large_preimage_X
#print axioms Amer.large_preimage_Y
#print axioms Amer.large_preimage_Z
