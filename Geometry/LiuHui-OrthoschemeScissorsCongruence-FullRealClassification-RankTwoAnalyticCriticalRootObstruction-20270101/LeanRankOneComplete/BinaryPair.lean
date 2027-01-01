import OddPlace
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
theorem val_pair_min_from_large_product (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h : 2*(val v (2:K)+val v u)<val v ((u+t)*(u-t))) :
    min (val v (u+t)) (val v (u-t)) = val v (2:K)+val v u := by
  have hprod := val_mul v hplus hminus
  rw [hprod] at h
  have hs := val_add_lower v hplus hminus (show u+t+(u-t)≠0 by rw [show u+t+(u-t)=2*u by ring]; exact mul_ne_zero (by norm_num) hu)
  rw [show u+t+(u-t)=2*u by ring,val_mul v (by norm_num) hu] at hs
  rcases lt_trichotomy (val v (u+t)) (val v (u-t)) with hl|he|hr
  · have H := val_add_unique v hplus hminus hl
    rw [show u+t+(u-t)=2*u by ring,val_mul v (by norm_num) hu] at H
    rw [min_eq_left hl.le,← H]
  · rw [he,min_self] at hs
    rw [he] at h
    linarith
  · have H := val_add_unique v hminus hplus hr
    rw [show u-t+(u+t)=2*u by ring,val_mul v (by norm_num) hu] at H
    rw [min_eq_right hr.le,← H]
theorem val_ratio_large_abs (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h : 2*(val v (2:K)+val v u)<val v ((u+t)*(u-t))) :
    |val v ((u-t)/(u+t))| = val v ((u+t)*(u-t)) - 2*(val v (2:K)+val v u) := by
  have hm := val_pair_min_from_large_product v hu hplus hminus h
  rw [val_div v hminus hplus,val_mul v hplus hminus]
  rcases le_total (val v (u+t)) (val v (u-t)) with h'|h'
  · rw [min_eq_left h'] at hm
    rw [abs_of_nonneg (sub_nonneg.mpr h')]; linarith
  · rw [min_eq_right h'] at hm
    rw [abs_of_nonpos (sub_nonpos.mpr h')]; linarith
theorem val_ratio_large_abs_opposite (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h : 2*(val v (2:K)+val v u)<val v ((u+t)*(u-t))) :
    |val v ((u+t)/(u-t))| = val v ((u+t)*(u-t)) - 2*(val v (2:K)+val v u) := by
  rw [val_div v hplus hminus,← abs_neg,neg_sub,← val_div v hminus hplus]
  exact val_ratio_large_abs v hu hplus hminus h
end Orthoscheme
#print axioms Orthoscheme.val_pair_min_from_large_product
#print axioms Orthoscheme.val_ratio_large_abs
#print axioms Orthoscheme.val_ratio_large_abs_opposite
