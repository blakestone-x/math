import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! The symbolic step in the affine sequencing construction.
The iteration of a full projective cycle is supplied in the manuscript.
These identities hold in every field, including characteristic two. -/

namespace AffineSequencing

variable {K : Type*} [Field K]

/-- Two successive steps of the finite part of the companion transformation
have a ratio determined by their first entry. -/
theorem successive_ratio {T D x y z : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (hxy : x ≠ y) (h₁ : y = T - D / x) (h₂ : z = T - D / y) :
    (z - y) / (x - y) = -D / (T * x - D) := by
  have hprod : T * x - D = x * y := by
    rw [h₁]
    field_simp
  rw [hprod, h₂, div_eq_div_iff (sub_ne_zero.mpr hxy) (mul_ne_zero hx hy)]
  field_simp
  have htrace : T * x - x * y = D := by rw [← hprod]; ring
  calc
    (T * y - D - y ^ 2) * x = (T * x - x * y) * y - D * x := by ring
    _ = -(D * (x - y)) := by rw [htrace]; ring

/-- The rational orbit invariant is injective when the trace and norm are
nonzero. Lean's division is total; this identity even extends over the pole. -/
theorem ratio_injective {T D : K} (hT : T ≠ 0) (hD : D ≠ 0) :
    Function.Injective (fun x : K => -D / (T * x - D)) := by
  intro x y h
  simp only [div_eq_mul_inv] at h
  have hden : T * x - D = T * y - D := inv_injective (mul_left_cancel₀ (neg_ne_zero.mpr hD) h)
  exact mul_left_cancel₀ hT (sub_left_inj.mp hden)

#print axioms successive_ratio
#print axioms ratio_injective

end AffineSequencing
