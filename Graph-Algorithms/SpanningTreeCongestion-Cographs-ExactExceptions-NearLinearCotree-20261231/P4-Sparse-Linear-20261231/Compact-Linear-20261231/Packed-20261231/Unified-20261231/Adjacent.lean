import Survey
namespace Compact.Engine
open List
theorem twice (j : Nat) : scale (j+1)=2*scale j := by
  unfold scale
  rw [Nat.pow_succ,Int.natCast_mul];omega

theorem adjacent (x : Input) (j : Nat) (t : List Bool) (d : Int) :
    let a := rates x (j+1) t d
    let b := rates x j t d
    2*a ≤ b+3 ∧ b ≤ 2*a+4 := by
  have c := rates_ok x (j+1) t d
  have f := rates_ok x j t d
  have g := positiveG j
  rw [twice,Int.mul_assoc] at c
  dsimp only
  constructor
  · apply Classical.byContradiction
    intro k
    have r := Int.mul_le_mul_of_nonneg_left
      (show rates x j t d+4 ≤ 2*rates x (j+1) t d by omega) (Int.le_of_lt g)
    rw [Int.mul_add,Int.mul_left_comm (scale j) 2] at r
    omega
  · apply Classical.byContradiction
    intro k
    have r := Int.mul_le_mul_of_nonneg_left
      (show 2*rates x (j+1) t d+5 ≤ rates x j t d by omega) (Int.le_of_lt g)
    rw [Int.mul_add,Int.mul_left_comm (scale j) 2] at r
    omega

theorem finer_yes (x : Input) (j k : Nat) :
    hit x (j+1) k → hit x j (2*k+8) :=
  transport (a:=2) (b:=1) (e:=4) (by decide) (by decide)
    (f:=rates x (j+1)) (g:=rates x j) (fun t d => by
      unfold closeBy;rw [Int.one_mul];exact (adjacent x j t d).2) (by omega) x

theorem lower_adj (x : Input) (j k : Nat)
    (low : ∀ i, hit x (j+1) i → k ≤ i) (i : Nat) (v : hit x j i) : 2*k-6 ≤ i := by
  by_cases h : k=0
  · omega
  apply Classical.byContradiction
  intro e
  have z : hit x (j+1) (k-1) := by
    apply transfer (r:=closeBy 1 2 3)
      (s:=fun a b => ∀ c d, 2*d ≤ c+3 → c ≤ a → d ≤ b) _ _ _ x 0 .nil v
    · intro c d a b r s h
      exact s c d (by unfold closeBy at r;omega) h
    · intro c d r l m a b
      unfold closeBy at r
      omega
    · intro t d;unfold closeBy;rw [Int.one_mul];exact (adjacent x j t d).1
  have := low _ z
  omega
end Compact.Engine
#print axioms Compact.Engine.adjacent
#print axioms Compact.Engine.lower_adj
