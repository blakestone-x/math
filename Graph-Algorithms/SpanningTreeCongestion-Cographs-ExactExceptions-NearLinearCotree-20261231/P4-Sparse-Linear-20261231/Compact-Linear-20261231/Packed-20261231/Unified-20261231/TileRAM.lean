import Portion
import History
namespace Compact.Machine
open Hidden

-- A range update on a complete binary directory of tiles. A fork stores
-- two continuations, so composing the cover costs no list concatenation.
inductive Plan where
| skip
| paint (a b : Nat)
| fork (left right : Plan)
deriving Repr

def visit (l r : Nat) : Nat → Nat → Plan
| 0,a => if l ≤ a ∧ a < r then .paint a (a+1) else .skip
| d+1,a =>
  if r ≤ a ∨ a+2^(d+1) ≤ l ∨ r ≤ l then .skip
  else if l ≤ a ∧ a+2^(d+1) ≤ r then .paint a (a+2^(d+1))
  else .fork (visit l r d a) (visit l r d (a+2^d))

def probes : Plan → Nat
| .skip | .paint .. => 1
| .fork p q => 1 + probes p + probes q

def hits (i : Nat) : Plan → Nat
| .skip => 0
| .paint a b => if a ≤ i ∧ i < b then 1 else 0
| .fork p q => hits i p + hits i q

theorem exact_cover (l r d a i : Nat) :
    hits i (visit l r d a) = if a ≤ i ∧ i < a+2^d ∧ l ≤ i ∧ i < r then 1 else 0 := by
  induction d generalizing a with
  | zero =>
    simp only [visit,Nat.pow_zero]
    split
    · rw [hits];split <;> split <;> omega
    · rw [hits];split <;> omega
  | succ d ih =>
    rw [visit,Nat.pow_succ]
    split
    · rw [hits];split <;> omega
    · split
      · rw [hits];split <;> split <;> omega
      · rw [hits,ih,ih];split <;> split <;> split <;> omega

def edge (a b x : Nat) := if a<x ∧ x<b then 1 else 0
def cuts (l r a b : Nat) := edge a b l + edge a b r
theorem split_edge (a m b x : Nat) (am : a ≤ m) (mb : m ≤ b) :
    edge a m x + edge m b x ≤ edge a b x := by
  unfold edge
  split <;> split <;> split <;> omega

theorem probe_cost (l r d a : Nat) :
    probes (visit l r d a) ≤ 1+2*d*cuts l r a (a+2^d) := by
  induction d generalizing a with
  | zero => rw [visit];split <;> simp [probes]
  | succ d ih =>
    rw [visit,Nat.pow_succ]
    split
    · rw [probes];omega
    · next v =>
      split
      · rw [probes];omega
      · next w =>
        let m := a+2^d
        let b := a+2^d*2
        have c : 1 ≤ cuts l r a b := by
          unfold cuts edge b;split <;> split <;> omega
        have u : cuts l r a m + cuts l r m (m+2^d) ≤ cuts l r a b := by
          rw [show m+2^d=b by unfold m b;omega]
          have := split_edge a m b l (by unfold m;omega) (by unfold m b;omega)
          have := split_edge a m b r (by unfold m;omega) (by unfold m b;omega)
          unfold cuts;omega
        have k := Nat.mul_le_mul_left (2*d) u
        rw [Nat.mul_add] at k
        rw [probes,Nat.mul_succ,Nat.add_mul]
        have := ih a
        have := ih m
        unfold m b at *
        omega

theorem tile_cost (l r d a : Nat) : probes (visit l r d a) ≤ 1+4*d := by
  have h : cuts l r a (a+2^d) ≤ 2 := by
    unfold cuts edge;split <;> split <;> omega
  have := Nat.mul_le_mul_left (2*d) h
  have := probe_cost l r d a
  omega

-- Cached boundary values suffice to restrict a lazy tag.
structure Tag where
  fill : Nat
  total : Nat

def project (f xl yl yr : Nat) : Tag := ⟨f+xl-yl,yr-yl⟩
def applyTag (t : Tag) (old len : Nat) := pref old len t.fill t.total

theorem project_exact {x y : Curve} {f budget : Nat} (h : History x y f budget)
    (a i b : Nat) (ai : a ≤ i) (ib : i ≤ b) :
    let t := project f (x a) (y a) (y b)
    t.fill ≤ budget ∧ applyTag t (x i-x a) (i-a) = y i-y a := by
  have z := realize (History.split h a b (by omega)) (i-a) (b-a) (by omega)
  simp only [piece,show a+(i-a)=i by omega,show a+(b-a)=b by omega,
    Nat.min_eq_left ib,Nat.min_self] at z
  exact ⟨(Hidden.size h a).2,z.symm⟩
end Compact.Machine
#print axioms Compact.Machine.tile_cost
#print axioms Compact.Machine.exact_cover
#print axioms Compact.Machine.project_exact
