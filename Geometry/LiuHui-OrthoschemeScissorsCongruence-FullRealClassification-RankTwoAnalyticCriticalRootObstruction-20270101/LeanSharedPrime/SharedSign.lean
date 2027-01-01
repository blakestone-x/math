import SharedPadic
noncomputable section
namespace Orthoscheme
open Complex
theorem shared_prime_relation_sign_free {a c d g A D p : ℕ} [Fact p.Prime]
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (hg : 0<g) (hA : 0<A) (hAD : A<D)
    (hag : a=g*A) (hdg : d=g*D)
    (hcop : Nat.Coprime A D) (hp : 3≤p) (hpg : p∣g) (hpc : ¬p∣c)
    {u : ℂ}
    (hu : u≠0) (hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2))
    (hNc : (d:ℂ)^2-(a:ℂ)^2≠0) (hNa : (d:ℂ)^2-(c:ℂ)^2≠0)
    (v : AddValuation ℂ (WithTop ℝ))
    (hv : ∀ n : ℕ, n≠0 → val v (n:ℂ)=padicValNat p n)
    (hr : ∃ n : ℕ, 0<n ∧
      ((((u-(c:ℂ))/(u+(c:ℂ)))^a) * (((u-(a:ℂ))/(u+(a:ℂ)))^c) *
        ((((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u))^d))^n=1) :
    p∣D-A ∧ 2*A*padicValNat p g=(D-A)*padicValNat p (D-A) ∧ g>D := by
  by_cases hsign : val v (u+(c:ℂ))=0
  · exact signed_shared_prime_relation ha hc hd hg hA hAD hag hdg hcop hp hpg hpc hu hu2 hNc hNa v hv hsign hr
  have h2 : val v (2:ℂ)=0 := by
    rw [show (2:ℂ)=((2:ℕ):ℂ) by norm_num,hv 2 (by norm_num),padicValNat.eq_zero_of_not_dvd (show ¬p∣2 by intro h; have H:=Nat.le_of_dvd (by norm_num : 0<2) h; omega),Nat.cast_zero]
  have hcv : val v (c:ℂ)=0 := by rw [hv c hc.ne',padicValNat.eq_zero_of_not_dvd hpc,Nat.cast_zero]
  have hav : 0<val v (a:ℂ) := by
    rw [hv a ha.ne']
    have hpa : p∣a := by rw [hag]; exact dvd_mul_of_dvd_left hpg _
    exact_mod_cast (Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero ha.ne').mp hpa))
  have hdv : 0<val v (d:ℂ) := by
    rw [hv d hd.ne']
    have hpd : p∣d := by rw [hdg]; exact dvd_mul_of_dvd_left hpg _
    exact_mod_cast (Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero hd.ne').mp hpd))
  have ha0 : (a:ℂ)≠0 := by exact_mod_cast ha.ne'
  have hc0 : (c:ℂ)≠0 := by exact_mod_cast hc.ne'
  have hd0 : (d:ℂ)≠0 := by exact_mod_cast hd.ne'
  have hNcv : 0<val v ((d:ℂ)^2-(a:ℂ)^2) := by
    have H := val_sub_lower v (pow_ne_zero _ hd0) (pow_ne_zero _ ha0) hNc
    rw [val_pow v hd0,val_pow v ha0] at H
    exact lt_of_lt_of_le (lt_min (by positivity) (by positivity)) H
  have huv : val v u=0 := by
    have he : u^2=(c:ℂ)^2-((d:ℂ)^2-(a:ℂ)^2) := by rw [hu2]; ring
    have H := val_sub_unique v (pow_ne_zero _ hc0) hNc (show val v ((c:ℂ)^2)<val v ((d:ℂ)^2-(a:ℂ)^2) by rw [val_pow v hc0,hcv,mul_zero]; exact hNcv)
    rw [← he,val_pow v hu,val_pow v hc0,hcv,mul_zero] at H
    norm_num at H; linarith
  obtain ⟨hnc,hna,hnz⟩ := norm_identities hu2
  have hnc' : (u-(c:ℂ))*(u+(c:ℂ))= -((d:ℂ)^2-(a:ℂ)^2) := by linear_combination -hnc
  have hucm : u-(c:ℂ)≠0 := left_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have hucp : u+(c:ℂ)≠0 := right_ne_zero_of_mul (by rw [hnc']; exact neg_ne_zero.mpr hNc)
  have H := val_pair_min v hu hc0 hucp hucm h2 (huv.trans hcv.symm)
  rw [huv] at H
  have hsign' : val v (-u+(c:ℂ))=0 := by
    rw [show -u+(c:ℂ)=-(u-(c:ℂ)) by ring,val_neg]
    rcases min_choice (val v (u+(c:ℂ))) (val v (u-(c:ℂ))) with h|h
    · exact False.elim (hsign (h.symm.trans H))
    · exact h.symm.trans H
  have hu2' : (-u)^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2) := by simpa using hu2
  have hflip_x : ((-u-(c:ℂ))/(-u+(c:ℂ))) = ((u-(c:ℂ))/(u+(c:ℂ)))⁻¹ := by
    rw [inv_div,show -u-(c:ℂ)=-(u+(c:ℂ)) by ring,show -u+(c:ℂ)=-(u-(c:ℂ)) by ring,neg_div_neg_eq]
  have hflip_y : ((-u-(a:ℂ))/(-u+(a:ℂ))) = ((u-(a:ℂ))/(u+(a:ℂ)))⁻¹ := by
    rw [inv_div,show -u-(a:ℂ)=-(u+(a:ℂ)) by ring,show -u+(a:ℂ)=-(u-(a:ℂ)) by ring,neg_div_neg_eq]
  have hflip_z : (((a:ℂ)*(c:ℂ)+(d:ℂ)*(-u))/((a:ℂ)*(c:ℂ)-(d:ℂ)*(-u))) =
      (((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u))⁻¹ := by rw [inv_div,mul_neg,← sub_eq_add_neg,sub_neg_eq_add]
  obtain ⟨n,hn,he⟩ := hr
  apply signed_shared_prime_relation ha hc hd hg hA hAD hag hdg hcop hp hpg hpc (neg_ne_zero.mpr hu) hu2' hNc hNa v hv hsign'
  refine ⟨n,hn,?_⟩
  rw [hflip_x,hflip_y,hflip_z,inv_pow,inv_pow,inv_pow]
  have he' := congrArg Inv.inv he
  simpa only [← inv_pow, mul_inv_rev, inv_one, mul_assoc, mul_left_comm, mul_comm] using he'
end Orthoscheme

#print axioms Orthoscheme.shared_prime_relation_sign_free
