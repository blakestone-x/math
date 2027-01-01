import EdgeSinePlace
noncomputable section
namespace Orthoscheme
theorem val_sub_lt_right {v:AddValuation ℂ (WithTop ℝ)} {x y:ℂ} (hx:x≠0) (hy:y≠0)
    (h : val v x<val v y) : x-y≠0 ∧ val v (x-y)=val v x := by
  have h' : v x<v y := by rw [← val_coe v hx,← val_coe v hy]; exact_mod_cast h
  have H:=v.map_sub_eq_of_lt_left h'
  exact ⟨v.ne_top_iff.mp (H ▸ v.ne_top_iff.mpr hx),by simp [val,H]⟩
theorem val_sub_lt_left {v:AddValuation ℂ (WithTop ℝ)} {x y:ℂ} (hx:x≠0) (hy:y≠0)
    (h : val v y<val v x) : x-y≠0 ∧ val v (x-y)=val v y := by
  have H:=val_sub_lt_right (v:=v) hy hx h
  rw [← neg_sub,neg_ne_zero,val_neg] at H
  exact H
theorem edge_rational_place_candidate {p m n H : ℕ} {v : AddValuation ℂ (WithTop ℝ)}
    (hp:p.Prime) (_hp2:p≠2) (hv:NormalizedPlace p v) (h4:val v (4:ℂ)=0)
    {r:ℚ} (hr:0<r) (hr1:r<1) (hm:0<m) (hn:0<n) (hmn:(r:ℝ)=(m:ℝ)/n)
    {S y z:ℂ} (hS0:S≠0) (hy:y≠0) (hz:z≠0) (hH:0<H)
    (hSval:val v S=1/(H:ℝ))
    (hrel : 2+csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2))
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1)
    (hvy:val v y≠0)
    (hSrel:val v S=(1-(r:ℝ))*|val v y|) :
    ∃ e:ℕ,0<e ∧ (r:ℚ)=(e*H:ℕ)/((e*H+1:ℕ):ℚ) ∧ padicValNat p (2*e*H+1)=e := by
  have hr0 : (r:ℂ)≠0 := by exact_mod_cast hr.ne'
  have hr1' : (1-(r:ℚ)^2)>0 := by nlinarith
  have hrd : 1-(r:ℂ)^2≠0 := by exact_mod_cast hr1'.ne'
  have hH' : (0:ℝ)<H := by exact_mod_cast hH
  have hSv : 0<val v S := by rw [hSval]; positivity
  have hSv1 : val v S≤1 := by rw [hSval,div_le_one hH']; exact_mod_cast hH
  have ⟨habs,hzero⟩:=val_ratio_of_phase (v:=v) hy hz hm hn hphase
  rw [← hmn] at habs
  have hvz : val v z≠0 := by intro h; exact hvy (hzero.mpr h)
  obtain ⟨hnz,hvz'⟩:=val_plus_minus v hz hvz (1:ℂ) (by ring)
  have hnz' : 2+csum z≠0 := by simpa [csum,add_assoc] using hnz
  have heZ : val v (2+csum z)= -|val v z| := by simpa [csum,add_assoc] using hvz'
  have hnum : S-(r:ℂ)^2≠0 := by
    intro h
    rw [h,mul_zero,zero_div] at hrel
    exact hnz' hrel
  have hV := congrArg (val v) hrel
  rw [heZ,val_div v (mul_ne_zero (by norm_num) hnum) hrd,val_mul v (by norm_num) hnum,h4,zero_add] at hV
  have hvr2 : val v ((r:ℂ)^2)=2*val v (r:ℂ) := val_pow v hr0 2
  have hvr : val v (r:ℂ)=0 := by
    by_contra H'
    rcases lt_or_gt_of_ne H' with H'|H'
    · have H1 := (val_sub_lt_left hS0 (pow_ne_zero _ hr0) (by rw [hvr2]; linarith)).2
      have H2 := (val_sub_lt_left (one_ne_zero : (1:ℂ)≠0) (pow_ne_zero _ hr0) (by rw [val_one,hvr2]; linarith)).2
      rw [H1,H2,sub_self] at hV
      exact (abs_pos.mpr hvz).ne' (by linarith)
    · have hi : 1≤val v (r:ℂ) := by
        rw [normalized_rat_value hv hr] at H' ⊢
        exact_mod_cast (show (1:ℤ)≤padicValRat p r by exact_mod_cast H')
      have H1 := (val_sub_lt_right hS0 (pow_ne_zero _ hr0) (by rw [hvr2]; linarith)).2
      have H2 := (val_sub_lt_right (one_ne_zero : (1:ℂ)≠0) (pow_ne_zero _ hr0) (by rw [val_one,hvr2]; linarith)).2
      rw [H1,H2,val_one,sub_zero] at hV
      linarith [abs_pos.mpr hvz]
  have hnumv : val v (S-(r:ℂ)^2)=0 := by
    rw [(val_sub_lt_left hS0 (pow_ne_zero _ hr0) (by rw [hvr2,hvr,mul_zero]; exact hSv)).2,hvr2,hvr,mul_zero]
  rw [hnumv,zero_sub,neg_inj] at hV
  let ei:=padicValRat p (1-r^2)
  have hei : (ei:ℝ)=|val v z| := by
    rw [hV]
    have E := normalized_rat_value hv hr1'
    push_cast at E
    exact E.symm
  have hei0 : 0<ei := by exact_mod_cast (show (0:ℝ)<ei by rw [hei]; exact abs_pos.mpr hvz)
  let e:=ei.toNat
  have he : (e:ℝ)=(ei:ℝ) := by exact_mod_cast Int.toNat_of_nonneg hei0.le
  have he0 : 0<e := by dsimp [e]; omega
  have hev : (e:ℝ)=|val v z| := he.trans hei
  have rr : (r:ℝ)=(e:ℝ)*(H:ℝ)/((e:ℝ)*(H:ℝ)+1) := by
    apply (eq_div_iff (by positivity)).mpr
    have H1 : (1-(r:ℝ))*|val v y|=1/(H:ℝ) := by linarith
    have H2 := (eq_div_iff hH'.ne').mp H1
    rw [hev, habs]
    nlinarith
  have rrat : r=(e*H:ℕ)/((e*H+1:ℕ):ℚ) := by
    apply (Rat.cast_injective (α:=ℝ))
    push_cast
    exact rr
  refine ⟨e,he0,rrat,?_⟩
  let j:=e*H
  have hj0 : 0<j := Nat.mul_pos he0 hH
  have hrval : val v ((j:ℂ)/((j+1:ℕ):ℂ))=0 := by
    rw [← hvr,rrat]
    dsimp [j]
    push_cast
    rfl
  have hj1 : ((j+1:ℕ):ℂ)≠0 := by exact_mod_cast (show j+1≠0 by omega)
  rw [val_div v (by exact_mod_cast hj0.ne') hj1,hv j hj0.ne',hv (j+1) (by omega)] at hrval
  have hvaleq : padicValNat p j=padicValNat p (j+1) := by exact_mod_cast (sub_eq_zero.mp hrval)
  letI : Fact p.Prime := ⟨hp⟩
  have hj : padicValNat p (j+1)=0 := by
    by_contra HH
    have h1 := (dvd_iff_padicValNat_ne_zero (by omega : j+1≠0)).mpr HH
    have h2 := (dvd_iff_padicValNat_ne_zero hj0.ne').mpr (by rwa [hvaleq])
    have H := Nat.dvd_sub h1 h2
    rw [Nat.add_sub_cancel_left] at H
    have := Nat.le_of_dvd (by norm_num : 0<1) H
    have := hp.two_le
    omega
  have hform : 1-(r:ℂ)^2=((2*j+1:ℕ):ℂ)/(((j+1:ℕ):ℂ)^2) := by
    rw [rrat]
    dsimp [j]
    push_cast
    have hj' : (e:ℂ)*(H:ℂ)+1≠0 := by exact_mod_cast (show e*H+1≠0 by omega)
    field_simp [hj']
    ring
  rw [hV,hform,val_div v (by exact_mod_cast (show 2*j+1≠0 by omega))
    (pow_ne_zero _ hj1),val_pow v hj1,hv _ (by omega),hv _ (by omega),hj,Nat.cast_zero,mul_zero,sub_zero] at hev
  have h := (Nat.cast_inj (R:=ℝ)).mp hev
  simpa [j,mul_assoc] using h.symm
end Orthoscheme
#print axioms Orthoscheme.val_sub_lt_right
#print axioms Orthoscheme.val_sub_lt_left
#print axioms Orthoscheme.edge_rational_place_candidate
