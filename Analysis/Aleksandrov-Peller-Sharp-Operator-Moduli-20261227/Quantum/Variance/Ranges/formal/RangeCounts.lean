import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Extreme contractions and the isometric lower examples.
We use integer parameters. The inequality with the ceiling can
equivalently be multiplied by the positive real dimension β. -/

namespace ScalarRange

theorem extreme_dimension {K d r a β : ℤ}
    (hd : 2 ≤ d) (hr : 1 ≤ r) (hb : 1 ≤ β) (ha : 1 ≤ a)
    (size : r ≤ β * (K - (r + 1) * (d - 1)))
    (injective : 2 * β * a * (K - d + a) ≤
        r * (2 * a + β * a * (2 * d - a - 1))) :
    a = 1 ∧ β ∣ r ∧ d ≤ K - r * (d - 1) ∧
    β * K = β * (d - 1) + r * (β * (d - 1) + 1) ∧
    r < β * (K - r * (d - 1)) := by
  have hap : 0 < a := by omega
  have hbp : 0 < β := by omega
  have term : 0 ≤ β * (r + 2) * (a - 1) :=
    mul_nonneg (mul_nonneg hbp.le (by omega)) (by omega)
  have key : 2 * (β * (K - (r + 1) * (d - 1)) - r) + β * (r + 2) * (a - 1) ≤ 0 := by
    apply nonpos_of_mul_nonpos_right _ hap
    linarith only [injective]
  have eq : β * (K - (r + 1) * (d - 1)) = r := by linarith only [size,term,key]
  have ha1 : a = 1 := by
    by_contra h
    have hp : 0 < β * (r + 2) * (a - 1) :=
      mul_pos (mul_pos hbp (by omega)) (by omega)
    linarith only [size,hp,key]
  have room : 0 < K - (r + 1) * (d - 1) :=
    pos_of_mul_pos_right (by rw [eq]; omega) hbp.le
  have extra : 0 < β * (d - 1) := mul_pos hbp (by omega)
  refine ⟨ha1, ⟨_, eq.symm⟩, ?_, ?_, ?_⟩
  · linarith only [room]
  · linarith only [eq]
  · linarith only [eq,extra]

theorem complex_threshold (r d K : ℤ) :
    2 * (K - (r + 1) * (d - 1)) ≥ r ↔
      (r + 1) * d - (r + 2) / 2 ≤ K := by
  rw [mul_sub, mul_sub (r + 1), mul_one, mul_sub 2 ((r + 1) * d)]
  omega

theorem lower_dimensions {K d r β : ℤ}
    (hr : 1 ≤ r) (hp : r * (d - 1) < K) (hsmall : K < r * d)
    (below : β * (K - (r + 1) * (d - 1)) < r) :
    let p := K - r * (d - 1)
    1 ≤ p ∧ p ≤ r - 1 ∧ β * max 0 (p - d + 1) ≤ r - 1 := by
  dsimp only
  refine ⟨by omega, ?_, ?_⟩
  · linarith only [hsmall]
  · rcases le_total 0 (K - r * (d - 1) - d + 1) with h | h
    · rw [max_eq_right h]
      linarith only [below]
    · rw [max_eq_left h, mul_zero]
      omega

end ScalarRange

#print axioms ScalarRange.extreme_dimension
#print axioms ScalarRange.complex_threshold
#print axioms ScalarRange.lower_dimensions
