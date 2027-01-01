import BinaryEqual
import IntegerData
import GlobalOdd
noncomputable section
namespace Orthoscheme
open Complex
theorem phase_relation_flip {K : Type*} [Field K] {a c d u : K} {A C D : ℕ}
    (hr : ∃ n : ℕ, 0<n ∧ (((u-c)/(u+c))^A*((u-a)/(u+a))^C*((a*c+d*u)/(a*c-d*u))^D)^n=1) :
    ∃ n : ℕ, 0<n ∧ (((-u-c)/(-u+c))^A*((-u-a)/(-u+a))^C*((a*c+d*(-u))/(a*c-d*(-u)))^D)^n=1 := by
  have hx : (-u-c)/(-u+c)=((u-c)/(u+c))⁻¹ := by rw [inv_div,show -u-c=-(u+c) by ring,show -u+c=-(u-c) by ring,neg_div_neg_eq]
  have hy : (-u-a)/(-u+a)=((u-a)/(u+a))⁻¹ := by rw [inv_div,show -u-a=-(u+a) by ring,show -u+a=-(u-a) by ring,neg_div_neg_eq]
  have hz : (a*c+d*(-u))/(a*c-d*(-u))=((a*c+d*u)/(a*c-d*u))⁻¹ := by rw [inv_div,mul_neg,← sub_eq_add_neg,sub_neg_eq_add]
  obtain ⟨n,hn,he⟩ := hr
  refine ⟨n,hn,?_⟩
  rw [hx,hy,hz,inv_pow,inv_pow,inv_pow]
  have he' := congrArg Inv.inv he
  simpa only [← inv_pow, mul_inv_rev, inv_one, mul_assoc, mul_left_comm, mul_comm] using he'
theorem binary_equal_sign_free (v : AddValuation ℂ (WithTop ℝ))
    {a c d g C D : ℕ} {u : ℂ}
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (hg : 0<g) (hC : 0<C) (hCD : C<D)
    (hcg : c=g*C) (hdg : d=g*D)
    (hu : u≠0) (hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2))
    (hNc : (d:ℂ)^2-(a:ℂ)^2≠0) (hNa : (d:ℂ)^2-(c:ℂ)^2≠0)
    (h2 : val v (2:ℂ)=1) (hav : val v (a:ℂ)=0)
    (hgv : 1≤val v (g:ℂ)) (hCv : val v (C:ℂ)=0) (hDv : val v (D:ℂ)=0)
    (hm : 1≤val v ((D:ℂ)-(C:ℂ))) (hp : 1≤val v ((D:ℂ)+(C:ℂ)))
    (hmin : min (val v ((D:ℂ)-(C:ℂ))) (val v ((D:ℂ)+(C:ℂ)))=1)
    (hmax : 2≤max (val v ((D:ℂ)-(C:ℂ))) (val v ((D:ℂ)+(C:ℂ))))
    (hr : ∃ n : ℕ, 0<n ∧
      ((((u-(c:ℂ))/(u+(c:ℂ)))^a) * (((u-(a:ℂ))/(u+(a:ℂ)))^c) *
        ((((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u))^d))^n=1) :
    2≤val v ((D:ℂ)-(C:ℂ)) ∧ val v ((D:ℂ)+(C:ℂ))=1 ∧
    2*(C:ℝ)*val v (g:ℂ)=((D:ℝ)-(C:ℝ))*(val v ((D:ℂ)-(C:ℂ))-1) := by
  by_cases hs : val v (u+(a:ℂ))=1
  · exact binary_equal_valuation_relation v ha hc hd hg hC hCD hcg hdg hu hu2 hNc hNa h2 hav hgv hCv hDv hm hp hmin hmax hs hr
  have ha0 : (a:ℂ)≠0 := by exact_mod_cast ha.ne'
  have hg0 : (g:ℂ)≠0 := by exact_mod_cast hg.ne'
  have hDm : (D:ℂ)-(C:ℂ)≠0 := sub_ne_zero.mpr (by exact_mod_cast ne_of_gt hCD)
  have hDp : (D:ℂ)+(C:ℂ)≠0 := by exact_mod_cast (show D+C≠0 by omega)
  have hDC2 : (D:ℂ)^2-(C:ℂ)^2≠0 := by
    rw [show (D:ℂ)^2-(C:ℂ)^2=((D:ℂ)-(C:ℂ))*((D:ℂ)+(C:ℂ)) by ring]
    exact mul_ne_zero hDm hDp
  have hDCv : val v ((D:ℂ)^2-(C:ℂ)^2)=val v ((D:ℂ)-(C:ℂ))+val v ((D:ℂ)+(C:ℂ)) := by
    rw [show (D:ℂ)^2-(C:ℂ)^2=((D:ℂ)-(C:ℂ))*((D:ℂ)+(C:ℂ)) by ring,val_mul v hDm hDp]
  have hcgK : (c:ℂ)=(g:ℂ)*(C:ℂ) := by exact_mod_cast hcg
  have hdgK : (d:ℂ)=(g:ℂ)*(D:ℂ) := by exact_mod_cast hdg
  have hNav : val v ((d:ℂ)^2-(c:ℂ)^2) = 2*val v (g:ℂ)+val v ((D:ℂ)-(C:ℂ))+val v ((D:ℂ)+(C:ℂ)) := by
    rw [hdgK,hcgK,show ((g:ℂ)*(D:ℂ))^2-((g:ℂ)*(C:ℂ))^2=(g:ℂ)^2*((D:ℂ)^2-(C:ℂ)^2) by ring,
      val_mul v (pow_ne_zero _ hg0) hDC2,val_pow v hg0,hDCv]
    norm_num; ring
  have hnLarge : 2<val v ((d:ℂ)^2-(c:ℂ)^2) := by rw [hNav]; linarith
  have huv : val v u=0 := (val_u_eq_outer v hu ha0 hNa (by rw [hu2]; ring)
    (by rw [hav,mul_zero]; linarith)).trans hav
  obtain ⟨hucm,hucp,huam,huap,hzp,hzm⟩ := ratio_factor_nonzero hu2 hNc hNa
  obtain ⟨hnc,hna,hnz⟩ := norm_values v hu2 hNc hNa
  have H := val_pair_min_from_large_product v hu huap huam (by rw [h2,huv,hna]; linarith)
  rw [h2,huv,add_zero] at H
  have hs' : val v (-u+(a:ℂ))=1 := by
    rw [show -u+(a:ℂ)=-(u-(a:ℂ)) by ring,val_neg]
    rcases min_choice (val v (u+(a:ℂ))) (val v (u-(a:ℂ))) with h|h
    · exact False.elim (hs (h.symm.trans H))
    · exact h.symm.trans H
  have hu2' : (-u)^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2) := by simpa using hu2
  exact binary_equal_valuation_relation v ha hc hd hg hC hCD hcg hdg (neg_ne_zero.mpr hu) hu2' hNc hNa h2 hav hgv hCv hDv hm hp hmin hmax hs' (phase_relation_flip hr)
end Orthoscheme
#print axioms Orthoscheme.phase_relation_flip
#print axioms Orthoscheme.binary_equal_sign_free
