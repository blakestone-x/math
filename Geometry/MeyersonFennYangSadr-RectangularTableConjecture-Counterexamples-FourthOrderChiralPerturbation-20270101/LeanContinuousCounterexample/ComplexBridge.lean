import Local
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
open Complex
noncomputable section

def zc (a b : ℝ) : ℂ := ⟨a,b⟩

@[simp] theorem zc_re (a b : ℝ) : (zc a b).re=a := rfl
@[simp] theorem zc_im (a b : ℝ) : (zc a b).im=b := rfl

theorem re3_actual (z : ℂ) : (z^3).re=re3 z.re z.im := by
  simp [pow_succ,Complex.mul_re,Complex.mul_im,re3]
  ring
theorem im3_actual (z : ℂ) : (z^3).im=im3 z.re z.im := by
  simp [pow_succ,Complex.mul_re,Complex.mul_im,im3]
  ring
theorem re6_actual (z : ℂ) : (z^6).re=re6 z.re z.im := by
  rw [show (6:ℕ)=3*2 by decide,pow_mul,pow_two,Complex.mul_re,re3_actual,im3_actual]
  unfold re3 im3 re6
  ring
theorem im6_actual (z : ℂ) : (z^6).im=im6 z.re z.im := by
  rw [show (6:ℕ)=3*2 by decide,pow_mul,pow_two,Complex.mul_im,re3_actual,im3_actual]
  unfold re3 im3 im6
  ring
theorem re12_actual (z : ℂ) : (z^12).re=re12 z.re z.im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_re,re6_actual,im6_actual]
  unfold re6 im6 re12
  ring
theorem im12_actual (z : ℂ) : (z^12).im=im12 z.re z.im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_im,re6_actual,im6_actual]
  unfold re6 im6 im12
  ring

theorem phase6_re (u : ℂ) : (u^6).re=Lu (u^3).re (u^3).im := by
  rw [show (6:ℕ)=3*2 by decide,pow_mul,pow_two,Complex.mul_re]
  unfold Lu
  ring
theorem phase6_im (u : ℂ) : (u^6).im=Mu (u^3).re (u^3).im := by
  rw [show (6:ℕ)=3*2 by decide,pow_mul,pow_two,Complex.mul_im]
  unfold Mu
  ring
theorem phase12_re (u : ℂ) : (u^12).re=N12 (u^3).re (u^3).im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_re,phase6_re,phase6_im]
  unfold N12
  ring
theorem phase12_im (u : ℂ) : (u^12).im=M12 (u^3).re (u^3).im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_im,phase6_re,phase6_im]
  unfold M12
  ring

def height (e : ℝ) (z : ℂ) :=
  -‖z‖^2+e*(z^3).re+e^2*((3/2)*(z^6).re+((‖z‖^2-1)/2)*(z^6).im)+
    e^4*kCircle (z^6).re (z^6).im (z^12).re (z^12).im

theorem frame_height (u : ℂ) (hu : ‖u‖=1) (a b e : ℝ) :
    height e (u*zc a b) =
    -(a^2+b^2)+e*gFrame (u^3).re (u^3).im a b+
    e^2*hFrame (u^6).re (u^6).im a b+
    e^4*kFrame (u^6).re (u^6).im (u^12).re (u^12).im a b := by
  unfold height gFrame hFrame kFrame kCircle
  have e3r := re3_actual (zc a b)
  have e3i := im3_actual (zc a b)
  have e6r := re6_actual (zc a b)
  have e6i := im6_actual (zc a b)
  have e12r := re12_actual (zc a b)
  have e12i := im12_actual (zc a b)
  simp only [zc_re,zc_im] at e3r e3i e6r e6i e12r e12i
  simp only [norm_mul,hu,one_mul,Complex.sq_norm,Complex.normSq_apply,zc_re,zc_im,mul_pow,Complex.mul_re,Complex.mul_im,
    e3r,e3i,e6r,e6i,e12r,e12i]
  ring

theorem zc_add_one (a b : ℝ) : zc a b+1=zc (1+a) b := by apply Complex.ext <;> simp [add_comm]
theorem zc_sub_one (a b : ℝ) : zc a b-1=zc (-1+a) b := by apply Complex.ext <;> simp; ring

