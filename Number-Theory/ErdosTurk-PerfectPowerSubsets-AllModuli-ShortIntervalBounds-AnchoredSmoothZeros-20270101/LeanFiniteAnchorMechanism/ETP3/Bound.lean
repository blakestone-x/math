import ETP3.Power
import Mathlib.Analysis.SpecialFunctions.Log.Basic
open scoped BigOperators
namespace ETP3
noncomputable section
open Classical
theorem davenport_union_bound (r M : ℕ) (hM : 2≤M) (D : ℕ → ℕ)
    (hD : ∀ m ∈ Finset.Icc 2 M, (D m:ℝ) ≤ m*(1+r*Real.log m)) :
    (∑ m ∈ Finset.Icc 2 M, (D m-1) : ℕ) ≤ (M:ℝ)^2*(1+r*Real.log M) := by
  rw [Nat.cast_sum]
  have hMr : (0:ℝ) < M := by exact_mod_cast (show 0<M by omega)
  have hlog : 0 ≤ Real.log (M:ℝ) := Real.log_natCast_nonneg M
  have hC : 0 ≤ (M:ℝ)*(1+r*Real.log M) := by positivity
  calc
    _ ≤ ∑ m ∈ Finset.Icc 2 M, (M:ℝ)*(1+r*Real.log M) := by
      apply Finset.sum_le_sum
      intro m hm
      have hmem := Finset.mem_Icc.mp hm
      have hmR : (m:ℝ) ≤ M := by exact_mod_cast hmem.2
      have hmP : 0 < (m:ℝ) := by exact_mod_cast (show 0<m by omega)
      have hlogm := Real.log_le_log hmP hmR
      have hbound : (m:ℝ)*(1+r*Real.log m) ≤ M*(1+r*Real.log M) := by
        have hl := Real.log_natCast_nonneg m
        gcongr
      exact (by exact_mod_cast Nat.sub_le (D m) 1 : (↑(D m-1):ℝ) ≤ D m).trans ((hD m hm).trans hbound)
    _ = ((Finset.Icc 2 M).card:ℝ)*((M:ℝ)*(1+r*Real.log M)) := by simp
    _ ≤ _ := by
      have hc : (Finset.Icc 2 M).card ≤ M := by simp [Nat.card_Icc]
      have hcR : ((Finset.Icc 2 M).card:ℝ) ≤ M := by exact_mod_cast hc
      calc
        _ ≤ (M:ℝ)*((M:ℝ)*(1+r*Real.log M)) := mul_le_mul_of_nonneg_right hcR hC
        _ = _ := by ring
theorem simultaneous_explicit_bound {P S : Finset ℕ} {M : ℕ} (hM : 2≤M)
    (D : ℕ → ℕ)
    (hD : ∀ m ∈ Finset.Icc 2 M, DavenportBound (P → ZMod m) (D m))
    (hAGP : ∀ m ∈ Finset.Icc 2 M, (D m:ℝ) ≤ m*(1+P.card*Real.log m))
    (hS : ∀ i ∈ S, i≠0 ∧ Smooth P i ∧ ∀ m ∈ Finset.Icc 2 M, ¬IsPower m i) :
    (S.card:ℝ) ≤ ((commonAnchors (Finset.Icc 2 M) S (PowerAnchor S)).card:ℝ) +
      (M:ℝ)^2*(1+P.card*Real.log M) := by
  have hc := simultaneous_power_anchors D (fun m hm => by have := (Finset.mem_Icc.mp hm).1; omega) hD hS
  have hb := davenport_union_bound P.card M hM D hAGP
  have hcR : (S.card:ℝ) ≤ ((commonAnchors (Finset.Icc 2 M) S (PowerAnchor S)).card:ℝ) +
        ↑(∑ m ∈ Finset.Icc 2 M,(D m-1) : ℕ) := by exact_mod_cast hc
  linarith
end
end ETP3

#print axioms ETP3.davenport_union_bound
#print axioms ETP3.simultaneous_explicit_bound
