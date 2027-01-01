import Augment
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def restrictCoord (M : Matrix ι ι ℚ) (i : ι) : LinearMap.ker M.mulVecLin →ₗ[ℚ] ℚ :=
  (LinearMap.proj i).comp (LinearMap.ker M.mulVecLin).subtype
noncomputable def augmentedKerEquiv (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (i : ι) :
    LinearMap.ker (M+single i i 1).mulVecLin ≃ₗ[ℚ] LinearMap.ker (restrictCoord M i) where
  toFun x := ⟨⟨x.val,((augmented_kernel M hM i x.val).mp x.property).1⟩,
    ((augmented_kernel M hM i x.val).mp x.property).2⟩
  invFun x := ⟨x.val.val,(augmented_kernel M hM i x.val.val).mpr ⟨x.val.property,x.property⟩⟩
  left_inv x := by ext j; rfl
  right_inv x := by ext j; rfl
  map_add' x y := by ext j; rfl
  map_smul' c x := by ext j; rfl
theorem augmented_rank (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (i : ι)
    (x : LinearMap.ker M.mulVecLin) (hx : x.val i≠0) :
    (M+single i i 1).rank=M.rank+1 := by
  have hsurj : Function.Surjective (restrictCoord M i) := by
    intro a
    refine ⟨(a/(x.val i))•x,?_⟩
    change (a/(x.val i))*x.val i=a
    exact div_mul_cancel₀ a hx
  have hR := (restrictCoord M i).finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hsurj,finrank_top,Module.finrank_self] at hR
  have hM' := M.mulVecLin.finrank_range_add_finrank_ker
  have hA := (M+single i i 1).mulVecLin.finrank_range_add_finrank_ker
  rw [← Matrix.rank,Module.finrank_pi] at hM'
  rw [← Matrix.rank,Module.finrank_pi,(augmentedKerEquiv M hM i).finrank_eq] at hA
  omega
theorem rational_psd_rank_augmentation (M : Matrix ι ι ℚ) (hM : M.PosSemidef)
    (h : M.rank < Fintype.card ι) :
    ∃ i : ι, (M+single i i 1).rank=M.rank+1 ∧ (M+single i i 1).PosSemidef ∧
      ∀ a b : ι, a≠b → (M+single i i (1:ℚ)) a b=M a b := by
  have hM' := M.mulVecLin.finrank_range_add_finrank_ker
  rw [← Matrix.rank,Module.finrank_pi] at hM'
  obtain ⟨x,hx⟩ := Module.finrank_pos_iff_exists_ne_zero.mp (show 0 < Module.finrank ℚ (LinearMap.ker M.mulVecLin) by omega)
  obtain ⟨i,hi⟩ : ∃ i, x.val i≠0 := by
    by_contra! h
    apply hx
    ext i
    exact h i
  refine ⟨i,augmented_rank M hM i x hi,hM.add (rankone_psd i),?_⟩
  intro a b hab
  simp [show ¬(i=a ∧ i=b) from fun h => hab (h.1.symm.trans h.2)]
end RationalProjection
#print axioms RationalProjection.restrictCoord
#print axioms RationalProjection.augmentedKerEquiv
#print axioms RationalProjection.augmented_rank
#print axioms RationalProjection.rational_psd_rank_augmentation
