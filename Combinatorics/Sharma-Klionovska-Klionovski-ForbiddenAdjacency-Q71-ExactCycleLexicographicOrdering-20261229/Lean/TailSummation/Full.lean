import Mathlib.Tactic
open scoped BigOperators
namespace TailSummationFormal
def increment (u : Nat → ℝ) : Nat → ℝ
 | 0 => u 0
 | n+1 => u (n+1) - u n
theorem increments_sum (u : Nat → ℝ) (i : Nat) :
  ∑ j ∈ Finset.range (i+1), increment u j = u i := by
  induction i with
  | zero => simp [increment]
  | succ i ih => rw [Finset.sum_range_succ, ih]; simp [increment]
theorem increments_nonneg (u : Nat → ℝ) (hu : Monotone u) (hz : 0 ≤ u 0) (j : Nat) :
  0 ≤ increment u j := by
  cases j with
  | zero => exact hz
  | succ j => exact sub_nonneg.mpr (hu (Nat.le_succ j))
def tail (d : Nat → ℝ) (n j : Nat) : ℝ :=
  ∑ i ∈ Finset.range n, if j ≤ i then d i else 0
theorem exact_summation (d u : Nat → ℝ) (n : Nat) :
  (∑ i ∈ Finset.range n, d i * u i) =
  ∑ j ∈ Finset.range n, tail d n j * increment u j := by
  unfold tail
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  have hin := Finset.mem_range.mp hi
  rw [← increments_sum u i, Finset.mul_sum]
  rw [← Finset.sum_subset (Finset.range_mono (show i+1 ≤ n by omega))]
  · apply Finset.sum_congr rfl
    intro j hj
    have h : j ≤ i := by
      have hh := Finset.mem_range.mp hj
      omega
    simp [h]
  · intro j hj hj'
    have h : ¬ j ≤ i := by
      intro h
      exact hj' (Finset.mem_range.mpr (by omega))
    simp [h]
theorem tail_positivity (d u : Nat → ℝ) (n : Nat) (hn : 0 < n)
    (hu : Monotone u) (hz : 0 ≤ u 0) (ht : ∀ j < n, 0 < tail d n j)
    (hw : 0 < u (n-1)) :
    0 < ∑ i ∈ Finset.range n, d i * u i := by
  rw [exact_summation]
  have hi : ∀ j : Nat, 0 ≤ increment u j := increments_nonneg u hu hz
  have he : ∑ j ∈ Finset.range n, increment u j = u (n-1) := by
    have hnn : n-1+1=n := by omega
    simpa only [hnn] using increments_sum u (n-1)
  have hex : ∃ j ∈ Finset.range n, 0 < increment u j := by
    by_contra! hh
    have hle := Finset.sum_nonpos hh
    linarith
  obtain ⟨j,hj,hpos⟩ := hex
  apply Finset.sum_pos' (fun i hi' => mul_nonneg (ht i (Finset.mem_range.mp hi')).le (hi i))
  exact ⟨j,hj,mul_pos (ht j (Finset.mem_range.mp hj)) hpos⟩
noncomputable def factorialRatio (a i : Nat) : ℝ := ((a+i).factorial : ℝ) / (i.factorial : ℝ)
theorem ratio_nonneg (a i : Nat) : 0 ≤ factorialRatio a i := by unfold factorialRatio; positivity
theorem ratio_monotone (a : Nat) : Monotone (factorialRatio a) := by
  apply monotone_nat_of_le_succ
  intro i
  unfold factorialRatio
  have hi : (0:ℝ) < ↑i.factorial := by exact_mod_cast Nat.factorial_pos i
  have haj : (0:ℝ) < ↑(a+i).factorial := by exact_mod_cast Nat.factorial_pos (a+i)
  rw [div_le_div_iff₀ hi (by exact_mod_cast Nat.factorial_pos (i+1))]
  rw [show a+(i+1) = (a+i)+1 by omega, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  have hn : (0:ℝ) ≤ a := by positivity
  nlinarith [mul_nonneg (mul_nonneg haj.le hi.le) hn]
noncomputable def weightRatio (a r i : Nat) : ℝ :=
 if r ≤ a+i then factorialRatio a i * ((a+i-1).choose (r-1) : ℝ) else 0
theorem weight_nonneg (a r i : Nat) : 0 ≤ weightRatio a r i := by
 unfold weightRatio
 split
 · exact mul_nonneg (ratio_nonneg a i) (by positivity)
 · exact le_rfl
theorem weight_monotone (a r : Nat) : Monotone (weightRatio a r) := by
 apply monotone_nat_of_le_succ
 intro i
 by_cases h : r ≤ a+i
 · have hh : r ≤ a+(i+1) := by omega
   simp only [weightRatio, if_pos h, if_pos hh]
   apply mul_le_mul (ratio_monotone a (Nat.le_succ i))
      (show ((a+i-1).choose (r-1) : ℝ) ≤ ((a+(i+1)-1).choose (r-1) : ℝ) by
        exact_mod_cast Nat.choose_le_choose (r-1) (show a+i-1 ≤ a+(i+1)-1 by omega))
      (by positivity) (ratio_nonneg a (i+1))
 · simp only [weightRatio, if_neg h]
   exact weight_nonneg a r (i+1)
theorem weight_pos (a r i : Nat) (hr : 0 < r) (h : r ≤ a+i) :
 0 < weightRatio a r i := by
 simp only [weightRatio, if_pos h]
 apply mul_pos
 · unfold factorialRatio
   exact div_pos (by exact_mod_cast Nat.factorial_pos (a+i)) (by exact_mod_cast Nat.factorial_pos i)
 · exact_mod_cast Nat.choose_pos (show r-1 ≤ a+i-1 by omega)
theorem all_offsets_positive (d : Nat → ℝ) (n a r : Nat) (hn : 0 < n) (hr : 0 < r)
    (ht : ∀ j<n, 0 < tail d n j) (hw : r ≤ a+(n-1)) :
  0 < ∑ i ∈ Finset.range n, d i * weightRatio a r i :=
 tail_positivity d (weightRatio a r) n hn (weight_monotone a r)
   (weight_nonneg a r 0) ht (weight_pos a r (n-1) hr hw)
end TailSummationFormal
#print axioms TailSummationFormal.increments_sum
#print axioms TailSummationFormal.increments_nonneg
#print axioms TailSummationFormal.exact_summation
#print axioms TailSummationFormal.tail_positivity
#print axioms TailSummationFormal.ratio_nonneg
#print axioms TailSummationFormal.ratio_monotone
#print axioms TailSummationFormal.weight_nonneg
#print axioms TailSummationFormal.weight_monotone
#print axioms TailSummationFormal.weight_pos
#print axioms TailSummationFormal.all_offsets_positive
