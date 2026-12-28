import Mathlib.LinearAlgebra.Matrix.ConjTranspose

/-! Noncommutative identities in the nullity argument. -/

namespace ScalarRange
open Matrix

variable {𝕜 n d : Type*} [Ring 𝕜] [StarRing 𝕜]
  [Fintype n] [Fintype d] [DecidableEq d]

omit [StarRing 𝕜] in
theorem right_resolvent {J Z M : Matrix d d 𝕜}
    (hi : J * (1 + Z * M) = 1) :
    1 + (-J * Z) * M = J := by
  rw [Matrix.mul_add, Matrix.mul_one] at hi
  rw [Matrix.neg_mul, Matrix.neg_mul, Matrix.mul_assoc, ← sub_eq_add_neg]
  exact (sub_eq_iff_eq_add.mpr hi.symm)

omit [StarRing 𝕜] in
theorem cancellation {J Z M : Matrix d d 𝕜}
    (hi : (1 + Z * M) * J = 1) :
    Z + (-J * Z) + Z * M * (-J * Z) = 0 := by
  rw [add_assoc, ← one_add_mul, ← Matrix.mul_assoc,
      Matrix.mul_neg, hi, Matrix.neg_mul, Matrix.one_mul, add_neg_cancel]

theorem nullity_gram (A : Matrix n n 𝕜) (Q U V : Matrix n d 𝕜)
    (Z J : Matrix d d 𝕜) (hU : A * U = 0) (hV : Vᴴ * A = 0)
    (h1 : Uᴴ * A * Q = 1) (h2 : Qᴴ * A * V = 1)
    (hz : Zᴴ = Z) (hi : (1 + Z * (Uᴴ * A * V)) * J = 1) :
    let T := Q + U * Z + V * (-J * Z)
    Tᴴ * A * T = Qᴴ * A * Q := by
  let W := -J * Z
  have hu' : (Qᴴ + Z * Uᴴ) * A * (U * Z) = 0 := by
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc A, hU, Matrix.zero_mul, Matrix.mul_zero]
  change (Q + U * Z + V * W)ᴴ * A * (Q + U * Z + V * W) = _
  rw [conjTranspose_add, conjTranspose_mul, Matrix.add_mul, Matrix.mul_assoc Wᴴ,
      hV, Matrix.mul_zero, add_zero, conjTranspose_add, conjTranspose_mul, hz,
      Matrix.mul_add, Matrix.mul_add, hu', add_zero,
      Matrix.add_mul, Matrix.add_mul, Matrix.add_mul, Matrix.mul_assoc Z,
      Matrix.mul_assoc Z, h1, Matrix.mul_one,
      ← Matrix.mul_assoc _ V W, h2, Matrix.one_mul,
      ← Matrix.mul_assoc _ V W, Matrix.mul_assoc Z,
      add_assoc, ← add_assoc Z, cancellation hi, add_zero]

end ScalarRange

#print axioms ScalarRange.right_resolvent
#print axioms ScalarRange.cancellation
#print axioms ScalarRange.nullity_gram
