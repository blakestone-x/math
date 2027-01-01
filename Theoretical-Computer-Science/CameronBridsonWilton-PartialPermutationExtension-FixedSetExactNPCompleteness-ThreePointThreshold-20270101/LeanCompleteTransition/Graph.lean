import Actual
import Mathlib.Combinatorics.SimpleGraph.Basic
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
variable {n:ℕ}
def OrientedEdge (Γ:SimpleGraph (Fin n)) := {p:Fin n×Fin n // p.1<p.2 ∧ Γ.Adj p.1 p.2}
noncomputable instance (Γ:SimpleGraph (Fin n)) : Fintype (OrientedEdge Γ) := by
  classical
  unfold OrientedEdge
  infer_instance
instance (Γ:SimpleGraph (Fin n)) : DecidableEq (OrientedEdge Γ) := inferInstanceAs (DecidableEq (Subtype _))
def graphSystem (Γ:SimpleGraph (Fin n)) : EdgeSystem n (OrientedEdge Γ) where
  src e:=e.val.1
  dst e:=e.val.2
  forward e:=e.property.1
  injective := by intro a b h;exact Subtype.ext h
theorem graph_proper_iff (Γ:SimpleGraph (Fin n)) (q:Fin n→Fin 3) :
    (graphSystem Γ).Proper q ↔ ∀ i j,Γ.Adj i j→q i≠q j := by
  constructor
  · intro H i j hij
    rcases lt_trichotomy i j with h|rfl|h
    · exact H ⟨(i,j),h,hij⟩
    · exact (Γ.loopless.irrefl i hij).elim
    · exact (H ⟨(j,i),h,Γ.symm hij⟩).symm
  · intro H e
    exact H e.val.1 e.val.2 e.property.2
theorem graph_no_isolated (Γ:SimpleGraph (Fin n)) (h:∀ i,∃ j,Γ.Adj i j) :
    (graphSystem Γ).NoIsolated := by
  intro i
  obtain ⟨j,hij⟩:=h i
  rcases lt_trichotomy i j with hlt|rfl|hlt
  · exact ⟨⟨(i,j),hlt,hij⟩,Or.inl rfl⟩
  · exact (Γ.loopless.irrefl i hij).elim
  · exact ⟨⟨(j,i),hlt,Γ.symm hij⟩,Or.inr rfl⟩
theorem graph_actual_feasible_iff (Γ:SimpleGraph (Fin n)) (hn:∀ i,∃ j,Γ.Adj i j) (pars:Bool) :
    (∃ f,Completion ((graphSystem Γ).actualInstance pars) f) ↔
      ∃ q:Fin n→Fin 3,∀ i j,Γ.Adj i j→q i≠q j := by
  rw [(graphSystem Γ).actual_feasible_iff (graph_no_isolated Γ hn) pars]
  simp only [graph_proper_iff]
theorem graph_actual_parsimonious_count (Γ:SimpleGraph (Fin n)) (hn:∀ i,∃ j,Γ.Adj i j) :
    Nat.card {f // Completion ((graphSystem Γ).actualInstance true) f} =
      Nat.card {q:Fin n→Fin 3 // ∀ i j,Γ.Adj i j→q i≠q j} := by
  rw [(graphSystem Γ).actual_parsimonious_count (graph_no_isolated Γ hn)]
  exact Nat.card_congr (Equiv.subtypeEquivRight (graph_proper_iff Γ))
theorem graph_actual_common_hole_count (Γ:SimpleGraph (Fin n)) (hn:∀ i,∃ j,Γ.Adj i j) :
    Nat.card {f // Completion ((graphSystem Γ).actualInstance false) f} =
      3^(Fintype.card (OrientedEdge Γ))*Nat.card {q:Fin n→Fin 3 // ∀ i j,Γ.Adj i j→q i≠q j} := by
  rw [(graphSystem Γ).actual_common_hole_count (graph_no_isolated Γ hn)]
  congr 1
  exact Nat.card_congr (Equiv.subtypeEquivRight (graph_proper_iff Γ))
end Cameron

#print axioms Cameron.OrientedEdge
#print axioms Cameron.graphSystem
#print axioms Cameron.graph_proper_iff
#print axioms Cameron.graph_no_isolated
#print axioms Cameron.graph_actual_feasible_iff
#print axioms Cameron.graph_actual_parsimonious_count
#print axioms Cameron.graph_actual_common_hole_count
