import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic

namespace Factored

structure CSP (V I D : Type*) [DecidableEq V] where
  scope : I → Finset V
  valid : (i : I) → ((v : {v // v ∈ scope i}) → D) → Prop

def CSP.localAssignment {V I D : Type*} [DecidableEq V] (C : CSP V I D) (i : I) :=
  {f : (v : {v // v ∈ C.scope i}) → D // C.valid i f}

def CSP.compatible {V I D : Type*} [DecidableEq V] (C : CSP V I D)
    {i j : I} (f : C.localAssignment i) (g : C.localAssignment j) : Prop :=
  ∀ (v : V) (hi : v ∈ C.scope i) (hj : v ∈ C.scope j), f.val ⟨v,hi⟩ = g.val ⟨v,hj⟩

-- Vertices are literal color/assignment pairs; compatibility is precisely
-- edge adjacency between different colors.
def CSP.vertex {V I D : Type*} [DecidableEq V] (C : CSP V I D) :=
  Sigma C.localAssignment

def CSP.edge {V I D : Type*} [DecidableEq V] (C : CSP V I D) (f g : C.vertex) : Prop :=
  f.1 ≠ g.1 ∧ C.compatible f.2 g.2

def CSP.solution {V I D : Type*} [DecidableEq V] (C : CSP V I D) : Prop :=
  ∃ f : V → D, ∀ i, C.valid i (fun v => f v.val)

def CSP.coloredClique {V I D : Type*} [DecidableEq V] (C : CSP V I D) : Prop :=
  ∃ f : (i : I) → C.localAssignment i, ∀ i j, i ≠ j → C.edge ⟨i,f i⟩ ⟨j,f j⟩

theorem CSP.clique_iff {V I D : Type*} [DecidableEq V] [Nonempty D]
    (C : CSP V I D) : C.solution ↔ C.coloredClique := by
  classical
  constructor
  · rintro ⟨f,hf⟩
    exact ⟨fun i => ⟨fun v => f v.val,hf i⟩,fun i j ne => ⟨ne,fun _ _ _ => rfl⟩⟩
  · rintro ⟨f,hf⟩
    have agree (i j : I) (v : V) (hi : v ∈ C.scope i) (hj : v ∈ C.scope j) :
        (f i).val ⟨v,hi⟩ = (f j).val ⟨v,hj⟩ := by
      by_cases e : i = j
      · subst j; rfl
      · exact (hf i j e).2 v hi hj
    let g : V → D := fun v =>
      if hv : ∃ i, v ∈ C.scope i then
        (f (Classical.choose hv)).val ⟨v,Classical.choose_spec hv⟩
      else Classical.choice inferInstance
    refine ⟨g,fun i => ?_⟩
    have eq : (fun v : {v // v ∈ C.scope i} => g v.val) = (f i).val := by
      funext v
      have hv : ∃ j, v.val ∈ C.scope j := ⟨i,v.property⟩
      dsimp [g]
      rw [dif_pos hv]
      exact agree _ _ _ (Classical.choose_spec hv) v.property
    rw [eq]
    exact (f i).property

end Factored

#print axioms Factored.CSP.clique_iff
