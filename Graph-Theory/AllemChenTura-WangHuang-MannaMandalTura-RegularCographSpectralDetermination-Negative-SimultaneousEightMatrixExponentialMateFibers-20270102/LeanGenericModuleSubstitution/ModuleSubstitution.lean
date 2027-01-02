import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Data.Matrix.Block
open scoped Matrix
namespace JointModule
variable {V X : Type*} [Fintype V] [Fintype X] [DecidableEq V] [DecidableEq X]
def unitVec (T : Type*) : T → ℚ := fun _ => 1
def extendU (U : Matrix V V ℚ) : Matrix (V ⊕ X) (V ⊕ X) ℚ :=
  Matrix.fromBlocks U 0 0 1
def glued (A : Matrix V V ℚ) (B : Matrix X X ℚ) (s : X → ℚ) :
    Matrix (V ⊕ X) (V ⊕ X) ℚ :=
  Matrix.fromBlocks A (Matrix.vecMulVec (unitVec V) s)
    (Matrix.vecMulVec s (unitVec V)) B
theorem extended_orthogonal (U : Matrix V V ℚ) (h : Uᵀ * U = 1) :
    (extendU (X:=X) U)ᵀ * extendU U = 1 := by
  simp [extendU, Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply,
    Matrix.fromBlocks_one, h]
omit [DecidableEq V] in
theorem extended_ones (U : Matrix V V ℚ) (h : U *ᵥ unitVec V = unitVec V) :
    extendU (X:=X) U *ᵥ unitVec (V ⊕ X) = unitVec (V ⊕ X) := by
  rw [extendU,Matrix.fromBlocks_mulVec]
  funext i
  cases i <;> simp [unitVec] at h ⊢
  exact congrFun h _
theorem adj_glued_conj (U A C : Matrix V V ℚ) (B : Matrix X X ℚ) (s : X → ℚ)
    (ho : Uᵀ * U = 1) (hones : U *ᵥ unitVec V = unitVec V)
    (h : Uᵀ * A * U = C) :
    (extendU U)ᵀ * glued A B s * extendU U = glued C B s := by
  have htranspose : Uᵀ *ᵥ unitVec V = unitVec V := by
    conv_lhs => rw [←hones]
    rw [Matrix.mulVec_mulVec,ho,Matrix.one_mulVec]
  have hv : unitVec V ᵥ* U = unitVec V := by
    funext i
    change (∑ j, unitVec V j * U j i) = unitVec V i
    simpa [Matrix.mulVec,dotProduct,mul_comm] using congrFun htranspose i
  simp [extendU,glued,Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply,
    Matrix.mul_vecMulVec,Matrix.vecMulVec_mul,htranspose,hv,h]
def glueGraph (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool) : SimpleGraph (V ⊕ X) where
  Adj i j := match i,j with
    | Sum.inl a, Sum.inl b => G.Adj a b
    | Sum.inl _, Sum.inr b => s b = true
    | Sum.inr a, Sum.inl _ => s a = true
    | Sum.inr a, Sum.inr b => H.Adj a b
  symm := by intro i j hij; cases i <;> cases j <;> first | exact hij.symm | exact hij
  loopless := ⟨by intro i; cases i <;> exact SimpleGraph.irrefl _⟩
instance (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel H.Adj] : DecidableRel (glueGraph G H s).Adj :=
  fun i j => match i,j with
    | Sum.inl a, Sum.inl b => inferInstanceAs (Decidable (G.Adj a b))
    | Sum.inl _, Sum.inr b => inferInstanceAs (Decidable (s b = true))
    | Sum.inr a, Sum.inl _ => inferInstanceAs (Decidable (s a = true))
    | Sum.inr a, Sum.inr b => inferInstanceAs (Decidable (H.Adj a b))
def maskVec (s : X → Bool) : X → ℚ := fun x => if s x then 1 else 0
omit [Fintype V] [Fintype X] [DecidableEq V] [DecidableEq X] in
theorem glue_adjMatrix (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel H.Adj] :
    (glueGraph G H s).adjMatrix ℚ = glued (G.adjMatrix ℚ) (H.adjMatrix ℚ) (maskVec s) := by
  ext i j
  cases i <;> cases j <;>
    simp [glueGraph, SimpleGraph.adjMatrix_apply, glued, maskVec, unitVec, Matrix.vecMulVec_apply]