theorem height_half_difference (u : ℂ) (hu : ‖u‖=1) (a b e : ℝ) :
    (height e (u*zc a b+u)-height e (u*zc a b-u))/2 =
      halfDifference (u^3).re (u^3).im (u^6).re (u^6).im (u^12).re (u^12).im a b e := by
  rw [show u*zc a b+u=u*zc (1+a) b by rw [← zc_add_one,mul_add,mul_one],
    show u*zc a b-u=u*zc (-1+a) b by rw [← zc_sub_one,mul_sub,mul_one]]
  rw [frame_height u hu,frame_height u hu]
  unfold halfDifference gDiff hDiff kDiffLocal
  simp only [one_mul]
  ring

theorem height_half_average (u : ℂ) (hu : ‖u‖=1) (a b e : ℝ) :
    (height e (u*zc a b+u)+height e (u*zc a b-u))/2 =
      -(a^2+b^2+1)+avgNonradial (u^3).re (u^3).im (u^6).re (u^6).im (u^12).re (u^12).im a b e := by
  rw [show u*zc a b+u=u*zc (1+a) b by rw [← zc_add_one,mul_add,mul_one],
    show u*zc a b-u=u*zc (-1+a) b by rw [← zc_sub_one,mul_sub,mul_one]]
  rw [frame_height u hu,frame_height u hu]
  unfold avgNonradial gAvg hAvg kAvg
  simp only [one_mul]
  ring

def q45 : ℂ := zc (1/r) (1/r)
theorem q45_norm : ‖q45‖=1 := by
  have H : ‖q45‖^2=1 := by
    rw [Complex.sq_norm,Complex.normSq_apply]
    simp only [q45,zc_re,zc_im]
    field_simp [r_ne]
    nlinarith [r_sq]
  nlinarith [norm_nonneg q45]

theorem q45_cube_re : (q45^3).re= -1/r := by
  rw [re3_actual]
  simp only [q45,zc_re,zc_im,re3]
  field_simp [r_ne]
  nlinarith [r_sq]
theorem q45_cube_im : (q45^3).im=1/r := by
  rw [im3_actual]
  simp only [q45,zc_re,zc_im,im3]
  field_simp [r_ne]
  nlinarith [r_sq]

theorem phase_v_re (u : ℂ) : ((u*q45)^3).re=Pv (u^3).re (u^3).im/r := by
  rw [mul_pow,Complex.mul_re,q45_cube_re,q45_cube_im]
  unfold Pv
  ring
theorem phase_v_im (u : ℂ) : ((u*q45)^3).im=Qv (u^3).re (u^3).im/r := by
  rw [mul_pow,Complex.mul_im,q45_cube_re,q45_cube_im]
  unfold Qv
  ring
theorem phase_v6_re (u : ℂ) : ((u*q45)^6).re=Lv (u^3).re (u^3).im := by
  rw [phase6_re,phase_v_re,phase_v_im]
  unfold Lv Lu Mu Pv Qv
  field_simp [r_ne]
  nlinarith [r_sq]
theorem phase_v6_im (u : ℂ) : ((u*q45)^6).im=Mv (u^3).re (u^3).im := by
  rw [phase6_im,phase_v_re,phase_v_im]
  unfold Mv Lu Mu Pv Qv
  field_simp [r_ne]
  nlinarith [r_sq]
theorem phase_v12_re (u : ℂ) : ((u*q45)^12).re= -N12 (u^3).re (u^3).im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_re,phase_v6_re,phase_v6_im]
  unfold Lv Mv N12 Lu Mu
  ring
theorem phase_v12_im (u : ℂ) : ((u*q45)^12).im= -M12 (u^3).re (u^3).im := by
  rw [show (12:ℕ)=6*2 by decide,pow_mul,pow_two,Complex.mul_im,phase_v6_re,phase_v6_im]
  unfold Lv Mv M12 Lu Mu
  ring

