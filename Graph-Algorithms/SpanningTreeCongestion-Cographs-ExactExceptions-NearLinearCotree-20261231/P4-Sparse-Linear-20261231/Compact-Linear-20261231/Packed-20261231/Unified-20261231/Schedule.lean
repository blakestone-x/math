import Windows
namespace Compact.Packed
/- A batch counts actual excess cursor iterations. The first two
iterations per pair belong to the record/boundary budget. -/
inductive Batch (j K q n : Nat) : Nat → Nat → Prop
| nil : Batch j K q n 0 0
| cons {u v k} : Walk j K q n n u → Batch j K q n k v → Batch j K q n (k+1) (u+v)

theorem batch_cost {j K q n u m : Nat} (t : Batch j K q n m u)
    (large : rank n ≤ 128*q) (pos : q > 0) :
    2^j*u ≤ (j+2)*(m*(1280*K*n)) := by
  induction t with
  | nil => simp
  | @cons u v k a _ ih =>
    have := decision a large pos
    rw [Nat.mul_add, Nat.succ_mul k,Nat.mul_add (j+2)]
    omega

-- Levels j,...,J-1 are the refinements. M is the maximum number of
-- complete walks per level, including construction.
inductive Finer (K q n M J : Nat) : Nat → Nat → Prop
| done : Finer K q n M J J 0
| step {j u v m} : m ≤ M → Batch j K q n m u →
    Finer K q n M J (j+1) v → Finer K q n M J j (u+v)

theorem geometric {K q n M J j c : Nat} (h : Finer K q n M J j c)
    (large : rank n ≤ 128*q) (pos : q > 0) :
    2^j*c ≤ 2*((j+3)*(M*(1280*K*n))) := by
  induction h with
  | done => simp
  | @step j u v m hm t _ ih =>
    have p := Nat.le_trans (batch_cost t large pos)
      (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hm))
    rw [Nat.pow_succ,Nat.mul_right_comm] at ih
    rw [show j+1+3=j+3+1 by omega,Nat.succ_mul (j+3)] at ih
    rw [Nat.mul_add,Nat.succ_mul (j+2)]
    rw [Nat.succ_mul (j+2)] at ih
    omega

theorem coarse {K q n m C w J u : Nat} (t : Batch J K q n m u)
    (large : rank n ≤ 128*q) (pos : q > 0) (calls : m ≤ C*w)
    (scale : w*(J+2) ≤ 128*2^J) :
    u ≤ 128*C*(1280*K*n) := by
  have p := Nat.le_trans (batch_cost t large pos)
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ calls))
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^J from Nat.pow_pos (by decide))
  apply Nat.le_trans p
  rw [show (J+2)*(C*w*(1280*K*n)) = w*(J+2)*(C*(1280*K*n)) by ac_rfl]
  exact Nat.le_trans (Nat.mul_le_mul_right _ scale) (Nat.le_of_eq (by ac_rfl))

-- A complete precision sweep. Includes any linear one-off allowance,
-- any per-call work <= D*n/w and any per-level work <= D*n/2^j.
inductive Levels (N : Nat) : Nat → Nat → Prop
| stop (j) : Levels N j 0
| next {j u v} : 2^j * u ≤ N → Levels N (j+1) v → Levels N j (u+v)

theorem levels_cost {N j a : Nat} (h : Levels N j a) : 2^j*a ≤ 2*N := by
  induction h with
  | stop => simp
  | next p _ ih =>
    rw [Nat.pow_succ,Nat.mul_right_comm] at ih
    rw [Nat.mul_add];omega

theorem sweep {K q n M J m C w D a b s t c : Nat}
    (large : rank n ≤ 128*q) (pos : q > 0) (wp : 0 < w)
    (scale : w*(J+2) ≤ 128*2^J) (calls : m ≤ C*w)
    (first : Batch J K q n m a) (rest : Finer K q n M J 0 b)
    (shared : s ≤ D*n) (overhead : w*t ≤ w*(D*n)) (levels : Levels (D*n) 0 c) :
    a+b+s+t+c ≤ ((128*C+6*M)*(1280*K)+4*D)*n := by
  have l := coarse first large pos calls scale
  have r := geometric rest large pos
  have z := levels_cost levels
  have := Nat.le_of_mul_le_mul_left overhead wp
  simp only [Nat.pow_zero,Nat.one_mul] at r z
  rw [Nat.add_mul,Nat.mul_assoc 4, Nat.mul_assoc, Nat.add_mul]
  rw [Nat.mul_assoc 6]
  omega
end Compact.Packed
#print axioms Compact.Packed.geometric
#print axioms Compact.Packed.sweep
