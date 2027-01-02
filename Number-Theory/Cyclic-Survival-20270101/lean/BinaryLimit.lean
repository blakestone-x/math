import General

/-! An effective 1/6 limit with integer inequalities. -/
namespace Cyclic
open SurvivalCount

theorem power_bound (n : Nat) : (n:Int)+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem sign_bound (n : Nat) : (-1:Int)^n = 1 ∨ (-1:Int)^n = -1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem binary_error (k : Nat) (hk : 0 < k) :
    -(7+6*2^(k/2)) ≤ 6*Assembly.count k 3 - (2^k-1) ∧
    6*Assembly.count k 3 - (2^k-1) ≤ 7+6*2^(k/2) := by
  have hs := sign_bound k
  have hp := Rclosed (k-1)
  rw [Nat.sub_add_cancel hk] at hp
  have hx : (2:Int)^k=2^(k-1)*2 := by
    rw [← Int.pow_succ,Nat.sub_add_cancel hk]
  have hb := power_bound (k/2)
  rw [binary_count k hk]
  unfold bit
  split <;> split <;> omega

/-- For every positive d, the proportion of signed patterns surviving
every cut differs from 1/6 by less than 1/d once k ≥ 4d+4. -/
theorem binary_limit (d k : Nat) (hd : 0 < d) (hk : 4*d+4 ≤ k) :
    let err := 6*Assembly.count k 3 - (2^k-1);
    -(6*(2^k-1)) < (d:Int)*err ∧ (d:Int)*err < 6*(2^k-1) := by
  let s := (2:Int)^(k/2)
  have hs : 2*(d:Int)+2 ≤ s := by
    unfold s
    have := power_bound (k/2)
    omega
  have hl : s*s ≤ (2:Int)^k := by
    unfold s
    rw [← Int.pow_add]
    rcases show k=k/2+k/2 ∨ k=(k/2+k/2)+1 by omega with h | h
    · exact Int.le_of_eq (congrArg (fun t => (2:Int)^t) h.symm)
    · have he := congrArg (fun t => (2:Int)^t) h
      dsimp only at he
      rw [Int.pow_succ] at he
      have := power_bound (k/2+k/2)
      omega
  have hh := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ s by omega)
  rw [Int.add_mul,Int.mul_assoc] at hh
  obtain ⟨l,r⟩ := binary_error k (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left l (Int.natCast_nonneg d)
  have h2 := Int.mul_le_mul_of_nonneg_left r (Int.natCast_nonneg d)
  rw [Int.mul_neg,Int.mul_add,Int.mul_left_comm (d:Int) 6] at h1
  rw [Int.mul_add,Int.mul_left_comm (d:Int) 6] at h2
  dsimp only
  unfold s at hh hl hs
  omega

end Cyclic
