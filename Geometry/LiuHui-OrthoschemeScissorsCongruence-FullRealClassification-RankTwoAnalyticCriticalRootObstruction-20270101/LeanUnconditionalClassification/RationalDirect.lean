import TwoRational
import ActualEdgeGeometry
noncomputable section
namespace Orthoscheme
open Complex
theorem angleExp_ne_pm_one {t:ℝ} (ht:0<t) (ht1:t<Real.pi/2) :
    angleExp t≠1 ∧ angleExp t≠-1 := by
  have H := angleExp_positive_im ht ht1
  constructor <;> intro he <;> rw [he] at H <;> norm_num at H
theorem acute_angle_order_four {t:ℝ} (ht:0<t) (ht1:t<Real.pi/2)
    (h4:(angleExp t)^4=1) : t=Real.pi/4 := by
  let x:=angleExp t
  have ⟨hx1,hxm⟩ := angleExp_ne_pm_one ht ht1
  change x≠1 at hx1
  change x≠-1 at hxm
  have hx0:x≠0:=Complex.exp_ne_zero _
  have he : x^2+1=0 := by
    have H : (x^2-1)*(x^2+1)=0 := by linear_combination h4
    rcases mul_eq_zero.mp H with H|H
    · have H' : (x-1)*(x+1)=0 := by linear_combination H
      rcases mul_eq_zero.mp H' with H'|H'
      · exact False.elim (hx1 (sub_eq_zero.mp H'))
      · exact False.elim (hxm (by linear_combination H'))
    · exact H
  have hxi : x⁻¹= -x := by
    apply (mul_left_inj' hx0).mp
    rw [inv_mul_cancel₀ hx0]
    linear_combination he
  have hs : csum x=0 := by rw [csum,hxi]; ring
  change csum (angleExp t)=0 at hs
  rw [angleExp_csum,show (2:ℂ)*(t:ℂ)=((2*t:ℝ):ℂ) by push_cast; ring] at hs
  have H : Complex.cos ((2*t:ℝ):ℂ)=0 := (mul_eq_zero.mp hs).resolve_left (by norm_num)
  have hcos : Real.cos (2*t)=0 := by exact_mod_cast H
  have hT : 2*t=Real.pi/2 := Real.strictAntiOn_cos.injOn
    ⟨by linarith,by linarith⟩ ⟨by linarith [Real.pi_pos],by linarith [Real.pi_pos]⟩
    (by rw [hcos,Real.cos_pi_div_two])
  linarith
theorem rational_angles_equal_direct {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c)
    (hA:rationalPi (Real.arctan (c/b)))
    (hC:rationalPi (Real.arctan (a/b)))
    (hD:rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) :
    a=b ∧ b=c := by
  let A:=Real.arctan (c/b)
  let C:=Real.arctan (a/b)
  let D:=Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))
  let x:=angleExp A
  let y:=angleExp C
  let z:=angleExp D
  have hAp : 0<A := Real.arctan_pos.mpr (div_pos hc hb)
  have hCp : 0<C := Real.arctan_pos.mpr (div_pos ha hb)
  have hA1 : A<Real.pi/2 := Real.arctan_lt_pi_div_two _
  have hC1 : C<Real.pi/2 := Real.arctan_lt_pi_div_two _
  have hxroot:=angleExp_root_iff.mpr hA
  have hyroot:=angleExp_root_iff.mpr hC
  have hzroot:=angleExp_root_iff.mpr hD
  obtain ⟨hx1,hxm⟩:=angleExp_ne_pm_one hAp hA1
  obtain ⟨hy1,hym⟩:=angleExp_ne_pm_one hCp hC1
  have hcos : Real.cos D=Real.sin A*Real.sin C := (orthoscheme_angle_geometry ha hb hc).2.2.1
  have hrel:=angleExp_cos_identity hcos
  obtain ⟨v,hv⟩:=normalized_places_exist 2 Nat.prime_two
  obtain ⟨hx4,hy4⟩:=rational_phase_orthogonal_orders hv hxroot hyroot hzroot hx1 hxm hy1 hym hrel
  have hAeq:=acute_angle_order_four hAp hA1 hx4
  have hCeq:=acute_angle_order_four hCp hC1 hy4
  have hB1 : c/b=1 := by
    have H:=congrArg Real.tan hAeq
    change Real.tan (Real.arctan (c/b))=Real.tan (Real.pi/4) at H
    rwa [Real.tan_arctan,Real.tan_pi_div_four] at H
  have hB2 : a/b=1 := by
    have H:=congrArg Real.tan hCeq
    change Real.tan (Real.arctan (a/b))=Real.tan (Real.pi/4) at H
    rwa [Real.tan_arctan,Real.tan_pi_div_four] at H
  exact ⟨by linarith [(div_eq_iff hb.ne').mp hB2],by linarith [(div_eq_iff hb.ne').mp hB1]⟩
end Orthoscheme
#print axioms Orthoscheme.angleExp_ne_pm_one
#print axioms Orthoscheme.acute_angle_order_four
#print axioms Orthoscheme.rational_angles_equal_direct
