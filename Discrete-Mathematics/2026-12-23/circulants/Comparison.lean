import Mixed
import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-! Consequences for all sufficiently large degrees. No limit existence assumption. -/
namespace Cubic

theorem comparison : (255 : ℝ) / 4096 < 171 / 2744 := by norm_num

theorem asymptotic (ε : ℝ) (hε : 0 < ε) :
    ∃ D₀ : ℕ, ∀ D : ℕ, D₀ ≤ D →
      ∃ n : ℕ, Exact n D ∧ ((171 : ℝ) / 2744 - ε) * (D : ℝ)^3 ≤ n := by
  obtain ⟨m,hm⟩ := exists_nat_gt ((3*1200000000000000000000000 : ℝ) / ε)
  refine ⟨max 3000000000000000000000000 m, ?_⟩
  intro D hD
  obtain ⟨hd,hm'⟩ := max_le_iff.mp hD
  obtain ⟨n,h,hx⟩ := Mixed.all_degrees D hd
  refine ⟨n,hx,?_⟩
  have hh : (171 : ℝ)*((D : ℝ)-1200000000000000000000000)^3 ≤ 2744*(n : ℝ) := by
    have h' : (171 : ℝ)*((↑(D-1200000000000000000000000) : ℝ))^3 ≤ 2744*(n : ℝ) := by
      exact_mod_cast h
    rw [Nat.cast_sub (show 1200000000000000000000000 ≤ D by omega)] at h'
    norm_num at h'
    exact h'
  have hd' : (1200000000000000000000000 : ℝ) ≤ D := by exact_mod_cast (show 1200000000000000000000000 ≤ D by omega)
  have ep : (3*1200000000000000000000000 : ℝ) ≤ (D : ℝ)*ε :=
    (div_le_iff₀ hε).mp (hm.le.trans (Nat.cast_le.mpr hm'))
  have hcube : (D : ℝ)^3 - ((D : ℝ)-1200000000000000000000000)^3 ≤ 3*1200000000000000000000000*(D : ℝ)^2 := by
    linarith
  have hmul := mul_le_mul_of_nonneg_right ep (sq_nonneg (D : ℝ))
  have pos : 0 ≤ ε * (D : ℝ)^3 := by positivity
  linarith

theorem improvement (D : ℕ) (hd : 4800000000000000000000000000 ≤ D) :
    ∃ n : ℕ, Exact n D ∧ 255 * D^3 < 4096 * n := by
  obtain ⟨n,h,hx⟩ := Mixed.all_degrees D (by omega)
  refine ⟨n,hx,?_⟩
  have h₀ : 3999*D ≤ 4000*(D-1200000000000000000000000) := by omega
  have h₁ := Nat.pow_le_pow_left h₀ 3
  rw [mul_pow, mul_pow] at h₁
  have hp : 0 < D^3 := pow_pos (by omega) _
  omega

#print axioms comparison
#print axioms asymptotic
#print axioms improvement
end Cubic
