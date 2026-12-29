import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic

namespace UnaryRadius
open Finset
open scoped BigOperators

def weight (a : ℕ → ZMod 2) (i : ℕ) := a (i+1)-a i

theorem telescoping (a : ℕ → ZMod 2) (n : ℕ) :
    ∑ i ∈ range n, weight a i = a n-a 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    unfold weight
    abel

theorem telescoping_fin (a : ℕ → ZMod 2) (n : ℕ) :
    ∑ v : Fin n, weight a v.val = a n-a 0 := by
  rw [Fin.sum_univ_eq_sum_range]
  exact telescoping a n

variable {V : Type*} [Fintype V] [DecidableEq V]

def children (p : V → Option V) (v : V) : Finset V :=
  univ.filter fun w => p w = some v

theorem children_sum (p : V → Option V) (q : V → ZMod 2) :
    ∑ v : V, ∑ w ∈ children p v, q w =
      ∑ w : V, if p w = none then 0 else q w := by
  classical
  simp only [children,sum_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro w _
  cases hp : p w with
  | none => simp
  | some v =>
    simp only [Option.some.injEq,reduceCtorEq,if_false]
    rw [sum_ite_eq]
    simp

theorem aggregation_roots (p : V → Option V) (q f : V → ZMod 2)
    (h : ∀ v, q v=f v+∑ w ∈ children p v, q w) :
    ∑ v : V, (if p v=none then q v else 0) = ∑ v : V, f v := by
  have he : ∑ v : V, q v = ∑ v : V, f v + ∑ v : V, if p v=none then 0 else q v := by
    calc
      ∑ v : V, q v = ∑ v : V, (f v+∑ w ∈ children p v, q w) := sum_congr rfl fun v _ => h v
      _ = _ := by rw [sum_add_distrib,children_sum]
  have hs : ∑ v : V, q v = (∑ v : V, if p v=none then q v else 0) +
      (∑ v : V, if p v=none then 0 else q v) := by
    rw [←sum_add_distrib]
    apply sum_congr rfl
    intro v _
    by_cases hv : p v=none <;> simp [hv]
  exact add_right_cancel (hs.symm.trans he)

end UnaryRadius

#print axioms UnaryRadius.telescoping
#print axioms UnaryRadius.telescoping_fin
#print axioms UnaryRadius.children_sum
#print axioms UnaryRadius.aggregation_roots
