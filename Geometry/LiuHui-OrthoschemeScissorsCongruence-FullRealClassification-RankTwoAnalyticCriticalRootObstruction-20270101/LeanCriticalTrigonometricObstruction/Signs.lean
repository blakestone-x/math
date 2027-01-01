import FG
noncomputable section
namespace Orthoscheme
open Real Set
theorem F_nonneg (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 0 ≤ l) : 0 ≤ F j v l := by
  apply div_nonneg _ (phi_pos j hv).le
  cases j
  · exact (Real.cosh_pos _).le
  · exact Real.sinh_nonneg_iff.mpr (mul_nonneg hl hv.le)
theorem G_factor (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 0 < l) :
    G j v l = (F j v l / v) * (rate j (l*v) - rate j v) := by
  have h1 := (phi_pos j hv).ne'
  have h2 := (phi_pos j (mul_pos hl hv)).ne'
  unfold G F rate
  field_simp
theorem G_pos (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 1 < l) : 0 < G j v l := by
  have hl0 : 0 < l := by linarith
  rw [G_factor j hv hl0]
  have h := rate_strict j hv (show 0 < l*v by positivity) (by nlinarith)
  have hF : 0 < F j v l := div_pos (phi_pos j (mul_pos hl0 hv)) (phi_pos j hv)
  exact mul_pos (div_pos hF hv) (sub_pos.mpr h)
theorem G_nonpos (j : Bool) {v l : ℝ} (hv : 0 < v) (hl : 0 ≤ l) (hl1 : l ≤ 1) : G j v l ≤ 0 := by
  rcases eq_or_lt_of_le hl with h0|hp
  · subst l
    cases j
    · simp [G,phi,psi]
      exact div_nonpos_of_nonpos_of_nonneg (by linarith [Real.sinh_pos_iff.mpr hv]) (sq_nonneg _)
    · simp [G,phi,psi]
  · rw [G_factor j hv hp]
    have h := (rate_strict j).monotoneOn (show 0 < l*v by positivity) hv (by nlinarith)
    exact mul_nonpos_of_nonneg_of_nonpos (div_nonneg (F_nonneg j hv hp.le) hv.le) (sub_nonpos.mpr h)
theorem G_inc_gt (j : Bool) {v t s : ℝ} (hv : 0 < v) (ht : 1 ≤ t) (hs : t < s) :
    0 ≤ G j v t ∧ G j v t < G j v s := by
  have ht0 : 0 < t := by linarith
  have hs0 : 0 < s := by linarith
  rw [G_factor j hv ht0,G_factor j hv hs0]
  have h1 := (rate_strict j).monotoneOn hv (show 0 < t*v by positivity) (by nlinarith)
  have h2 := rate_strict j (show 0 < t*v by positivity) (show 0 < s*v by positivity) (by nlinarith)
  have hF : F j v t / v ≤ F j v s / v := div_le_div_of_nonneg_right
    ((F_inc j hv).monotoneOn ht0.le hs0.le hs.le) hv.le
  have hFt : 0 < F j v t / v := div_pos (div_pos (phi_pos j (mul_pos ht0 hv)) (phi_pos j hv)) hv
  constructor
  · exact mul_nonneg hFt.le (sub_nonneg.mpr h1)
  · exact lt_of_lt_of_le (mul_lt_mul_of_pos_left (sub_lt_sub_right h2 _) hFt)
      (mul_le_mul_of_nonneg_right hF (by linarith))
theorem secant_cross (j : Bool) {v t s : ℝ} (hv : 0 < v) (ht : 0 ≤ t) (ht1 : t < 1) (hs : 1 < s) :
    G j v s * (F j v t - 1) - G j v t * (F j v s - 1) < 0 := by
  have h := secant j hv ht ht1 hs
  have htF : F j v t - 1 < 0 := by
    have h' := F_inc j hv ht (show 0 ≤ (1:ℝ) by norm_num) ht1
    rw [F_one j hv] at h'; linarith
  have hsF : 0 < F j v s - 1 := by
    have h' := F_inc j hv (show 0 ≤ (1:ℝ) by norm_num) (show 0 ≤ s by linarith) hs
    rw [F_one j hv] at h'; linarith
  have h' := (lt_div_iff₀ hsF).mp h
  rw [div_mul_eq_mul_div] at h'
  have h'' := (div_lt_iff_of_neg htF).mp h'
  linarith
end Orthoscheme

#print axioms Orthoscheme.F_nonneg
#print axioms Orthoscheme.G_factor
#print axioms Orthoscheme.G_pos
#print axioms Orthoscheme.G_nonpos
#print axioms Orthoscheme.G_inc_gt
#print axioms Orthoscheme.secant_cross
