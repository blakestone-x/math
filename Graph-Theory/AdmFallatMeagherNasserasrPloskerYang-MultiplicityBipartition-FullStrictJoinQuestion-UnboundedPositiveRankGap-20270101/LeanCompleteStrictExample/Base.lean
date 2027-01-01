import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
noncomputable section
namespace MBGap
open Matrix BigOperators
abbrev V := Fin 5 × Fin 2
def Adj (u v:Fin 5):Prop := v=u+2 ∨ v=u+3
def Allowed (u v:Fin 5):Prop := u=v ∨ Adj u v
def GraphAdj (u v:V):Prop := u≠v ∧ Allowed u.1 v.1
instance (u v:Fin 5):Decidable (Adj u v):=by unfold Adj;infer_instance
instance (u v:Fin 5):Decidable (Allowed u v):=by unfold Allowed;infer_instance
instance (u v:V):Decidable (GraphAdj u v):=by unfold GraphAdj;infer_instance
def ExactSupport {ι:Type*} (G:ι→ι→Prop) (P:Matrix ι ι ℝ):Prop :=
    ∀ u v,u≠v→(P u v≠0 ↔ G u v)
structure Projection {ι:Type*} [Fintype ι] (P:Matrix ι ι ℝ):Prop where
  symmetric : Pᵀ=P
  idem : P*P=P
theorem matrix_rank_eq_trace {ι:Type*} [Fintype ι] [DecidableEq ι] {P:Matrix ι ι ℝ}
    (h:P*P=P) : (P.rank:ℝ)=P.trace := by
  have hi : IsIdempotentElem P.mulVecLin := by
    change P.mulVecLin ∘ₗ P.mulVecLin=P.mulVecLin
    rw [← Matrix.mulVecLin_mul,h]
  have H := ((LinearMap.isProj_range_iff_isIdempotentElem P.mulVecLin).mpr hi).trace
  rw [LinearMap.trace_eq_matrix_trace ℝ (Pi.basisFun ℝ ι)] at H
  change (LinearMap.toMatrix' P.mulVecLin).trace = _ at H
  rw [← Matrix.toLin'_apply',LinearMap.toMatrix'_toLin'] at H
  exact H.symm
theorem adj_symm : ∀ u v:Fin 5,Adj u v ↔ Adj v u := by unfold Adj;decide
theorem adj_ne : ∀ u v:Fin 5,Adj u v→u≠v := by unfold Adj;decide
theorem left_adj : ∀ u:Fin 5,Adj u (u+2) := fun _=>Or.inl rfl
theorem right_adj : ∀ u:Fin 5,Adj u (u+3) := fun _=>Or.inr rfl
theorem neighbor_nonadj : ∀ u:Fin 5,¬Allowed (u+2) (u+3) := by unfold Allowed Adj;decide
theorem unique_common : ∀ u w:Fin 5,w≠u→¬(Allowed (u+2) w ∧ Allowed w (u+3)) := by unfold Allowed Adj;decide
theorem edge_common : ∀ u v w:Fin 5,Adj u v→w≠u→w≠v→¬(Allowed u w ∧ Allowed w v) := by unfold Allowed Adj;decide
theorem allowed_refl (u:Fin 5):Allowed u u:=Or.inl rfl
theorem neighbor_order : ∀ u:Fin 5,u+3+2=u := by decide
def block (P:Matrix V V ℝ) (u v:Fin 5):Matrix (Fin 2) (Fin 2) ℝ :=
    fun i j=>P (u,i) (v,j)
theorem block_zero {P:Matrix V V ℝ} (h:ExactSupport GraphAdj P) {u v:Fin 5}
    (hn:¬Allowed u v) : block P u v=0 := by
  ext i j
  have huv:u≠v:=fun H=>hn (Or.inl H)
  have H:(u,i)≠(v,j):=fun H=>huv (congrArg Prod.fst H)
  have H': ¬GraphAdj (u,i) (v,j):=fun h=>hn h.2
  exact not_ne_iff.mp fun hh=>H' ((h _ _ H).mp hh)
theorem block_entry_ne {P:Matrix V V ℝ} (h:ExactSupport GraphAdj P) {u v:Fin 5}
    (ha:Adj u v) (i j:Fin 2) : block P u v i j≠0 := by
  have H:(u,i)≠(v,j):=fun H=>(adj_ne u v ha) (congrArg Prod.fst H)
  exact (h _ _ H).mpr ⟨H,Or.inr ha⟩
theorem block_transpose {P:Matrix V V ℝ} (h:Projection P) (u v:Fin 5) :
    (block P u v)ᵀ=block P v u := by
  ext i j
  exact congrFun (congrFun h.symmetric (v,i)) (u,j)
theorem block_sum_idem {P:Matrix V V ℝ} (h:Projection P) (u v:Fin 5) :
    ∑ w:Fin 5,block P u w*block P w v=block P u v := by
  ext i j
  have H:=congrFun (congrFun h.idem (u,i)) (v,j)
  simp only [Matrix.mul_apply,Fintype.sum_prod_type] at H
  simpa [block,Matrix.mul_apply,Matrix.sum_apply] using H
theorem block_pair_zero {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) (u:Fin 5) :
    (block P u (u+2))ᵀ * block P u (u+3)=0 := by
  rw [block_transpose h]
  have H:=block_sum_idem h (u+2) (u+3)
  rw [block_zero hs (neighbor_nonadj u)] at H
  rw [Finset.sum_eq_single u] at H
  · exact H
  · intro w hw hwu
    have H:=unique_common u w hwu
    by_cases ha:Allowed (u+2) w
    · rw [block_zero hs (fun hw=>H ⟨ha,hw⟩),mul_zero]
    · rw [block_zero hs ha,zero_mul]
  · simp
theorem block_edge_eq {P:Matrix V V ℝ} (h:Projection P) (hs:ExactSupport GraphAdj P) {u v:Fin 5} (ha:Adj u v) :
    block P u u*block P u v+block P u v*block P v v=block P u v := by
  have H:=block_sum_idem h u v
  have he : (∑ w:Fin 5, block P u w*block P w v)=
      ∑ w∈({u,v}:Finset (Fin 5)),block P u w*block P w v := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro w hw H
    rw [Finset.mem_insert,Finset.mem_singleton] at H
    have H':¬(Allowed u w ∧ Allowed w v):=edge_common u v w ha (fun hh=>H (Or.inl hh)) (fun hh=>H (Or.inr hh))
    by_cases h:Allowed u w
    · rw [block_zero hs (fun hh=>H' ⟨h,hh⟩),mul_zero]
    · rw [block_zero hs h,zero_mul]
  rw [he,Finset.sum_pair (adj_ne u v ha)] at H
  exact H
end MBGap

#print axioms MBGap.V
#print axioms MBGap.Adj
#print axioms MBGap.Allowed
#print axioms MBGap.GraphAdj
#print axioms MBGap.ExactSupport
#print axioms MBGap.Projection
#print axioms MBGap.matrix_rank_eq_trace
#print axioms MBGap.adj_symm
#print axioms MBGap.adj_ne
#print axioms MBGap.left_adj
#print axioms MBGap.right_adj
#print axioms MBGap.neighbor_nonadj
#print axioms MBGap.unique_common
#print axioms MBGap.edge_common
#print axioms MBGap.allowed_refl
#print axioms MBGap.neighbor_order
#print axioms MBGap.block
#print axioms MBGap.block_zero
#print axioms MBGap.block_entry_ne
#print axioms MBGap.block_transpose
#print axioms MBGap.block_sum_idem
#print axioms MBGap.block_pair_zero
#print axioms MBGap.block_edge_eq
