import Std

/- Arithmetic for the restricted two-diamond obstruction.
   The path interpretation is on paper. The final arithmetic is in Eliminate.lean. -/
namespace TwoDiamond

theorem restrictedBudget
    (A B D E P Q R T U V w x y : Int)
    (center : A = 2 * B + w - 1)
    (hubs : D = 2 * E + 2 * A + R - B + U)
    (twins : P = 2 * Q + 2 * D + T - E + V - 2)
    (ports : x + y = 2 * P - Q) (cap : x + y ≤ 15) :
    3*Q + 6*E + 12*B + 4*R + 2*T + 8*w + 4*U + 2*V = x + y + 12 ∧
    3*Q + 6*E + 12*B + 4*R + 2*T + 8*w + 4*U + 2*V ≤ 27 := by
  omega

theorem restrictedTraversal (L c s D : Int) (hlen : 0 < L)
    (spent : 3*(c*L-1) ≤ D) (cap : D = s*L-6) : 3*c < s := by
  by_cases h : 3*c < s
  · exact h
  have cmp := Int.mul_le_mul_of_nonneg_right (show s ≤ 3*c by omega) (show 0 ≤ L by omega)
  rw [Int.mul_assoc] at cmp
  omega

theorem minimalPositiveResidue (m n : Int) (hm : 1 ≤ m ∧ m ≤ 3)
    (hn : 0 < n) (congr : n % 3 = m % 3) : m ≤ n := by omega

theorem endpointWeight (k C N m spent : Int)
    (positive : 0 < k ∧ 0 < C ∧ 0 < N ∧ 1 ≤ m ∧ m ≤ 3)
    (dyadic : 2*k ≤ C ∨ ∃ n : Int, 0 < n ∧ N*k = n*C ∧ n % 3 = m % 3)
    (mod3 : m = 3 → 3 ≤ N)
    (ordinary : N*k ≤ spent)
    (inward : 3*(C-k) + N*k ≤ spent) : m*C ≤ spent := by
  rcases dyadic with small | ⟨n, hn, hscale, hmod⟩
  · have low := Int.mul_le_mul_of_nonneg_right (show 1 ≤ N by omega) (show 0 ≤ k by omega)
    by_cases three : m = 3
    · have strong := Int.mul_le_mul_of_nonneg_right (mod3 three) (show 0 ≤ k by omega)
      rw [three]
      omega
    · have cap := Int.mul_le_mul_of_nonneg_right (show m ≤ 2 by omega) (show 0 ≤ C by omega)
      omega
  · have cmp := minimalPositiveResidue m n (by omega) hn hmod
    have high := Int.mul_le_mul_of_nonneg_right cmp (show 0 ≤ C by omega)
    omega

#print axioms restrictedBudget
#print axioms restrictedTraversal
#print axioms minimalPositiveResidue
#print axioms endpointWeight

end TwoDiamond
