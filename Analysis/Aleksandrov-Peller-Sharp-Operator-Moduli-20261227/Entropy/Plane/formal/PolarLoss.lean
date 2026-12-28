import Mathlib.Basic.Complex.Basic
import Mathlib.Analysis.MeanInequalities
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite overlap estimate in the polar-factor argument for (15).

The variables Z, B, T stand for z^p, b^p and z b^(p-1), and w for 1/p.
Only nonnegativity and the scalar Young bound on T are used, allowing
the endpoint w = 1, T = z, with the zeroth power interpreted as one.
The last theorem verifies the Young input for real powers throughout [1, 2].
The two overlap arrays have complex entries. The hypotheses give the
squared row and column norms of each array and the real trace identity.
The conclusion concerns the weighted squared Hilbert–Schmidt loss.
The choice of singular bases and the final Schatten Hölder step are external.
-/

open scoped ComplexConjugate

namespace Packing

noncomputable section

/-- One summand of the difference between the averaged weights and the trace. -/
def polarTerm (w Z B T : ℝ) (α β : ℂ) : ℝ :=
  (w * Z + (1 - w) * B) * ((Complex.normSq α + Complex.normSq β) / 2)
    - T * (conj α * β).re

/-- Splitting the polar summand into the sum and difference channels. -/
theorem polar_decomposition (w Z B T : ℝ) (α β : ℂ) :
    4 * polarTerm w Z B T α β =
      (w * Z + (1 - w) * B - T) * Complex.normSq (α + β) +
      (w * Z + (1 - w) * B + T) * Complex.normSq (α - β) := by
  simp only [polarTerm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

/-- The scalar lower bound, multiplied by four. -/
theorem polar_scalar (w Z B T : ℝ) (α β : ℂ) (hw : w ≤ 1)
    (hB : 0 ≤ B) (hT : 0 ≤ T) (hYoung : T ≤ w * Z + (1 - w) * B) :
    w * (Z * Complex.normSq (α - β)) ≤ 4 * polarTerm w Z B T α β := by
  rw [polar_decomposition, ← mul_assoc]
  have hp := mul_nonneg (sub_nonneg.mpr hYoung) (Complex.normSq_nonneg (α + β))
  have hc : w * Z ≤ w * Z + (1 - w) * B + T :=
    le_trans (le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hw) hB))
      (le_add_of_nonneg_right hT)
  exact le_add_of_nonneg_of_le hp (mul_le_mul_of_nonneg_right hc
    (Complex.normSq_nonneg (α - β)))

variable {I J : Type*} [Fintype I] [Fintype J]

/-- The unit row and column sums compute the exact affine weight contribution. -/
theorem polar_weight_sum (w : ℝ) (Z : I → ℝ) (B : J → ℝ) (γ : I → J → ℝ)
    (hr : ∀ i, ∑ j, γ i j = 1) (hc : ∀ j, ∑ i, γ i j = 1) :
    (∑ i, ∑ j, (w * Z i + (1 - w) * B j) * γ i j) =
      w * (∑ i, Z i) + (1 - w) * (∑ j, B j) := by
  simp only [add_mul, Finset.sum_add_distrib]
  congr 1
  · simp only [← Finset.mul_sum, hr, mul_one]
  · rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hc, mul_one]

/-- The unscaled sum of the polar summands is exactly the p-power loss divided by p. -/
theorem polar_normalization (w : ℝ) (Z : I → ℝ) (B : J → ℝ)
    (T : I → J → ℝ) (α β : I → J → ℂ)
    (hrα : ∀ i, ∑ j, Complex.normSq (α i j) = 1)
    (hrβ : ∀ i, ∑ j, Complex.normSq (β i j) = 1)
    (hcα : ∀ j, ∑ i, Complex.normSq (α i j) = 1)
    (hcβ : ∀ j, ∑ i, Complex.normSq (β i j) = 1)
    (htr : (∑ i, ∑ j, T i j * (conj (α i j) * β i j).re) = ∑ j, B j) :
    (∑ i, ∑ j, polarTerm w (Z i) (B j) (T i j) (α i j) (β i j)) =
       w * ((∑ i, Z i) - ∑ j, B j) := by
  let γ (i : I) (j : J) := (Complex.normSq (α i j) + Complex.normSq (β i j)) / 2
  have hr : ∀ i, ∑ j, γ i j = 1 := by
    intro i
    simp only [γ, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib, hrα, hrβ]
    norm_num
  have hc : ∀ j, ∑ i, γ i j = 1 := by
    intro j
    simp only [γ, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib, hcα, hcβ]
    norm_num
  simp only [polarTerm, Finset.sum_sub_distrib]
  rw [htr, polar_weight_sum w Z B γ hr hc]
  ring

