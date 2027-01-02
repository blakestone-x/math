import Assembly
import Images

/-! Exact labelled survivor count for every positive length and modulus F ≥ 3.
The two binomial sums use Pascal's triangle. The negative term is written with
a single division by 2 to avoid any rounding convention. -/
namespace Cyclic
open SurvivalCount
noncomputable section

theorem same_test (F a : Int) (l : List Int) :
    Strip.test F a l ↔ Assembly.negCut F a l := by
  induction l generalizing a with
  | nil => simp [Strip.test,Assembly.negCut]
  | cons b l ih => rw [Strip.test,Assembly.negCut,ih]

theorem odd_mod_even_length (n F : Nat) (hf : 3 ≤ F)
    (ho : F%2=1) (he : (n+1)%2=0) :
    Assembly.negative n F =
      (2^(n+1) - ((F:Int)+1)*Images.obstruction (F+1) (n+1)) / 2 := by
  have h := Strip.trace_eq_twice (n:=F+1) (k:=n+1) (by omega) (by omega) (by omega) he
  rw [Images.trace_binomial _ _ (by omega) (by omega) he] at h
  have ht : Strip.negativeTotal (F+1) (n+1) = Assembly.negative n F := by
    unfold Strip.negativeTotal Assembly.negative
    simp only [Nat.add_sub_cancel, Int.natCast_add, Int.natCast_one, Int.add_sub_cancel]
    apply total_congr
    intro l _
    rw [same_test]
  rw [ht,Int.natCast_add,Int.natCast_one] at h
  omega

def correction (k F : Nat) : Int :=
  if k%2 = 1 then 0
  else if F%2 = 0 then 2^(k-1)
  else (2^k - ((F:Int)+1)*Images.obstruction (F+1) k) / 2

/-- Count actual cyclic prefix-product tests on every nonconstant-positive
sign word, with rotations labelled. -/
theorem survivor_formula (k F : Nat) (hk : 1 ≤ k) (hf : 3 ≤ F) :
    Assembly.count k F = Positive.formula (k-1) F + correction k F := by
  cases k with
  | zero => omega
  | succ n =>
    rw [Assembly.split,correction,Nat.add_sub_cancel]
    congr 1
    split
    · exact Assembly.negative_odd _ _ (by omega)
    · split
      · exact Assembly.negative_even _ _ (by omega) (by omega)
      · exact odd_mod_even_length _ _ hf (by omega) (by omega)

theorem binary_count (k : Nat) (hk : 1 ≤ k) :
    Assembly.count k 3 =
      (2^(k-1) + (-1:Int)^k)/3 - bit ((k:Int)%3 = 0) +
        (if k%2 = 0 then 2^(k/2) else 0) :=
  exact_binary_count k hk

end
end Cyclic
