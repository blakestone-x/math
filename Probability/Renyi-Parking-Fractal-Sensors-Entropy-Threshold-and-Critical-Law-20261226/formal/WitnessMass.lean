import Witness
import WeightedDigits

/-!
# Exact mass of witness-free blocks

Bit one has mass p and bit zero mass q. Write x = pq(p+q),
z = p^3 + q^3 and T = (p+q)^3. For length n+1 the unnormalized
mass is ((n+2)x+z) x^n. In particular for fair bits the probability
is (n+3) 4^(-(n+1)), including the contribution of a last zero.
-/

namespace Fractal

open Symbol

def eventMass (p q n : Nat) (test : List Symbol → Bool) : Nat :=
  (((words n).filter test).map (productWeight (symbolWeight p q))).sum

private theorem sum_append (xs ys : List Nat) : (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc]

private theorem scale {α : Type} (f : α → Nat) (xs : List α) (c : Nat) :
    (xs.map fun x => c * f x).sum = c*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

def branch (p q n : Nat) (test : List Symbol → Bool) (d : Symbol) : Nat :=
  symbolWeight p q d * eventMass p q n (fun w => test (d::w))

theorem mass_step (p q n : Nat) (test : List Symbol → Bool) :
    let b := branch p q n test
    eventMass p q (n+1) test = b flat + (b upRight + (b bendUp +
        (b upLeft + (b downLeft + (b bendDown + b downRight))))) := by
  simp only [branch, eventMass, words, prependAll, symbols, List.flatMap_cons,
    List.flatMap_nil, List.append_nil, List.filter_append, List.filter_map, List.map_append,
    List.map_map, Function.comp_def, productWeight, sum_append, scale]

theorem impossible_mass (p q n : Nat) :
    eventMass p q n (fun _ => false) = 0 := by
  have empty (xs : List (List Symbol)) : xs.filter (fun _ => false) = [] := by
    induction xs <;> simp_all
  rw [eventMass, empty]
  rfl

theorem last_only_mass (p q n : Nat) : eventMass p q (n+1) List.isEmpty = 0 := by
  rw [mass_step]
  simp [branch, impossible_mass]

def edgeWeight (p q : Nat) : Nat := p*q^2 + p^2*q

theorem edge_factor (p q : Nat) : edgeWeight p q = p*q*(p+q) := by
  simp only [edgeWeight, Nat.mul_add, Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  ac_rfl

theorem floor_mass (p q n : Nat) (axis : Bool) :
    eventMass p q n (atFloor axis) = edgeWeight p q ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [mass_step]
    cases axis <;> simp [branch, atFloor, coord, vector, impossible_mass, symbolWeight] at *
    all_goals rw [ih, Nat.pow_succ (edgeWeight p q) n, edgeWeight, Nat.mul_add (_ ^ n)]
    all_goals ac_rfl

theorem minimal_mass (p q n : Nat) :
    eventMass p q n (fun w => w.all minimal) = edgeWeight p q ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [mass_step]
    simp [branch, minimal, impossible_mass, symbolWeight, BEq.beq]
    rw [ih, Nat.pow_succ (edgeWeight p q) n, edgeWeight, Nat.mul_add (_ ^ n)]
    ac_rfl

theorem free_mass_step (p q n : Nat) :
    eventMass p q (n+2) free = edgeWeight p q * eventMass p q (n+1) free +
        edgeWeight p q * edgeWeight p q ^ (n+1) := by
  rw [mass_step]
  simp [branch, free, impossible_mass, last_only_mass, floor_mass, symbolWeight]
  rw [edgeWeight, Nat.add_mul, Nat.add_mul (_ * _)]
  ac_rfl

theorem free_mass_first (p q : Nat) :
    eventMass p q 1 free = (2 * edgeWeight p q + (p^3+q^3)) := by
  rw [mass_step]
  simp [branch, free, impossible_mass, floor_mass, symbolWeight, edgeWeight]
  change (p^3 + q^3) * 1 + (p*q^2 + (p*q^2 * 1 + (p^2*q + p^2*q * 1))) = _
  omega

theorem free_mass (p q n : Nat) :
    eventMass p q (n+1) free =
      ((n+2) * edgeWeight p q + (p^3+q^3)) * edgeWeight p q ^ n := by
  induction n with
  | zero => rw [free_mass_first, Nat.pow_zero, Nat.mul_one]
  | succ n ih =>
    rw [free_mass_step, ih, Nat.pow_succ (edgeWeight p q) n,
        show n+1+2 = (n+2)+1 by omega, Nat.succ_mul (n+2)]
    rw [show (n+2) * edgeWeight p q + edgeWeight p q + (p^3+q^3) =
        ((n+2)*edgeWeight p q + (p^3+q^3)) + edgeWeight p q by omega]
    rw [Nat.add_mul (_ + _) (edgeWeight p q)]
    ac_rfl

theorem fair_free_mass (n : Nat) :
    eventMass 1 1 (n+1) free = (n+3) * 2^(n+1) := by
  rw [free_mass, show edgeWeight 1 1 = 2 by decide,
    show 1^3 + 1^3 = (2 : Nat) by decide, Nat.pow_succ 2 n]
  rw [show (n+2)*2+2 = (n+3)*2 by omega]
  ac_rfl

/-- Clear the denominator of the exact fair probability at length
    n+1. This is (n+3)/4^(n+1), with no slack in the polynomial. -/
theorem fair_free_probability (n : Nat) :
    4^(n+1) * eventMass 1 1 (n+1) free = (n+3) * 8^(n+1) := by
  rw [fair_free_mass, show (8:Nat) = 4*2 by decide, Nat.mul_pow]
  ac_rfl

theorem total_split (p q : Nat) :
    (p+q)^3 = (p^3 + q^3) + 3 * edgeWeight p q := by
  have sum := symbol_normalization p q
  simp [symbols, symbolWeight] at sum
  unfold edgeWeight
  omega

/-- At length n+2, setting s=pq/(p+q)^2 and dividing by the
    total mass gives the simple probability (1+ns)s^(n+1). -/
theorem biased_free_mass (p q n : Nat) :
    eventMass p q (n+2) free =
      ((p+q)^3 + n*edgeWeight p q) * edgeWeight p q ^ (n+1) := by
  rw [free_mass, total_split, show n+1+2 = n+3 by omega, Nat.add_mul n 3]
  have h : n*edgeWeight p q + 3*edgeWeight p q + (p^3+q^3) =
      (p^3+q^3) + 3*edgeWeight p q + n*edgeWeight p q := by omega
  rw [h]

end Fractal
