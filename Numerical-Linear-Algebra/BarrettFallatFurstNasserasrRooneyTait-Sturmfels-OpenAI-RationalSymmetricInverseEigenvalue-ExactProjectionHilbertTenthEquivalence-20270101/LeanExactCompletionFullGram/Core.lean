import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Rat.Star
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {L V J : Type*} [Fintype L] [Fintype V] [Fintype J]
variable {K : Type*} [Field K]
def completed (Z : Matrix L V K) (Y : Matrix L J K) : Matrix L (V⊕J) K :=
  fun i j => Sum.elim (Z i) (Y i) j
omit [Fintype L] in
theorem completed_gram (Z : Matrix L V K) (Y : Matrix L J K) :
    completed Z Y * (completed Z Y)ᵀ = Z*Zᵀ+Y*Yᵀ := by
  ext i j
  simp [completed,Matrix.mul_apply,Fintype.sum_sum_type]
variable [DecidableEq L]
def projection (W : Matrix L V K) (E : Matrix L L K) (c : K) : Matrix V V K :=
  c⁻¹ • (Wᵀ*E*W)
theorem projection_idempotent (W : Matrix L V K) (E D : Matrix L L K) (c : K)
    (hc : c≠0) (_hDE : D*E=1) (hED : E*D=1) (hW : W*Wᵀ=c•D) :
    projection W E c * projection W E c=projection W E c := by
  have h : Wᵀ*E*W*(Wᵀ*E*W) = c • (Wᵀ*E*W) := by
    calc
      _ = Wᵀ*E*(W*Wᵀ)*E*W := by simp [Matrix.mul_assoc]
      _ = _ := by
        rw [hW]
        simp only [Matrix.mul_smul,Matrix.smul_mul]
        rw [Matrix.mul_assoc Wᵀ E D,hED,Matrix.mul_one]
  unfold projection
  rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul,h,smul_smul]
  congr 1
  field_simp
omit [Fintype V] [DecidableEq L] in
theorem projection_symm (W : Matrix L V K) (E : Matrix L L K) (c : K) (hE : Eᵀ=E) :
    (projection W E c)ᵀ=projection W E c := by
  simp [projection,transpose_smul,transpose_mul,hE,Matrix.mul_assoc]
theorem projection_retract (W : Matrix L V K) (E D : Matrix L L K) (c : K)
    (hc : c≠0) (hDE : D*E=1) (hW : W*Wᵀ=c•D) :
    W*projection W E c=W := by
  unfold projection
  rw [Matrix.mul_smul,← Matrix.mul_assoc,← Matrix.mul_assoc,hW,Matrix.smul_mul,hDE,Matrix.smul_mul,Matrix.one_mul,smul_smul,inv_mul_cancel₀ hc,one_smul]
theorem projection_rank (W : Matrix L V K) (E D : Matrix L L K) (c : K)
    (hc : c≠0) (hDE : D*E=1) (hW : W*Wᵀ=c•D) :
    (projection W E c).rank = Fintype.card L := by
  have h1 : W*(c⁻¹ • (Wᵀ*E))=1 := by
    rw [Matrix.mul_smul,← Matrix.mul_assoc,hW,Matrix.smul_mul,hDE,smul_smul,inv_mul_cancel₀ hc,one_smul]
  have h2 : Fintype.card L ≤ W.rank := by
    rw [← Matrix.rank_one (R:=K) (n:=L),← h1]
    exact Matrix.rank_mul_le_left _ _
  have h3 := Matrix.rank_mul_le_right W (projection W E c)
  rw [projection_retract W E D c hc hDE hW] at h3
  apply le_antisymm _ (h2.trans h3)
  unfold projection
  have he : c⁻¹ • (Wᵀ * E * W) = (c⁻¹ • (Wᵀ*E))*W := by rw [Matrix.smul_mul]
  rw [he]
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)
omit [Fintype V] [Fintype J] [DecidableEq L] in
theorem projection_block (Z : Matrix L V K) (Y : Matrix L J K) (E : Matrix L L K) (c : K) :
    projection (completed Z Y) E c =
      fromBlocks (c⁻¹•(Zᵀ*E*Z)) (c⁻¹•(Zᵀ*E*Y)) (c⁻¹•(Yᵀ*E*Z)) (c⁻¹•(Yᵀ*E*Y)) := by
  ext i j
  rcases i with i|i <;> rcases j with j|j <;>
    simp [projection,Matrix.mul_apply,completed,Matrix.transpose_apply]
end RationalProjection
#print axioms RationalProjection.completed
#print axioms RationalProjection.completed_gram
#print axioms RationalProjection.projection
#print axioms RationalProjection.projection_idempotent
#print axioms RationalProjection.projection_symm
#print axioms RationalProjection.projection_retract
#print axioms RationalProjection.projection_rank
#print axioms RationalProjection.projection_block
