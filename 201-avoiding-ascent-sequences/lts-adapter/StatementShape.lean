import CountingRecurrence

namespace A202062.LeftToSolve

-- Algebraic packaging only. The separate bridge from the upstream function
-- count to the local list count is an explicit hypothesis, not an axiom.
theorem shape_of_count_eq (c : Nat → Int)
    (heq : ∀ n, c n = (A202062.Counting.count n : Int)) :
    c 0 = 1 ∧ c 1 = 1 ∧ c 2 = 2 ∧ c 3 = 5 ∧ c 4 = 15 ∧
    ∀ n : Nat, let t : Int := n
      (2*t^2 + t) * c n +
      (6*t^2 + 45*t + 60) * c (n + 1) -
      (34*t^2 + 263*t + 480) * c (n + 2) +
      (44*t^2 + 421*t + 984) * c (n + 3) -
      (20*t^2 + 235*t + 684) * c (n + 4) +
      (2*t^2 + 31*t + 120) * c (n + 5) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [heq]; decide
  · rw [heq]; decide
  · rw [heq]; decide
  · rw [heq]; decide
  · rw [heq]; decide
  intro n
  simp only [heq]
  have H := A202062.CountingRecurrence.actual_counting_recurrence n
  unfold A202062.recurrence A202062.poly at H
  grind

#print axioms shape_of_count_eq
end A202062.LeftToSolve
