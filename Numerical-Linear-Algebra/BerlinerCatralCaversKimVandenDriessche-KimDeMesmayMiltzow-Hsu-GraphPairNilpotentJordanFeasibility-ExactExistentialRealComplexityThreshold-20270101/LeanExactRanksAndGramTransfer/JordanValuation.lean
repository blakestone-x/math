import JordanIncidence
open Matrix
open scoped BigOperators

namespace JordanPair
open PowerSeries
variable {ι : Type*} [Fintype ι]
theorem square_sum_factor (s : ℕ) (f : ι→PowerSeries ℝ)
    (hf : ∀ i, (X : PowerSeries ℝ)^s ∣ f i)
    (h0 : ∃ i, coeff s (f i)≠0) :
    ∃ g : PowerSeries ℝ, (∑ i, f i ^2)=X^(2*s)*g ∧ 0 < coeff 0 g := by
  classical
  choose h hh using hf
  refine ⟨∑ i, h i ^2,?_ ,?_⟩
  · rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [hh i,mul_pow,← pow_mul,Nat.mul_comm s 2]
  · have hc : ∀ i, coeff s (f i)=coeff 0 (h i) := by
      intro i
      rw [hh i]
      simpa only [zero_add] using (coeff_X_pow_mul (h i) s 0)
    obtain ⟨i,hi⟩ := h0
    have hi' : coeff 0 (h i)≠0 := hc i ▸ hi
    simp only [coeff_zero_eq_constantCoeff_apply,map_sum,map_pow]
    apply Finset.sum_pos'
    · intro j _; exact sq_nonneg _
    · exact ⟨i,Finset.mem_univ _,sq_pos_of_ne_zero (by simpa only [coeff_zero_eq_constantCoeff_apply] using hi')⟩
theorem cross_sum_divisible (s : ℕ) (f g : ι→PowerSeries ℝ)
    (hf : ∀ i, (X : PowerSeries ℝ)^s ∣ f i) (hg : ∀ i, (X : PowerSeries ℝ)^s ∣ g i) :
    (X : PowerSeries ℝ)^(2*s) ∣ ∑ i, f i*g i := by
  classical
  choose a ha using hf
  choose b hb using hg
  refine ⟨∑ i, a i*b i,?_⟩
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [ha i,hb i]
  calc
    _ = (X^s*X^s)*(a i*b i) := by ring
    _ = _ := by rw [← pow_add,two_mul]
theorem square_sum_exact_order (s : ℕ) (f : ι→PowerSeries ℝ)
    (hf : ∀ i, (X : PowerSeries ℝ)^s ∣ f i) (h0 : ∃ i, coeff s (f i)≠0) :
    (X : PowerSeries ℝ)^(2*s) ∣ (∑ i, f i^2) ∧
      ¬ (X : PowerSeries ℝ)^(2*s+1) ∣ (∑ i, f i^2) := by
  obtain ⟨g,hg,hp⟩ := square_sum_factor s f hf h0
  refine ⟨⟨g,hg⟩,?_⟩
  intro h
  have hzero := X_pow_dvd_iff.mp h (2*s) (by omega)
  rw [hg] at hzero
  have he := coeff_X_pow_mul g (2*s) 0
  simp only [zero_add] at he
  rw [he] at hzero
  exact (ne_of_gt hp) hzero
end JordanPair

#print axioms JordanPair.square_sum_factor
#print axioms JordanPair.cross_sum_divisible
#print axioms JordanPair.square_sum_exact_order
