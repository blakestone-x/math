import Std

/-!
Counting lemmas for rectangular rook graphs. These are the natural-number
inequalities used to bound the cost of a failed sweep. They assume the
combinatorial counts in the paper. No graph operations are formalized.
-/

namespace RectangularArithmetic

private theorem rectangle {a b c d : Nat} (ab : a ≤ b) (cd : c ≤ d) :
    a * d + b * c ≤ a * c + b * d := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ab
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le cd
  simp only [Nat.add_mul, Nat.mul_add]
  omega

/-- With P < m, excluding a column with a hole and then paying for
one omission leaves too few holes to stall at side m - 1. -/
theorem smallerSquare {P m z inside : Nat} (hm : 3 ≤ m)
    (hz : z + 1 = 2 * P) (hp : P < m) (cost : m + inside ≤ z) :
    inside < m - 2 := by omega

/-- With P = m, a row in sorted position j + 1 cannot cause a
failure at sweep j. -/
theorem shiftedRow {j m : Nat} (lo : 1 ≤ j) (hi : j + 1 ≤ m) :
    2 * m ≤ (j + 1) * (m - j + 1) := by
  have bound := rectangle lo (show 1 ≤ m - j by omega)
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at *
  omega

/-- In the middle range at P = m the count is at least 3(m - 2). -/
theorem middleRow {j m : Nat} (lo : 3 ≤ j) (hi : j + 2 ≤ m) :
    3 * (m - 2) ≤ j * (m - j + 1) := by
  have bound := rectangle lo (show 3 ≤ m - j + 1 by omega)
  omega

/-- At P > m the last row cannot fail if P is at least m + 2. -/
theorem lastRow {P m : Nat} (hm : 4 ≤ m) (hp : m + 2 ≤ P) :
    2 * P ≤ m * (P - m + 1) := by
  have bound := rectangle hm (show 3 ≤ P - m + 1 by omega)
  omega

/-- Earlier rows at P > m cannot fail either, except possibly when
m = 4 and P = 5. The condition P + 2 ≤ j + m marks the sweeps without
an unrestricted start. -/
theorem earlierRow {j P m : Nat} (hm : 4 ≤ m) (hp : m + 1 ≤ P)
    (lo : P + 2 ≤ j + m) (hi : j + 1 ≤ m)
    (usual : 5 ≤ m ∨ m + 2 ≤ P) :
    2 * P ≤ j * (P - j + 1) := by
  let j₀ := P - m + 2
  have h₀ : j₀ ≤ j := by unfold j₀; omega
  have product : 2 * P ≤ j₀ * (m - 1) := by
    unfold j₀
    rw [Nat.add_mul]
    rcases usual with h | h
    · have := rectangle (show 1 ≤ P - m by omega) (show 4 ≤ m - 1 by omega)
      omega
    · have := rectangle (show 2 ≤ P - m by omega) (show 3 ≤ m - 1 by omega)
      omega
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le h₀
  have hb : m - 1 = (P - j + 1) + a := by unfold j₀ at ha; omega
  have hc : j₀ ≤ P - j + 1 := by unfold j₀; omega
  have mul := Nat.mul_le_mul_right a hc
  rw [Nat.mul_comm (P - j + 1) a] at mul
  have eq := congrArg (fun x => x * (P - j + 1)) ha
  change j * (P - j + 1) = (j₀ + a) * (P - j + 1) at eq
  rw [Nat.add_mul] at eq
  rw [hb, Nat.mul_add] at product
  omega

#print axioms smallerSquare
#print axioms shiftedRow
#print axioms middleRow
#print axioms lastRow
#print axioms earlierRow

end RectangularArithmetic
