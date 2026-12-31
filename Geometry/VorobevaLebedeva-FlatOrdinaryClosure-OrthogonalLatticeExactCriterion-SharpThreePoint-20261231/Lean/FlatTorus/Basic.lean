import Mathlib.Topology.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic

noncomputable section
namespace FlatTorus
abbrev E := ℝ × ℝ

def deck (m n : ℤ) : E := ((m:ℝ)+(n:ℝ)/2,n)

def shift (p : E) (m n : ℤ) : E := (p.1+(deck m n).1,p.2+(deck m n).2)

def Rel (p q : E) : Prop := ∃ m n : ℤ, q = shift p m n

theorem shift_zero (p : E) : shift p 0 0 = p := by
  apply Prod.ext <;> simp [shift,deck]

theorem shift_add (p : E) (m n k l : ℤ) :
    shift (shift p m n) k l = shift p (m+k) (n+l) := by
  apply Prod.ext <;> simp [shift,deck] <;> ring

def latticeSetoid : Setoid E where
  r := Rel
  iseqv := ⟨fun p => ⟨0,0,(shift_zero p).symm⟩, by
      rintro p q ⟨m,n,rfl⟩
      refine ⟨-m,-n,?_⟩
      rw [shift_add]; simp [shift_zero], by
      rintro p q r ⟨m,n,rfl⟩ ⟨k,l,rfl⟩
      exact ⟨m+k,n+l,shift_add p m n k l⟩⟩

def Torus := Quotient latticeSetoid

def pi (p : E) : Torus := Quotient.mk _ p

instance : TopologicalSpace Torus := inferInstanceAs (TopologicalSpace (Quotient latticeSetoid))

theorem continuous_pi : Continuous pi := continuous_quotient_mk'

theorem pi_shift (p : E) (m n : ℤ) : pi (shift p m n) = pi p := by
  symm
  exact Quotient.sound ⟨m,n,rfl⟩

theorem pi_eq_iff {p q : E} : pi p = pi q ↔ Rel p q := Quotient.eq

def sqDist (p q : E) : ℝ := (q.1-p.1)^2+(q.2-p.2)^2

def Nearest (p q : E) : Prop := ∀ m n : ℤ, sqDist p q ≤ sqDist p (shift q m n)

def interp (p q : E) (t : ℝ) : E :=
    ((1-t)*p.1+t*q.1,(1-t)*p.2+t*q.2)

def Strong (S : Set Torus) : Prop :=
  ∀ p q : E, pi p ∈ S → pi q ∈ S → Nearest p q →
    ∀ t : ℝ, 0 ≤ t → t ≤ 1 → pi (interp p q t) ∈ S

def ordinaryHull (S : Set Torus) : Set Torus :=
  {x | ∀ T : Set Torus, S ⊆ T → Strong T → x ∈ T}

theorem hull_contains (S : Set Torus) : S ⊆ ordinaryHull S := by
  intro x hx T hST hT; exact hST hx

theorem hull_strong (S : Set Torus) : Strong (ordinaryHull S) := by
  intro p q hp hq hm t ht hT T hST hstrong
  exact hstrong p q (hp T hST hstrong) (hq T hST hstrong) hm t ht hT

theorem hull_subset {S T : Set Torus} (hST : S ⊆ T) (hT : Strong T) :
    ordinaryHull S ⊆ T := fun _ hx => hx T hST hT

theorem sqDist_shift (p q : E) (m n : ℤ) :
    sqDist (shift p m n) (shift q m n) = sqDist p q := by
  simp [sqDist,shift,deck]

theorem nearest_shift (p q : E) (m n : ℤ) :
    Nearest (shift p m n) (shift q m n) ↔ Nearest p q := by
  constructor
  · intro h k l
    specialize h k l
    rw [sqDist_shift, shift_add, add_comm m k, add_comm n l, ← shift_add, sqDist_shift] at h
    exact h
  · intro h k l
    rw [sqDist_shift, shift_add, add_comm m k, add_comm n l, ← shift_add, sqDist_shift]
    exact h k l

theorem interp_shift (p q : E) (m n : ℤ) (t : ℝ) :
    interp (shift p m n) (shift q m n) t = shift (interp p q t) m n := by
  apply Prod.ext <;> simp [interp,shift,deck] <;> ring

end FlatTorus

#print axioms FlatTorus.shift_zero
#print axioms FlatTorus.shift_add
#print axioms FlatTorus.continuous_pi
#print axioms FlatTorus.pi_shift
#print axioms FlatTorus.pi_eq_iff
#print axioms FlatTorus.hull_contains
#print axioms FlatTorus.hull_strong
#print axioms FlatTorus.hull_subset
#print axioms FlatTorus.sqDist_shift
#print axioms FlatTorus.nearest_shift
#print axioms FlatTorus.interp_shift
