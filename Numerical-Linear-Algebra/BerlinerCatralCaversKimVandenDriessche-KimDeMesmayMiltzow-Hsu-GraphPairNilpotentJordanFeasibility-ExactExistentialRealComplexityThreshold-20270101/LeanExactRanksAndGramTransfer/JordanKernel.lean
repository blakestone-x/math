import JordanBlockRank
open Matrix
open scoped BigOperators

namespace JordanPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [Field K]
theorem companion_kernel_iff (A B : Matrix ι ι K) (x : ι⊕ι → K) :
    x ∈ LinearMap.ker (companion A B).mulVecLin ↔
      (x ∘ Sum.inl = 0) ∧ (x ∘ Sum.inr ∈ LinearMap.ker B.mulVecLin) := by
  simp only [LinearMap.mem_ker,Matrix.mulVecLin_apply,companion,fromBlocks_mulVec,Matrix.one_mulVec,Matrix.zero_mulVec,add_zero]
  constructor
  · intro h
    have h₁ : x ∘ Sum.inl=0 := by ext i; exact congrFun h (Sum.inr i)
    have h₂ : B *ᵥ (x ∘ Sum.inr)=0 := by
      ext i
      have hh := congrFun h (Sum.inl i)
      change (A *ᵥ (x ∘ Sum.inl) + B *ᵥ (x ∘ Sum.inr)) i=0 at hh
      simpa [h₁] using hh
    exact ⟨h₁,h₂⟩
  · rintro ⟨h₁,h₂⟩
    ext i; cases i <;> simp [h₁,h₂]
noncomputable def companionKernelEquiv (A B : Matrix ι ι K) :
    LinearMap.ker (companion A B).mulVecLin ≃ₗ[K] LinearMap.ker B.mulVecLin where
  toFun x := ⟨x.val ∘ Sum.inr,((companion_kernel_iff A B x.val).mp x.property).2⟩
  invFun y := ⟨Sum.elim 0 y.val,(companion_kernel_iff A B _).mpr ⟨by rfl,by simp⟩⟩
  left_inv x := by
    have h := ((companion_kernel_iff A B x.val).mp x.property).1
    ext i
    rcases i with i|i
    · exact (congrFun h i).symm
    · rfl
  right_inv y := by ext i; rfl
  map_add' x y := by ext i; rfl
  map_smul' c x := by ext i; rfl
theorem companion_rank (A B : Matrix ι ι K) :
    (companion A B).rank = Fintype.card ι+B.rank := by
  have hC := (companion A B).mulVecLin.finrank_range_add_finrank_ker
  have hB := B.mulVecLin.finrank_range_add_finrank_ker
  rw [← Matrix.rank, (companionKernelEquiv A B).finrank_eq] at hC
  rw [← Matrix.rank] at hB
  simp only [Module.finrank_pi,Fintype.card_sum] at hC hB
  omega
end JordanPair

#print axioms JordanPair.companion_kernel_iff
#print axioms JordanPair.companionKernelEquiv
#print axioms JordanPair.companion_rank
