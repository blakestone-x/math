import BinaryCases
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
theorem binary_equal_valuation_relation (v : AddValuation K (WithTop ℝ))
    {a c d g C D : ℕ} {u : K}
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (hg : 0<g) (hC : 0<C) (hCD : C<D)
    (hcg : c=g*C) (hdg : d=g*D)
    (hu : u≠0) (hu2 : u^2= -((d:K)^2-(a:K)^2-(c:K)^2))
    (hNc : (d:K)^2-(a:K)^2≠0) (hNa : (d:K)^2-(c:K)^2≠0)
    (_h2 : val v (2:K)=1) (hav : val v (a:K)=0)
    (hgv : 1≤val v (g:K)) (hCv : val v (C:K)=0) (hDv : val v (D:K)=0)
    (hm : 1≤val v ((D:K)-(C:K))) (hp : 1≤val v ((D:K)+(C:K)))
    (hmin : min (val v ((D:K)-(C:K))) (val v ((D:K)+(C:K)))=1)
    (hmax : 2≤max (val v ((D:K)-(C:K))) (val v ((D:K)+(C:K))))
    (hsign : val v (u+(a:K))=1)
    (hr : ∃ n : ℕ, 0<n ∧
      ((((u-(c:K))/(u+(c:K)))^a) * (((u-(a:K))/(u+(a:K)))^c) *
        ((((a:K)*(c:K)+(d:K)*u)/((a:K)*(c:K)-(d:K)*u))^d))^n=1) :
    2≤val v ((D:K)-(C:K)) ∧ val v ((D:K)+(C:K))=1 ∧
    2*(C:ℝ)*val v (g:K)=((D:ℝ)-(C:ℝ))*(val v ((D:K)-(C:K))-1) := by
  have ha0 : (a:K)≠0 := by exact_mod_cast ha.ne'
  have hc0 : (c:K)≠0 := by exact_mod_cast hc.ne'
  have hd0 : (d:K)≠0 := by exact_mod_cast hd.ne'
  have hg0 : (g:K)≠0 := by exact_mod_cast hg.ne'
  have hC0 : (C:K)≠0 := by exact_mod_cast hC.ne'
  have hD0 : (D:K)≠0 := by exact_mod_cast (lt_trans hC hCD).ne'
  have hcgK : (c:K)=(g:K)*(C:K) := by exact_mod_cast hcg
  have hdgK : (d:K)=(g:K)*(D:K) := by exact_mod_cast hdg
  have hcv : val v (c:K)=val v (g:K) := by rw [hcgK,val_mul v hg0 hC0,hCv,add_zero]
  have hdv : val v (d:K)=val v (g:K) := by rw [hdgK,val_mul v hg0 hD0,hDv,add_zero]
  have hDm : (D:K)-(C:K)≠0 := sub_ne_zero.mpr (by exact_mod_cast ne_of_gt hCD)
  have hDp : (D:K)+(C:K)≠0 := by exact_mod_cast (show D+C≠0 by omega)
  have hDC2 : (D:K)^2-(C:K)^2≠0 := by
    rw [show (D:K)^2-(C:K)^2=((D:K)-(C:K))*((D:K)+(C:K)) by ring]
    exact mul_ne_zero hDm hDp
  have hDCv : val v ((D:K)^2-(C:K)^2)=val v ((D:K)-(C:K))+val v ((D:K)+(C:K)) := by
    rw [show (D:K)^2-(C:K)^2=((D:K)-(C:K))*((D:K)+(C:K)) by ring,val_mul v hDm hDp]
  have hNav : val v ((d:K)^2-(c:K)^2) = 2*val v (g:K)+val v ((D:K)-(C:K))+val v ((D:K)+(C:K)) := by
    rw [hdgK,hcgK,show ((g:K)*(D:K))^2-((g:K)*(C:K))^2=(g:K)^2*((D:K)^2-(C:K)^2) by ring,
      val_mul v (pow_ne_zero _ hg0) hDC2,val_pow v hg0,hDCv]
    norm_num; ring
  have hnLarge : 0<val v ((d:K)^2-(c:K)^2) := by rw [hNav]; linarith
  have huv : val v u=0 := (val_u_eq_outer v hu ha0 hNa (by rw [hu2]; ring)
    (by rw [hav,mul_zero]; exact hnLarge)).trans hav
  obtain ⟨hucm,hucp,huam,huap,hzp,hzm⟩ := ratio_factor_nonzero hu2 hNc hNa
  obtain ⟨hnc,hna,hnz⟩ := norm_values v hu2 hNc hNa
  have huamv : val v (u-(a:K))=val v ((d:K)^2-(c:K)^2)-1 := by
    rw [val_mul v huap huam,hsign] at hna
    linarith
  let x := (u-(c:K))/(u+(c:K))
  let y := (u-(a:K))/(u+(a:K))
  let z := ((a:K)*(c:K)+(d:K)*u)/((a:K)*(c:K)-(d:K)*u)
  have hx : x≠0 := div_ne_zero hucm hucp
  have hy : y≠0 := div_ne_zero huam huap
  have hz : z≠0 := div_ne_zero hzp hzm
  have hxv : val v x=0 := val_ratio_distinct_zero v hu hc0 hucp hucm (by rw [huv,hcv]; linarith)
  have hyv : val v y=val v ((d:K)^2-(c:K)^2)-2 := by
    dsimp [y]; rw [val_div v huam huap,huamv,hsign]; ring
  have hvplus : val v ((a:K)*(C:K)+(D:K)*u)=val v ((D:K)+(C:K)) := by
    rw [show (a:K)*(C:K)+(D:K)*u=(a:K)*((D:K)+(C:K))+(D:K)*(u-(a:K)) by ring]
    have hlt : val v ((a:K)*((D:K)+(C:K)))<val v ((D:K)*(u-(a:K))) := by
      rw [val_mul v ha0 hDp,hav,zero_add,val_mul v hD0 huam,hDv,zero_add,huamv,hNav]
      linarith
    rw [val_add_unique v (mul_ne_zero ha0 hDp) (mul_ne_zero hD0 huam) hlt,val_mul v ha0 hDp,hav,zero_add]
  have hvminus : val v ((a:K)*(C:K)-(D:K)*u)=val v ((D:K)-(C:K)) := by
    rw [show (a:K)*(C:K)-(D:K)*u= -((a:K)*((D:K)-(C:K))+(D:K)*(u-(a:K))) by ring,val_neg]
    have hlt : val v ((a:K)*((D:K)-(C:K)))<val v ((D:K)*(u-(a:K))) := by
      rw [val_mul v ha0 hDm,hav,zero_add,val_mul v hD0 huam,hDv,zero_add,huamv,hNav]
      linarith
    rw [val_add_unique v (mul_ne_zero ha0 hDm) (mul_ne_zero hD0 huam) hlt,val_mul v ha0 hDm,hav,zero_add]
  have hzEq : z=((a:K)*(C:K)+(D:K)*u)/((a:K)*(C:K)-(D:K)*u) := by
    dsimp [z]
    rw [hcgK,hdgK,show (a:K)*((g:K)*(C:K))+(g:K)*(D:K)*u=(g:K)*((a:K)*(C:K)+(D:K)*u) by ring,
      show (a:K)*((g:K)*(C:K))-(g:K)*(D:K)*u=(g:K)*((a:K)*(C:K)-(D:K)*u) by ring,
      mul_div_mul_left _ _ hg0]
  have hzp' : (a:K)*(C:K)+(D:K)*u≠0 := by
    intro H; apply hzp; rw [hcgK,hdgK,show (a:K)*((g:K)*(C:K))+(g:K)*(D:K)*u=(g:K)*((a:K)*(C:K)+(D:K)*u) by ring,H,mul_zero]
  have hzm' : (a:K)*(C:K)-(D:K)*u≠0 := by
    intro H; apply hzm; rw [hcgK,hdgK,show (a:K)*((g:K)*(C:K))-(g:K)*(D:K)*u=(g:K)*((a:K)*(C:K)-(D:K)*u) by ring,H,mul_zero]
  have hzv : val v z = val v ((D:K)+(C:K))-val v ((D:K)-(C:K)) := by rw [hzEq,val_div v hzp' hzm',hvplus,hvminus]
  have hr' := val_weight_relation v hx hy hz hr
  rw [hxv,hyv,hzv,hNav,mul_zero,zero_add] at hr'
  have hlt : val v ((D:K)+(C:K)) < val v ((D:K)-(C:K)) := by
    by_contra! H
    have hc' : (0:ℝ)<c := by exact_mod_cast hc
    have hd' : (0:ℝ)≤d := by positivity
    have h1 : 0<2*val v (g:K)+val v ((D:K)-(C:K))+val v ((D:K)+(C:K))-2 := by linarith
    nlinarith [mul_pos hc' h1,mul_nonneg hd' (sub_nonneg.mpr H)]
  rw [min_eq_right hlt.le] at hmin
  rw [max_eq_left hlt.le] at hmax
  have hc' : (c:ℝ)=(g:ℝ)*(C:ℝ) := by exact_mod_cast hcg
  have hd' : (d:ℝ)=(g:ℝ)*(D:ℝ) := by exact_mod_cast hdg
  rw [hc',hd',hmin] at hr'
  have hh : (g:ℝ)*(2*(C:ℝ)*val v (g:K)-((D:ℝ)-(C:ℝ))*(val v ((D:K)-(C:K))-1))=0 := by linear_combination hr'
  exact ⟨hmax,hmin,sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left (by exact_mod_cast hg.ne'))⟩
end Orthoscheme
#print axioms Orthoscheme.binary_equal_valuation_relation
