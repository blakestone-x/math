import Mathlib.Data.Sym.Card
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def Edge (n:ℕ) := {e:Sym2 (Fin n) // ¬e.IsDiag}
abbrev M (F:Type*) (n:ℕ) := Edge n→F
def edge {n:ℕ} (i j:Fin n) (h:i≠j) : Edge n := ⟨s(i,j),h⟩
theorem edge_symm {n:ℕ} (i j:Fin n) (h:i≠j) : edge i j h=edge j i h.symm := by
  apply Subtype.ext
  exact Sym2.eq_swap
theorem edge_eq {n:ℕ} (i j k l:Fin n) (h:i≠j) (h':k≠l) :
    edge i j h=edge k l h' ↔ (i=k∧j=l)∨(i=l∧j=k) := by
  rw [← Sym2.eq_iff]
  exact Subtype.ext_iff
theorem edge_rep {n:ℕ} (e:Edge n) : ∃ i j:Fin n,∃ h:i≠j,e=edge i j h := by
  obtain ⟨e,he⟩:=e
  induction e using Sym2.ind with
  | h i j => exact ⟨i,j,he,rfl⟩
def coeff {n:ℕ} (z:M F n) (i j:Fin n) : F :=
  if h:i≠j then z (edge i j h) else 0
theorem coeff_ne {n:ℕ} (z:M F n) (i j:Fin n) (h:i≠j) : coeff z i j=z (edge i j h) := dif_pos h
theorem coeff_symm {n:ℕ} (z:M F n) (i j:Fin n) : coeff z i j=coeff z j i := by
  by_cases h:i=j
  · rw [h]
  · rw [coeff_ne _ _ _ h,coeff_ne _ _ _ (Ne.symm h),edge_symm]
def fourDistinct {n:ℕ} (a b c d:Fin n) : Prop :=
  a≠b∧a≠c∧a≠d∧b≠c∧b≠d∧c≠d
def unitEdge {n:ℕ} (e:Edge n) : M F n := Pi.single e 1
def rectangle {n:ℕ} (a b c d:Fin n) (h:fourDistinct a b c d) : M F n :=
  unitEdge (edge a c h.2.1) - unitEdge (edge a d h.2.2.1) -
  unitEdge (edge b c h.2.2.2.1) + unitEdge (edge b d h.2.2.2.2.1)
def specht (F:Type*) [Field F] (n:ℕ) : Submodule F (M F n) :=
  Submodule.span F {z | ∃ a b c d:Fin n, ∃ h:fourDistinct a b c d,z=rectangle a b c d h}
instance edgeFintype (n:ℕ) : Fintype (Edge n) := by unfold Edge; infer_instance
def pairForm (F:Type*) [Field F] (n:ℕ) : LinearMap.BilinForm F (M F n) where
  toFun a :=
    { toFun b := ∑ e,a e*b e
      map_add' b c := by simp [mul_add,Finset.sum_add_distrib]
      map_smul' r b := by simp [Finset.mul_sum,mul_left_comm] }
  map_add' a b := by ext c; simp [add_mul,Finset.sum_add_distrib]
  map_smul' r a := by ext c; simp [Finset.mul_sum,mul_assoc]
theorem pairForm_apply {n:ℕ} (a b:M F n) : pairForm F n a b=∑ e,a e*b e := rfl
theorem pairForm_symm {n:ℕ} (a b:M F n) : pairForm F n a b=pairForm F n b a := by
  simp only [pairForm_apply,mul_comm]
theorem pairForm_unit {n:ℕ} (e:Edge n) (z:M F n) : pairForm F n (unitEdge e) z=z e := by
  simp [pairForm_apply,unitEdge,Pi.single_apply]
theorem pairForm_nondegenerate (F:Type*) [Field F] (n:ℕ) : (pairForm F n).Nondegenerate := by
  constructor
  · intro z hz
    ext e
    rw [← pairForm_unit e z,pairForm_symm]
    exact hz _
  · intro z hz
    ext e
    rw [← pairForm_unit e z]
    exact hz _
theorem pairForm_refl (F:Type*) [Field F] (n:ℕ) : (pairForm F n).IsRefl :=
  fun a b h=>by rwa [pairForm_symm]
theorem rectangle_pairing {n:ℕ} (a b c d:Fin n) (h:fourDistinct a b c d) (z:M F n) :
    pairForm F n (rectangle a b c d h) z=coeff z a c-coeff z a d-coeff z b c+coeff z b d := by
  simp [rectangle,pairForm_unit,
    coeff_ne _ _ _ h.2.1,coeff_ne _ _ _ h.2.2.1,coeff_ne _ _ _ h.2.2.2.1,coeff_ne _ _ _ h.2.2.2.2.1]
def vanishSquares {n:ℕ} (z:M F n) : Prop :=
  ∀ a b c d:Fin n,fourDistinct a b c d→coeff z a c-coeff z a d-coeff z b c+coeff z b d=0
theorem orthogonal_iff_squares {n:ℕ} (z:M F n) :
    z∈(pairForm F n).orthogonal (specht F n) ↔ vanishSquares z := by
  constructor
  · intro h a b c d hd
    rw [← rectangle_pairing a b c d hd]
    exact h _ (Submodule.subset_span ⟨a,b,c,d,hd,rfl⟩)
  · intro h w hw
    change pairForm F n w z=0
    unfold specht at hw
    induction hw using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨a,b,c,d,hd,rfl⟩:=hw
      rw [rectangle_pairing]
      exact h a b c d hd
    | zero=>simp
    | add x y hx hy h1 h2=>simp [h1,h2]
    | smul r x hx hi=>simp [hi]
end
end H80

#print axioms H80.Edge
#print axioms H80.M
#print axioms H80.edge
#print axioms H80.edge_symm
#print axioms H80.edge_eq
#print axioms H80.edge_rep
#print axioms H80.coeff
#print axioms H80.coeff_ne
#print axioms H80.coeff_symm
#print axioms H80.fourDistinct
#print axioms H80.unitEdge
#print axioms H80.rectangle
#print axioms H80.specht
#print axioms H80.edgeFintype
#print axioms H80.pairForm
#print axioms H80.pairForm_apply
#print axioms H80.pairForm_symm
#print axioms H80.pairForm_unit
#print axioms H80.pairForm_nondegenerate
#print axioms H80.pairForm_refl
#print axioms H80.rectangle_pairing
#print axioms H80.vanishSquares
#print axioms H80.orthogonal_iff_squares
