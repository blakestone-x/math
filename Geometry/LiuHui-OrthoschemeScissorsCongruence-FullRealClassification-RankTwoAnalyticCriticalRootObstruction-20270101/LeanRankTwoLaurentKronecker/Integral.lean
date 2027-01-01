import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
import Mathlib.Tactic
noncomputable section
namespace Orthoscheme
open Polynomial
theorem integral_root_of_small_powers {K : Type*} [Field K] [CharZero K]
    {n : ℕ} {x : K} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → K) (m : ι → ℕ) (hm : ∀ i, m i < n)
    (ha : ∀ i, IsIntegral ℤ (a i)) (hx : x^n = ∑ i, a i * x^(m i)) : IsIntegral ℤ x := by
  let R := integralClosure ℤ K
  let ai : ι → R := fun i => ⟨a i, ha i⟩
  let p : R[X] := - ∑ i, Polynomial.C (ai i) * X^(m i)
  have hp : p.degree < n := by
    apply lt_of_le_of_lt (show p.degree ≤ (Finset.univ : Finset ι).sup (fun i => (Polynomial.C (ai i) * X^(m i)).degree) by
      dsimp [p]; rw [degree_neg]; exact degree_sum_le _ _)
    rw [Finset.sup_lt_iff (by exact WithBot.bot_lt_coe _)]
    intro i hi
    exact (degree_C_mul_X_pow_le _ _).trans_lt (by exact_mod_cast hm i)
  apply isIntegral_trans (A:=R) x
  refine ⟨X^n+p,monic_X_pow_add hp,?_⟩
  change aeval x (X^n+p) = 0
  simp only [p,map_add,map_pow,aeval_X,map_neg,map_sum,map_mul,aeval_C]
  change x^n + -(∑ i, a i * x^m i) = 0
  rw [hx,add_neg_cancel]
theorem integral_laurent_root {K : Type*} [Field K] [CharZero K] {x : K} (hx0 : x ≠ 0)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → K) (m : ι → ℤ) (M : ℕ)
    (hm : ∀ i, -(M:ℤ) ≤ m i ∧ m i < M)
    (ha : ∀ i, IsIntegral ℤ (a i))
    (hx : x^M = ∑ i, a i * x^(m i)) : IsIntegral ℤ x := by
  apply integral_root_of_small_powers a (fun i => (m i+M).toNat) (n:=M+M)
  · intro i
    have h := hm i
    omega
  · exact ha
  · calc
      x^(M+M) = (∑ i, a i * x^(m i))*x^M := by rw [pow_add]; nth_rw 1 [hx]
      _ = ∑ i, a i * x^((m i+M).toNat) := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro i hi
        have h : (0:ℤ) ≤ m i+M := by have := (hm i).1; omega
        rw [← zpow_natCast x ((m i+M).toNat),Int.toNat_of_nonneg h,zpow_add₀ hx0,zpow_natCast]
        ring
theorem root_phase_integral {K : Type*} [Field K] [CharZero K] {u : K}
    (h : ∃ n : ℕ, 0 < n ∧ u^n=1) : IsIntegral ℤ u ∧ IsIntegral ℤ u⁻¹ ∧ u ≠ 0 := by
  obtain ⟨n,hn,hu⟩ := h
  constructor
  · apply IsIntegral.of_pow hn; rw [hu]; exact isIntegral_one
  constructor
  · apply IsIntegral.of_pow hn; rw [inv_pow,hu,inv_one]; exact isIntegral_one
  · intro h0; rw [h0,zero_pow hn.ne'] at hu; exact zero_ne_one hu
end Orthoscheme

#print axioms Orthoscheme.integral_root_of_small_powers
#print axioms Orthoscheme.integral_laurent_root
#print axioms Orthoscheme.root_phase_integral
