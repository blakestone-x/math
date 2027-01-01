import Laurent
import EdgeHyperbolic
noncomputable section
namespace Orthoscheme
open Complex
theorem phase_norm_from_real_csum {x : ℂ} {C : ℝ} (hx : x≠0)
    (h : csum x=(C:ℂ)) (hl : -2≤C) (hu : C≤2) : ‖x‖=1 := by
  obtain ⟨θ,hθ⟩ := exp_angle_exists hx
  have H := csum_exp θ
  rw [hθ,h] at H
  have Hre := congrArg Complex.re H
  have Him := congrArg Complex.im H
  rw [Complex.cos_eq] at Hre Him
  simp [Complex.mul_re,Complex.mul_im,Complex.sub_re,Complex.sub_im,Complex.cos_ofReal_re,Complex.cos_ofReal_im,Complex.cosh_ofReal_re,Complex.cosh_ofReal_im,Complex.sin_ofReal_re,Complex.sin_ofReal_im,Complex.sinh_ofReal_re,Complex.sinh_ofReal_im] at Hre Him
  have he : θ.im=0 := by
    by_contra hn
    have hsin : Real.sin θ.re=0 := Him.resolve_right hn
    have hcos : Real.cos θ.re=1 ∨ Real.cos θ.re= -1 := by
      have h2 := Real.sin_sq_add_cos_sq θ.re
      rw [hsin,zero_pow (by norm_num : 2≠0),zero_add] at h2
      have H' : (Real.cos θ.re-1)*(Real.cos θ.re+1)=0 := by nlinarith
      rcases mul_eq_zero.mp H' with h|h
      · left; linarith
      · right; linarith
    have hc : 1<Real.cosh θ.im := Real.one_lt_cosh.mpr hn
    rcases hcos with hc'|hc'
    · rw [hc',one_mul] at Hre; linarith
    · rw [hc',neg_one_mul] at Hre; linarith
  rw [← hθ,exp_angle_norm,he,neg_zero,Real.exp_zero]
theorem phase_cosh_from_real_csum {x : ℂ} {C : ℝ} (hx : x≠0)
    (h : csum x=(C:ℂ)) (hC : 2 < |C|) :
    ∃ u : ℝ, 0<u ∧ |Real.log ‖x‖|=2*u ∧ Real.cosh (2*u)=|C|/2 := by
  obtain ⟨θ,hθ⟩ := exp_angle_exists hx
  have H := csum_exp θ
  rw [hθ,h] at H
  have Hre := congrArg Complex.re H
  have Him := congrArg Complex.im H
  rw [Complex.cos_eq] at Hre Him
  simp [Complex.mul_re,Complex.mul_im,Complex.sub_re,Complex.sub_im,Complex.cos_ofReal_re,Complex.cos_ofReal_im,Complex.cosh_ofReal_re,Complex.cosh_ofReal_im,Complex.sin_ofReal_re,Complex.sin_ofReal_im,Complex.sinh_ofReal_re,Complex.sinh_ofReal_im] at Hre Him
  have hθim : θ.im≠0 := by
    intro H'
    rw [H',Real.cosh_zero,mul_one] at Hre
    have hc := Real.abs_cos_le_one θ.re
    have he : |C|=2*|Real.cos θ.re| := by rw [Hre,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)]
    linarith
  have hs : Real.sin θ.re=0 := Him.resolve_right hθim
  have hcos2 : Real.cos θ.re^2=1 := by nlinarith [Real.sin_sq_add_cos_sq θ.re]
  have habs : |Real.cos θ.re|=1 := by
    apply (sq_eq_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ)≤1)).mp
    rw [sq_abs,hcos2]; norm_num
  let u:=|θ.im|/2
  refine ⟨u,by dsimp [u]; positivity,?_,?_⟩
  · rw [← hθ,exp_angle_norm,Real.log_exp,abs_neg]
    dsimp [u]; ring
  · have he : 2*u=|θ.im| := by dsimp [u]; ring
    rw [he,Real.cosh_abs,Hre,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2),habs,
      abs_of_pos (Real.cosh_pos _)]
    ring
end Orthoscheme
#print axioms Orthoscheme.phase_norm_from_real_csum
#print axioms Orthoscheme.phase_cosh_from_real_csum
