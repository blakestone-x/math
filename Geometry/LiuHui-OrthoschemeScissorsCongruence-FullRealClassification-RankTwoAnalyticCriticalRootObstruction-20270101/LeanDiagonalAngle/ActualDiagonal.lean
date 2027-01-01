import OneAngleTensor
noncomputable section
namespace Orthoscheme
open Complex
theorem actual_diagonal_angle_rationality {a b c : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hz : dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0)
    (hD : rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) :
    rationalPi (Real.arctan (c/b)) ∧ rationalPi (Real.arctan (a/b)) := by
  let A:=Real.arctan (c/b)
  let C:=Real.arctan (a/b)
  let D:=Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))
  change rationalPi A ∧ rationalPi C
  have hD0 : angleClass D=0 := (angleClass_zero_iff _).mpr hD
  unfold dehnTensor at hz
  change _+_+_⊗ₜ[ℚ] angleClass D=0 at hz
  rw [hD0,TensorProduct.tmul_zero,add_zero] at hz
  rcases two_term_tensor_angles ha hc hz with h|⟨r,hr,har,hphase⟩
  · exact h
  obtain ⟨m,n,hm,hn,hrmn,hrphase⟩ := positive_rat_phase_relation hr hphase
  let t : ℚ := (1-r)/(1+r)
  have hr' : (0:ℝ)<r := by exact_mod_cast hr
  have ht : |(t:ℝ)|<1 := by
    dsimp [t]; push_cast
    rw [abs_div,abs_of_pos (by linarith : (0:ℝ)<1+r),div_lt_one (by linarith : (0:ℝ)<1+r)]
    exact abs_lt.mpr ⟨by linarith,by linarith⟩
  let X:=Complex.exp ((A:ℂ)*I)
  let Y:=Complex.exp ((C:ℂ)*I)
  let Z:=Complex.exp ((D:ℂ)*I)
  let u:ℂ := (b:ℂ)*I
  have hX : X^2=(u-(c:ℂ))/(u+(c:ℂ)) := by
    rw [← exp_nmul]
    change angleExp A=_
    simpa [A,u] using angleExp_outer_ratio (a:=c) hb
  have hY : Y^2=(u-(a:ℂ))/(u+(a:ℂ)) := by
    rw [← exp_nmul]
    change angleExp C=_
    simpa [C,u] using angleExp_outer_ratio (a:=a) hb
  have huc : u+(c:ℂ)≠0 := by
    intro H
    have H' := congrArg Complex.re H
    simp [u,Complex.mul_re] at H'
    exact hc.ne' H'
  have hua : u+(a:ℂ)≠0 := by
    intro H
    have H' := congrArg Complex.re H
    simp [u,Complex.mul_re] at H'
    exact ha.ne' H'
  have hrc : (0:ℂ)≠1+(r:ℂ) := by
    exact_mod_cast (show (0:ℝ)≠1+r by linarith)
  have ha' : (a:ℂ)=(r:ℂ)*(c:ℂ) := by exact_mod_cast har
  have hua' : u+(r:ℂ)*(c:ℂ)≠0 := by rwa [← ha']
  have ht' : (t:ℂ)=(1-(r:ℂ))/(1+(r:ℂ)) := by dsimp [t]; push_cast; rfl
  have hrden : 1+(t:ℂ)*X^2=2*(u+(a:ℂ))/((1+(r:ℂ))*(u+(c:ℂ))) := by
    rw [ht',hX,ha']
    field_simp [hrc.symm,huc,hua']
    ring
  have hd : 1+(t:ℂ)*X^2≠0 := by rw [hrden]; exact div_ne_zero (mul_ne_zero (by norm_num) hua) (mul_ne_zero hrc.symm huc)
  have hmobi : Y^2=(X^2+(t:ℂ))/(1+(t:ℂ)*X^2) := by
    rw [hrden,hX,hY,ht',ha']
    field_simp [hrc.symm,huc,hua']
    ring
  have hcos : Real.cos D=Real.sin A*Real.sin C := (orthoscheme_angle_geometry ha hb hc).2.2.1
  have hcos' : Complex.cos (D:ℂ)=Complex.sin (A:ℂ)*Complex.sin (C:ℂ) := by exact_mod_cast hcos
  have htrig : 2*csum Z=-sdiff X*sdiff Y := by
    dsimp [X,Y,Z]
    rw [csum_exp,sdiff_exp,sdiff_exp,hcos']
    linear_combination (4*Complex.sin (A:ℂ)*Complex.sin (C:ℂ))*Complex.I_sq
  obtain ⟨hxr,hyr⟩ := diagonal_squared_phase_rigidity (x:=X) (y:=Y) (z:=Z) (t:=t)
    (Complex.exp_ne_zero _) hm hn ht hd hmobi (rationalPi_phase _ hD) hrphase htrig
  exact ⟨phase_rationalPi _ hxr,phase_rationalPi _ hyr⟩
end Orthoscheme
#print axioms Orthoscheme.actual_diagonal_angle_rationality
