import ValuationCore
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
theorem val_weight_relation (v : AddValuation K (WithTop ℝ)) {x y z : K}
    (hx : x≠0) (hy : y≠0) (hz : z≠0) {a c d : ℕ}
    (hr : ∃ n : ℕ, 0<n ∧ (x^a*y^c*z^d)^n=1) :
    (a:ℝ)*val v x+(c:ℝ)*val v y+(d:ℝ)*val v z=0 := by
  have h := val_root_one v hr
  rw [val_mul v (mul_ne_zero (pow_ne_zero _ hx) (pow_ne_zero _ hy)) (pow_ne_zero _ hz),
    val_mul v (pow_ne_zero _ hx) (pow_ne_zero _ hy),val_pow v hx,val_pow v hy,val_pow v hz] at h
  exact h
theorem weighted_val_abs_bound {X Y Z : ℝ} {a c d : ℕ}
    (h : (a:ℝ)*X+(c:ℝ)*Y+(d:ℝ)*Z=0) :
    (d:ℝ)*|Z| ≤ (a:ℝ)*|X|+(c:ℝ)*|Y| := by
  have hh : (d:ℝ)*Z = -((a:ℝ)*X+(c:ℝ)*Y) := by linarith
  have h' := congrArg abs hh
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg d),abs_neg] at h'
  rw [h']
  calc
    |(a:ℝ)*X+(c:ℝ)*Y| ≤ |(a:ℝ)*X|+|(c:ℝ)*Y| := abs_add_le _ _
    _ = _ := by simp only [abs_mul,abs_of_nonneg (show (0:ℝ)≤a by positivity),abs_of_nonneg (show (0:ℝ)≤c by positivity)]
theorem plus_zero_val_nonneg (v : AddValuation K (WithTop ℝ)) {z : K} (hz : z≠0)
    (hzv : val v z=0) (hn : 2+z+z⁻¹≠0) :
    0 ≤ val v (2+z+z⁻¹) := by
  have hz' : v z=0 := by rw [← val_coe v hz,hzv]; rfl
  have hz'' : v z⁻¹=0 := by rw [v.map_inv,hz',neg_zero]
  have h2 : (0:WithTop ℝ) ≤ v (2:K) := by
    rw [← val_coe v (by norm_num : (2:K)≠0)]
    exact_mod_cast val_two_nonneg v
  have h1 := v.map_le_add h2 (show (0:WithTop ℝ) ≤ v z by rw [hz'])
  have h := v.map_le_add h1 (show (0:WithTop ℝ) ≤ v z⁻¹ by rw [hz''])
  rw [← val_coe v hn] at h
  exact_mod_cast h
theorem both_nonzero_valuation_impossible (v : AddValuation K (WithTop ℝ)) {x y z : K}
    {a c d : ℕ} (had : a<d) (hcd : c<d)
    (hx : x≠0) (hy : y≠0) (hz : z≠0)
    (hrel : 2+z+z⁻¹ = (2-x-x⁻¹)*(2-y-y⁻¹)/4)
    (hr : ∃ n : ℕ, 0<n ∧ (x^a*y^c*z^d)^n=1)
    (hxv : val v x≠0) (hyv : val v y≠0) : False := by
  obtain ⟨hnx,hvx⟩ := val_plus_minus v hx hxv (-1:K) (by ring)
  obtain ⟨hny,hvy⟩ := val_plus_minus v hy hyv (-1:K) (by ring)
  simp only [neg_mul,one_mul,← sub_eq_add_neg] at hnx hvx hny hvy
  have h4 : (4:K)≠0 := by norm_num
  have hval : val v (2+z+z⁻¹)= -|val v x|-|val v y|-val v (4:K) := by
    rw [hrel,val_div v (mul_ne_zero hnx hny) h4,val_mul v hnx hny,hvx,hvy]
    ring
  have hvalneg : val v (2+z+z⁻¹)<0 := by linarith [abs_pos.mpr hxv,abs_pos.mpr hyv,val_four_nonneg v]
  have hzv : val v z≠0 := by
    intro he
    have hn : 2+z+z⁻¹≠0 := by rw [hrel]; exact div_ne_zero (mul_ne_zero hnx hny) h4
    exact (not_le_of_gt hvalneg) (plus_zero_val_nonneg v hz he hn)
  obtain ⟨hnz,hvz⟩ := val_plus_minus v hz hzv (1:K) (by ring)
  simp only [one_mul] at hvz
  have hmag : |val v z|= |val v x|+|val v y|+val v (4:K) := by linarith
  have hb := weighted_val_abs_bound (val_weight_relation v hx hy hz hr)
  rw [hmag] at hb
  have had' : (a:ℝ)<d := by exact_mod_cast had
  have hcd' : (c:ℝ)<d := by exact_mod_cast hcd
  have hd' : 0≤(d:ℝ) := by positivity
  have h1 := mul_lt_mul_of_pos_right had' (abs_pos.mpr hxv)
  have h2 := mul_lt_mul_of_pos_right hcd' (abs_pos.mpr hyv)
  have h3 := mul_nonneg hd' (val_four_nonneg v)
  nlinarith
theorem one_nonzero_equal_valuation_impossible (v : AddValuation K (WithTop ℝ)) {x y z : K}
    {a c d : ℕ} (had : a<d)
    (hx : x≠0) (hy : y≠0) (hz : z≠0)
    (hr : ∃ n : ℕ, 0<n ∧ (x^a*y^c*z^d)^n=1)
    (hxv : val v x≠0) (hyv : val v y=0) (hzv : |val v z|=|val v x|) : False := by
  have h := weighted_val_abs_bound (val_weight_relation v hx hy hz hr)
  rw [hyv,abs_zero,mul_zero,add_zero,hzv] at h
  exact (not_le_of_gt (mul_lt_mul_of_pos_right (by exact_mod_cast had : (a:ℝ)<d) (abs_pos.mpr hxv))) h
theorem one_nonzero_other_zero_impossible (v : AddValuation K (WithTop ℝ)) {x y z : K}
    {a c d : ℕ} (ha : 0<a)
    (hx : x≠0) (hy : y≠0) (hz : z≠0)
    (hr : ∃ n : ℕ, 0<n ∧ (x^a*y^c*z^d)^n=1)
    (hxv : val v x≠0) (hyv : val v y=0) (hzv : val v z=0) : False := by
  have h := val_weight_relation v hx hy hz hr
  rw [hyv,hzv,mul_zero,mul_zero,add_zero,add_zero] at h
  exact hxv ((mul_eq_zero.mp h).resolve_left (by exact_mod_cast ha.ne'))
end Orthoscheme

#print axioms Orthoscheme.val_weight_relation
#print axioms Orthoscheme.weighted_val_abs_bound
#print axioms Orthoscheme.plus_zero_val_nonneg
#print axioms Orthoscheme.both_nonzero_valuation_impossible
#print axioms Orthoscheme.one_nonzero_equal_valuation_impossible
#print axioms Orthoscheme.one_nonzero_other_zero_impossible
