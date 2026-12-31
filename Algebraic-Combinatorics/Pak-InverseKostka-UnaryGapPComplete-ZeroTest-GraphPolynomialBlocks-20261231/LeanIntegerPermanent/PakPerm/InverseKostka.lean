import Pak.Size
import PakPerm.Graph
import Mathlib.Algebra.MvPolynomial.Rename
namespace PakPerm
open MvPolynomial
variable {I : Type*} [Fintype I] [DecidableEq I]

def vertexCount (I : Type*) [Fintype I] : ℕ :=
  Fintype.card I + (Fintype.card (I×I) + Fintype.card I)

noncomputable def vertexOrder : Vertex I ≃ Fin (vertexCount I) :=
  (((Equiv.sumAssoc I I (I×I)).trans (Equiv.sumCongr (Equiv.refl I) (Equiv.sumComm I (I×I)))).trans
  (Equiv.sumCongr (Fintype.equivFin I)
    ((Equiv.sumCongr (Fintype.equivFin (I×I)) (Fintype.equivFin I)).trans finSumFinEquiv))).trans finSumFinEquiv

omit [DecidableEq I] in
theorem vertexOrder_x (i : I) : (vertexOrder (x i)).val = (Fintype.equivFin I i).val := rfl
omit [DecidableEq I] in
theorem vertexOrder_z (a : I×I) : (vertexOrder (z a)).val =
    Fintype.card I + (Fintype.equivFin (I×I) a).val := rfl
omit [DecidableEq I] in
theorem vertexOrder_y (i : I) : (vertexOrder (y i)).val =
    Fintype.card I + (Fintype.card (I×I) + (Fintype.equivFin I i).val) := rfl

omit [DecidableEq I] in
theorem ordered_endpoints (D : I→I→ℤ) (a : EdgeTag I) :
    (vertexOrder (endpoints D a).1).val < (vertexOrder (endpoints D a).2).val := by
  unfold endpoints
  split
  · split
    · rw [vertexOrder_x,vertexOrder_z]
      have := (Fintype.equivFin I a.1.1).isLt
      omega
    · rw [vertexOrder_z,vertexOrder_y]
      have := (Fintype.equivFin (I×I) a.1).isLt
      omega
  · rw [vertexOrder_x,vertexOrder_y]
    have := (Fintype.equivFin I a.1.1).isLt
    omega

noncomputable def edgeEnum (D : I→I→ℤ) : Fin (edges D).card ≃ ↥(edges D) :=
  (finCongr (Fintype.card_coe (edges D)).symm).trans (Fintype.equivFin _).symm

noncomputable def first (D : I→I→ℤ) (j : Fin (edges D).card) : ℕ :=
    (vertexOrder (edgeEnum D j).val.1).val+1
noncomputable def second (D : I→I→ℤ) (j : Fin (edges D).card) : ℕ :=
    (vertexOrder (edgeEnum D j).val.2).val+1

theorem first_second (D : I→I→ℤ) (j : Fin (edges D).card) :
    0<first D j ∧ first D j < second D j ∧ second D j≤vertexCount I := by
  obtain ⟨a,_,ha⟩ := Finset.mem_image.mp (show (edgeEnum D j).val∈edges D from (edgeEnum D j).property)
  have h := ordered_endpoints D a
  unfold first second
  rw [ha] at h
  have := (vertexOrder (edgeEnum D j).val.2).isLt
  omega

noncomputable def renamedTarget (D : I→I→ℤ) : Fin (vertexCount I) →₀ ℕ :=
  Finsupp.embDomain vertexOrder.toEmbedding (target D)

theorem renamedTarget_degree (D : I→I→ℤ)
    (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ)) (hdeg : ∀ i,0<degree D i) :
    ∑ t, renamedTarget D t = (edges D).card := by
  rw [← (vertexOrder (I:=I)).sum_comp (renamedTarget D)]
  rw [← target_degree D hD hdeg]
  apply Finset.sum_congr rfl
  intro a _
  exact Finsupp.embDomain_apply_self vertexOrder.toEmbedding (target D) a

theorem literal_graph_rename (D : I→I→ℤ) :
    (Pak.Construct.layout (first D) (second D) (first_second D)).graphPoly =
      rename vertexOrder (graphPoly D) := by
  classical
  rw [graphPoly_edges, map_prod]
  simp_rw [map_sub,rename_X]
  unfold Pak.Layout.graphPoly
  rw [← Finset.prod_coe_sort (edges D)]
  apply Fintype.prod_equiv (edgeEnum D)
  intro j
  congr 1

theorem renamed_coeff (D : I→I→ℤ)
    (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ)) (hdeg : ∀ i,0<degree D i) :
    coeff (renamedTarget D) ((Pak.Construct.layout (first D) (second D) (first_second D)).graphPoly) =
      permanent D := by
  rw [literal_graph_rename]
  change coeff (Finsupp.embDomain vertexOrder.toEmbedding (target D))
    (rename (⇑(vertexOrder.toEmbedding)) (graphPoly D)) = _
  rw [coeff_rename_embDomain,signed_permanent_graph_coefficient D hD hdeg]

/-- Actual signed-unit permanent as a positive ordinary-partition
Jacobi–Trudi determinant coefficient, including explicit polynomial box bound. -/
theorem signed_unit_inverse_kostka (D : I→I→ℤ)
    (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ)) (hdeg : ∀ i,0<degree D i) :
    let n := Pak.Construct.width (edges D).card (vertexCount I)
    let lam := Pak.Construct.lambda (first D) (second D) (first_second D)
    let mu := Pak.Construct.mu (first D) (second D) (first_second D) (renamedTarget D)
    (∀ i,0<lam i) ∧ Antitone lam ∧ mu.Pairwise (· ≥ ·) ∧
    (∀ x ∈ mu,0<x) ∧ mu.length=n ∧ mu.sum=∑ i,lam i ∧
    (∑ i,lam i) ≤ (n:ℤ)*((n:ℤ)^2+5*n+2*vertexCount I+1) ∧
    (∃ ε:ℤ,(ε=1∨ε=-1) ∧ coeff ((↑mu:Multiset ℤ).toFinsupp)
      ((Pak.Construct.JT (M:=vertexCount I) (e:=(edges D).card) lam).det)=ε*permanent D) := by
  dsimp only
  have h := Pak.Construct.actual_graph_to_partition_coefficient (first D) (second D) (first_second D)
    (renamedTarget D) (renamedTarget_degree D hD hdeg)
  rw [renamed_coeff D hD hdeg] at h
  exact h
end PakPerm

#print axioms PakPerm.vertexCount
#print axioms PakPerm.vertexOrder
#print axioms PakPerm.vertexOrder_x
#print axioms PakPerm.vertexOrder_z
#print axioms PakPerm.vertexOrder_y
#print axioms PakPerm.ordered_endpoints
#print axioms PakPerm.edgeEnum
#print axioms PakPerm.first
#print axioms PakPerm.second
#print axioms PakPerm.first_second
#print axioms PakPerm.renamedTarget
#print axioms PakPerm.renamedTarget_degree
#print axioms PakPerm.literal_graph_rename
#print axioms PakPerm.renamed_coeff
#print axioms PakPerm.signed_unit_inverse_kostka