/-- Exact ε / p normalization after substituting w = 1 / p. -/
theorem polar_normalization_div (p ε : ℝ) (Z : I → ℝ) (B : J → ℝ)
    (T : I → J → ℝ) (α β : I → J → ℂ)
    (hrα : ∀ i, ∑ j, Complex.normSq (α i j) = 1)
    (hrβ : ∀ i, ∑ j, Complex.normSq (β i j) = 1)
    (hcα : ∀ j, ∑ i, Complex.normSq (α i j) = 1)
    (hcβ : ∀ j, ∑ i, Complex.normSq (β i j) = 1)
    (htr : (∑ i, ∑ j, T i j * (conj (α i j) * β i j).re) = ∑ j, B j)
    (hloss : ε = (∑ i, Z i) - ∑ j, B j) :
    (∑ i, ∑ j, polarTerm (1 / p) (Z i) (B j) (T i j) (α i j) (β i j)) =
      ε / p := by
  rw [polar_normalization (1 / p) Z B T α β hrα hrβ hcα hcβ htr,
    ← hloss, one_div, div_eq_inv_mul]

/-- Weighted squared loss ≤ 4 ε for finite complex overlap arrays. -/
theorem polar_loss (w ε : ℝ) (Z : I → ℝ) (B : J → ℝ)
    (T : I → J → ℝ) (α β : I → J → ℂ)
    (hwlo : 1 / 2 ≤ w) (hwhi : w ≤ 1)
    (hB : ∀ j, 0 ≤ B j) (hT : ∀ i j, 0 ≤ T i j)
    (hYoung : ∀ i j, T i j ≤ w * Z i + (1 - w) * B j)
    (hrα : ∀ i, ∑ j, Complex.normSq (α i j) = 1)
    (hrβ : ∀ i, ∑ j, Complex.normSq (β i j) = 1)
    (hcα : ∀ j, ∑ i, Complex.normSq (α i j) = 1)
    (hcβ : ∀ j, ∑ i, Complex.normSq (β i j) = 1)
    (htr : (∑ i, ∑ j, T i j * (conj (α i j) * β i j).re) = ∑ j, B j)
    (hloss : ε = (∑ i, Z i) - ∑ j, B j) :
    (∑ i, ∑ j, Z i * Complex.normSq (α i j - β i j)) ≤ 4 * ε := by
  have hw : 0 < w := by linarith only [hwlo]
  apply le_of_mul_le_mul_left _ hw
  calc
    _ ≤ 4 * (∑ i, ∑ j, polarTerm w (Z i) (B j) (T i j) (α i j) (β i j)) := by
      simp only [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
        polar_scalar _ _ _ _ _ _ hwhi (hB j) (hT i j) (hYoung i j)
    _ = w * (4 * ε) := by
      rw [polar_normalization w Z B T α β hrα hrβ hcα hcβ htr, hloss]
      ring

/-- Specialization to singular values, with the Young bound proved also at p = 1. -/
theorem polar_loss_rpow (p : ℝ) (hp : 1 ≤ p) (hp' : p ≤ 2) (z : I → ℝ) (b : J → ℝ)
    (hz : ∀ i, 0 ≤ z i) (hb : ∀ j, 0 ≤ b j) (α β : I → J → ℂ)
    (hrα : ∀ i, ∑ j, Complex.normSq (α i j) = 1)
    (hrβ : ∀ i, ∑ j, Complex.normSq (β i j) = 1)
    (hcα : ∀ j, ∑ i, Complex.normSq (α i j) = 1)
    (hcβ : ∀ j, ∑ i, Complex.normSq (β i j) = 1)
    (htr : (∑ i, ∑ j, z i * b j ^ (p - 1) * (conj (α i j) * β i j).re) =
      ∑ j, b j ^ p) :
    (∑ i, ∑ j, z i ^ p * Complex.normSq (α i j - β i j)) ≤
      4 * ((∑ i, z i ^ p) - ∑ j, b j ^ p) := by
  have hp0 : 0 < p := lt_of_lt_of_le zero_lt_one hp
  have hwlo := one_div_le_one_div_of_le hp0 hp'
  have hwhi : 1 / p ≤ 1 := by
    simpa only [div_one] using one_div_le_one_div_of_le zero_lt_one hp
  have hw0 : 0 ≤ 1 / p := div_nonneg zero_le_one hp0.le
  have hmul : p * (1 / p) = 1 := by rw [one_div, mul_inv_cancel₀ hp0.ne']
  have hmul' : p * (1 - 1 / p) = p - 1 := by rw [mul_sub, mul_one, hmul]
  refine polar_loss (1 / p) _ (fun i => z i ^ p) (fun j => b j ^ p)
    (fun i j => z i * b j ^ (p - 1)) α β hwlo hwhi
    (fun j => Real.rpow_nonneg (hb j) p)
    (fun i j => mul_nonneg (hz i) (Real.rpow_nonneg (hb j) _)) ?_
    hrα hrβ hcα hcβ htr rfl
  intro i j
  have hy := Real.geom_mean_le_arith_mean2_weighted hw0 (sub_nonneg.mpr hwhi)
    (Real.rpow_nonneg (hz i) p) (Real.rpow_nonneg (hb j) p)
    (by ring : 1 / p + (1 - 1 / p) = 1)
  rw [← Real.rpow_mul (hz i), ← Real.rpow_mul (hb j), hmul, hmul', Real.rpow_one] at hy
  exact hy

#print axioms polar_decomposition
#print axioms polar_scalar
#print axioms polar_weight_sum
#print axioms polar_normalization
#print axioms polar_normalization_div
#print axioms polar_loss
#print axioms polar_loss_rpow

end
end Packing
