import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Prime valuations survive short shifts away from a multiple of the prime.
This is the large-prime step in the transfer of a finite pattern. -/
namespace BinomialWindows

theorem shift_valuation {p m : ℕ} (hp : p.Prime) (hm : p ∣ m)
    (i : ℕ) (hi : 2*i < p) :
    ((m+i).centralBinom).factorization p = m.centralBinom.factorization p := by
  induction i with
  | zero => simp
  | succ i ih =>
    have step := congrArg (fun v : ℕ => v.factorization p) (Nat.succ_mul_centralBinom_succ (m+i))
    have hs : ¬p ∣ m+i+1 := by
      rw [Nat.add_assoc, ← Nat.dvd_add_iff_right hm]
      intro h
      have := Nat.le_of_dvd (by omega : 0 < i+1) h
      omega
    have ht : ¬p ∣ 2*(m+i)+1 := by
      rw [show 2*(m+i)+1 = 2*m+(2*i+1) by ring,
          ← Nat.dvd_add_iff_right (dvd_mul_of_dvd_right hm 2)]
      intro h
      have := Nat.le_of_dvd (by omega : 0 < 2*i+1) h
      omega
    have htwo : ¬ p ∣ 2 := by
      intro h
      have := Nat.le_of_dvd (by decide : 0 < 2) h
      omega
    have hu : ¬p ∣ 2*(2*(m+i)+1) := fun h => (hp.dvd_mul.mp h).elim htwo ht
    change ((m+i+1)*(m+i+1).centralBinom).factorization p =
      (2*(2*(m+i)+1)*(m+i).centralBinom).factorization p at step
    rw [Nat.factorization_mul (by omega : m+i+1 ≠ 0) (Nat.centralBinom_ne_zero _),
        Nat.factorization_mul (by positivity : 2*(2*(m+i)+1) ≠ 0) (Nat.centralBinom_ne_zero _),
        Finsupp.add_apply, Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hs,
        Nat.factorization_eq_zero_of_not_dvd hu, Nat.zero_add, Nat.zero_add] at step
    exact step.trans (ih (by omega))

/-- The rational estimate for d = 7 in the width-18 small-prime budget. -/
theorem seven_budget : (18 : ℚ) *
    ((1/64)*(1/7 - 1/(2*7^2) + 1/(3*7^3)) +
     (1/128)*(1/8 - 1/(2*8^2) + 1/(3*8^3)) + 1/(128*9)) < 1/14 := by
  norm_num

end BinomialWindows
