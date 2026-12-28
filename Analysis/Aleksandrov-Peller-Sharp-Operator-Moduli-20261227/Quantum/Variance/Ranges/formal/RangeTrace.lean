import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Tactic.Abel

/-! Trace identity for the matrix-target obstruction.
P is the projection onto S. δₘ Ω is encoded as an arbitrary family O
of corrections. E represents c² D in the normalization equation. -/

namespace ScalarRange
open Matrix

variable {𝕜 d K ι : Type*} [CommRing 𝕜] [StarRing 𝕜]
  [Fintype K] [Fintype d] [Fintype ι]

theorem mixed_trace (F Z : Matrix K d 𝕜) (C : Matrix d d 𝕜)
    (hc : Cᴴ = C) :
    trace ((Fᴴ * Z + Zᴴ * F) * C) =
        trace ((F * C)ᴴ * Z) + trace (Zᴴ * (F * C)) := by
  rw [Matrix.add_mul, trace_add, conjTranspose_mul, hc, Matrix.mul_assoc C,
      trace_mul_comm C, Matrix.mul_assoc Zᴴ]

theorem mixed_trace_sum (F : ι → Matrix K d 𝕜) (Z M : Matrix K d 𝕜)
    (C : ι → Matrix d d 𝕜) (P : Matrix d d 𝕜)
    (hc : ∀ i, (C i)ᴴ = C i) (hp : Pᴴ = P)
    (hm : ∑ i, F i * C i = M) (hs : M * P = M) :
    ∑ i, trace (((F i)ᴴ * Z + Zᴴ * F i) * C i) =
      trace ((Mᴴ * Z + Zᴴ * M) * P) := by
  simp_rw [mixed_trace _ _ _ (hc _)]
  rw [Finset.sum_add_distrib, ← trace_sum, ← trace_sum, ← Matrix.sum_mul,
      ← Matrix.mul_sum, ← conjTranspose_sum, hm, mixed_trace _ _ P hp, hs]

theorem signed_trace_identity [DecidableEq d]
    (F : ι → Matrix K d 𝕜) (Z M : Matrix K d 𝕜)
    (B C O : ι → Matrix d d 𝕜) (P R D E : Matrix d d 𝕜)
    (hc : ∀ i, (C i)ᴴ = C i) (hp : Pᴴ = P)
    (hm : ∑ i, F i * C i = M) (hs : M * P = M)
    (hfit : ∀ i, Rᴴ * B i * R - B i - O i = (F i)ᴴ * Z + Zᴴ * F i)
    (hnorm : Rᴴ * D * R - D = Zᴴ * Z + (Mᴴ * Z + Zᴴ * M) - E) :
    let loss := fun X : Matrix d d 𝕜 =>
      - trace (Xᴴ * D * X * P) + ∑ i, trace (Xᴴ * B i * X * C i)
    loss R - loss 1 + trace (Zᴴ * Z * P) - ∑ i, trace (O i * C i) =
      trace (E * P) := by
  have eq := mixed_trace_sum F Z M C P hc hp hm hs
  simp_rw [← hfit, Matrix.sub_mul, trace_sub, Finset.sum_sub_distrib] at eq
  have eq2 := congrArg (fun X => trace (X * P)) hnorm
  simp only [Matrix.sub_mul, Matrix.add_mul, trace_sub, trace_add] at eq2
  simp only [Matrix.add_mul, trace_add] at eq
  simp only [conjTranspose_one, Matrix.one_mul, Matrix.mul_one]
  calc
    _ = ((∑ i, trace (Rᴴ * B i * R * C i)) - (∑ i, trace (B i * C i)) -
        ∑ i, trace (O i * C i)) - (trace (Rᴴ * D * R * P) - trace (D * P)) +
        trace (Zᴴ * Z * P) := by abel
    _ = _ := by rw [eq, eq2]; abel

end ScalarRange

#print axioms ScalarRange.mixed_trace
#print axioms ScalarRange.mixed_trace_sum
#print axioms ScalarRange.signed_trace_identity
