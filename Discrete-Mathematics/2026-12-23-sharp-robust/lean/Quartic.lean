import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! The obstruction to using both a jump and its negative.
The fifth powers leave the leading coefficient independent of
the two horizontal carries and of the vertical target. -/
namespace Sharp
open Polynomial
set_option maxHeartbeats 1400000
variable {F : Type} [Field F]

noncomputable def poly (a b u v t : F) : F[X] :=
  C (15*a*b*(a+b))*X^4 +
  (C (-20*a^3*b+20*a*b^3+2*a*v-2*b*u)*X^3 +
  (C (10*a^4*b-10*a^3*b^2-10*a^2*b^3-a^2*v+10*a*b^4+4*a*b*u+4*a*b*v-b^2*u)*X^2 +
  (C (-2*a^5*b+5*a^4*b^2-5*a^2*b^4-2*a^2*b*u-2*a^2*b*v+2*a*b^5+
    2*a*b^2*u+2*a*b^2*v-2*a*t+2*b*t)*X +
  C (-a^5*b^2-a^2*b^5-a^2*b^2*u-a^2*b^2*v+a^2*t+b^2*t))))

theorem degree_four (a b u v t : F) (h : 15*a*b*(a+b) ≠ 0) :
    (poly a b u v t).natDegree = 4 := by
  have k (x : F) (j : ℕ) : (C x*X^j).natDegree ≤ j := by
    exact (natDegree_mul_le).trans (by simp)
  have g (x y z w : F) :
      (C x*X^3+(C y*X^2+(C z*X+C w))).natDegree ≤ 3 := by
    apply natDegree_add_le_of_degree_le (k _ _)
    apply natDegree_add_le_of_degree_le ((k _ _).trans (by decide))
    apply natDegree_add_le_of_degree_le
    · simpa only [pow_one] using (k z 1).trans (show 1≤3 by decide)
    · simp
  unfold poly
  rw [natDegree_add_eq_left_of_natDegree_lt, natDegree_C_mul h,natDegree_X_pow]
  rw [natDegree_C_mul h,natDegree_X_pow]
  exact Nat.lt_succ_of_le (g _ _ _ _)

theorem eliminates {a b u v t x y : F}
    (e : x^2*y+x^5 + ((a-x)^2*(u-y)+(a-x)^5) = t)
    (f : -(x^2*y+x^5) + ((b+x)^2*(v+y)+(b+x)^5) = t) :
    (poly a b u v t).IsRoot x := by
  have h : t-x^5-(a-x)^5-(a-x)^2*u = (2*a*x-a^2)*y := by rw [← e];ring
  have j : t+x^5-(b+x)^5-(b+x)^2*v = (2*b*x+b^2)*y := by rw [← f];ring
  unfold IsRoot poly
  simp only [eval_add,eval_mul,eval_C,eval_pow,eval_X]
  calc
    _ = (2*b*x+b^2)*(t-x^5-(a-x)^5-(a-x)^2*u) -
        (2*a*x-a^2)*(t+x^5-(b+x)^5-(b+x)^2*v) := by ring
    _ = 0 := by rw [h,j];ring

theorem root_card (a b u v t : F) [DecidableEq F] :
    (poly a b u v t).roots.toFinset.card ≤ 4 := by
  by_cases h : 15*a*b*(a+b) = 0
  · unfold poly
    rw [h,map_zero,zero_mul,zero_add]
    apply (Multiset.toFinset_card_le _).trans
    apply (card_roots' _).trans
    have k (x : F) (j : ℕ) : (C x*X^j).natDegree ≤ j := by
      exact (natDegree_mul_le).trans (by simp)
    apply natDegree_add_le_of_degree_le ((k _ _).trans (by decide))
    apply natDegree_add_le_of_degree_le ((k _ _).trans (by decide))
    apply natDegree_add_le_of_degree_le
    · exact natDegree_mul_le.trans (by rw [natDegree_C,natDegree_X];decide)
    · rw [natDegree_C];decide
  exact (Multiset.toFinset_card_le _).trans ((card_roots' _).trans_eq (degree_four _ _ _ _ _ h))

#print axioms eliminates
end Sharp
