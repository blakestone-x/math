import ReverseProbabilitySpectral
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Order.Field.GeomSum
noncomputable section
namespace AldousLi
open scoped BigOperators

def trimThreshold (n r t g D : ℝ) :=
  (Real.exp 1-1)*D + (2/t)*max (Real.log (256*n/(t*g*r))) 0

theorem threshold_at_least_half (n r t g D : ℝ) (ht : 0<t) (hg : 0≤g) (hD : g≤2*D) :
    g/2≤trimThreshold n r t g D := by
  have hd : 0≤D := by linarith
  have h0 : 0≤(2/t)*max (Real.log (256*n/(t*g*r))) 0 := by positivity
  unfold trimThreshold
  nlinarith [Real.exp_one_gt_two, mul_nonneg (show 0≤Real.exp 1-2 by linarith [Real.exp_one_gt_two]) hd]

theorem threshold_cap (n r t g D : ℝ) (hn : 0<n) (hr : 0<r) (ht : 0<t) (hg : 0<g)
    (hD : g≤2*D) (hrn : 4*r≤n)
    (hobs : 32*Real.log (Real.exp 1*n/r)≤t*g) :
    2*trimThreshold n r t g D≤6*D := by
  have hnr : 1≤n/r := (le_div_iff₀ hr).mpr (by linarith)
  have hl : 0≤Real.log (n/r) := Real.log_nonneg hnr
  have he : Real.log (Real.exp 1*n/r)=1+Real.log (n/r) := by
    rw [mul_div_assoc,Real.log_mul (Real.exp_ne_zero _) (by positivity),Real.log_exp]
  rw [he] at hobs
  have htg : 1≤t*g := by linarith
  have harg : 256*n/(t*g*r)≤256*(n/r) := by
    rw [div_le_iff₀ (by positivity : 0<t*g*r)]
    field_simp
    nlinarith [mul_le_mul_of_nonneg_right htg (by positivity : 0≤256*n)]
  have hlo : Real.log (256*n/(t*g*r))≤Real.log (256*(n/r)) :=
    Real.log_le_log (by positivity) harg
  have hlog256 : 0≤Real.log 256 := Real.log_nonneg (by norm_num)
  have hlog : Real.log (256*(n/r))=(Real.log 256)+Real.log (n/r) := by
    rw [Real.log_mul (by norm_num) (by positivity)]
  rw [hlog] at hlo
  have hmax : max (Real.log (256*n/(t*g*r))) 0≤(Real.log 256+1)*(1+Real.log (n/r)) := by
    apply max_le
    · nlinarith [mul_nonneg hlog256 hl]
    · positivity
  have htime : (4/t)*(1+Real.log (n/r))≤g/8 := by
    rw [div_mul_eq_mul_div,div_le_iff₀ ht]
    linarith
  have hbound : (4/t)*max (Real.log (256*n/(t*g*r))) 0≤(Real.log 256+1)*g/8 := by
    have hh := mul_le_mul_of_nonneg_left hmax (by positivity : 0≤4/t)
    have hh' := mul_le_mul_of_nonneg_left htime (by positivity : 0≤Real.log 256+1)
    linarith
  have hlog8 : Real.log 256=8*Real.log 2 := by
    rw [show (256:ℝ)=2^8 by norm_num,Real.log_pow]
    norm_num
  have hconstant : 2*(Real.exp 1-1)+(Real.log 256+1)/4≤6 := by
    rw [hlog8]
    linarith [Real.exp_one_lt_d9,Real.log_two_lt_d9]
  have hd : 0≤D := by linarith
  calc
    _ = 2*(Real.exp 1-1)*D+(4/t)*max (Real.log (256*n/(t*g*r))) 0 := by unfold trimThreshold; ring
    _ ≤ 2*(Real.exp 1-1)*D+(Real.log 256+1)*g/8 := add_le_add le_rfl hbound
    _ ≤ 2*(Real.exp 1-1)*D+(Real.log 256+1)*D/4 := by
      nlinarith [mul_le_mul_of_nonneg_left hD (show 0≤Real.log 256+1 by positivity)]
    _ = (2*(Real.exp 1-1)+(Real.log 256+1)/4)*D := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hconstant hd

theorem threshold_exponential (n r t g D : ℝ) (hn : 0<n) (hr : 0<r) (ht : 0<t) (hg : 0<g) :
    n*Real.exp (-(t*trimThreshold n r t g D)/2+(Real.exp 1-1)*t*D/2)≤t*g*r/256 := by
  have he : -(t*trimThreshold n r t g D)/2+(Real.exp 1-1)*t*D/2 =
      -max (Real.log (256*n/(t*g*r))) 0 := by
    unfold trimThreshold
    field_simp
    ring
  rw [he]
  have harg : 0<256*n/(t*g*r) := by positivity
  have h1 : Real.exp (-max (Real.log (256*n/(t*g*r))) 0)≤Real.exp (-Real.log (256*n/(t*g*r))) :=
    Real.exp_le_exp.mpr (neg_le_neg (le_max_left _ _))
  have heq : Real.exp (-Real.log (256*n/(t*g*r)))=(256*n/(t*g*r))⁻¹ := by rw [Real.exp_neg,Real.exp_log harg]
  rw [heq] at h1
  calc
    _ ≤ n*(256*n/(t*g*r))⁻¹ := mul_le_mul_of_nonneg_left h1 hn.le
    _ = _ := by rw [inv_div]; field_simp

end AldousLi

#print axioms AldousLi.trimThreshold
#print axioms AldousLi.threshold_at_least_half
#print axioms AldousLi.threshold_cap
#print axioms AldousLi.threshold_exponential
