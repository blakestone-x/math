import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-! If the even summands miss very few targets, their compression into
the half-order group has a strictly better coefficient even after repair. -/
namespace Descent
set_option maxHeartbeats 900000

theorem rootBounds : 7/5 < Real.sqrt 2 ∧ Real.sqrt 2 < 17/12 := by
  have h := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  constructor <;> nlinarith [Real.sqrt_nonneg 2]

private theorem tangent {d e ε : ℝ} (hd : 0<d) (hε : 0<ε)
    (h : (Real.sqrt 2-1+ε)*d^2 < 2*e*(d-e)) :
    e < Real.sqrt 2/2*d - 6/5*(ε*d) := by
  let t := Real.sqrt 2
  have st : t^2=2 := Real.sq_sqrt (by norm_num)
  obtain ⟨(lo : 7/5 < t),(hi : t < 17/12)⟩ := rootBounds
  have g : 2*e*(d-e) ≤ (t-1)*d^2 + (2*t-2)*d*(t/2*d-e) := by
    nlinarith [sq_nonneg (t/2*d-e),congrArg (fun x : ℝ => x*d^2) st]
  by_contra! bad
  have j := mul_le_mul_of_nonneg_left (by linarith : t/2*d-e ≤ 6/5*(ε*d))
    (show 0 ≤ (2*t-2)*d from mul_nonneg (by linarith) hd.le)
  have k := mul_lt_mul_of_pos_right (by linarith : (2*t-2)*(6/5)<1)
    (show 0 < ε*d^2 by positivity)
  change (t-1+ε)*d^2 < _ at h
  linarith

theorem shrink {d e m w ε u : ℝ} (hd : 1 ≤ d) (he : 0 ≤ e)
    (hε : 0<ε) (hu : Real.sqrt 2-1+ε < u) (u1 : u ≤ 1)
    (hl : u*d^2 < 2*w) (hm : w ≤ e*(d-e))
    (large : 1000 ≤ ε^2*d) (few : 16*m ≤ (ε*d)^2) :
    ∃ r : ℕ, 0 < r ∧ m+3*e+1 ≤ (r:ℝ)^2 ∧
      (u+ε/100)*(e+4*(r:ℝ))^2 < w := by
  obtain ⟨lo,hi⟩ := rootBounds
  have pd : 0 < d := by linarith
  have small : ε ≤ 1 := by linarith
  have pe : 1000 ≤ ε*d := by
    nlinarith [mul_le_mul_of_nonneg_right small (mul_nonneg hε.le pd.le)]
  have env := tangent (e:=e) pd hε
    ((mul_lt_mul_of_pos_right hu (by positivity : 0 < d^2)).trans (by nlinarith))
  let r := ⌊7/25*(ε*d)⌋₊
  have up : (r:ℝ) ≤ 7/25*(ε*d) := Nat.floor_le (by positivity)
  have low : 27/100*(ε*d) ≤ (r:ℝ) := by
    have k : 7/25*(ε*d) < (r:ℝ)+1 := Nat.lt_floor_add_one _
    linarith
  have es : e ≤ d := by nlinarith
  refine ⟨r,Nat.cast_pos.mp (by linarith : 0 < (r:ℝ)),?_,?_⟩
  · have k := pow_le_pow_left₀ (by positivity) low 2
    nlinarith [mul_le_mul_of_nonneg_right large pd.le]
  let z := e+4*(r:ℝ)
  have cut : z ≤ Real.sqrt 2/2*d - 2/25*(ε*d) := by unfold z;linarith
  have red : 2*z^2 ≤ (1-ε/10)*d^2 := by
    have zz := pow_le_pow_left₀ (by unfold z;positivity) cut 2
    have h₂ := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
    have a := mul_lt_mul_of_pos_right lo (show 0 < ε*d^2 by positivity)
    have b := mul_le_mul_of_nonneg_right small (show 0 ≤ ε*d^2 by positivity)
    nlinarith [congrArg (fun x : ℝ => x*d^2) h₂]
  have j : (u+ε/100)*(1-ε/10) ≤ u := by nlinarith
  have h₁ := mul_le_mul_of_nonneg_left red (by linarith : 0 ≤ u+ε/100)
  change (u+ε/100)*z^2 < w
  nlinarith [mul_le_mul_of_nonneg_right j (sq_nonneg d)]

#print axioms shrink
end Descent
