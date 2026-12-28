import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Data.Matrix.ColumnRowPartitioned

/-!
Algebraic part of the equivalence between graph compressions and
isometries with prescribed Hermitian parts. The right-hand factor H
need only satisfy a Gram identity and have a two-sided inverse R.
In the complex case one takes B = bI and H the positive square root
of B + MᴴM. Using twice the Hermitian part avoids division by two.
-/

namespace ScalarRange
open Matrix

variable {𝕜 K d ι : Type*} [Ring 𝕜] [StarRing 𝕜]

/-- Twice the Hermitian part of the matrix of mixed entries. -/
def mixed [Fintype K] (G Z : Matrix K d 𝕜) : Matrix d d 𝕜 :=
  Gᴴ * Z + Zᴴ * G

/-- Pull back a block matrix by the rectangular frame with rows Z and I. -/
def graphPullback [Fintype K] [Fintype d] [DecidableEq d] (Z : Matrix K d 𝕜)
    (A : Matrix (K ⊕ d) (K ⊕ d) 𝕜) : Matrix d d 𝕜 :=
  (fromRows Z 1)ᴴ * A * fromRows Z 1

theorem graph_square [Fintype K] [Fintype d] [DecidableEq K] [DecidableEq d]
    (Z M : Matrix K d 𝕜) (B : Matrix d d 𝕜) :
    graphPullback Z (fromBlocks 1 M Mᴴ (-B)) =
      (Z + M)ᴴ * (Z + M) - (B + Mᴴ * M) := by
  simp only [graphPullback, conjTranspose_fromRows_eq_fromCols_conjTranspose,
    fromCols_mul_fromBlocks, fromCols_mul_fromRows, conjTranspose_one, conjTranspose_add,
    Matrix.mul_one, Matrix.one_mul]
  rw [Matrix.mul_add, Matrix.add_mul Zᴴ Mᴴ M, ← add_assoc _ _ (Mᴴ * M),
    add_sub_add_right_eq_sub,
    add_sub_assoc, sub_eq_add_neg]

theorem graph_mixed [Fintype K] [Fintype d] [DecidableEq d]
    (Z G : Matrix K d 𝕜) :
    graphPullback Z (fromBlocks 0 G Gᴴ 0) = mixed G Z := by
  simp only [graphPullback, mixed, conjTranspose_fromRows_eq_fromCols_conjTranspose,
    fromCols_mul_fromBlocks, fromCols_mul_fromRows, conjTranspose_one,
    Matrix.mul_one, Matrix.one_mul, Matrix.mul_zero, zero_add, add_zero]

theorem mixed_add [Fintype K] (G Z M : Matrix K d 𝕜) :
    mixed G (Z + M) = mixed G Z + mixed G M := by
  simp only [mixed, conjTranspose_add, Matrix.mul_add, Matrix.add_mul]
  exact add_add_add_comm _ _ _ _

theorem mixed_right [Fintype K] [Fintype d] (G Z : Matrix K d 𝕜) (R : Matrix d d 𝕜) :
    mixed (G * R) (Z * R) = Rᴴ * mixed G Z * R := by
  simp only [mixed, conjTranspose_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc]

theorem gram_right [Fintype K] [Fintype d] (Z : Matrix K d 𝕜) (R : Matrix d d 𝕜) :
    (Z * R)ᴴ * (Z * R) = Rᴴ * (Zᴴ * Z) * R := by
  simp only [conjTranspose_mul, Matrix.mul_assoc]

theorem congruence_iff [Fintype d] [DecidableEq d] {H R : Matrix d d 𝕜}
    (hRH : R * H = 1) (A B : Matrix d d 𝕜) :
    Rᴴ * A * R = Rᴴ * B * R ↔ A = B := by
  have restore (D : Matrix d d 𝕜) : Hᴴ * (Rᴴ * D * R) * H = D := by
    rw [← Matrix.mul_assoc Hᴴ, ← Matrix.mul_assoc Hᴴ, ← conjTranspose_mul,
      hRH, conjTranspose_one, Matrix.one_mul, Matrix.mul_assoc, hRH, Matrix.mul_one]
  constructor
  · intro h
    exact (restore A).symm.trans ((congrArg (fun D => Hᴴ * D * H) h).trans (restore B))
  · intro h
    rw [h]

theorem graph_square_iff_isometry [Fintype K] [Fintype d] [DecidableEq K] [DecidableEq d]
    (Z M : Matrix K d 𝕜) {B H R : Matrix d d 𝕜}
    (hGram : Hᴴ * H = B + Mᴴ * M) (hHR : H * R = 1) (hRH : R * H = 1) :
    graphPullback Z (fromBlocks 1 M Mᴴ (-B)) = 0 ↔
      ((Z + M) * R)ᴴ * ((Z + M) * R) = 1 := by
  rw [graph_square, sub_eq_zero, ← hGram, ← congruence_iff hRH,
    ← gram_right, ← gram_right, hHR, conjTranspose_one, Matrix.one_mul]

theorem graph_mixed_iff_match [Fintype K] [Fintype d] [DecidableEq d]
    (Z M G : Matrix K d 𝕜) {H R : Matrix d d 𝕜} (hRH : R * H = 1) :
    graphPullback Z (fromBlocks 0 G Gᴴ 0) = 0 ↔
      mixed (G * R) ((Z + M) * R) = mixed (G * R) (M * R) := by
  rw [graph_mixed, mixed_right, mixed_right, congruence_iff hRH, mixed_add, add_eq_right]

