import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
namespace TemperedRadicalFormal
noncomputable def outerRad (r : ℝ) : ℝ := Real.sqrt ((1 + Real.sqrt (1+4*r^2))/2)
noncomputable def gap (r : ℝ) : ℝ := outerRad r - 1
theorem inner_nonneg (r : ℝ) : 0 ≤ 1+4*r^2 := by positivity
theorem inner_ge_one (r : ℝ) : 1 ≤ Real.sqrt (1+4*r^2) := by
  have h := Real.sq_sqrt (inner_nonneg r)
  have hn := Real.sqrt_nonneg (1+4*r^2)
  nlinarith [sq_nonneg r]
theorem outer_square (r : ℝ) : (outerRad r)^2 = (1+Real.sqrt (1+4*r^2))/2 := by
 unfold outerRad
 exact Real.sq_sqrt (by positivity)
theorem outer_ge_one (r : ℝ) : 1 ≤ outerRad r := by
 have h := outer_square r
 have hn : 0 ≤ outerRad r := Real.sqrt_nonneg _
 nlinarith [inner_ge_one r]
theorem exact_rationalization (r : ℝ) :
 gap r * ((Real.sqrt (1+4*r^2)+1)*(outerRad r+1)) = 2*r^2 := by
 unfold gap
 calc
  (outerRad r-1)*((Real.sqrt (1+4*r^2)+1)*(outerRad r+1)) =
    ((outerRad r)^2-1)*(Real.sqrt (1+4*r^2)+1) := by ring
  _ = 2*r^2 := by rw [outer_square]; nlinarith [Real.sq_sqrt (inner_nonneg r)]
theorem gap_nonneg (r : ℝ) : 0 ≤ gap r := sub_nonneg.mpr (outer_ge_one r)
theorem quadratic_upper (r : ℝ) : gap r ≤ r^2/2 := by
 have hi := inner_ge_one r
 have ho := outer_ge_one r
 have hg := gap_nonneg r
 have hprod : 4 ≤ (Real.sqrt (1+4*r^2)+1)*(outerRad r+1) := by nlinarith
 have h := mul_le_mul_of_nonneg_left hprod hg
 rw [exact_rationalization] at h
 linarith
theorem small_lower (r : ℝ) (hr : 0 ≤ r) (h1 : r ≤ 1) : r^2/6 ≤ gap r := by
 have hi0 := Real.sqrt_nonneg (1+4*r^2)
 have hi := Real.sq_sqrt (inner_nonneg r)
 have hsmall : Real.sqrt (1+4*r^2) ≤ 3 := by
   have hrs : r^2 ≤ 1 := by nlinarith
   nlinarith
 have ho : outerRad r ≤ 2 := by
   have hs := outer_square r
   have ho0 : 0 ≤ outerRad r := Real.sqrt_nonneg _
   nlinarith
 have hprod : (Real.sqrt (1+4*r^2)+1)*(outerRad r+1) ≤ 12 :=
   calc
    _ ≤ (4:ℝ)*3 := mul_le_mul (by linarith) (by linarith)
       (by linarith [outer_ge_one r]) (by norm_num)
    _ = 12 := by norm_num
 have h := mul_le_mul_of_nonneg_left hprod (gap_nonneg r)
 rw [exact_rationalization] at h
 linarith
theorem large_lower (r : ℝ) (hr : 1 ≤ r) : Real.sqrt r/6 ≤ gap r := by
 have hi0 := Real.sqrt_nonneg (1+4*r^2)
 have hi := Real.sq_sqrt (inner_nonneg r)
 have hr0 : 0 ≤ r := by linarith
 have hs0 := Real.sqrt_nonneg r
 have hs := Real.sq_sqrt hr0
 have hs1 : 1 ≤ Real.sqrt r := by nlinarith
 have hiU : Real.sqrt (1+4*r^2) ≤ 3*r := by
   have hq : 1 ≤ r^2 := by nlinarith
   nlinarith
 have hoU : outerRad r ≤ 2*Real.sqrt r := by
   have h := outer_square r
   have h0 : 0 ≤ outerRad r := Real.sqrt_nonneg _
   nlinarith
 have hprod : (Real.sqrt (1+4*r^2)+1)*(outerRad r+1) ≤ (4*r)*(3*Real.sqrt r) :=
   mul_le_mul (by linarith) (by linarith) (by linarith [outer_ge_one r]) (by positivity)
 have hb := mul_le_mul_of_nonneg_left hprod (gap_nonneg r)
 rw [exact_rationalization] at hb
 have hpos : 0 < r*Real.sqrt r := by positivity
 by_contra! hbad
 have hlt := mul_lt_mul_of_pos_right hbad hpos
 nlinarith [show (Real.sqrt r/6)*(r*Real.sqrt r)=r^2/6 by rw [← mul_assoc]; ring_nf; nlinarith [congrArg (fun x : ℝ => x*r) hs]]