omit [DecidableEq V] [DecidableEq X] in
theorem glue_degree_left (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel H.Adj] (v : V) :
    ((glueGraph G H s).degree (Sum.inl v) : ℚ) = G.degree v + ∑ x, maskVec s x := by
  rw [SimpleGraph.degree_eq_sum_if_adj, Fintype.sum_sum_type]
  simp only [glueGraph, maskVec]
  rw [← SimpleGraph.degree_eq_sum_if_adj]
omit [DecidableEq V] [DecidableEq X] in
theorem glue_degree_right (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel H.Adj] (x : X) :
    ((glueGraph G H s).degree (Sum.inr x) : ℚ) = H.degree x + (Fintype.card V : ℚ) * maskVec s x := by
  rw [SimpleGraph.degree_eq_sum_if_adj, Fintype.sum_sum_type]
  simp only [glueGraph,maskVec]
  rw [← SimpleGraph.degree_eq_sum_if_adj, add_comm]
  by_cases h : s x = true <;> simp [h]
theorem glue_degMatrix (G : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel H.Adj] :
    (glueGraph G H s).degMatrix ℚ = Matrix.fromBlocks
      (G.degMatrix ℚ + (∑ x, maskVec s x) • (1 : Matrix V V ℚ)) 0 0
      (H.degMatrix ℚ + Matrix.diagonal (fun x => (Fintype.card V : ℚ) * maskVec s x)) := by
  ext i j
  cases i <;> cases j <;>
    simp [SimpleGraph.degMatrix,Matrix.diagonal_apply,Matrix.one_apply,
      glue_degree_left,glue_degree_right]
  all_goals split <;> simp_all
theorem degree_glued_conj (U A C : Matrix V V ℚ) (B : Matrix X X ℚ) (s : ℚ)
    (ho : Uᵀ * U = 1) (h : Uᵀ * A * U = C) :
    (extendU U)ᵀ * Matrix.fromBlocks (A + s • (1 : Matrix V V ℚ)) 0 0 B * extendU U =
      Matrix.fromBlocks (C + s • (1 : Matrix V V ℚ)) 0 0 B := by
  simp [extendU,Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply,Matrix.mul_add,
    Matrix.add_mul,ho,h]
theorem substitution_joint (G G' : SimpleGraph V) (H : SimpleGraph X) (s : X → Bool)
    [DecidableRel G.Adj] [DecidableRel G'.Adj] [DecidableRel H.Adj]
    (U : Matrix V V ℚ) (ho : Uᵀ * U = 1) (hones : U *ᵥ unitVec V = unitVec V)
    (ha : Uᵀ * G.adjMatrix ℚ * U = G'.adjMatrix ℚ)
    (hd : Uᵀ * G.degMatrix ℚ * U = G'.degMatrix ℚ) :
    (extendU (X:=X) U)ᵀ * extendU U = 1 ∧
    extendU U *ᵥ unitVec (V ⊕ X) = unitVec (V ⊕ X) ∧
    (extendU U)ᵀ * (glueGraph G H s).adjMatrix ℚ * extendU U = (glueGraph G' H s).adjMatrix ℚ ∧
    (extendU U)ᵀ * (glueGraph G H s).degMatrix ℚ * extendU U = (glueGraph G' H s).degMatrix ℚ := by
  refine ⟨extended_orthogonal U ho,extended_ones U hones,?_,?_⟩
  · rw [glue_adjMatrix,glue_adjMatrix]
    exact adj_glued_conj U _ _ _ _ ho hones ha
  · rw [glue_degMatrix,glue_degMatrix]
    exact degree_glued_conj U _ _ _ _ ho hd
end JointModule
#print axioms JointModule.extended_orthogonal
#print axioms JointModule.extended_ones
#print axioms JointModule.adj_glued_conj
#print axioms JointModule.glue_adjMatrix
#print axioms JointModule.glue_degree_left
#print axioms JointModule.glue_degree_right
#print axioms JointModule.glue_degMatrix
#print axioms JointModule.degree_glued_conj
#print axioms JointModule.substitution_joint
