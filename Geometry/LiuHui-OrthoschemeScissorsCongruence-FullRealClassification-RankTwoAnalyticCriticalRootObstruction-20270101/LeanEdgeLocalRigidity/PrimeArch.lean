import EdgeArithmetic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
noncomputable section
namespace Orthoscheme
theorem prime_candidate_large_impossible {p:ℕ} (hp:5≤p) {r:ℝ}
    (hr:r=((p:ℝ)-1)/((p:ℝ)+1)) (hbound:r^2≤Real.sin (Real.pi/p)^2) : False := by
  have hp' : (5:ℝ)≤p := by exact_mod_cast hp
  have hpr : (0:ℝ)<p := by linarith
  have hpd : (0:ℝ)<(p:ℝ)+1 := by linarith
  have hrl : (2:ℝ)/3≤r := by
    rw [hr,le_div_iff₀ hpd]
    linarith
  have hx : 0<Real.pi/p := div_pos Real.pi_pos hpr
  have hxπ : Real.pi/p≤Real.pi := by
    rw [div_le_iff₀ hpr]
    nlinarith [mul_nonneg Real.pi_pos.le (show (0:ℝ)≤(p:ℝ)-1 by linarith)]
  have hsin0 : 0≤Real.sin (Real.pi/p) := Real.sin_nonneg_of_nonneg_of_le_pi hx.le hxπ
  have hs := Real.sin_lt hx
  have hπ : Real.pi/p≤Real.pi/5 := div_le_div_of_nonneg_left Real.pi_pos.le (by norm_num) hp'
  have hπ' : Real.pi/5<2/3 := by linarith [Real.pi_lt_d2]
  have hsin : Real.sin (Real.pi/p)<r := by linarith
  nlinarith
end Orthoscheme
#print axioms Orthoscheme.prime_candidate_large_impossible
