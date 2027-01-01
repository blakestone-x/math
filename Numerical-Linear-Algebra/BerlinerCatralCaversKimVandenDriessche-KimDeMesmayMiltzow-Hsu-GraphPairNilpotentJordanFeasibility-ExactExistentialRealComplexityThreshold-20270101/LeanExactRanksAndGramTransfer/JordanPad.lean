import JordanPowersRank
open Matrix
open scoped BigOperators

namespace JordanPair
variable {L V : Type*} [Fintype L] [Fintype V] [DecidableEq V]
def appendRow (X : Matrix L V ℝ) (i : V) : Matrix (Unit⊕L) V ℝ :=
  fun j k => Sum.elim (fun _ : Unit => (Pi.single i (1:ℝ) : V→ℝ) k) (fun l => X l k) j
theorem row_span_basis_missing (X : Matrix L V ℝ) (h : X.rank < Fintype.card V) :
    ∃ i : V, Pi.single i (1:ℝ) ∉ Submodule.span ℝ (Set.range X.row) := by
  by_contra! hh
  have htop : Submodule.span ℝ (Set.range X.row) = ⊤ := by
    apply top_unique
    rw [← (Pi.basisFun ℝ V).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    simpa using hh i
  rw [Matrix.rank_eq_finrank_span_row,htop,finrank_top,Module.finrank_pi] at h
  omega
theorem appendRow_rank (X : Matrix L V ℝ) (i : V)
    (hi : Pi.single i (1:ℝ) ∉ Submodule.span ℝ (Set.range X.row)) :
    (appendRow X i).rank=X.rank+1 := by
  have hset : Set.range (appendRow X i).row = {Pi.single i (1:ℝ)} ∪ Set.range X.row := by
    ext x
    constructor
    · rintro ⟨j,rfl⟩
      rcases j with j|j
      · exact Or.inl rfl
      · exact Or.inr ⟨j,rfl⟩
    · rintro (hx|⟨j,rfl⟩)
      · exact ⟨Sum.inl (),hx.symm⟩
      · exact ⟨Sum.inr j,rfl⟩
  rw [Matrix.rank_eq_finrank_span_row,Matrix.rank_eq_finrank_span_row X,hset,Submodule.span_union,sup_comm,
    Submodule.finrank_sup_span_singleton hi]
omit [Fintype V] in
theorem appendRow_gram (X : Matrix L V ℝ) (i : V) :
    (appendRow X i)ᵀ * appendRow X i = Xᵀ*X + Matrix.single i i 1 := by
  ext a b
  simp only [Matrix.mul_apply,Matrix.transpose_apply,appendRow,Fintype.sum_sum_type,Fintype.sum_unique,Sum.elim_inl,Sum.elim_inr,Matrix.add_apply]
  by_cases ha : i=a <;> by_cases hb : i=b <;>
    simp [Matrix.single_apply,Pi.single_apply,ha,hb,add_comm,eq_comm]
theorem gram_rank_padding (X : Matrix L V ℝ) (h : (Xᵀ*X).rank < Fintype.card V) :
    ∃ i : V, ((appendRow X i)ᵀ*appendRow X i).rank=(Xᵀ*X).rank+1 ∧
      (appendRow X i)ᵀ * appendRow X i = Xᵀ*X + Matrix.single i i 1 ∧
      ((appendRow X i)ᵀ*appendRow X i).PosSemidef := by
  rw [Matrix.rank_transpose_mul_self] at h
  obtain ⟨i,hi⟩ := row_span_basis_missing X h
  refine ⟨i,?_,appendRow_gram X i,?_⟩
  · rw [Matrix.rank_transpose_mul_self,Matrix.rank_transpose_mul_self,appendRow_rank X i hi]
  · exact Matrix.posSemidef_conjTranspose_mul_self (appendRow X i)
end JordanPair

#print axioms JordanPair.appendRow
#print axioms JordanPair.row_span_basis_missing
#print axioms JordanPair.appendRow_rank
#print axioms JordanPair.appendRow_gram
#print axioms JordanPair.gram_rank_padding
