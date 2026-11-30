import OMAStatements.S_mse_3754342
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecificLimits.Basic

open Filter OMA.S_mse_3754342

namespace DecimalIteration

private theorem pow_ten (n : ℕ) : ∃ k : ℕ, 10 ^ n = 9*k + 1 := by
  induction n with
  | zero => exact ⟨0, by decide⟩
  | succ n ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨10*k+1, by rw [pow_succ, hk]; ring⟩

private theorem digit_nine (n : ℕ) :
    decimalDigit (16 / (18 - 1 / (10 : ℝ)^n)) (n+1) = 9 := by
  obtain ⟨k, hk⟩ := pow_ten n
  have ht : (10 : ℝ)^n = 9 * (k : ℝ) + 1 := by exact_mod_cast hk
  let K : ℤ := 80*(k : ℤ)+9
  have hk₀ : (0:ℝ) ≤ k := Nat.cast_nonneg k
  have h1 : 0 < 9*(k:ℝ)+1 := by linarith
  have h2 : 0 < 18 * (9*(k:ℝ)+1)-1 := by linarith
  have hfrac : 16 / (18 - 1 / (10 : ℝ)^n) * 10 ^ (n + 1) =
      160 * (9 * (k : ℝ) + 1)^2 / (18 * (9 * (k : ℝ) + 1) - 1) := by
    rw [pow_succ, ht]
    field_simp
    ring
  have hf : ⌊16 / (18 - 1 / (10:ℝ)^n) * 10^(n+1)⌋ = K := by
    rw [hfrac, Int.floor_eq_iff]
    dsimp [K]
    push_cast
    constructor
    · apply (le_div_iff₀ h2).mpr
      nlinarith
    · apply (div_lt_iff₀ h2).mpr
      nlinarith
  unfold decimalDigit
  rw [hf]
  dsimp [K]
  omega

theorem denominator_closed (n : ℕ) : denominator 16 17 n = 18 - 1 / (10:ℝ)^n := by
  induction n with
  | zero => norm_num [denominator]
  | succ n ih =>
    rw [denominator, ih]
    norm_num only [Nat.cast_ofNat]
    rw [digit_nine]
    push_cast
    rw [pow_succ]
    field_simp
    ring

theorem rational_limit : Tendsto (quotient 16 17) atTop (nhds (8/9 : ℝ)) := by
  have h₀ : Tendsto (fun n : ℕ => (1/(10:ℝ))^n) atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have h₁ : Tendsto (denominator 16 17) atTop (nhds 18) := by
    simpa only [funext denominator_closed, div_pow, one_pow, sub_zero] using
      (tendsto_const_nhds (x := (18 : ℝ))).sub h₀
  have h₂ := (tendsto_const_nhds (x := (16 : ℝ))).div h₁ (by norm_num)
  change Tendsto (fun n => 16 / denominator 16 17 n) atTop (nhds (8 / 9 : ℝ))
  convert h₂ using 1
  · rfl
  · norm_num

end DecimalIteration
