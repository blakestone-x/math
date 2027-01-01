import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic
open Matrix
open scoped BigOperators
namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]
theorem diagonal_update_det (Q : Matrix ι ι K) (v : ι) (t : K) :
    (Q + single v v t).det = Q.det+t*Q.adjugate v v := by
  classical
  have he : Q+single v v t = Q.updateRow v (Q v + t • (Pi.single v (1:K) : ι → K)) := by
    ext i j
    by_cases hi : i=v
    · subst i
      by_cases hj : j=v
      · subst j; simp [Matrix.updateRow]
      · simp [Matrix.updateRow,hj,Ne.symm hj]
    · simp [Matrix.updateRow,hi,Ne.symm hi]
  rw [he,det_updateRow_add,det_updateRow_smul,updateRow_eq_self,adjugate_apply]
def edgeCol (v : ι) (w : K) : Matrix ι Unit K := fun i _ => if i=v then w else 0
def edgeRow (v : ι) (w : K) : Matrix Unit ι K := fun _ i => if i=v then w else 0
def scalarBlock (q : K) : Matrix Unit Unit K := fun _ _ => q
def border (Q : Matrix ι ι K) (v : ι) (w q : K) : Matrix (ι ⊕ Unit) (ι ⊕ Unit) K :=
  fromBlocks Q (edgeCol v w) (edgeRow v w) (scalarBlock q)
theorem scalarBlock_det (q : K) : (scalarBlock q).det=q := by
  rw [Matrix.det_unique]; rfl
theorem scalarBlock_mul (q r : K) : scalarBlock q * scalarBlock r = scalarBlock (q*r) := by
  ext i j; cases i; cases j; simp [scalarBlock,Matrix.mul_apply]
theorem scalarBlock_one : scalarBlock (1:K) = 1 := by
  ext i j; cases i; cases j; simp [scalarBlock]
end GraphPair
namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [Field K]
@[implicit_reducible] noncomputable def scalarBlockInv (q : K) (hq : q ≠ 0) : Invertible (scalarBlock q) where
  invOf := scalarBlock q⁻¹
  invOf_mul_self := by rw [scalarBlock_mul,inv_mul_cancel₀ hq,scalarBlock_one]
  mul_invOf_self := by rw [scalarBlock_mul,mul_inv_cancel₀ hq,scalarBlock_one]
omit [Fintype ι] in
theorem edge_mul (v : ι) (w r : K) :
    edgeCol v w * scalarBlock r * edgeRow v w = single v v (w*w*r) := by
  ext i j
  by_cases hi : i=v <;> by_cases hj : j=v
  · subst i; subst j; simp [edgeCol,edgeRow,scalarBlock,Matrix.mul_apply]; ring
  · subst i; simp [edgeCol,edgeRow,scalarBlock,Matrix.mul_apply,hj,Ne.symm hj]
  · subst j; simp [edgeCol,edgeRow,scalarBlock,Matrix.mul_apply,hi,Ne.symm hi]
  · simp [edgeCol,edgeRow,scalarBlock,Matrix.mul_apply,hi,hj,Ne.symm hi]
theorem border_det_nonzero (Q : Matrix ι ι K) (v : ι) (w q : K) (hq : q ≠ 0) :
    (border Q v w q).det = q*Q.det-w^2*Q.adjugate v v := by
  letI := scalarBlockInv q hq
  unfold border
  rw [Matrix.det_fromBlocks₂₂,scalarBlock_det]
  change q*(Q-edgeCol v w*scalarBlock q⁻¹*edgeRow v w).det = _
  rw [edge_mul]
  have he : Q-single v v (w*w*q⁻¹) = Q+single v v (-(w*w*q⁻¹)) := by
    ext i j; simp [Matrix.single_apply]; split <;> ring
  rw [he,diagonal_update_det]
  field_simp
  ring
end GraphPair

#print axioms GraphPair.diagonal_update_det
#print axioms GraphPair.edgeCol
#print axioms GraphPair.edgeRow
#print axioms GraphPair.scalarBlock
#print axioms GraphPair.border
#print axioms GraphPair.scalarBlock_det
#print axioms GraphPair.scalarBlock_mul
#print axioms GraphPair.scalarBlock_one
#print axioms GraphPair.scalarBlockInv
#print axioms GraphPair.edge_mul
#print axioms GraphPair.border_det_nonzero
