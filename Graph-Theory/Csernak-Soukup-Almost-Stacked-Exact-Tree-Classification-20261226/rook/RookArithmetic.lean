import Std

/-!
Arithmetic for the balanced bipartite core in the square rook graph argument.

The hypotheses about counts come from the graph proof. No graph, Hamiltonian
cycle, or pebbling move is encoded here. All inequalities use natural
numbers. A deficit counts missing cells, and the side length of the square
after one deletion is k - 1.
-/

namespace RookArithmetic

/-- A trace records only the missing-cell costs. Each time the closure
stalls on a square of side h + 1, omitting the two endpoints of a missing
edge removes at least h holes from the original induced square. -/
inductive Trace : Nat → Nat → Nat → Prop
  | stop (k z : Nat) : Trace k z 0
  | step {h z remaining a : Nat}
      (cost : h + remaining ≤ z) (later : Trace h remaining a) :
      Trace (h + 1) z (a + 1)

namespace Trace

variable {k z a : Nat}

/-- The first t deletions have the same cost guarantee. -/
theorem take (tr : Trace k z a) {t : Nat} (ht : t ≤ a) : Trace k z t := by
  induction tr generalizing t with
  | stop k z =>
    have ht0 : t = 0 := by omega
    rw [ht0]
    exact .stop k z
  | step cost _ ih =>
    cases t with
    | zero => exact .stop _ _
    | succ t => exact .step cost (ih (by omega))

/-- After a deletions the number of holes paid is at least
a k - a (a + 1) / 2, expressed without division or subtraction. -/
theorem charge (tr : Trace k z a) :
    2 * (a * k) ≤ 2 * z + a * (a + 1) := by
  induction tr with
  | stop => simp
  | step cost _ ih =>
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at *
    omega

theorem few (tr : Trace k z a) (hk : 3 ≤ k) (hz : z ≤ 2*k-5) :
    a ≤ 1 := by
  by_cases h : 2 ≤ a
  · have := (tr.take h).charge
    omega
  · omega

theorem intermediate {P t : Nat} (tr : Trace k z a)
    (hz : z + 1 = 2*P) (ht : t+k = P+4)
    (lo : 3 ≤ t) (hi : t+2 ≤ k) : a < t := by
  by_cases h : t ≤ a
  · have bound := (tr.take h).charge
    have cross := Nat.mul_le_mul_left t hi
    have slack := Nat.mul_le_mul_right (k-(t+2)) lo
    have sq := Nat.mul_le_mul_right (t-3) lo
    have base := Nat.mul_le_mul lo lo
    simp only [Nat.mul_sub, Nat.mul_add, Nat.mul_two] at slack
    simp only [Nat.mul_sub, Nat.mul_comm _ 3] at sq
    simp only [Nat.mul_add, Nat.mul_one, Nat.mul_two] at cross bound
    omega
  · omega

end Trace

theorem forestMargin {k z : Nat} (hk : 3 ≤ k) (hz : z ≤ 4*k-9) :
    2*k-1+z < k*k := by
  have hh := Nat.mul_le_mul_right (k-3) hk
  have base := Nat.mul_le_mul hk hk
  simp only [Nat.mul_sub, Nat.mul_comm _ 3] at hh
  omega

#print axioms Trace.take
#print axioms Trace.charge
#print axioms Trace.few
#print axioms Trace.intermediate
#print axioms forestMargin
end RookArithmetic
