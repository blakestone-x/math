import Std

/-!
Discrete part of the shortest-cycle bound, including the unbounded linear
budgets. Each nonempty row is specified by its least and greatest column
and its number of occupied cells. Switching paths gives the overlap premise.
-/
namespace MemoryWalk

inductive Rows : Nat → Nat → Nat → Nat → Prop
  | single (lo hi c : Nat) (width : lo ≤ hi) (count : c + lo ≤ hi + 1) :
      Rows lo hi 1 c
  | prepend {lo hi c start last k total : Nat}
      (tail : Rows start last k total)
      (width : lo ≤ hi) (count : c + lo ≤ hi + 1)
      (overlap : hi ≤ start + 1) :
      Rows lo last (k+1) (c+total)

theorem telescope {lo hi k n : Nat} (rows : Rows lo hi k n) :
    n + lo + 1 ≤ hi + 2*k := by
  induction rows with
  | single => omega
  | prepend => omega

theorem cross_count {lo hi k n l j : Nat} (rows : Rows lo hi k n)
    (one : 1 ≤ lo) (last : hi ≤ j) (nrows : k ≤ l) (arms : l ≤ j) :
    2*n + 4 ≤ 3*(l+j) := by
  have := telescope rows
  omega

-- M total interior vertices, u outside, e extra terminal incidences,
-- p cross edges, D sum of interior degrees. H is the upper estimate
-- in thousandths from the two supporting lines in the half-flow proof.
def cost (M D e : Nat) := 500 + 75*e + 50*min e 2 + 50*M + 20*D

theorem large_margin (M u e p D : Nat) (hm : 3 ≤ M) (he : e ≤ u)
    (hp : 2*p+4 ≤ 3*M) (hd : D+2*e ≤ 2*M+2*p+6*u) :
    11 * cost M D e ≤ 1989 * (M+u+2) := by
  have rounded : 2*p+8 ≤ 4*M := by
    by_cases h : M = 3 <;> omega
  unfold cost
  omega

theorem small_margin (M u e D : Nat)
    (hm : M = 2 ∨ (M = 1 ∧ 2 ≤ u)) (he : e ≤ u)
    (hd : D ≤ M*(1+M+u)) :
    11 * cost M D e ≤ 1989 * (M+u+2) := by
  unfold cost
  rcases hm with rfl | ⟨rfl, _⟩ <;> omega

-- With a linear-in-x majorant (U + V*x)/12000 these are the four
-- strict comparisons at x = 0, 1/15, 1/3, 1, including all sizes.
def Knots (U V b : Nat) :=
    11*U < 24000*b ∧ 15*U + V < 36000*b ∧
    115*(3*U+V) < 37*36000*b ∧ U + V < 12000*b

theorem large_phase (M u e p D : Nat) (hm : 3 ≤ M) (he : e ≤ u)
    (hp : 2*p+4 ≤ 3*M) (hd : D+2*e ≤ 2*M+2*p+6*u) :
    Knots (12*cost M D e) (3000*M+16000) (M+u+2) := by
  have rounded : 2*p+8 ≤ 4*M := by
    by_cases h : M = 3 <;> omega
  unfold Knots cost
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

#print axioms cross_count
#print axioms large_margin
#print axioms small_margin
#print axioms large_phase

end MemoryWalk
