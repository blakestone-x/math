import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Relation
import Mathlib.Tactic

namespace PrismNT

open Relation

def Acyclic {V : Type*} (R : V → V → Prop) : Prop := ∀ v, ¬ TransGen R v v

def NonTrans {V : Type*} (R : V → V → Prop) : Prop :=
  ∀ ⦃u v w⦄, R u w → TransGen R u v → TransGen R v w → False

def Good {V : Type*} (R : V → V → Prop) := Acyclic R ∧ NonTrans R

def Orientation {V : Type*} (G : SimpleGraph V) (R : V → V → Prop) : Prop :=
  (∀ u v, G.Adj u v ↔ R u v ∨ R v u) ∧ (∀ u v, R u v → ¬ R v u)

def Source {V : Type*} (R : V → V → Prop) (u : V) := ∀ v, ¬ R v u
def Sink {V : Type*} (R : V → V → Prop) (u : V) := ∀ v, ¬ R u v

def prism {V : Type*} (G : SimpleGraph V) : SimpleGraph (V × Bool) where
  Adj x y := (x.1 = y.1 ∧ x.2 ≠ y.2) ∨ (x.2 = y.2 ∧ G.Adj x.1 y.1)
  symm := by
    intro x y h
    rcases h with h|h
    · exact Or.inl ⟨h.1.symm,Ne.symm h.2⟩
    · exact Or.inr ⟨h.1.symm,G.symm h.2⟩
  loopless := by
    constructor
    intro x
    simp

theorem forbid3 {V : Type*} {R : V → V → Prop} (h : Good R) {a b c d : V}
    (hab : R a b) (hbc : R b c) (hcd : R c d) (had : R a d) : False :=
  h.2 had (TransGen.single hab) ((TransGen.single hbc).tail hcd)

theorem forbid4 {V : Type*} {R : V → V → Prop} (h : Good R) {a b c d : V}
    (hab : R a b) (hbc : R b c) (hcd : R c d) (hda : R d a) : False :=
  h.1 a (((TransGen.single hab).tail hbc |>.tail hcd).tail hda)

theorem square_balance {V : Type*} {R : V → V → Prop} (h : Good R) {a b c d : V}
    (ab : R a b ∨ R b a) (bc : R b c ∨ R c b)
    (cd : R c d ∨ R d c) (da : R d a ∨ R a d)
    :
    (R a b ∧ R b c ∧ R d c ∧ R a d) ∨
    (R a b ∧ R c b ∧ R c d ∧ R a d) ∨
    (R a b ∧ R c b ∧ R d c ∧ R d a) ∨
    (R b a ∧ R b c ∧ R c d ∧ R a d) ∨
    (R b a ∧ R b c ∧ R d c ∧ R d a) ∨
    (R b a ∧ R c b ∧ R c d ∧ R d a) := by
  have f1 : ¬ (R a b ∧ R b c ∧ R c d ∧ R d a) := fun ⟨x,y,z,w⟩ => forbid4 h x y z w
  have f2 : ¬ (R b a ∧ R c b ∧ R d c ∧ R a d) := fun ⟨x,y,z,w⟩ => forbid4 h w z y x
  have f3 : ¬ (R a b ∧ R b c ∧ R c d ∧ R a d) := fun ⟨x,y,z,w⟩ => forbid3 h x y z w
  have f4 : ¬ (R a b ∧ R b c ∧ R d c ∧ R d a) := fun ⟨x,y,z,w⟩ => forbid3 h w x y z
  have f5 : ¬ (R a b ∧ R c b ∧ R c d ∧ R d a) := fun ⟨x,y,z,w⟩ => forbid3 h z w x y
  have f6 : ¬ (R b a ∧ R b c ∧ R c d ∧ R d a) := fun ⟨x,y,z,w⟩ => forbid3 h y z w x
  have f7 : ¬ (R a b ∧ R c b ∧ R d c ∧ R a d) := fun ⟨x,y,z,w⟩ => forbid3 h w z y x
  have f8 : ¬ (R b a ∧ R b c ∧ R d c ∧ R a d) := fun ⟨x,y,z,w⟩ => forbid3 h x w z y
  have f9 : ¬ (R b a ∧ R c b ∧ R c d ∧ R a d) := fun ⟨x,y,z,w⟩ => forbid3 h y x w z
  have f10 : ¬ (R b a ∧ R c b ∧ R d c ∧ R d a) := fun ⟨x,y,z,w⟩ => forbid3 h z y x w
  rcases ab with x|x <;> rcases bc with y|y <;> rcases cd with z|z <;> rcases da with w|w <;>
    first
    | exact False.elim (f1 ⟨x,y,z,w⟩)
    | exact False.elim (f2 ⟨x,y,z,w⟩)
    | exact False.elim (f3 ⟨x,y,z,w⟩)
    | exact False.elim (f4 ⟨x,y,z,w⟩)
    | exact False.elim (f5 ⟨x,y,z,w⟩)
    | exact False.elim (f6 ⟨x,y,z,w⟩)
    | exact False.elim (f7 ⟨x,y,z,w⟩)
    | exact False.elim (f8 ⟨x,y,z,w⟩)
    | exact False.elim (f9 ⟨x,y,z,w⟩)
    | exact False.elim (f10 ⟨x,y,z,w⟩)
    | exact Or.inl ⟨x,y,z,w⟩
    | exact Or.inr (Or.inl ⟨x,y,z,w⟩)
    | exact Or.inr (Or.inr (Or.inl ⟨x,y,z,w⟩))
    | exact Or.inr (Or.inr (Or.inr (Or.inl ⟨x,y,z,w⟩)))
    | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨x,y,z,w⟩))))
    | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (⟨x,y,z,w⟩)))))

end PrismNT

#print axioms PrismNT.forbid3
#print axioms PrismNT.forbid4
#print axioms PrismNT.square_balance
