import ActualEdgeGeometry
import EdgeComplexRigidity
noncomputable section
namespace Orthoscheme
open Complex
open scoped TensorProduct
theorem actual_edge_angle_rationality (hplaces:AllNormalizedPlaces)
    {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c)
    (hz:dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0)
    (hA:rationalPi (Real.arctan (c/b))) :
    rationalPi (Real.arctan (a/b)) ∧ rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))) := by
  let d:=Real.sqrt (a^2+b^2+c^2)
  let A:=Real.arctan (c/b)
  let C:=Real.arctan (a/b)
  let D:=Real.arctan (b*d/(a*c))
  have hd:0<d := Real.sqrt_pos.mpr (by positivity)
  have hA0 : angleClass A=0 := (angleClass_zero_iff _).mpr hA
  change dehnTensor a c d A C D=0 at hz
  rw [dehnTensor,hA0,TensorProduct.tmul_zero,zero_add] at hz
  change rationalPi C∧rationalPi D
  rcases two_term_tensor_angles hc hd hz with h|⟨r,hr,hcr,hphase⟩
  · exact h
  obtain ⟨_,hcd,hcos,_,_⟩:=orthoscheme_angle_geometry ha hb hc
  have hrd : c/d=(r:ℝ) := by rw [hcr]; field_simp
  have hr1 : r<1 := by
    have H : (r:ℝ)<1 := hrd ▸ (div_lt_one hd).mpr hcd
    exact_mod_cast H
  obtain ⟨m,n,hm,hn,hmn,hP⟩:=positive_rat_phase_relation hr hphase
  have hmn' : r=(m:ℚ)/n := by
    apply Rat.cast_injective (α:=ℝ)
    push_cast
    exact hmn
  let x:=angleExp A
  let y:=angleExp C
  let z:=angleExp D
  have hxroot := angleExp_root_iff.mpr hA
  have hxPrim : IsPrimitiveRoot x (orderOf x) := ⟨pow_orderOf_eq_one x,fun _ h=>orderOf_dvd_of_pow_eq_one h⟩
  have hxi : 0<x.im := angleExp_positive_im (Real.arctan_pos.mpr (div_pos hc hb)) (Real.arctan_lt_pi_div_two _)
  have hyi : 0<y.im := angleExp_positive_im (Real.arctan_pos.mpr (div_pos ha hb)) (Real.arctan_lt_pi_div_two _)
  have hzi : 0<z.im := angleExp_positive_im (Real.arctan_pos.mpr (div_pos (mul_pos hb hd) (mul_pos ha hc))) (Real.arctan_lt_pi_div_two _)
  have hN0 : 0<orderOf x := by
    obtain ⟨k,hk,he⟩:=hxroot
    exact (isOfFinOrder_iff_pow_eq_one.mpr ⟨k,hk,he⟩).orderOf_pos
  have hN : 2<orderOf x := by
    by_contra! H
    have H' : orderOf x=1 ∨ orderOf x=2 := by omega
    rcases H' with he|he
    · have H := pow_orderOf_eq_one x
      rw [he,pow_one] at H
      rw [H,Complex.one_im] at hxi
      exact (lt_irrefl _) hxi
    · have H := pow_orderOf_eq_one x
      rw [he] at H
      have H' : (x-1)*(x+1)=0 := by linear_combination H
      rcases mul_eq_zero.mp H' with H|H
      · have H : x=1 := sub_eq_zero.mp H
        rw [H,Complex.one_im] at hxi
        linarith
      · have H : x= -1 := by linear_combination H
        rw [H,Complex.neg_im,Complex.one_im,neg_zero] at hxi
        linarith
  have hy0 : y≠0 := Complex.exp_ne_zero _
  have hz0 : z≠0 := Complex.exp_ne_zero _
  have hP' : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1 := by
    obtain ⟨k,hk,h⟩:=hP
    refine ⟨k,hk,?_⟩
    have hy' : y=Complex.exp ((C:ℂ)*I)^2 := by rw [← exp_nmul]; rfl
    have hz' : z=Complex.exp ((D:ℂ)*I)^2 := by rw [← exp_nmul]; rfl
    rw [hy',hz',pow_right_comm _ 2 m,pow_right_comm _ 2 n,← mul_pow,pow_right_comm _ 2 k,h,one_pow]
  have ⟨hC2,hD2⟩:=actual_edge_square_geometry ha hb hc
  change Real.sin C^2=(Real.sin A^2-(c/d)^2)/(Real.sin A^2*(1-(c/d)^2)) at hC2
  change Real.cos D^2=(Real.sin A^2-(c/d)^2)/(1-(c/d)^2) at hD2
  rw [hrd] at hC2 hD2
  have hS := angleExp_sine_square A
  have hY : let S:ℂ := (2-csum x)/4; csum y=2-4*(S-(r:ℂ)^2)/(S*(1-(r:ℂ)^2)) := by
    dsimp only
    change csum (angleExp C)=_
    rw [show (2-csum x)/4=(Real.sin A^2:ℂ) from hS,angleExp_csum,Complex.cos_two_mul]
    have H : Complex.sin (C:ℂ)^2=(((Real.sin A:ℝ):ℂ)^2-(r:ℂ)^2)/(((Real.sin A:ℝ):ℂ)^2*(1-(r:ℂ)^2)) := by exact_mod_cast hC2
    have H' := Complex.sin_sq_add_cos_sq (C:ℂ)
    linear_combination 4*H'-4*H
  have hZ : let S:ℂ := (2-csum x)/4; csum z=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2 := by
    dsimp only
    change csum (angleExp D)=_
    rw [show (2-csum x)/4=(Real.sin A^2:ℂ) from hS,angleExp_csum,Complex.cos_two_mul]
    have H : Complex.cos (D:ℂ)^2=(((Real.sin A:ℝ):ℂ)^2-(r:ℂ)^2)/(1-(r:ℂ)^2) := by exact_mod_cast hD2
    linear_combination 4*H
  obtain ⟨hYroot,hZroot⟩:=complex_edge_phase_rigidity hN hxPrim hy0 hz0 hr hr1 hm hn hmn' hY hZ hP' hyi hzi hplaces
  exact ⟨angleExp_root_iff.mp hYroot,angleExp_root_iff.mp hZroot⟩
end Orthoscheme
#print axioms Orthoscheme.actual_edge_angle_rationality
