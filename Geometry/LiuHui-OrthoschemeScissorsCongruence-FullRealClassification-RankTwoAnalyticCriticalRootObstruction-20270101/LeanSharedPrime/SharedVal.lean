import OddPlace
noncomputable section
namespace Orthoscheme
variable {K : Type*} [Field K] [CharZero K]
omit [CharZero K] in
theorem val_add_unique_right (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (h : val v y < val v x) : val v (x+y)=val v y := by rw [add_comm,val_add_unique v hy hx h]
omit [CharZero K] in
theorem val_sub_unique_right (v : AddValuation K (WithTop ℝ)) {x y : K} (hx : x≠0) (hy : y≠0)
    (h : val v y < val v x) : val v (x-y)=val v y := by
  rw [show x-y=-(y-x) by ring,val_neg,val_sub_unique v hy hx h]
theorem shared_place_valuation_relation (v : AddValuation K (WithTop ℝ))
    {a c d g A D : ℕ} {u : K}
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (hg : 0<g) (hA : 0<A) (hAD : A<D)
    (hag : a=g*A) (hdg : d=g*D)
    (hu : u≠0) (hu2 : u^2= -((d:K)^2-(a:K)^2-(c:K)^2))
    (hNc : (d:K)^2-(a:K)^2≠0) (hNa : (d:K)^2-(c:K)^2≠0)
    (h2 : val v (2:K)=0) (hcv : val v (c:K)=0) (hgv : 0<val v (g:K))
    (hAv : 0≤val v (A:K)) (hDv : 0≤val v (D:K))
    (hmin : min (val v (A:K)) (val v (D:K))=0)
    (hsign : val v (u+(c:K))=0)
    (hr : ∃ n : ℕ, 0<n ∧
      ((((u-(c:K))/(u+(c:K)))^a) * (((u-(a:K))/(u+(a:K)))^c) *
        ((((a:K)*(c:K)+(d:K)*u)/((a:K)*(c:K)-(d:K)*u))^d))^n=1) :
    0<val v ((D:K)-(A:K)) ∧
    2*(A:ℝ)*val v (g:K) = ((D:ℝ)-(A:ℝ))*val v ((D:K)-(A:K)) := by
  have ha0 : (a:K)≠0 := by exact_mod_cast ha.ne'
  have hc0 : (c:K)≠0 := by exact_mod_cast hc.ne'
  have hd0 : (d:K)≠0 := by exact_mod_cast hd.ne'
  have hg0 : (g:K)≠0 := by exact_mod_cast hg.ne'
  have hA0 : (A:K)≠0 := by exact_mod_cast hA.ne'
  have hD0 : (D:K)≠0 := by exact_mod_cast (lt_trans hA hAD).ne'
  have hagK : (a:K)=(g:K)*(A:K) := by exact_mod_cast hag
  have hdgK : (d:K)=(g:K)*(D:K) := by exact_mod_cast hdg
  have hav : 0<val v (a:K) := by rw [hagK,val_mul v hg0 hA0]; linarith
  have hdv : 0<val v (d:K) := by rw [hdgK,val_mul v hg0 hD0]; linarith
  have hNcv : 0<val v ((d:K)^2-(a:K)^2) := by
    have H := val_sub_lower v (pow_ne_zero _ hd0) (pow_ne_zero _ ha0) hNc
    rw [val_pow v hd0,val_pow v ha0] at H
    exact lt_of_lt_of_le (lt_min (by positivity) (by positivity)) H
  have huv : val v u=0 := by
    have he : u^2=(c:K)^2-((d:K)^2-(a:K)^2) := by rw [hu2]; ring
    have H := val_sub_unique v (pow_ne_zero _ hc0) hNc (show val v ((c:K)^2)<val v ((d:K)^2-(a:K)^2) by rw [val_pow v hc0,hcv,mul_zero]; exact hNcv)
    rw [← he,val_pow v hu,val_pow v hc0,hcv,mul_zero] at H
    norm_num at H; linarith
  obtain ⟨hnc,hna,hnz⟩ := norm_identities hu2
  have hnc' : (u-(c:K))*(u+(c:K))= -((d:K)^2-(a:K)^2) := by linear_combination -hnc
  have hna' : (u-(a:K))*(u+(a:K))= -((d:K)^2-(c:K)^2) := by linear_combination -hna
  have hucm : u-(c:K)≠0 := left_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have hucp : u+(c:K)≠0 := right_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have huam : u-(a:K)≠0 := left_ne_zero_of_mul (by rw [hna']; exact neg_ne_zero.mpr hNa)
  have huap : u+(a:K)≠0 := right_ne_zero_of_mul (by rw [hna']; exact neg_ne_zero.mpr hNa)
  have hzp : (a:K)*(c:K)+(d:K)*u≠0 := left_ne_zero_of_mul (by rw [hnz]; exact mul_ne_zero hNc hNa)
  have hzm : (a:K)*(c:K)-(d:K)*u≠0 := right_ne_zero_of_mul (by rw [hnz]; exact mul_ne_zero hNc hNa)
  have hucmv : val v (u-(c:K))=val v ((d:K)^2-(a:K)^2) := by
    have H := val_mul v hucm hucp
    rw [hnc',val_neg,hsign,add_zero] at H
    exact H.symm
  let x := (u-(c:K))/(u+(c:K))
  let y := (u-(a:K))/(u+(a:K))
  let z := ((a:K)*(c:K)+(d:K)*u)/((a:K)*(c:K)-(d:K)*u)
  have hx : x≠0 := div_ne_zero hucm hucp
  have hy : y≠0 := div_ne_zero huam huap
  have hz : z≠0 := div_ne_zero hzp hzm
  have hxv : val v x=val v ((d:K)^2-(a:K)^2) := by dsimp [x]; rw [val_div v hucm hucp,hucmv,hsign,sub_zero]
  have hyv : val v y=0 := by
    dsimp [y]
    rw [val_div v huam huap,val_sub_unique v hu ha0 (by rw [huv]; exact hav),val_add_unique v hu ha0 (by rw [huv]; exact hav),sub_self]
  have hr' := val_weight_relation v hx hy hz hr
  rw [hxv,hyv,mul_zero,add_zero] at hr'
  have hzneg : val v z<0 := by
    have ha' : (0:ℝ)<a := by exact_mod_cast ha
    have hd' : (0:ℝ)<d := by exact_mod_cast hd
    by_contra! h
    nlinarith [mul_pos ha' hNcv, mul_nonneg hd'.le h]
  have hAC : val v ((a:K)*(c:K))=val v (a:K) := by rw [val_mul v ha0 hc0,hcv,add_zero]
  have hDU : val v ((d:K)*u)=val v (d:K) := by rw [val_mul v hd0 hu,huv,add_zero]
  have heq : val v (a:K)=val v (d:K) := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with h|h
    · have H : val v ((a:K)*(c:K))<val v ((d:K)*u) := by rw [hAC,hDU]; exact h
      have H' : val v z=0 := by
        dsimp [z]
        rw [val_div v hzp hzm,val_add_unique v (mul_ne_zero ha0 hc0) (mul_ne_zero hd0 hu) H,
          val_sub_unique v (mul_ne_zero ha0 hc0) (mul_ne_zero hd0 hu) H,sub_self]
      linarith
    · have H : val v ((d:K)*u)<val v ((a:K)*(c:K)) := by rw [hAC,hDU]; exact h
      have H' : val v z=0 := by
        dsimp [z]
        rw [val_div v hzp hzm,val_add_unique_right v (mul_ne_zero ha0 hc0) (mul_ne_zero hd0 hu) H,
          val_sub_unique_right v (mul_ne_zero ha0 hc0) (mul_ne_zero hd0 hu) H,sub_self]
      linarith
  have hADv : val v (A:K)=val v (D:K) := by
    rw [hagK,hdgK,val_mul v hg0 hA0,val_mul v hg0 hD0] at heq
    linarith
  rw [hADv,min_self] at hmin
  have hA0v : val v (A:K)=0 := hADv.trans hmin
  have hD0v : val v (D:K)=0 := hmin
  have hDm : (D:K)-(A:K)≠0 := sub_ne_zero.mpr (by exact_mod_cast (ne_of_gt hAD))
  have hDp : (D:K)+(A:K)≠0 := by exact_mod_cast (show D+A≠0 by omega)
  have hDA2 : (D:K)^2-(A:K)^2≠0 := by
    rw [show (D:K)^2-(A:K)^2=((D:K)-(A:K))*((D:K)+(A:K)) by ring]
    exact mul_ne_zero hDm hDp
  have hDAv : val v ((D:K)^2-(A:K)^2) = val v ((D:K)-(A:K))+val v ((D:K)+(A:K)) := by
    rw [show (D:K)^2-(A:K)^2=((D:K)-(A:K))*((D:K)+(A:K)) by ring,val_mul v hDm hDp]
  have hmv : 0≤val v ((D:K)-(A:K)) := by
    have H := val_sub_lower v hD0 hA0 hDm
    simpa [hD0v,hA0v] using H
  have hpv : 0≤val v ((D:K)+(A:K)) := by
    have H := val_add_lower v hD0 hA0 hDp
    simpa [hD0v,hA0v] using H
  have hminzero := val_pair_min v hD0 hA0 hDp hDm h2 hADv.symm
  rw [hD0v] at hminzero
  have hNcv' : val v ((d:K)^2-(a:K)^2) = 2*val v (g:K)+val v ((D:K)^2-(A:K)^2) := by
    rw [hdgK,hagK,show ((g:K)*(D:K))^2-((g:K)*(A:K))^2=(g:K)^2*((D:K)^2-(A:K)^2) by ring,
      val_mul v (pow_ne_zero _ hg0) hDA2,val_pow v hg0]
    norm_num
  have hAp : (A:K)+(D:K)≠0 := by rwa [add_comm]
  have hAm : (A:K)-(D:K)≠0 := by rwa [sub_ne_zero,ne_comm,← sub_ne_zero]
  have hAc : val v ((A:K)*(c:K)+(D:K)*u) = val v ((D:K)+(A:K)) := by
    rw [show (A:K)*(c:K)+(D:K)*u=(c:K)*((D:K)+(A:K))+(D:K)*(u-(c:K)) by ring]
    have hlt : val v ((c:K)*((D:K)+(A:K)))<val v ((D:K)*(u-(c:K))) := by
      rw [val_mul v hc0 hDp,hcv,zero_add,val_mul v hD0 hucm,hD0v,zero_add,hucmv,hNcv',hDAv]
      linarith
    rw [val_add_unique v (mul_ne_zero hc0 hDp) (mul_ne_zero hD0 hucm) hlt,val_mul v hc0 hDp,hcv,zero_add]
  have hAd : val v ((A:K)*(c:K)-(D:K)*u) = val v ((D:K)-(A:K)) := by
    rw [show (A:K)*(c:K)-(D:K)*u= -((c:K)*((D:K)-(A:K))+(D:K)*(u-(c:K))) by ring,val_neg]
    have hlt : val v ((c:K)*((D:K)-(A:K)))<val v ((D:K)*(u-(c:K))) := by
      rw [val_mul v hc0 hDm,hcv,zero_add,val_mul v hD0 hucm,hD0v,zero_add,hucmv,hNcv',hDAv]
      linarith
    rw [val_add_unique v (mul_ne_zero hc0 hDm) (mul_ne_zero hD0 hucm) hlt,val_mul v hc0 hDm,hcv,zero_add]
  have hzEq : z=((A:K)*(c:K)+(D:K)*u)/((A:K)*(c:K)-(D:K)*u) := by
    dsimp [z]
    rw [hagK,hdgK,show (g:K)*(A:K)*(c:K)+(g:K)*(D:K)*u=(g:K)*((A:K)*(c:K)+(D:K)*u) by ring,
      show (g:K)*(A:K)*(c:K)-(g:K)*(D:K)*u=(g:K)*((A:K)*(c:K)-(D:K)*u) by ring,
      mul_div_mul_left _ _ hg0]
  have hzp' : (A:K)*(c:K)+(D:K)*u≠0 := by
    intro h; apply hzp; rw [hagK,hdgK,show (g:K)*(A:K)*(c:K)+(g:K)*(D:K)*u=(g:K)*((A:K)*(c:K)+(D:K)*u) by ring,h,mul_zero]
  have hzm' : (A:K)*(c:K)-(D:K)*u≠0 := by
    intro h; apply hzm; rw [hagK,hdgK,show (g:K)*(A:K)*(c:K)-(g:K)*(D:K)*u=(g:K)*((A:K)*(c:K)-(D:K)*u) by ring,h,mul_zero]
  rw [hzEq,val_div v hzp' hzm',hAc,hAd] at hzneg hr'
  have hmp : 0<val v ((D:K)-(A:K)) := by linarith
  have hpp : val v ((D:K)+(A:K))=0 := by
    rw [min_eq_left (by linarith)] at hminzero; exact hminzero
  rw [hpp,zero_sub,hNcv',hDAv,hpp,add_zero] at hr'
  have hg' : (g:ℝ)≠0 := by exact_mod_cast hg.ne'
  have ha' : (a:ℝ)=(g:ℝ)*(A:ℝ) := by exact_mod_cast hag
  have hd' : (d:ℝ)=(g:ℝ)*(D:ℝ) := by exact_mod_cast hdg
  rw [ha',hd'] at hr'
  have HH : (g:ℝ)*(2*(A:ℝ)*val v (g:K)-((D:ℝ)-(A:ℝ))*val v ((D:K)-(A:K)))=0 := by linear_combination hr'
  exact ⟨hmp,sub_eq_zero.mp ((mul_eq_zero.mp HH).resolve_left hg')⟩
end Orthoscheme

#print axioms Orthoscheme.val_add_unique_right
#print axioms Orthoscheme.val_sub_unique_right
#print axioms Orthoscheme.shared_place_valuation_relation
