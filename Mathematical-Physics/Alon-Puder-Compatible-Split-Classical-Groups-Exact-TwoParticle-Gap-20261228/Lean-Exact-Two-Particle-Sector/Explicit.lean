import Two
open scoped BigOperators
namespace DMTwo
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (a : V → ℚ) (B : Finset V)

omit [Fintype V] [DecidableEq V] in
theorem total_pos (ha : ∀ i, 0 < a i) {i : V} (hi : i ∈ B) : 0 < total a B := by
  exact Finset.sum_pos (fun j _ => ha j) ⟨i,hi⟩

theorem transition_both (x y : V × V) (h1 : x.1 ∈ B) (h2 : x.2 ∈ B) :
    K a B x y = if y.1 ∈ B ∧ y.2 ∈ B then mass a y / (total a B * (total a B + 1)) else 0 := by
  simp [K, sig_eq, h1, h2, norm_both a B x h1 h2]

theorem transition_left (ha : ∀ i, 0 < a i) (x y : V × V) (h1 : x.1 ∈ B) (h2 : x.2 ∉ B) :
    K a B x y = if y.1 ∈ B ∧ y.2 = x.2 then a y.1 / total a B else 0 := by
  simp only [K, sig_eq, h1, h2, true_and, not_true_eq_false, false_and, false_or, not_false_eq_true, or_false, norm_left a B x h1 h2]
  split_ifs with h
  rcases h with ⟨hy,hy'⟩
  have hn : y.1 ≠ y.2 := fun he => h2 (hy' ▸ (he ▸ hy))
  have hn' : y.1 ≠ x.2 := hy' ▸ hn
  simp [mass, hn', hy']
  field_simp [ne_of_gt (ha x.2), ne_of_gt (total_pos a B ha h1)]
  rfl

theorem transition_right (ha : ∀ i, 0 < a i) (x y : V × V) (h1 : x.1 ∉ B) (h2 : x.2 ∈ B) :
    K a B x y = if y.1 = x.1 ∧ y.2 ∈ B then a y.2 / total a B else 0 := by
  simp only [K, sig_eq, h1, h2, true_and, not_true_eq_false, false_and, false_or, not_false_eq_true, or_false, norm_right a B x h1 h2]
  split_ifs with h
  rcases h with ⟨hy,hy'⟩
  have hn : y.1 ≠ y.2 := fun he => h1 (hy ▸ (he.symm ▸ hy'))
  have hn' : x.1 ≠ y.2 := hy ▸ hn
  simp [mass, hn', hy]
  field_simp [ne_of_gt (ha x.1), ne_of_gt (total_pos a B ha h2)]
  rfl

theorem transition_neither (ha : ∀ i, 0 < a i) (x y : V × V) (h1 : x.1 ∉ B) (h2 : x.2 ∉ B) :
    K a B x y = if y = x then 1 else 0 := by
  have he : sig B y = sig B x ↔ y = x := by
    rw [sig_eq]
    simp only [h1,h2,false_and,false_or,not_false_eq_true,true_and]
    exact Prod.ext_iff.symm
  simp only [K, he, norm_neither a B x h1 h2]
  split_ifs with h
  · subst y
    exact div_self (ne_of_gt (mass_pos a ha x))
  · rfl

theorem K_nonneg (ha : ∀ i, 0 < a i) (x y : V × V) : 0 ≤ K a B x y := by
  unfold K
  split_ifs
  · exact div_nonneg (le_of_lt (mass_pos a ha y)) (le_of_lt (norm_pos a B ha x))
  · exact le_rfl

theorem stationary_unnormalized (ha : ∀ i, 0 < a i) (y : V × V) : ∑ x, mass a x * K a B x y = mass a y := by
  simp_rw [balance a B]
  rw [← Finset.mul_sum, row_sum a B ha, mul_one]

-- Arbitrarily many weighted blocks: exact detailed balance of the generator.
variable {L : Type*} [Fintype L]
def rate (blocks : L → Finset V) (w : L → ℚ) (x y : V × V) : ℚ := ∑ b, w b * K a (blocks b) x y

theorem rate_balance (blocks : L → Finset V) (w : L → ℚ) (x y : V × V) :
    mass a x * rate a blocks w x y = mass a y * rate a blocks w y x := by
  simp only [rate, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [mul_left_comm, balance a (blocks b), mul_left_comm]

theorem rate_row (ha : ∀ i, 0 < a i) (blocks : L → Finset V) (w : L → ℚ) (x : V × V) :
    ∑ y, rate a blocks w x y = ∑ b, w b := by
  unfold rate
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, row_sum a _ ha, mul_one]
end DMTwo

#print axioms DMTwo.total_pos
#print axioms DMTwo.transition_both
#print axioms DMTwo.transition_left
#print axioms DMTwo.transition_right
#print axioms DMTwo.transition_neither
#print axioms DMTwo.K_nonneg
#print axioms DMTwo.stationary_unnormalized
#print axioms DMTwo.rate
#print axioms DMTwo.rate_balance
#print axioms DMTwo.rate_row