/-- For each graph Z, the transformed frame is X = (Z + M)R.
The corresponding target and tests are C = MR and Fᵢ = GᵢR. -/
theorem graph_frame_iff [Fintype K] [Fintype d] [DecidableEq K] [DecidableEq d]
    (Z M : Matrix K d 𝕜) (G : ι → Matrix K d 𝕜) {B H R : Matrix d d 𝕜}
    (hGram : Hᴴ * H = B + Mᴴ * M) (hHR : H * R = 1) (hRH : R * H = 1) :
    (graphPullback Z (fromBlocks 1 M Mᴴ (-B)) = 0 ∧
      ∀ i, graphPullback Z (fromBlocks 0 (G i) (G i)ᴴ 0) = 0) ↔
    (((Z + M) * R)ᴴ * ((Z + M) * R) = 1 ∧
      ∀ i, mixed (G i * R) ((Z + M) * R) = mixed (G i * R) (M * R)) := by
  exact and_congr (graph_square_iff_isometry Z M hGram hHR hRH)
    (forall_congr' fun i => graph_mixed_iff_match Z M (G i) hRH)

/-- Existence of a simultaneous zero graph is equivalent to matching the
prescribed Hermitian parts on an isometry. The reverse substitution is Z = XH − M. -/
theorem graph_exists_iff [Fintype K] [Fintype d] [DecidableEq K] [DecidableEq d]
    (M : Matrix K d 𝕜) (G : ι → Matrix K d 𝕜) {B H R : Matrix d d 𝕜}
    (hGram : Hᴴ * H = B + Mᴴ * M) (hHR : H * R = 1) (hRH : R * H = 1) :
    (∃ Z : Matrix K d 𝕜, graphPullback Z (fromBlocks 1 M Mᴴ (-B)) = 0 ∧
      ∀ i, graphPullback Z (fromBlocks 0 (G i) (G i)ᴴ 0) = 0) ↔
    (∃ X : Matrix K d 𝕜, Xᴴ * X = 1 ∧
      ∀ i, mixed (G i * R) X = mixed (G i * R) (M * R)) := by
  constructor
  · rintro ⟨Z, hZ⟩
    exact ⟨(Z + M) * R, (graph_frame_iff Z M G hGram hHR hRH).mp hZ⟩
  · rintro ⟨X, hX⟩
    refine ⟨X * H - M, (graph_frame_iff _ M G hGram hHR hRH).mpr ?_⟩
    rw [sub_add_cancel, Matrix.mul_assoc X, hHR, Matrix.mul_one]
    exact hX

/-- The defect of the prescribed rectangular target C = MR is congruent to B. -/
theorem frame_defect [Fintype K] [Fintype d] [DecidableEq d]
    (M : Matrix K d 𝕜) {B H R : Matrix d d 𝕜}
    (hGram : Hᴴ * H = B + Mᴴ * M) (hHR : H * R = 1) :
    1 - (M * R)ᴴ * (M * R) = Rᴴ * B * R := by
  have h := gram_right H R
  rw [hHR, conjTranspose_one, Matrix.one_mul, hGram, Matrix.mul_add, Matrix.add_mul,
    ← gram_right M R] at h
  exact sub_eq_iff_eq_add.mpr h

/-- Conversely, factoring the defect of C determines the first graph block
with B = I and M = CH. -/
theorem inverse_graph_gram [Fintype K] [Fintype d] [DecidableEq d]
    (C : Matrix K d 𝕜) {H R : Matrix d d 𝕜}
    (hDef : Rᴴ * R = 1 - Cᴴ * C) (hRH : R * H = 1) :
    Hᴴ * H = 1 + (C * H)ᴴ * (C * H) := by
  have h := gram_right R H
  rw [hRH, conjTranspose_one, Matrix.one_mul, hDef, Matrix.mul_sub, Matrix.mul_one,
    Matrix.sub_mul, ← gram_right C H] at h
  exact sub_eq_iff_eq_add.mp h.symm

/-- From a target C and tests Fᵢ, recover the block problem with opposite
identity diagonal blocks. The off-diagonal blocks are CH and FᵢH. -/
theorem inverse_graph_exists_iff [Fintype K] [Fintype d] [DecidableEq K] [DecidableEq d]
    (C : Matrix K d 𝕜) (F : ι → Matrix K d 𝕜) {H R : Matrix d d 𝕜}
    (hDef : Rᴴ * R = 1 - Cᴴ * C) (hHR : H * R = 1) (hRH : R * H = 1) :
    (∃ Z : Matrix K d 𝕜, graphPullback Z (fromBlocks 1 (C * H) (C * H)ᴴ (-1)) = 0 ∧
      ∀ i, graphPullback Z (fromBlocks 0 (F i * H) (F i * H)ᴴ 0) = 0) ↔
    (∃ X : Matrix K d 𝕜, Xᴴ * X = 1 ∧ ∀ i, mixed (F i) X = mixed (F i) C) := by
  simpa only [Matrix.mul_assoc, hHR, Matrix.mul_one] using
    graph_exists_iff (C * H) (fun i => F i * H) (inverse_graph_gram C hDef hRH) hHR hRH

end ScalarRange

#print axioms ScalarRange.graph_square
#print axioms ScalarRange.graph_mixed
#print axioms ScalarRange.mixed_add
#print axioms ScalarRange.mixed_right
#print axioms ScalarRange.gram_right
#print axioms ScalarRange.congruence_iff
#print axioms ScalarRange.graph_square_iff_isometry
#print axioms ScalarRange.graph_mixed_iff_match
#print axioms ScalarRange.graph_frame_iff
#print axioms ScalarRange.graph_exists_iff
#print axioms ScalarRange.frame_defect
#print axioms ScalarRange.inverse_graph_gram
#print axioms ScalarRange.inverse_graph_exists_iff
