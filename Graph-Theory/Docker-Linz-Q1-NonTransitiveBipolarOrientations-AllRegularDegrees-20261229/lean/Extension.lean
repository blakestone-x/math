import Product
namespace PrismNT
open Relation

variable {V : Type*} {G : SimpleGraph V} {A : V → V → Prop}

def Lift (A : V → V → Prop) (x y : V × Bool) : Prop :=
  (x.2 = y.2 ∧ A x.1 y.1) ∨ (x.1 = y.1 ∧ x.2 = false ∧ y.2 = true)

theorem lift_orientation (ho : Orientation G A) : Orientation (prism G) (Lift A) := by
  constructor
  · rintro ⟨u,i⟩ ⟨v,j⟩
    have h := ho.1 u v
    cases i <;> cases j <;> simp [prism,Lift,h,eq_comm]
  · rintro ⟨u,i⟩ ⟨v,j⟩ h
    cases i <;> cases j <;> simp [Lift] at *
    · exact ho.2 _ _ h
    · exact ho.2 _ _ h

theorem arc_layer_mono {x y : V × Bool} (h : Lift A x y) : x.2 ≤ y.2 := by
  rcases h with h|h
  · rw [h.1]
  · rw [h.2.1,h.2.2]
    decide

theorem path_layer_mono {x y : V × Bool} (p : TransGen (Lift A) x y) : x.2 ≤ y.2 := by
  induction p with
  | single h => exact arc_layer_mono h
  | tail _ h ih => exact ih.trans (arc_layer_mono h)

theorem same_layer_path {x y : V × Bool} (p : TransGen (Lift A) x y) (he : x.2 = y.2) :
    TransGen A x.1 y.1 := by
  induction p with
  | single h =>
    rcases h with h|h
    · exact TransGen.single h.2
    · rw [h.2.1,h.2.2] at he
      contradiction
  | @tail b c p h ih =>
    have hp := path_layer_mono p
    have hh := arc_layer_mono h
    have hxb : x.2 = b.2 := le_antisymm hp (he ▸ hh)
    rcases h with h|h
    · exact (ih hxb).tail h.2
    · have hcontra : b.2 = c.2 := hxb.symm.trans he
      rw [h.2.1,h.2.2] at hcontra
      contradiction

theorem path_proj {x y : V × Bool} (p : TransGen (Lift A) x y) :
    ReflTransGen A x.1 y.1 := by
  induction p with
  | single h =>
    rcases h with h|h
    · exact ReflTransGen.single h.2
    · rw [h.1]
  | tail _ h ih =>
    rcases h with h|h
    · exact ih.tail h.2
    · simpa [h.1] using ih

theorem trans_refl_trans {X : Type*} {B : X → X → Prop} {x y z : X}
    (a : TransGen B x y) (b : ReflTransGen B y z) : TransGen B x z := by
  induction b with
  | refl => exact a
  | tail _ h ih => exact ih.tail h

theorem lift_good (hg : Good A) : Good (Lift A) := by
  constructor
  · intro x h
    exact hg.1 _ (same_layer_path h rfl)
  · intro x y z h p q
    rcases h with h|h
    · have hxy := path_layer_mono p
      have hyz := path_layer_mono q
      have e : x.2 = y.2 := le_antisymm hxy (h.1 ▸ hyz)
      exact hg.2 h.2 (same_layer_path p e) (same_layer_path q (e.symm.trans h.1))
    · by_cases e : x.2 = y.2
      · have hp := same_layer_path p e
        have hq := path_proj q
        have closed := trans_refl_trans hp hq
        rw [←h.1] at closed
        exact hg.1 _ closed
      · have e' : y.2 = z.2 := by
          cases hy : y.2
          · exfalso
            exact e (h.2.1.trans hy.symm)
          · exact h.2.2.symm
        have hq := same_layer_path q e'
        have hp := path_proj p
        rw [h.1] at hp
        have closed := trans_refl_trans hq hp
        exact hg.1 _ closed

end PrismNT

#print axioms PrismNT.lift_orientation
#print axioms PrismNT.arc_layer_mono
#print axioms PrismNT.path_layer_mono
#print axioms PrismNT.same_layer_path
#print axioms PrismNT.path_proj
#print axioms PrismNT.trans_refl_trans
#print axioms PrismNT.lift_good
