import BinaryPair
import SharedVal
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
omit [CharZero K] in
theorem ratio_factor_nonzero {a c d u : K}
    (hu2 : u^2= -(d^2-a^2-c^2)) (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0) :
    u-c≠0 ∧ u+c≠0 ∧ u-a≠0 ∧ u+a≠0 ∧ a*c+d*u≠0 ∧ a*c-d*u≠0 := by
  obtain ⟨hnc,hna,hnz⟩ := norm_identities hu2
  have hnc' : (u-c)*(u+c)= -(d^2-a^2) := by linear_combination -hnc
  have hna' : (u-a)*(u+a)= -(d^2-c^2) := by linear_combination -hna
  have h1 : (u-c)*(u+c)≠0 := by rw [hnc']; exact neg_ne_zero.mpr hNc
  have h2 : (u-a)*(u+a)≠0 := by rw [hna']; exact neg_ne_zero.mpr hNa
  have h3 : (a*c+d*u)*(a*c-d*u)≠0 := by rw [hnz]; exact mul_ne_zero hNc hNa
  exact ⟨left_ne_zero_of_mul h1,right_ne_zero_of_mul h1,left_ne_zero_of_mul h2,right_ne_zero_of_mul h2,left_ne_zero_of_mul h3,right_ne_zero_of_mul h3⟩
omit [CharZero K] in
theorem norm_values {a c d u : K} (v : AddValuation K (WithTop ℝ))
    (hu2 : u^2= -(d^2-a^2-c^2)) (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0) :
    val v ((u+c)*(u-c))=val v (d^2-a^2) ∧
    val v ((u+a)*(u-a))=val v (d^2-c^2) ∧
    val v ((a*c+d*u)*(a*c-d*u))=val v (d^2-a^2)+val v (d^2-c^2) := by
  obtain ⟨hnc,hna,hnz⟩ := norm_identities hu2
  have hnc' : (u+c)*(u-c)= -(d^2-a^2) := by linear_combination -hnc
  have hna' : (u+a)*(u-a)= -(d^2-c^2) := by linear_combination -hna
  rw [hnc',hna',hnz,val_neg,val_neg,val_mul v hNc hNa]
  exact ⟨rfl,rfl,rfl⟩
omit [CharZero K] in
theorem val_u_eq_outer (v : AddValuation K (WithTop ℝ)) {u t N : K}
    (hu : u≠0) (ht : t≠0) (hN : N≠0) (h : u^2=t^2-N)
    (hlarge : 2*val v t < val v N) : val v u=val v t := by
  have H := val_sub_unique v (pow_ne_zero _ ht) hN (show val v (t^2)<val v N by rw [val_pow v ht]; norm_num; exact hlarge)
  rw [← h,val_pow v hu,val_pow v ht] at H
  norm_num at H; linarith
omit [CharZero K] in
theorem val_ratio_distinct_zero (v : AddValuation K (WithTop ℝ)) {u t : K}
    (hu : u≠0) (ht : t≠0) (hplus : u+t≠0) (hminus : u-t≠0)
    (h : val v u≠val v t) :
    val v ((u-t)/(u+t))=0 := by
  rw [val_div v hminus hplus]
  rcases lt_or_gt_of_ne h with h|h
  · rw [val_sub_unique v hu ht h,val_add_unique v hu ht h,sub_self]
  · rw [val_sub_unique_right v hu ht h,val_add_unique_right v hu ht h,sub_self]
theorem binary_all_odd_impossible (v : AddValuation K (WithTop ℝ)) {a c d u : K}
    {A C D : ℕ} (had : A<D) (hcd : C<D)
    (_ha : a≠0) (hc : c≠0) (hu : u≠0) (hu2 : u^2= -(d^2-a^2-c^2))
    (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0)
    (h2 : val v (2:K)=1) (_hav : val v a=0) (hcv : val v c=0)
    (hNc' : 2<val v (d^2-a^2)) (hNa' : 2<val v (d^2-c^2))
    (hr : ∃ n : ℕ, 0<n ∧ (((u-c)/(u+c))^A*((u-a)/(u+a))^C*((a*c+d*u)/(a*c-d*u))^D)^n=1)
    (hrel : let x:=(u-c)/(u+c); let y:=(u-a)/(u+a); let z:=(a*c+d*u)/(a*c-d*u)
      2+z+z⁻¹=(2-x-x⁻¹)*(2-y-y⁻¹)/4) : False := by
  obtain ⟨hucm,hucp,huam,huap,hzp,hzm⟩ := ratio_factor_nonzero hu2 hNc hNa
  obtain ⟨hnc,hna,hnz⟩ := norm_values v hu2 hNc hNa
  have huv : val v u=0 := (val_u_eq_outer v hu hc hNc (by rw [hu2]; ring) (by rw [hcv,mul_zero]; linarith)).trans hcv
  have hx : (u-c)/(u+c)≠0 := div_ne_zero hucm hucp
  have hy : (u-a)/(u+a)≠0 := div_ne_zero huam huap
  have hz : (a*c+d*u)/(a*c-d*u)≠0 := div_ne_zero hzp hzm
  have hxv := val_ratio_large_abs v hu hucp hucm (by rw [h2,huv,hnc]; linarith)
  have hyv := val_ratio_large_abs v hu huap huam (by rw [h2,huv,hna]; linarith)
  rw [h2,huv,hnc] at hxv
  rw [h2,huv,hna] at hyv
  have hx0 : val v ((u-c)/(u+c))≠0 := by intro H; rw [H,abs_zero] at hxv; linarith
  have hy0 : val v ((u-a)/(u+a))≠0 := by intro H; rw [H,abs_zero] at hyv; linarith
  exact both_nonzero_valuation_impossible v had hcd hx hy hz hrel hr hx0 hy0
theorem binary_odd_diagonal_bound (v : AddValuation K (WithTop ℝ)) {a c d u : K}
    {A C D : ℕ} (hcd : C<D)
    (ha : a≠0) (hc : c≠0) (hd : d≠0) (hu : u≠0) (hu2 : u^2= -(d^2-a^2-c^2))
    (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0)
    (h2 : val v (2:K)=1) (hav : 0<val v a) (hcv : val v c=0) (hdv : val v d=0)
    (hr : ∃ n : ℕ, 0<n ∧ (((u-c)/(u+c))^A*((u-a)/(u+a))^C*((a*c+d*u)/(a*c-d*u))^D)^n=1) :
    val v (d^2-c^2) ≤ 2*val v a+2 := by
  by_contra! h
  obtain ⟨hucm,hucp,huam,huap,hzp,hzm⟩ := ratio_factor_nonzero hu2 hNc hNa
  obtain ⟨hnc,hna,hnz⟩ := norm_values v hu2 hNc hNa
  have huv := val_u_eq_outer v hu ha hNa (by rw [hu2]; ring) (by linarith : 2*val v a<val v (d^2-c^2))
  have hNcv : val v (d^2-a^2)=0 := by
    rw [val_sub_unique v (pow_ne_zero _ hd) (pow_ne_zero _ ha) (by rw [val_pow v hd,val_pow v ha,hdv]; norm_num; linarith),val_pow v hd,hdv,mul_zero]
  have hxv : val v ((u-c)/(u+c))=0 := val_ratio_distinct_zero v hu hc hucp hucm (by rw [huv,hcv]; exact hav.ne')
  have hyAbs := val_ratio_large_abs v hu huap huam (by rw [h2,huv,hna]; linarith)
  rw [h2,huv,hna] at hyAbs
  have hyv : val v ((u-a)/(u+a))≠0 := by intro H; rw [H,abs_zero] at hyAbs; linarith
  have hAC : val v (a*c)=val v a := by rw [val_mul v ha hc,hcv,add_zero]
  have hzAbs := val_ratio_large_abs_opposite v (mul_ne_zero ha hc) hzp hzm (by rw [h2,hAC,hnz,hNcv,zero_add]; linarith)
  rw [h2,hAC,hnz,hNcv,zero_add] at hzAbs
  have hr' : ∃ n : ℕ, 0<n ∧ (((u-a)/(u+a))^C*((u-c)/(u+c))^A*((a*c+d*u)/(a*c-d*u))^D)^n=1 := by
    simpa only [mul_comm (((u-a)/(u+a))^C) (((u-c)/(u+c))^A)] using hr
  exact one_nonzero_equal_valuation_impossible v hcd (div_ne_zero huam huap) (div_ne_zero hucm hucp)
    (div_ne_zero hzp hzm) hr' hyv hxv (hzAbs.trans hyAbs.symm)
theorem binary_unequal_even_bound (v : AddValuation K (WithTop ℝ)) {a c d u : K}
    {A C D : ℕ} (hC : 0<C)
    (ha : a≠0) (hc : c≠0) (hd : d≠0) (hu : u≠0) (hu2 : u^2= -(d^2-a^2-c^2))
    (hNc : d^2-a^2≠0) (hNa : d^2-c^2≠0)
    (h2 : val v (2:K)=1) (hav : val v a=0) (hcv : 1<val v c) (hdv : 1<val v d)
    (hunequal : val v c≠val v d)
    (hr : ∃ n : ℕ, 0<n ∧ (((u-c)/(u+c))^A*((u-a)/(u+a))^C*((a*c+d*u)/(a*c-d*u))^D)^n=1) : False := by
  obtain ⟨hucm,hucp,huam,huap,hzp,hzm⟩ := ratio_factor_nonzero hu2 hNc hNa
  obtain ⟨hnc,hna,hnz⟩ := norm_values v hu2 hNc hNa
  have hNav' : 2<val v (d^2-c^2) := by
    have H := val_sub_lower v (pow_ne_zero _ hd) (pow_ne_zero _ hc) hNa
    rw [val_pow v hd,val_pow v hc] at H
    exact lt_of_lt_of_le (lt_min (by norm_num; linarith) (by norm_num; linarith)) H
  have huv : val v u=0 := (val_u_eq_outer v hu ha hNa (by rw [hu2]; ring) (by rw [hav,mul_zero]; linarith)).trans hav
  have hxv : val v ((u-c)/(u+c))=0 := val_ratio_distinct_zero v hu hc hucp hucm (by rw [huv]; linarith)
  have hyAbs := val_ratio_large_abs v hu huap huam (by rw [h2,huv,hna]; linarith)
  rw [h2,huv,hna] at hyAbs
  have hyv : val v ((u-a)/(u+a))≠0 := by intro H; rw [H,abs_zero] at hyAbs; linarith
  have hzv : val v ((a*c+d*u)/(a*c-d*u))=0 := by
    have H := val_ratio_distinct_zero v (mul_ne_zero ha hc) (mul_ne_zero hd hu) hzp hzm
      (by rw [val_mul v ha hc,val_mul v hd hu,hav,huv,zero_add,add_zero]; exact hunequal)
    rw [val_div v hzm hzp] at H
    rw [val_div v hzp hzm]; linarith
  have hr' : ∃ n : ℕ, 0<n ∧ (((u-a)/(u+a))^C*((u-c)/(u+c))^A*((a*c+d*u)/(a*c-d*u))^D)^n=1 := by
    simpa only [mul_comm (((u-a)/(u+a))^C) (((u-c)/(u+c))^A)] using hr
  exact one_nonzero_other_zero_impossible v hC (div_ne_zero huam huap) (div_ne_zero hucm hucp)
    (div_ne_zero hzp hzm) hr' hyv hxv hzv
end Orthoscheme
#print axioms Orthoscheme.ratio_factor_nonzero
#print axioms Orthoscheme.norm_values
#print axioms Orthoscheme.val_u_eq_outer
#print axioms Orthoscheme.val_ratio_distinct_zero
#print axioms Orthoscheme.binary_all_odd_impossible
#print axioms Orthoscheme.binary_odd_diagonal_bound
#print axioms Orthoscheme.binary_unequal_even_bound