theorem rotation_frame (u : ℂ) (a b : ℝ) : u*zc a b=(u*q45)*zc (rotA a b) (rotB a b) := by
  rw [mul_assoc]
  congr 1
  apply Complex.ext <;> simp only [zc_re,zc_im,q45,rotA,rotB,Complex.mul_re,Complex.mul_im] <;> field_simp [r_ne] <;> rw [r_sq] <;> ring

theorem rotation_norm (a b : ℝ) : (rotA a b)^2+(rotB a b)^2=a^2+b^2 := by
  unfold rotA rotB
  field_simp [r_ne]
  nlinarith [r_sq]

theorem phase_unit {u : ℂ} (hu : ‖u‖=1) : (u^3).re^2+(u^3).im^2=1 := by
  have H : ‖u^3‖^2=1 := by rw [norm_pow,hu]; norm_num
  rw [Complex.sq_norm,Complex.normSq_apply] at H
  nlinarith

theorem local_complex_rectangle_obstruction :
    ∃ δ>0,∀ e a b : ℝ,∀ u : ℂ,0<e → e<δ → ‖u‖=1 → a∈Set.Icc (-1:ℝ) 1 → b∈Set.Icc (-1:ℝ) 1 →
      ¬(height e (u*zc a b+u)=height e (u*zc a b-u) ∧
        height e (u*zc a b+u*q45)=height e (u*zc a b-u*q45) ∧
        height e (u*zc a b+u)=height e (u*zc a b+u*q45)) := by
  obtain ⟨δ,hδ,h⟩ := uniform_local_obstruction
  refine ⟨δ,hδ,?_⟩
  intro e a b u he hed hu ha hb hbad
  apply h e (u^3).re (u^3).im a b he hed (phase_unit hu) ha hb
  have hv : ‖u*q45‖=1 := by rw [norm_mul,hu,q45_norm,one_mul]
  have Hdu := height_half_difference u hu a b e
  rw [phase6_re,phase6_im,phase12_re,phase12_im,hbad.1,sub_self,zero_div] at Hdu
  have Hdv := height_half_difference (u*q45) hv (rotA a b) (rotB a b) e
  rw [← rotation_frame,phase_v_re,phase_v_im,phase_v6_re,phase_v6_im,phase_v12_re,phase_v12_im,hbad.2.1,sub_self,zero_div] at Hdv
  have H1 := height_half_average u hu a b e
  have H2 := height_half_average (u*q45) hv (rotA a b) (rotB a b) e
  rw [phase6_re,phase6_im,phase12_re,phase12_im] at H1
  rw [← rotation_frame,phase_v_re,phase_v_im,phase_v6_re,phase_v6_im,phase_v12_re,phase_v12_im,rotation_norm] at H2
  rw [← hbad.1,hbad.2.2] at H1
  rw [← hbad.2.1] at H2
  refine ⟨Hdu.symm,Hdv.symm,?_⟩
  unfold balance
  linarith
end
end Fenn

#print axioms Fenn.zc
#print axioms Fenn.zc_re
#print axioms Fenn.zc_im
#print axioms Fenn.re3_actual
#print axioms Fenn.im3_actual
#print axioms Fenn.re6_actual
#print axioms Fenn.im6_actual
#print axioms Fenn.re12_actual
#print axioms Fenn.im12_actual
#print axioms Fenn.phase6_re
#print axioms Fenn.phase6_im
#print axioms Fenn.phase12_re
#print axioms Fenn.phase12_im
#print axioms Fenn.height
#print axioms Fenn.frame_height
#print axioms Fenn.zc_add_one
#print axioms Fenn.zc_sub_one
#print axioms Fenn.height_half_difference
#print axioms Fenn.height_half_average
#print axioms Fenn.q45
#print axioms Fenn.q45_norm
#print axioms Fenn.q45_cube_re
#print axioms Fenn.q45_cube_im
#print axioms Fenn.phase_v_re
#print axioms Fenn.phase_v_im
#print axioms Fenn.phase_v6_re
#print axioms Fenn.phase_v6_im
#print axioms Fenn.phase_v12_re
#print axioms Fenn.phase_v12_im
#print axioms Fenn.rotation_frame
#print axioms Fenn.rotation_norm
#print axioms Fenn.phase_unit
#print axioms Fenn.local_complex_rectangle_obstruction
