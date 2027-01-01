import Core
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {L V J : Type*} [Fintype L] [Fintype V] [Fintype J] [DecidableEq L]
omit [Fintype V] [Fintype J] [DecidableEq L] in
theorem completed_support (Z : Matrix L V ℚ) (Y : Matrix L J ℚ) (E : Matrix L L ℚ) (c : ℚ)
    (hc : c≠0) (hE : Eᵀ=E)
    (hm : ∀ i j, (Zᵀ*E*Y) i j ≠0)
    (hy : ∀ i j, i≠j → (Yᵀ*E*Y) i j≠0) :
    (∀ i j, projection (completed Z Y) E c (Sum.inl i) (Sum.inl j) =0 ↔ (Zᵀ*E*Z) i j=0) ∧
    (∀ i j, projection (completed Z Y) E c (Sum.inl i) (Sum.inr j) ≠0) ∧
    (∀ i j, projection (completed Z Y) E c (Sum.inr j) (Sum.inl i) ≠0) ∧
    (∀ i j, i≠j → projection (completed Z Y) E c (Sum.inr i) (Sum.inr j) ≠0) := by
  have hct : c⁻¹ ≠0 := inv_ne_zero hc
  refine ⟨?_,?_,?_,?_⟩
  · intro i j
    rw [projection_block]
    simp [hct]
  · intro i j
    rw [projection_block]
    simp [hct,hm]
  · intro i j
    have h := congrFun (congrFun (projection_symm (completed Z Y) E c hE) (Sum.inl i)) (Sum.inr j)
    change projection (completed Z Y) E c (Sum.inr j) (Sum.inl i) = _ at h
    rw [h,projection_block]
    simp [hct,hm]
  · intro i j hij
    rw [projection_block]
    simp [hct,hy i j hij]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
omit [DecidableEq ι] in
theorem symmetric_projection_psd (P : Matrix ι ι ℚ) (hs : Pᵀ=P) (hp : P*P=P) : P.PosSemidef := by
  have h : Pᴴ=P := by simpa using hs
  have he := Matrix.posSemidef_conjTranspose_mul_self P
  rwa [h,hp] at he
end RationalProjection
#print axioms RationalProjection.completed_support
#print axioms RationalProjection.symmetric_projection_psd
