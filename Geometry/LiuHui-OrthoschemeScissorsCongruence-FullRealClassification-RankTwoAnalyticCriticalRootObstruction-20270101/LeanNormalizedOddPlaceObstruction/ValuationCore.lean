import Mathlib.RingTheory.Valuation.Basic
import Mathlib.Algebra.Order.AddGroupWithTop
import Mathlib.Algebra.Order.WithTop.Untop0
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
def val (v : AddValuation K (WithTop ℝ)) (x : K) : ℝ := (v x).untop₀
omit [CharZero K] in
theorem val_coe (v : AddValuation K (WithTop ℝ)) {x : K} (hx : x≠0) :
    (val v x : WithTop ℝ) = v x := WithTop.coe_untop₀_of_ne_top (v.ne_top_iff.mpr hx)
omit [CharZero K] in
theorem val_mul (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0) :
    val v (x*y)=val v x+val v y := by
  simp only [val,v.map_mul,WithTop.untop₀_add (v.ne_top_iff.mpr hx) (v.ne_top_iff.mpr hy)]
omit [CharZero K] in
theorem val_inv (v : AddValuation K (WithTop ℝ)) (x : K) : val v x⁻¹= -val v x := by
  simp [val,v.map_inv]
omit [CharZero K] in
theorem val_neg (v : AddValuation K (WithTop ℝ)) (x : K) : val v (-x)= val v x := by simp [val]
omit [CharZero K] in
theorem val_one (v : AddValuation K (WithTop ℝ)) : val v 1=0 := by simp [val]
omit [CharZero K] in
theorem val_pow (v : AddValuation K (WithTop ℝ)) {x : K} (hx : x≠0) (n : ℕ) :
    val v (x^n)=n*val v x := by
  induction n with
  | zero => simp [val_one]
  | succ n ih => rw [pow_succ,val_mul v (pow_ne_zero _ hx) hx,ih]; push_cast; ring
omit [CharZero K] in
theorem val_div (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0) :
    val v (x/y)=val v x-val v y := by rw [div_eq_mul_inv,val_mul v hx (inv_ne_zero hy),val_inv]; ring
theorem val_two_nonneg (v : AddValuation K (WithTop ℝ)) : 0 ≤ val v (2:K) := by
  have h := v.map_add (1:K) 1
  simp only [v.map_one,min_self,one_add_one_eq_two] at h
  rw [← val_coe v (by norm_num : (2:K)≠0)] at h
  exact_mod_cast h
theorem val_four_nonneg (v : AddValuation K (WithTop ℝ)) : 0 ≤ val v (4:K) := by
  rw [show (4:K)=2*2 by norm_num,val_mul v (by norm_num) (by norm_num)]
  linarith [val_two_nonneg v]
theorem val_root_one (v : AddValuation K (WithTop ℝ)) {x : K}
    (h : ∃ n : ℕ, 0<n ∧ x^n=1) : val v x=0 := by
  obtain ⟨n,hn,hx⟩ := h
  have hx0 : x≠0 := by intro he; rw [he,zero_pow hn.ne'] at hx; exact zero_ne_one hx
  have h' := val_pow v hx0 n
  rw [hx,val_one] at h'
  exact (mul_eq_zero.mp h'.symm).resolve_left (by exact_mod_cast hn.ne')
omit [CharZero K] in
theorem val_sum_unique (v : AddValuation K (WithTop ℝ)) {x y z : K}
    (hx : x≠0) (hy : y≠0) (hz : z≠0)
    (hxy : val v x < val v y) (hxz : val v x < val v z) :
    x+y+z≠0 ∧ val v (x+y+z)=val v x := by
  have hxy' : v x < v y := by rw [← val_coe v hx,← val_coe v hy]; exact_mod_cast hxy
  have hxz' : v x < v z := by rw [← val_coe v hx,← val_coe v hz]; exact_mod_cast hxz
  have h1 := v.map_add_eq_of_lt_left hxy'
  have h2 := v.map_add_eq_of_lt_left (show v (x+y) < v z by rw [h1]; exact hxz')
  rw [h1] at h2
  refine ⟨v.ne_top_iff.mp (h2 ▸ v.ne_top_iff.mpr hx),?_⟩
  simp [val,h2]
theorem val_plus_minus (v : AddValuation K (WithTop ℝ)) {x : K} (hx : x≠0)
    (h : val v x≠0) (ε : K) (hε : ε^2=1) :
    (2+ε*x+ε*x⁻¹≠0 ∧ val v (2+ε*x+ε*x⁻¹)= -|val v x|) := by
  have he : ε≠0 := by intro he; rw [he] at hε; norm_num at hε
  have heval : val v ε=0 := val_root_one v ⟨2,by norm_num,hε⟩
  have h2 : (2:K)≠0 := by norm_num
  have h1 : ε*x≠0 := mul_ne_zero he hx
  have h3 : ε*x⁻¹≠0 := mul_ne_zero he (inv_ne_zero hx)
  have v1 : val v (ε*x)= val v x := by rw [val_mul v he hx,heval,zero_add]
  have v3 : val v (ε*x⁻¹)= -val v x := by rw [val_mul v he (inv_ne_zero hx),heval,zero_add,val_inv]
  rcases lt_or_gt_of_ne h with h|h
  · obtain ⟨hn,hv⟩ := val_sum_unique v h1 h2 h3 (by rw [v1]; linarith [val_two_nonneg v]) (by rw [v1,v3]; linarith)
    rw [show 2+ε*x+ε*x⁻¹=ε*x+2+ε*x⁻¹ by ring,abs_of_neg h,neg_neg,v1] at *
    exact ⟨hn,hv⟩
  · obtain ⟨hn,hv⟩ := val_sum_unique v h3 h2 h1 (by rw [v3]; linarith [val_two_nonneg v]) (by rw [v1,v3]; linarith)
    rw [show 2+ε*x+ε*x⁻¹=ε*x⁻¹+2+ε*x by ring,abs_of_pos h,v3] at *
    exact ⟨hn,hv⟩
end Orthoscheme

#print axioms Orthoscheme.val
#print axioms Orthoscheme.val_coe
#print axioms Orthoscheme.val_mul
#print axioms Orthoscheme.val_inv
#print axioms Orthoscheme.val_neg
#print axioms Orthoscheme.val_one
#print axioms Orthoscheme.val_pow
#print axioms Orthoscheme.val_div
#print axioms Orthoscheme.val_two_nonneg
#print axioms Orthoscheme.val_four_nonneg
#print axioms Orthoscheme.val_root_one
#print axioms Orthoscheme.val_sum_unique
#print axioms Orthoscheme.val_plus_minus
