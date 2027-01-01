import AnglesVal
import Geometry
import OneAngleTensor
import RankOne
noncomputable section
namespace Orthoscheme
open Complex
open scoped TensorProduct
theorem angleExp_positive_im {t:ℝ} (ht:0<t) (ht1:t<Real.pi/2) : 0<(angleExp t).im := by
  rw [angleExp,show (2:ℂ)*(t:ℂ)=((2*t:ℝ):ℂ) by push_cast; ring,Complex.exp_ofReal_mul_I_im]
  exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
theorem angleExp_root_iff {t:ℝ} : (∃ k:ℕ,0<k ∧ (angleExp t)^k=1) ↔ rationalPi t := by
  have he : angleExp t=Complex.exp (((2*t:ℝ):ℂ)*I) := by rw [angleExp]; push_cast; ring
  rw [he]
  constructor
  · intro h
    obtain ⟨q,hq⟩:=phase_rationalPi _ h
    refine ⟨q/2,?_⟩
    push_cast
    linarith
  · intro h
    obtain ⟨q,hq⟩:=h
    apply rationalPi_phase
    refine ⟨2*q,?_⟩
    rw [hq]
    push_cast
    ring
theorem angleExp_sine_square (t:ℝ) : (2-csum (angleExp t))/4=((Real.sin t)^2:ℂ) := by
  rw [angleExp_csum,Complex.cos_two_mul]
  have H:=Complex.sin_sq_add_cos_sq (t:ℂ)
  push_cast
  rw [show Complex.cos (t:ℂ)^2=1-Complex.sin (t:ℂ)^2 by linear_combination H]
  ring
theorem actual_edge_square_geometry {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c) :
    let d:=Real.sqrt (a^2+b^2+c^2)
    let A:=Real.arctan (c/b)
    let C:=Real.arctan (a/b)
    let D:=Real.arctan (b*d/(a*c))
    let r:=c/d
    let S:=Real.sin A^2
    Real.sin C^2=(S-r^2)/(S*(1-r^2)) ∧ Real.cos D^2=(S-r^2)/(1-r^2) := by
  dsimp only
  let d:=Real.sqrt (a^2+b^2+c^2)
  let A:=Real.arctan (c/b)
  let C:=Real.arctan (a/b)
  let D:=Real.arctan (b*d/(a*c))
  let r:=c/d
  let S:=Real.sin A^2
  have hd : 0<d := Real.sqrt_pos.mpr (by positivity)
  obtain ⟨had,hcd,hcos,hA,hC⟩:=orthoscheme_angle_geometry ha hb hc
  change Real.cos D=Real.sin A*Real.sin C at hcos
  change c*Real.sin D=d*Real.sin A*Real.cos C at hC
  have hr : 0<r := div_pos hc hd
  have hr1 : r<1 := (div_lt_one hd).mpr hcd
  have hApos : 0<A := Real.arctan_pos.mpr (div_pos hc hb)
  have hA1 : A<Real.pi/2 := Real.arctan_lt_pi_div_two _
  have hS : 0<S := sq_pos_of_pos (Real.sin_pos_of_pos_of_lt_pi hApos (by linarith [Real.pi_pos]))
  have hden : 0<1-r^2 := by nlinarith
  have hcos2 : Real.cos D^2=S*Real.sin C^2 := by rw [hcos,mul_pow]
  have hrRel : r*Real.sin D=Real.sin A*Real.cos C := by
    apply (mul_left_inj' hd.ne').mp
    dsimp [r]
    field_simp
    exact hC
  have hR := congrArg (fun x:ℝ => x^2) hrRel
  dsimp only at hR
  rw [mul_pow,mul_pow] at hR
  have hsin : r^2*(1-S*Real.sin C^2)=S*(1-Real.sin C^2) := by
    rw [← hcos2]
    have hD1:=Real.sin_sq_add_cos_sq D
    have hC1:=Real.sin_sq_add_cos_sq C
    change r^2*Real.sin D^2=S*Real.cos C^2 at hR
    linear_combination hR-r^2*hD1+S*hC1
  change Real.sin C^2=(S-r^2)/(S*(1-r^2)) ∧ Real.cos D^2=(S-r^2)/(1-r^2)
  constructor
  · apply (eq_div_iff (mul_ne_zero hS.ne' hden.ne')).mpr
    linear_combination hsin
  · rw [hcos2]
    apply (eq_div_iff hden.ne').mpr
    linear_combination hsin
end Orthoscheme
#print axioms Orthoscheme.angleExp_positive_im
#print axioms Orthoscheme.angleExp_root_iff
#print axioms Orthoscheme.angleExp_sine_square
#print axioms Orthoscheme.actual_edge_square_geometry
