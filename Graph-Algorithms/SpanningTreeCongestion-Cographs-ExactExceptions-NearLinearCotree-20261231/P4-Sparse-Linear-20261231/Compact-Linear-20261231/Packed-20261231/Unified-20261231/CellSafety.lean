import Direct
namespace Compact.Machine
open Packed
theorem logsmall {z k : Nat} (p : 0<k) (h : z < 2^k) : z.log2 < k := by
  by_cases e : z=0
  · subst z;rw [Nat.log2_zero];exact p
  exact (Nat.log2_lt e).mpr h

theorem pop_budget (a : Nat) (ha : 1<a) :
    width (pop a).1 + (pop a).2.log2 ≤ a.log2 := by
  let k := a.log2
  have h : 1 ≤ k := (Nat.le_log2 (by omega)).mpr ha
  let z := a-2^k
  let r := k-(2*(k-1-z.log2)+1)
  have t : z < 2^k := by
    have b : a < 2^(k+1) := Nat.lt_log2_self
    rw [Nat.pow_succ] at b
    unfold z;omega
  have l := logsmall h t
  have p : 0 < 2^r := Nat.pow_pos (by decide)
  have u : (2^r+z%2^r).log2 = r := by
    have := log_shift 1 r _ (Nat.mod_lt z p) (by decide)
    rw [Nat.mul_one] at this;exact this.trans (by rw [show Nat.log2 1=0 from @Nat.log2_two_pow 0,Nat.add_zero])
  have b : z / 2^r < 2^(z.log2+1-r) := by
    rw [Nat.div_lt_iff_lt_mul p,←Nat.pow_add]
    exact Nat.lt_of_lt_of_le Nat.lt_log2_self (Nat.pow_le_pow_right (by decide) (by omega))
  have c : (z/2^r-1+1).log2 ≤ z.log2-r := by
    by_cases e : z/2^r=0
    · rw [e,show (0-1+1:Nat).log2=0 from @Nat.log2_two_pow 0];exact Nat.zero_le _
    rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero e)]
    have := (Nat.log2_lt e).mpr b
    omega
  change 2*(z/2^r-1+1).log2+1+(2^r+z%2^r).log2 ≤ k
  rw [u]
  unfold r at *
  omega

theorem wordShift (s x : Nat) : (pushWord s x).log2 ≤ s.log2+width x := by
  have b : x+1 < 2^width x := (Nat.log2_lt (by omega)).mp (by unfold width;omega)
  apply Nat.le_of_lt_succ
  apply logsmall (by omega)
  rw [Nat.succ_eq_add_one,show s.log2+width x+1=s.log2+1+width x by omega,Nat.pow_add]
  exact join_key Nat.lt_log2_self b

theorem cut_width (n s a : Nat) :
    (splitReg n s a).1.log2+(splitReg n s a).2.log2 ≤ s.log2+a.log2 := by
  induction n generalizing s a with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [splitReg]
    split
    · exact Nat.le_refl _
    · next h =>
      exact Nat.le_trans (ih _ _) (by
        have := pop_budget a (by omega)
        have := wordShift s (pop a).1
        omega)

theorem pay_width (n a b c s : Nat) :
    (kernel n a b c s).1.log2 ≤ s.log2+a.log2 ∧
    (kernel n a b c s).2 ≤ c+2^b.log2 := by
  induction n generalizing s a b c with
  | zero => simp [kernel]
  | succ n ih =>
    rw [kernel];split
    · simp
    · next h =>
      simp only [Bool.or_eq_true,decide_eq_true_eq] at h
      have l := pop_budget a (by omega)
      have r := pop_budget b (by omega)
      have u := ih (pop a).2 (pop b).2 (c+(pop b).1-(pop a).1)
        (pushWord s ((pop a).1-(c+(pop b).1)))
      have d := field_mono (Nat.sub_le (pop a).1 (c+(pop b).1))
      have z := wordShift s ((pop a).1-(c+(pop b).1))
      have y : (pop b).1+2^((pop b).2.log2) ≤ 2^b.log2 := by
        have small : (pop b).1 + 1 ≤ 2^(width (pop b).1) := by
          exact Nat.le_of_lt ((Nat.log2_lt (by omega)).mp (by unfold width;omega))
        have k := Nat.pow_le_pow_right (by decide : 0<2) r
        rw [Nat.pow_add] at k
        have t := Nat.mul_le_mul_right (2^(pop b).2.log2) small
        rw [Nat.succ_mul] at t
        have := Nat.mul_le_mul_left (pop b).1 (Nat.one_le_two_pow (n:=(pop b).2.log2))
        rw [Nat.mul_one] at this;omega
      dsimp only
      constructor <;> omega
end Compact.Machine
#print axioms Compact.Machine.pay_width
