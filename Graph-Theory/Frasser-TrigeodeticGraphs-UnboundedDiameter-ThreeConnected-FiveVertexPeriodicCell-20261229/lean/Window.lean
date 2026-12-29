import WalkCount
namespace Frasser
open Finset
open scoped BigOperators

abbrev Vertex := Fin 85
def cell (u : Vertex) := u.val/5
def kind (u : Vertex) := u.val%5

def internal (a b : ℕ) : Prop :=
  (a=0 ∧ (b=3 ∨ b=4)) ∨ (a=1 ∧ (b=2 ∨ b=3)) ∨
  (a=2 ∧ b=3) ∨ (a=3 ∧ b=4)

def cross (a b : ℕ) : Prop := (a=0 ∧ b=0) ∨ (a=3 ∧ b=1) ∨ (a=4 ∧ b=2)

instance (a b : ℕ) : Decidable (internal a b) := by unfold internal; infer_instance
instance (a b : ℕ) : Decidable (cross a b) := by unfold cross; infer_instance

def Adj (u v : Vertex) : Prop :=
  (cell u=cell v ∧ (internal (kind u) (kind v) ∨ internal (kind v) (kind u))) ∨
  (cell u+1=cell v ∧ cross (kind u) (kind v)) ∨
  (cell v+1=cell u ∧ cross (kind v) (kind u))

instance : DecidableRel Adj := fun u v => by unfold Adj; infer_instance

def win : SimpleGraph Vertex where
  Adj := Adj
  symm := by
    intro u v h
    unfold Adj at *
    rcases h with ⟨he,h⟩|h|h
    · exact Or.inl ⟨he.symm,h.symm⟩
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  loopless := by
    constructor
    intro u h
    unfold Adj internal at h
    omega

instance : DecidableRel win.Adj := inferInstanceAs (DecidableRel Adj)

def source (a : Fin 5) : Vertex := ⟨40+a.val,by omega⟩
def target (k : Fin 9) (b : Fin 5) : Vertex := ⟨20+5*k.val+b.val,by omega⟩

def certifiedVec (l : List ℕ) (v : Vertex) : ℕ := l[v.val]?.getD 0

end Frasser

