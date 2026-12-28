import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

namespace Kidney
open Finset
open scoped BigOperators

-- A block is e_(4j-1),e_(4j),e_(4j+1),e_(4j+2) in cyclic order.
structure CycMatch (r : ℕ) where
  i : Fin r → ℕ
  e : Fin r → ℕ
  o : Fin r → ℕ
  q : Fin r → ℕ
  ie : ∀ j, i j + e j ≤ 1
  eo : ∀ j, e j + o j ≤ 1
  oq : ∀ j, o j + q j ≤ 1
  qi : ∀ j, q j + i (finRotate r j) ≤ 1

def CycMatch.count {r : ℕ} (M : CycMatch r) :=
  ∑ j, (M.i j + M.e j + M.o j + M.q j)

def CycMatch.perfect {r : ℕ} (M : CycMatch r) :=
  ∀ j, M.i j + M.e j = 1 ∧ M.e j + M.o j = 1 ∧
    M.o j + M.q j = 1 ∧ M.q j + M.i (finRotate r j) = 1

def lowHigh (p : Bool) : ℕ := if p then 48 else 54
def highLow (p : Bool) : ℕ := if p then 54 else 48

theorem lowHigh_bounds (p : Bool) : 48 ≤ lowHigh p ∧ lowHigh p ≤ 54 := by cases p <;> decide
theorem highLow_bounds (p : Bool) : 48 ≤ highLow p ∧ highLow p ≤ 54 := by cases p <;> decide
theorem lowHigh_add (p : Bool) : lowHigh p + highLow p = 102 := by cases p <;> decide

def CycMatch.weight {r : ℕ} (p : Fin r → Bool) (M : CycMatch r) :=
  ∑ j, (highLow (p j)*M.i j + lowHigh (p j)*M.e j +
    lowHigh (p j)*M.o j + highLow (p j)*M.q j)

def CycMatch.port {r : ℕ} (p : Fin r → Bool) (M : CycMatch r) (j : Fin r) :=
  highLow (p j)*M.i j + lowHigh (p j)*M.e j

def CycMatch.state (r : ℕ) (t : Bool) : CycMatch r where
  i _ := if t then 0 else 1
  e _ := if t then 1 else 0
  o _ := if t then 0 else 1
  q _ := if t then 1 else 0
  ie := by cases t <;> simp
  eo := by cases t <;> simp
  oq := by cases t <;> simp
  qi := by cases t <;> simp

theorem state_perfect (r : ℕ) (t : Bool) : (CycMatch.state r t).perfect := by
  cases t <;> intro j <;> simp [CycMatch.state]

theorem state_weight {r : ℕ} (p : Fin r → Bool) (t : Bool) :
    (CycMatch.state r t).weight p = 102*r := by
  unfold CycMatch.weight
  have he (j : Fin r) : highLow (p j)*(CycMatch.state r t).i j +
      lowHigh (p j)*(CycMatch.state r t).e j + lowHigh (p j)*(CycMatch.state r t).o j +
      highLow (p j)*(CycMatch.state r t).q j = 102 := by
    cases t <;> cases p j <;> simp [CycMatch.state,lowHigh,highLow]
  simp [he,Nat.mul_comm]

theorem state_port {r : ℕ} (p : Fin r → Bool) (t : Bool) (j : Fin r) :
    (CycMatch.state r t).port p j = if p j = t then 48 else 54 := by
  cases t <;> cases h : p j <;> simp [CycMatch.state,CycMatch.port,lowHigh,highLow,h]

theorem match_count_le {r : ℕ} (M : CycMatch r) : M.count ≤ 2*r := by
  unfold CycMatch.count
  calc
    _ ≤ ∑ _j : Fin r, 2 := sum_le_sum (fun j _ => by have := M.ie j; have := M.oq j; omega)
    _ = _ := by simp [Nat.mul_comm]

theorem match_weight_le {r : ℕ} (p : Fin r → Bool) (M : CycMatch r) : M.weight p ≤ 54*M.count := by
  unfold CycMatch.weight CycMatch.count
  rw [mul_sum]
  apply sum_le_sum
  intro j hj
  have h1 := Nat.mul_le_mul_right (M.i j) (highLow_bounds (p j)).2
  have h2 := Nat.mul_le_mul_right (M.e j) (lowHigh_bounds (p j)).2
  have h3 := Nat.mul_le_mul_right (M.o j) (lowHigh_bounds (p j)).2
  have h4 := Nat.mul_le_mul_right (M.q j) (highLow_bounds (p j)).2
  rw [Nat.mul_add,Nat.mul_add,Nat.mul_add]
  omega

