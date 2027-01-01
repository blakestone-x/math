import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic
namespace BergeWing
abbrev V := Fin 10
def adj (a b : V) : Prop :=
  (a.val < 5 ∧ b.val < 5 ∧
    (a.val + 1 = b.val ∨ b.val + 1 = a.val ∨
    (a.val = 0 ∧ b.val = 4) ∨ (a.val = 4 ∧ b.val = 0) ∨
    (a.val = 0 ∧ b.val = 2) ∨ (a.val = 2 ∧ b.val = 0) ∨
    (a.val = 1 ∧ b.val = 3) ∨ (a.val = 3 ∧ b.val = 1))) ∨
  (5 ≤ a.val ∧ (b.val = a.val - 5 ∨ b.val = (a.val - 4) % 5)) ∨
  (5 ≤ b.val ∧ (a.val = b.val - 5 ∨ a.val = (b.val - 4) % 5))
instance (a b : V) : Decidable (adj a b) := by unfold adj; infer_instance
theorem adj_symm : ∀ a b : V, adj a b → adj b a := by decide
theorem adj_irrefl : ∀ a : V, ¬ adj a a := by decide
def graph : SimpleGraph V := ⟨adj, fun _ _ h => adj_symm _ _ h, ⟨adj_irrefl⟩⟩
def triangle (a b c : V) : Prop := adj a b ∧ adj b c ∧ adj c a
instance (a b c : V) : Decidable (triangle a b c) := by unfold triangle; infer_instance
def proper {α : Type} (s : Finset V) (color : V → α) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, adj a b → color a ≠ color b
def c3 : V → Fin 3 := fun a => ![0,1,2,0,1,2,0,1,2,2] a
theorem c3_proper : proper Finset.univ c3 := by
  unfold proper; decide
def wing (a b : V) : Prop := ∃ c : V, adj a c ∧ adj b c
instance (a b : V) : Decidable (wing a b) := by unfold wing; infer_instance
theorem wing_neighbors (w : V) (hw : 5 ≤ w.val) (a b c : V)
    (ha : adj w a) (hb : adj w b) (hc : adj w c) :
    a = b ∨ a = c ∨ b = c := by
  unfold adj at ha hb hc
  have hwa : a.val < 5 := by omega
  have hwb : b.val < 5 := by omega
  have hwc : c.val < 5 := by omega
  have ha' : a.val = w.val - 5 ∨ a.val = (w.val - 4) % 5 := by omega
  have hb' : b.val = w.val - 5 ∨ b.val = (w.val - 4) % 5 := by omega
  have hc' : c.val = w.val - 5 ∨ c.val = (w.val - 4) % 5 := by omega
  rcases ha' with h|h <;> rcases hb' with i|i <;> rcases hc' with j|j <;>
    first | exact Or.inl (Fin.ext (by omega)) | exact Or.inr (Or.inl (Fin.ext (by omega))) | exact Or.inr (Or.inr (Fin.ext (by omega)))
end BergeWing

#print axioms BergeWing.V
#print axioms BergeWing.adj
#print axioms BergeWing.adj_symm
#print axioms BergeWing.adj_irrefl
#print axioms BergeWing.graph
#print axioms BergeWing.triangle
#print axioms BergeWing.proper
#print axioms BergeWing.c3
#print axioms BergeWing.c3_proper
#print axioms BergeWing.wing
#print axioms BergeWing.wing_neighbors