theorem uniform_lower (r : ℝ) (hr : 0 ≤ r) :
 min (r^2) (Real.sqrt r)/6 ≤ gap r := by
 by_cases h : r ≤ 1
 · exact le_trans (div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)) (small_lower r hr h)
 · exact le_trans (div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)) (large_lower r (by linarith))
theorem fractional_upper (r : ℝ) (hr : 0 ≤ r) : gap r ≤ Real.sqrt r := by
 have hi := Real.sq_sqrt (inner_nonneg r)
 have hi0 := Real.sqrt_nonneg (1+4*r^2)
 have hs := Real.sq_sqrt hr
 have hs0 := Real.sqrt_nonneg r
 have h₁ : Real.sqrt (1+4*r^2) ≤ 1+2*r := by nlinarith
 have h₂ := outer_square r
 have h₃ : 0 ≤ outerRad r := Real.sqrt_nonneg _
 unfold gap
 nlinarith
noncomputable def multiplier (k x : ℝ) : ℝ := k^2/2 * gap (x/k)
theorem multiplier_quadratic_upper (k x : ℝ) (hk : 0 < k) :
 multiplier k x ≤ x^2/4 := by
 unfold multiplier
 have h := mul_le_mul_of_nonneg_left (quadratic_upper (x/k)) (show 0 ≤ k^2/2 by positivity)
 calc
  k^2/2 * gap (x/k) ≤ k^2/2 * ((x/k)^2/2) := h
  _ = x^2/4 := by field_simp; ring
theorem multiplier_fractional_upper (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) :
 multiplier k x ≤ (k*Real.sqrt k)*Real.sqrt x/2 := by
 unfold multiplier
 have h := mul_le_mul_of_nonneg_left (fractional_upper (x/k) (by positivity)) (show 0 ≤ k^2/2 by positivity)
 have hsq := Real.sq_sqrt hk.le
 have hnp : Real.sqrt k ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hk)
 calc
  k^2/2 * gap (x/k) ≤ k^2/2 * Real.sqrt (x/k) := h
  _ = (k*Real.sqrt k)*Real.sqrt x/2 := by
    rw [Real.sqrt_div hx]
    field_simp
    rw [hsq]
    ring
theorem multiplier_lower (k x : ℝ) (hk : 0 < k) (hx : 0 ≤ x) :
 min (x^2) ((k*Real.sqrt k)*Real.sqrt x)/12 ≤ multiplier k x := by
 unfold multiplier
 have h := uniform_lower (x/k) (by positivity)
 by_cases hs : (x/k)^2 ≤ Real.sqrt (x/k)
 · rw [min_eq_left hs] at h
   have hm := mul_le_mul_of_nonneg_left h (show 0 ≤ k^2/2 by positivity)
   have he : k^2/2*((x/k)^2/6)=x^2/12 := by field_simp; ring
   rw [he] at hm
   exact le_trans (div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)) hm
 · rw [min_eq_right (by linarith)] at h
   have hm := mul_le_mul_of_nonneg_left h (show 0 ≤ k^2/2 by positivity)
   have he : k^2/2*(Real.sqrt (x/k)/6)=(k*Real.sqrt k)*Real.sqrt x/12 := by
     rw [Real.sqrt_div hx]
     have hsq := Real.sq_sqrt hk.le
     have hnp := ne_of_gt (Real.sqrt_pos.2 hk)
     field_simp
     rw [hsq]
     ring
   rw [he] at hm
   exact le_trans (div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)) hm
end TemperedRadicalFormal
#print axioms TemperedRadicalFormal.inner_nonneg
#print axioms TemperedRadicalFormal.inner_ge_one
#print axioms TemperedRadicalFormal.outer_square
#print axioms TemperedRadicalFormal.outer_ge_one
#print axioms TemperedRadicalFormal.exact_rationalization
#print axioms TemperedRadicalFormal.gap_nonneg
#print axioms TemperedRadicalFormal.quadratic_upper
#print axioms TemperedRadicalFormal.small_lower
#print axioms TemperedRadicalFormal.large_lower
#print axioms TemperedRadicalFormal.uniform_lower
#print axioms TemperedRadicalFormal.fractional_upper
#print axioms TemperedRadicalFormal.multiplier_quadratic_upper
#print axioms TemperedRadicalFormal.multiplier_fractional_upper
#print axioms TemperedRadicalFormal.multiplier_lower
