import Observation
import QuadraticIdentities
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
omit [CharZero K] in
theorem val_add_lower (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (hxy : x+y≠0) : min (val v x) (val v y) ≤ val v (x+y) := by
  have h := v.map_add x y
  rw [← val_coe v hx,← val_coe v hy,← val_coe v hxy,← WithTop.coe_min] at h
  exact_mod_cast h
omit [CharZero K] in
theorem val_sub_lower (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (hxy : x-y≠0) : min (val v x) (val v y) ≤ val v (x-y) := by
  rw [sub_eq_add_neg] at *
  have h := val_add_lower v hx (neg_ne_zero.mpr hy) hxy
  simpa only [val_neg] using h
omit [CharZero K] in
theorem val_sub_unique (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (h : val v x < val v y) : val v (x-y)= val v x := by
  have h' : v x < v y := by rw [← val_coe v hx,← val_coe v hy]; exact_mod_cast h
  simp [val,v.map_sub_eq_of_lt_left h']
omit [CharZero K] in
theorem val_add_unique (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (h : val v x < val v y) : val v (x+y)= val v x := by
  have h' : v x < v y := by rw [← val_coe v hx,← val_coe v hy]; exact_mod_cast h
  simp [val,v.map_add_eq_of_lt_left h']
theorem val_pair_min (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (ht : t≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h2 : val v (2:K)=0) (h : val v u=val v t) :
    min (val v (u+t)) (val v (u-t))=val v u := by
  have hl := val_add_lower v hu ht hplus
  have hr := val_sub_lower v hu ht hminus
  rw [← h,min_self] at hl hr
  have hk := val_add_lower v hplus hminus (show u+t+(u-t)≠0 by
    rw [show u+t+(u-t)=2*u by ring]; exact mul_ne_zero (by norm_num) hu)
  rw [show u+t+(u-t)=2*u by ring,val_mul v (by norm_num) hu,h2,zero_add] at hk
  exact le_antisymm hk (le_min hl hr)
theorem val_ratio_pair_abs (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (ht : t≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h2 : val v (2:K)=0) (h : val v u=val v t) :
    |val v ((u-t)/(u+t))| = val v ((u-t)*(u+t))-2*val v u := by
  rw [val_div v hminus hplus,val_mul v hminus hplus]
  have hm := val_pair_min v hu ht hplus hminus h2 h
  rcases le_total (val v (u-t)) (val v (u+t)) with h'|h'
  · rw [min_eq_right h'] at hm
    rw [abs_of_nonpos (sub_nonpos.mpr h')]; linarith
  · rw [min_eq_left h'] at hm
    rw [abs_of_nonneg (sub_nonneg.mpr h')]; linarith
theorem val_ratio_opposite_abs (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (ht : t≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h2 : val v (2:K)=0) (h : val v u=val v t) :
    |val v ((u+t)/(u-t))| = val v ((u-t)*(u+t))-2*val v u := by
  rw [val_div v hplus hminus,← abs_neg,neg_sub,← val_div v hminus hplus]
  exact val_ratio_pair_abs v hu ht hplus hminus h2 h
theorem odd_place_norm_obstruction (v : AddValuation K (WithTop ℝ))
    {a c d u : K} {A C D : ℕ}
    (had : A<D) (hcd : C<D)
    (ha : a≠0) (hc : c≠0) (hd : d≠0) (hu : u≠0)
    (hu2 : u^2= -(d^2-a^2-c^2))
    (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0)
    (h2 : val v (2:K)=0) (hav : val v a=0) (hdv : val v d=0)
    (hcv : 0≤val v c)
    (hr : ∃ n : ℕ, 0<n ∧
      (((u-c)/(u+c))^A * ((u-a)/(u+a))^C * ((a*c+d*u)/(a*c-d*u))^D)^n=1)
    (hrel : let x := (u-c)/(u+c); let y := (u-a)/(u+a); let z := (a*c+d*u)/(a*c-d*u)
      2+z+z⁻¹=(2-x-x⁻¹)*(2-y-y⁻¹)/4) :
    val v (d^2-a^2) ≤ 2*val v c := by
  by_contra! hbad
  obtain ⟨hnc,hna,hnz⟩ := norm_identities hu2
  have hnc' : (u-c)*(u+c)= -(d^2-a^2) := by linear_combination -hnc
  have hna' : (u-a)*(u+a)= -(d^2-c^2) := by linear_combination -hna
  have hucm : u-c≠0 := left_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have hucp : u+c≠0 := right_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have huam : u-a≠0 := left_ne_zero_of_mul (by rw [hna']; exact neg_ne_zero.mpr hNa)
  have huap : u+a≠0 := right_ne_zero_of_mul (by rw [hna']; exact neg_ne_zero.mpr hNa)
  have hzp : a*c+d*u≠0 := left_ne_zero_of_mul (by rw [hnz]; exact mul_ne_zero hNc hNa)
  have hzm : a*c-d*u≠0 := right_ne_zero_of_mul (by rw [hnz]; exact mul_ne_zero hNc hNa)
  have huv : val v u=val v c := by
    have he : u^2=c^2-(d^2-a^2) := by rw [hu2]; ring
    have hsmall : val v (c^2)<val v (d^2-a^2) := by rw [val_pow v hc]; norm_num; exact hbad
    have H := val_sub_unique v (pow_ne_zero _ hc) hNc hsmall
    rw [← he,val_pow v hu,val_pow v hc] at H
    norm_num at H
    linarith
  let x := (u-c)/(u+c)
  let y := (u-a)/(u+a)
  let z := (a*c+d*u)/(a*c-d*u)
  have hx : x≠0 := div_ne_zero hucm hucp
  have hy : y≠0 := div_ne_zero huam huap
  have hz : z≠0 := div_ne_zero hzp hzm
  have hxv : |val v x| = val v (d^2-a^2)-2*val v c := by
    have H := val_ratio_pair_abs v hu hc hucp hucm h2 huv
    rw [hnc',val_neg,huv] at H
    exact H
  have hxv0 : val v x≠0 := by intro h; rw [h,abs_zero] at hxv; linarith
  have hyv : val v y=0 := by
    by_contra h
    exact both_nonzero_valuation_impossible v had hcd hx hy hz hrel hr hxv0 h
  have hNav : val v (d^2-c^2)=0 := by
    by_cases hpos : 0<val v c
    · have hs : val v (d^2)<val v (c^2) := by rw [val_pow v hd,val_pow v hc,hdv]; norm_num; linarith
      rw [val_sub_unique v (pow_ne_zero _ hd) (pow_ne_zero _ hc) hs,val_pow v hd,hdv]; ring
    · have he : val v u=val v a := by rw [huv,hav]; linarith
      have H := val_ratio_pair_abs v hu ha huap huam h2 he
      rw [hna',val_neg,he,hav] at H
      change |val v y| = _ at H
      rw [hyv,abs_zero] at H
      linarith
  have hAC : val v (a*c)=val v c := by rw [val_mul v ha hc,hav,zero_add]
  have hDU : val v (d*u)=val v c := by rw [val_mul v hd hu,hdv,zero_add,huv]
  have hzv : |val v z|=|val v x| := by
    have H := val_ratio_opposite_abs v (mul_ne_zero ha hc) (mul_ne_zero hd hu) hzp hzm h2 (hAC.trans hDU.symm)
    rw [mul_comm (a*c-d*u),hnz,val_mul v hNc hNa,hNav,add_zero,hAC] at H
    exact H.trans hxv.symm
  exact one_nonzero_equal_valuation_impossible v had hx hy hz hr hxv0 hyv hzv
end Orthoscheme

#print axioms Orthoscheme.val_add_lower
#print axioms Orthoscheme.val_sub_lower
#print axioms Orthoscheme.val_sub_unique
#print axioms Orthoscheme.val_add_unique
#print axioms Orthoscheme.val_pair_min
#print axioms Orthoscheme.val_ratio_pair_abs
#print axioms Orthoscheme.val_ratio_opposite_abs
#print axioms Orthoscheme.odd_place_norm_obstruction
