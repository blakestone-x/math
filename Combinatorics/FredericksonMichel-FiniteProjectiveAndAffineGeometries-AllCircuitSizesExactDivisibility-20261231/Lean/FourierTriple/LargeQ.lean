import JacobiProjective
open scoped BigOperators
namespace ProjectiveArithmetic

theorem large_q_threshold (q n k:ℕ) (hn:3≤n) (hk:3≤k) (hkn:k≤n) (hq:2*n≤q) :
    let Q:ℝ := (q:ℝ)^n
    Q-2-(k:ℝ)^2*(q:ℝ)^(k-2) > (k:ℝ)^2*Real.sqrt Q := by
  dsimp
  have hqpos : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  have hq1 : (1:ℝ)≤q := by exact_mod_cast (show 1≤q by omega)
  have hq6 : (6:ℝ)≤q := by exact_mod_cast (show 6≤q by omega)
  have hqk : (2:ℝ)*k≤q := by exact_mod_cast (show 2*k≤q by omega)
  have hkpos : (0:ℝ)<k := by exact_mod_cast (show 0<k by omega)
  let Q:ℝ := (q:ℝ)^n
  let w:ℝ := (q:ℝ)^(k-2)
  have hwQ : w*(q:ℝ)^2 ≤ Q := by
    dsimp [w,Q]
    rw [←pow_add,show k-2+2=k by omega]
    exact pow_le_pow_right₀ hq1 hkn
  have hkq : 4*(k:ℝ)^2 ≤ (q:ℝ)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hqk) (show 0≤(q:ℝ)+2*k by positivity)]
  have hw0 : 0≤w := by positivity
  have hterm : (k:ℝ)^2*w≤Q/4 := by
    nlinarith [mul_le_mul_of_nonneg_right hkq hw0]
  have hQpos : 0<Q := by positivity
  have hQ216 : (216:ℝ)≤Q := by
    have h1 : (6:ℝ)^3 ≤ (q:ℝ)^3 := pow_le_pow_left₀ (by norm_num) hq6 _
    have h2 : (q:ℝ)^3≤Q := pow_le_pow_right₀ hq1 hn
    norm_num at h1
    exact h1.trans h2
  have hsq : (Real.sqrt Q)^2=Q := Real.sq_sqrt hQpos.le
  have hspos : 0<Real.sqrt Q := Real.sqrt_pos.2 hQpos
  change Q-2-(k:ℝ)^2*w>(k:ℝ)^2*Real.sqrt Q
  by_cases hn4:4≤n
  · have hq2 : (q:ℝ)^2 ≤ Real.sqrt Q := by
      have hq4 : (q:ℝ)^4 ≤ Q := pow_le_pow_right₀ hq1 hn4
      have hh := Real.sqrt_le_sqrt hq4
      rw [show (q:ℝ)^4=((q:ℝ)^2)^2 by ring,Real.sqrt_sq_eq_abs,abs_of_nonneg (sq_nonneg _)] at hh
      exact hh
    have hkδ : 4*(k:ℝ)^2 ≤ Real.sqrt Q := hkq.trans hq2
    have hterm2 := mul_le_mul_of_nonneg_right hkδ hspos.le
    nlinarith
  · have hn3:n=3 := by omega
    have hk3:k=3 := by omega
    have hs14 : (14:ℝ)<Real.sqrt Q := by
      by_contra! h
      nlinarith
    rw [hk3] at hterm ⊢
    norm_num at hterm ⊢
    nlinarith [mul_pos (show 0<Real.sqrt Q-14 by linarith) hspos]
#print axioms large_q_threshold

end ProjectiveArithmetic
