import Mathlib.Tactic
namespace ReciprocalMoment
noncomputable def P0 (r s : ℝ) := (r-1)^2+s^2
noncomputable def N0 (r s : ℝ) := 2*r*(r-1)+s^2
noncomputable def P (r s t : ℝ) := r*t^2+s*(r+1)*t+P0 r s
noncomputable def J (r s t : ℝ) := t^2+s*t+r-1
noncomputable def L (r s t : ℝ) := (r+1)*s^2+s*(3*r+1)*t+2*r*t^2
theorem inverse_numerator (r s t : ℝ) :
 (r*s*t+N0 r s)*J r s t-(2*r+s*t)*P r s t = -L r s t := by
  unfold P J L P0 N0
  ring
noncomputable def k0 (r s : ℝ) := (s*(r+1)/r)*P0 r s*(r-1)
noncomputable def k1 (r s : ℝ) := 2*(r-1)*(r*s^2-(r-1)^2)+(r+1)*s^4/r
noncomputable def k2 (r s : ℝ) := s*(-(r-1)*(2*r-1+1/r)+s^2*(r+1+2/r))
noncomputable def k3 (r s : ℝ) := (r+1/r)*s^2-2*(r-1)*(2*r-1)
theorem moment_numerator (r s t : ℝ) (hr : r ≠ 0) :
 (s*(1+1/r)-2*t)*P r s t*J r s t+t^3*L r s t =
 k0 r s+k1 r s*t+k2 r s*t^2+k3 r s*t^3 := by
  unfold P J L k0 k1 k2 k3 P0
  field_simp
  ring
theorem denominator_pos (r s t : ℝ) (hr : 1 ≤ r) (hs : 0<s) (ht : 0<t) :
 0 < P r s t ∧ 0 < J r s t := by
  have hr' : 0 < r := by linarith
  constructor
  · unfold P P0
    positivity
  · unfold J
    have h : 0 ≤ r-1 := by linarith
    nlinarith [mul_pos hs ht,sq_pos_of_pos ht]
theorem k_positive (r s : ℝ) (hr : 1 ≤ r) (hs : 0 < s) (hss : 4*r ≤ s^2) :
 0 ≤ k0 r s ∧ 0 ≤ k1 r s ∧ 0 < k2 r s ∧ 0 < k3 r s := by
  have hr' : 0 < r := by linarith
  have hri : 0 < 1/r := by positivity
  have h2r : 0 < 2/r := by positivity
  have hri' : 1/r ≤ 1 := (div_le_one hr').2 hr
  have h1 : 0 ≤ r-1 := by linarith
  have hm : r*s^2 ≥ 4*r^2 := by nlinarith [mul_nonneg (le_of_lt hr') (sub_nonneg.mpr hss)]
  have hm' : (r-1)^2 ≤ r^2 := by nlinarith
  have h₂ : (r-1)*(2*r-1+1/r) ≤ 2*r^2 := by
    calc
      _ ≤ (r-1)*(2*r) := mul_le_mul_of_nonneg_left (by linarith) h1
      _ ≤ _ := by nlinarith
  have h₂' : s^2*(r+1+2/r) ≥ 4*r^2 := by
    calc
      s^2*(r+1+2/r) ≥ s^2*r := mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg s)
      _ ≥ _ := by linarith [hm]
  have h₃ : (r+1/r)*s^2 ≥ 4*r*(r+1/r) := by
    calc
      (r+1/r)*s^2 ≥ (r+1/r)*(4*r) := mul_le_mul_of_nonneg_left hss (by positivity)
      _ = _ := by ring
  have hcancel : r*(1/r)=1 := by field_simp
  refine ⟨?_,?_,?_,?_⟩
  · unfold k0 P0
    positivity
  · unfold k1
    have h : 0 ≤ r*s^2-(r-1)^2 := by nlinarith
    positivity
  · unfold k2
    exact mul_pos hs (by nlinarith [sq_nonneg r])
  · unfold k3
    nlinarith [h₃,hcancel]
noncomputable def weightedRational (r s t : ℝ) :=
 s*(1+1/r)-2*t+t^3*L r s t/(P r s t*J r s t)
theorem weighted_rational_positive (r s t : ℝ) (hr : 1 ≤ r)
    (hs : 0 < s) (hss : 4*r ≤ s^2) (ht : 0 < t) :
    0 < weightedRational r s t := by
  have hr' : 0 < r := by linarith
  obtain ⟨hp,hj⟩ := denominator_pos r s t hr hs ht
  obtain ⟨h0,h1,h2,h3⟩ := k_positive r s hr hs hss
  have H : 0 < k0 r s+k1 r s*t+k2 r s*t^2+k3 r s*t^3 := by positivity
  have h := moment_numerator r s t (ne_of_gt hr')
  have hden : 0 < P r s t * J r s t := mul_pos hp hj
  have eq : weightedRational r s t * (P r s t * J r s t) =
      k0 r s+k1 r s*t+k2 r s*t^2+k3 r s*t^3 := by
    unfold weightedRational
    rw [add_mul, div_mul_cancel₀ _ (ne_of_gt hden)]
    calc
      _ = (s*(1+1/r)-2*t)*P r s t*J r s t+t^3*L r s t := by ring
      _ = _ := h
  exact pos_of_mul_pos_left (eq ▸ H) (le_of_lt hden)
end ReciprocalMoment

#print axioms ReciprocalMoment.inverse_numerator
#print axioms ReciprocalMoment.moment_numerator
#print axioms ReciprocalMoment.denominator_pos
#print axioms ReciprocalMoment.k_positive
#print axioms ReciprocalMoment.weighted_rational_positive
