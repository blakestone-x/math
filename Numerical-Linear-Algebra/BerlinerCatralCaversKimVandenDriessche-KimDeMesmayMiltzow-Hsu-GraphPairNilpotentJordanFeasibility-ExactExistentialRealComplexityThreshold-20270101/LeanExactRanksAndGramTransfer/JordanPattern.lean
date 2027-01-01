import JordanPad
open Matrix
open scoped BigOperators

namespace JordanPair
variable {L V : Type*} [Fintype L] [Fintype V] [DecidableEq L] [DecidableEq V]
def exactCrossPattern (A : Matrix (L⊕V) (L⊕V) ℝ) : Prop :=
    (∀ i j : L, i≠j → A (Sum.inl i) (Sum.inl j)=0) ∧
    (∀ i j : V, i≠j → A (Sum.inr i) (Sum.inr j)=0) ∧
    (∀ i : L, ∀ j : V, A (Sum.inl i) (Sum.inr j) ≠ 0 ∧ A (Sum.inr j) (Sum.inl i) ≠ 0)
def exactBPattern (B : Matrix (L⊕V) (L⊕V) ℝ) (M : Matrix V V ℝ) : Prop :=
    (∀ i j : L, i≠j → B (Sum.inl i) (Sum.inl j)=0) ∧
    (∀ i : L, ∀ j : V, B (Sum.inl i) (Sum.inr j)=0 ∧ B (Sum.inr j) (Sum.inl i)=0) ∧
    (∀ i j : V, B (Sum.inr i) (Sum.inr j) = -M i j)
omit [Fintype L] [Fintype V] [DecidableEq L] [DecidableEq V] in
theorem exact_cross (X : Matrix L V ℝ) (hX : ∀ i j, X i j≠0) :
    exactCrossPattern (gramA (bipartiteN X)) := by
  rw [bipartiteA]
  exact ⟨by simp,by simp,by intro i j; exact ⟨hX i j,hX i j⟩⟩
omit [DecidableEq L] [DecidableEq V] in
theorem exact_B (X : Matrix L V ℝ) : exactBPattern (gramB (bipartiteN X)) (Xᵀ*X) := by
  rw [bipartiteB]
  exact ⟨by simp,by simp,by simp⟩
theorem gram_companion_exact_witness (X : Matrix L V ℝ) (hX : ∀ i j, X i j≠0) :
    ∃ A B : Matrix (L⊕V) (L⊕V) ℝ, Aᵀ=A ∧ Bᵀ=B ∧ exactCrossPattern A ∧ exactBPattern B (Xᵀ*X) ∧
      (-B).PosSemidef ∧
      (companion A B).rank=Fintype.card L+Fintype.card V+X.rank ∧
      (companion A B^2).rank=2*X.rank ∧
      (companion A B^3).rank=X.rank ∧ companion A B^4=0 := by
  refine ⟨gramA (bipartiteN X),gramB (bipartiteN X),?_,?_,exact_cross X hX,exact_B X,?_,exact_bipartite_jordan_ranks X⟩
  · simp [gramA,transpose_add,add_comm]
  · simp [gramB,transpose_neg,transpose_mul]
  · simp only [gramB,neg_neg]
    exact Matrix.posSemidef_conjTranspose_mul_self (bipartiteN X)
end JordanPair

#print axioms JordanPair.exactCrossPattern
#print axioms JordanPair.exactBPattern
#print axioms JordanPair.exact_cross
#print axioms JordanPair.exact_B
#print axioms JordanPair.gram_companion_exact_witness