theorem count_perfect {r : ℕ} (M : CycMatch r) (h : M.count = 2*r) : M.perfect := by
  classical
  have hrotate : ∑ j, M.i (finRotate r j) = ∑ j, M.i j := Equiv.sum_comp (finRotate r) M.i
  have hsum : ∑ j, (M.i j + M.e j + (M.e j + M.o j) +
      (M.o j + M.q j) + (M.q j + M.i (finRotate r j))) = 4*r := by
    unfold CycMatch.count at h
    simp only [sum_add_distrib] at h ⊢
    rw [hrotate]
    omega
  have heach (j : Fin r) : M.i j + M.e j + (M.e j + M.o j) +
      (M.o j + M.q j) + (M.q j + M.i (finRotate r j)) = 4 := by
    by_contra hn
    have hlt : ∑ j, (M.i j + M.e j + (M.e j + M.o j) +
        (M.o j + M.q j) + (M.q j + M.i (finRotate r j))) < ∑ _j : Fin r, 4 := by
      apply sum_lt_sum
      · intro x _
        have := M.ie x; have := M.eo x; have := M.oq x; have := M.qi x; omega
      · exact ⟨j,mem_univ _,by have := M.ie j; have := M.eo j; have := M.oq j; have := M.qi j; omega⟩
    rw [hsum] at hlt
    simp [Nat.mul_comm] at hlt
  intro j
  have := heach j
  have := M.ie j; have := M.eo j; have := M.oq j; have := M.qi j
  omega

theorem rotate_constant {r : ℕ} (hr : 0 < r) (f : Fin r → ℕ)
    (h : ∀ j, f (finRotate r j) = f j) :
    ∀ j, f j = f ⟨0,hr⟩ := by
  intro j
  obtain ⟨j,hj⟩ := j
  induction j with
  | zero => rfl
  | succ j ih =>
    have hlt : j < r := by omega
    have he : finRotate r ⟨j,hlt⟩ = ⟨j+1,hj⟩ := by
      cases r with
      | zero => omega
      | succ r =>
        apply Fin.ext
        rw [coe_finRotate_of_ne_last (by intro hh; have := congrArg Fin.val hh; simp at this; omega)]
    calc
      f ⟨j+1,hj⟩ = f ⟨j,hlt⟩ := he ▸ h ⟨j,hlt⟩
      _ = _ := ih hlt

theorem perfect_port {r : ℕ} (hr : 0 < r) (p : Fin r → Bool) (M : CycMatch r) (hp : M.perfect) :
    ∃ t : Bool, ∀ j, M.port p j = if p j = t then 48 else 54 := by
  have hrot (j : Fin r) : M.e (finRotate r j) = M.e j := by
    have := hp j
    have := hp (finRotate r j)
    omega
  have he := rotate_constant hr M.e hrot
  let t : Bool := M.e ⟨0,hr⟩ = 1
  refine ⟨t,?_⟩
  intro j
  have hj := hp j
  have hs : M.e ⟨0,hr⟩ ≤ 1 := by have := hp ⟨0,hr⟩; omega
  have hh := he j
  by_cases h : M.e ⟨0,hr⟩ = 1
  · have hi : M.i j = 0 := by omega
    have he' : M.e j = 1 := by omega
    simp only [CycMatch.port,hi,he',Nat.mul_zero,Nat.mul_one,Nat.zero_add,t,h,decide_true]
    cases p j <;> decide
  · have hi : M.i j = 1 := by omega
    have he' : M.e j = 0 := by omega
    simp only [CycMatch.port,hi,he',Nat.mul_zero,Nat.mul_one,Nat.add_zero,t,h,decide_false]
    cases p j <;> decide

theorem max_weight_perfect {r : ℕ} (hr : r ≤ 4) (p : Fin r → Bool) (M : CycMatch r)
    (hw : 102*r ≤ M.weight p) : M.perfect := by
  apply count_perfect
  have h1 := match_count_le M
  have h2 := match_weight_le p M
  omega

theorem perfect_weight {r : ℕ} (p : Fin r → Bool) (M : CycMatch r) (hp : M.perfect) :
    M.weight p = 102*r := by
  unfold CycMatch.weight
  have hblock (j : Fin r) : highLow (p j)*M.i j + lowHigh (p j)*M.e j +
      lowHigh (p j)*M.o j + highLow (p j)*M.q j = 102 := by
    have hj := hp j
    cases p j <;> simp [highLow,lowHigh] <;> omega
  simp [hblock,Nat.mul_comm]

theorem weight_max {r : ℕ} (hr : r ≤ 4) (p : Fin r → Bool) (M : CycMatch r) :
    M.weight p ≤ 102*r := by
  by_contra hn
  exact (not_lt_of_ge (le_of_eq (perfect_weight p M (max_weight_perfect hr p M (by omega))))) (by omega)

#print axioms CycMatch
#print axioms CycMatch.count
#print axioms CycMatch.perfect
#print axioms lowHigh
#print axioms highLow
#print axioms lowHigh_bounds
#print axioms highLow_bounds
#print axioms lowHigh_add
#print axioms CycMatch.weight
#print axioms CycMatch.port
#print axioms CycMatch.state
#print axioms state_perfect
#print axioms state_weight
#print axioms state_port
#print axioms match_count_le
#print axioms match_weight_le
#print axioms count_perfect
#print axioms rotate_constant
#print axioms perfect_port
#print axioms max_weight_perfect
#print axioms perfect_weight
#print axioms weight_max
#print axioms CycMatch.mk
#print axioms CycMatch.i
#print axioms CycMatch.e
#print axioms CycMatch.o
#print axioms CycMatch.q
#print axioms CycMatch.ie
#print axioms CycMatch.eo
#print axioms CycMatch.oq
#print axioms CycMatch.qi

end Kidney
