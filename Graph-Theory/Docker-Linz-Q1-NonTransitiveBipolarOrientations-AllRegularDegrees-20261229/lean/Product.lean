import Vertical
import Mathlib.Order.WellFounded
namespace PrismNT
open Relation

variable {V : Type*} {G : SimpleGraph V} {R : V × Bool → V × Bool → Prop}

theorem acyclic_wf {W : Type*} [Finite W] {D : W → W → Prop} (h : Acyclic D) :
    WellFounded (TransGen D) := by
  letI : IsTrans W (TransGen D) := ⟨fun _ _ _ a b => a.trans b⟩
  letI : Std.Irrefl (TransGen D) := ⟨h⟩
  exact Finite.wellFounded_of_trans_of_irrefl _

theorem sign_class_source [Finite V] (ho : Orientation (prism G) R) (hg : Good R)
    {x : V} {i : Bool} (ht : Tail R x i) :
    ∃ z : V × Bool, z.2 = i ∧ Source R z := by
  let S : Set (V × Bool) := {z | z.2 = i ∧ Tail R z.1 i}
  have hne : S.Nonempty := ⟨(x,i),rfl,ht⟩
  obtain ⟨⟨v,j⟩,hv,hmin⟩ := (acyclic_wf hg.1).has_min S hne
  have hvi : j = i := hv.1
  subst j
  refine ⟨(v,i),rfl,?_⟩
  intro z hz
  have hzt := incoming_tail ho hg hv.2 hz
  exact hmin z hzt (TransGen.single hz)

theorem source_is_tail (ho : Orientation (prism G) R) {x : V} {i : Bool}
    (hs : Source R (x,i)) : Tail R x i := by
  rcases tail_either ho x i with h|h
  · exact h
  · exact (hs _ (by simpa [Tail] using h)).elim

theorem uniform_vertical [Finite V] (ho : Orientation (prism G) R) (hg : Good R)
    {s : V × Bool} (hs : Source R s) (hu : ∀ z, Source R z → z=s) :
    ∀ x, Tail R x s.2 := by
  intro x
  by_cases hx : x = s.1
  · subst x
    exact source_is_tail ho hs
  rcases tail_either ho x s.2 with h|h
  · exact h
  · obtain ⟨z,hz,hzs⟩ := sign_class_source ho hg h
    have eq := hu z hzs
    rw [eq] at hz
    have hn : s.2 ≠ !s.2 := by cases s.2 <;> decide
    exact (hn hz).elim

def layer (R : V × Bool → V × Bool → Prop) (i : Bool) (u v : V) :=
  R (u,i) (v,i)

theorem layer_orientation (ho : Orientation (prism G) R) (i : Bool) :
    Orientation G (layer R i) := by
  constructor
  · intro u v
    have h := ho.1 (u,i) (v,i)
    simp [prism,layer] at h ⊢
    exact h
  · intro u v h
    exact ho.2 _ _ h

theorem path_lift {X Y : Type*} {A : X → X → Prop} {B : Y → Y → Prop}
    (f : X → Y) (hf : ∀ u v, A u v → B (f u) (f v)) {u v}
    (p : TransGen A u v) : TransGen B (f u) (f v) := by
  induction p with
  | single h => exact TransGen.single (hf _ _ h)
  | tail _ h ih => exact ih.tail (hf _ _ h)

theorem layer_good (hg : Good R) (i : Bool) : Good (layer R i) := by
  constructor
  · intro v h
    exact hg.1 _ (path_lift (fun u => (u,i)) (fun _ _ h => h) h)
  · intro u v w h1 h2 h3
    exact hg.2 h1 (path_lift (fun u => (u,i)) (fun _ _ h => h) h2)
      (path_lift (fun u => (u,i)) (fun _ _ h => h) h3)

theorem product_rigidity [Finite V] (ho : Orientation (prism G) R) (hg : Good R)
    {s : V × Bool} (hs : Source R s) (hu : ∀ z, Source R z → z=s) :
    (∀ x, Tail R x s.2) ∧ (∀ u v, R (u,s.2) (v,s.2) ↔ R (u,!s.2) (v,!s.2)) ∧
    Orientation G (layer R s.2) ∧ Good (layer R s.2) := by
  have ht := uniform_vertical ho hg hs hu
  exact ⟨ht,fun u v => horizontal_agree ho hg (ht u) (ht v),layer_orientation ho _,layer_good hg _⟩

end PrismNT

#print axioms PrismNT.acyclic_wf
#print axioms PrismNT.sign_class_source
#print axioms PrismNT.source_is_tail
#print axioms PrismNT.uniform_vertical
#print axioms PrismNT.layer_orientation
#print axioms PrismNT.path_lift
#print axioms PrismNT.layer_good
#print axioms PrismNT.product_rigidity
