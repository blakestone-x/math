/-
A quantitative passage from a mean error to a pathwise error.
The grid and interpolation argument use no independence assumptions.
-/
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Filter MeasureTheory
open scoped ENNReal

namespace WeylRate

/-- Relative growth of consecutive integer powers for real bases at least one. -/
lemma grid_gap (k : ℕ) {n : ℝ} (hn : 1 ≤ n) :
    n * ((n + 1)^k - n^k) ≤ (3 : ℝ)^k * n^k := by
  have hn' : 0 ≤ n := by linarith
  induction k with
  | zero => simp
  | succ k ih =>
    have hg : (1 : ℝ) ≤ 3^k := one_le_pow₀ (by norm_num)
    have ha : n + 1 ≤ 2 * n := by linarith
    have hb : 0 ≤ (3 : ℝ)^k * n^k := by positivity
    calc
      _ = (n + 1) * (n * ((n + 1)^k - n^k)) + n^(k+1) := by ring
      _ ≤ (n + 1) * ((3 : ℝ)^k * n^k) + n^(k+1) := by gcongr
      _ ≤ 2 * n * ((3 : ℝ)^k * n^k) + 3^k * n^(k+1) := by
        exact add_le_add (mul_le_mul_of_nonneg_right ha hb)
          (le_mul_of_one_le_left (by positivity) hg)
      _ = _ := by ring

/-- The deterministic interval estimate with no continuity hypotheses. -/
lemma between_powers (F : ℝ → ℝ) (hF : MonotoneOn F (Set.Ici 1))
    {C n x : ℝ} (hC : 0 ≤ C) (hn : 1 ≤ n) (k : ℕ)
    (hl : n^k ≤ x) (hu : x ≤ (n + 1)^k)
    (lo : |F (n^k) / (n^k) - C| ≤ 1 / n)
    (hi : |F ((n + 1)^k) / ((n + 1)^k) - C| ≤ 1 / (n + 1)) :
    |F x / x - C| ≤ (1 + (3 : ℝ)^k * (C + 1)) / n := by
  have hn' : 0 < n := by linarith
  have hL : 1 ≤ n^k := one_le_pow₀ hn
  have hx : 0 < x := by linarith
  have hu' : 0 < (n+1)^k := by positivity
  have hL' : 0 < n^k := by positivity
  have hlo : F (n^k) ≤ F x := hF hL (hL.trans hl) hl
  have hhi : F x ≤ F ((n+1)^k) := hF (hL.trans hl) (hL.trans (hl.trans hu)) hu
  have hg : n * ((n + 1)^k - n^k) ≤ (3 : ℝ)^k * x :=
    (grid_gap k hn).trans (mul_le_mul_of_nonneg_left hl (by positivity))
  have hgC := mul_le_mul_of_nonneg_left hg hC
  have hdiff : (n+1)^k - n^k ≤ (3 : ℝ)^k * x :=
    (le_mul_of_one_le_left (sub_nonneg.mpr (hl.trans hu)) hn).trans hg
  have hlow := (abs_le.mp lo).1
  have hhigh := (abs_le.mp hi).2
  have hstep : 1 / (n+1) ≤ 1 / n :=
    one_div_le_one_div_of_le hn' (by linarith)
  replace hhigh := hhigh.trans hstep
  field_simp at hlow hhigh
  rw [abs_le]
  constructor
  · field_simp
    nlinarith only [hlow, hgC, hl, mul_le_mul_of_nonneg_left hlo hn'.le,
      mul_le_mul_of_nonneg_right hu (mul_nonneg hn'.le hC),
      show 0 ≤ (3 : ℝ)^k * x by positivity]
  · field_simp
    nlinarith only [hhigh, hgC, hdiff, hl, mul_le_mul_of_nonneg_left hhi hn'.le,
      mul_le_mul_of_nonneg_right hl (mul_nonneg hn'.le hC)]

/-- Passing from a grid to all large real arguments. The constant is explicit. -/
theorem interpolate (F : ℝ → ℝ) (hF : MonotoneOn F (Set.Ici 1))
    {C : ℝ} (hC : 0 ≤ C) {k : ℕ} (hk : 0 < k)
    (grid : ∀ᶠ j : ℕ in atTop,
      |F (((j : ℝ) + 2)^k) / (((j : ℝ) + 2)^k) - C| ≤ 1 / ((j : ℝ) + 2)) :
    ∀ᶠ x : ℝ in atTop,
      |F x / x - C| ≤ (2 * (1 + (3 : ℝ)^k * (C + 1))) * x ^ (-(k : ℝ)⁻¹) := by
  obtain ⟨J, hJ⟩ := eventually_atTop.1 grid
  filter_upwards [eventually_ge_atTop (((J : ℝ) + 2)^k)] with x hx
  have hx' : 0 < x := lt_of_lt_of_le (by positivity) hx
  let y := x ^ (k : ℝ)⁻¹
  have hy : 0 < y := by unfold y; positivity
  have hyk : y^k = x := Real.rpow_inv_natCast_pow hx'.le hk.ne'
  have hJy : (J : ℝ) + 2 ≤ y := by
    by_contra! h
    exact (not_lt_of_ge hx) (hyk ▸ pow_lt_pow_left₀ h hy.le hk.ne')
  let j := ⌊y⌋₊ - 2
  have hJfloor : J + 2 ≤ ⌊y⌋₊ := Nat.le_floor (by push_cast; exact hJy)
  have hj : J ≤ j := by unfold j; omega
  have hfloor : (⌊y⌋₊ : ℝ) = (j : ℝ) + 2 := by
    have : ⌊y⌋₊ = j + 2 := by unfold j; omega
    exact_mod_cast this
  have hlo := Nat.floor_le hy.le
  have hhi := Nat.lt_floor_add_one y
  rw [hfloor] at hlo hhi
  have hl : ((j : ℝ) + 2)^k ≤ x := by
    rw [← hyk]
    exact pow_le_pow_left₀ (by positivity) hlo k
  have hu : x ≤ ((j : ℝ) + 2 + 1)^k := by
    rw [← hyk]
    exact pow_le_pow_left₀ hy.le hhi.le k
  have hn : 1 ≤ (j : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) j]
  have hu' := hJ (j + 1) (hj.trans (Nat.le_succ _))
  rw [Nat.cast_add, Nat.cast_one, add_right_comm (j : ℝ) 1 2] at hu'
  refine (between_powers F hF hC hn k hl hu (hJ j hj) hu').trans ?_
  rw [Real.rpow_neg hx'.le]
  change _ ≤ (2 * (1 + (3 : ℝ)^k * (C + 1))) * y⁻¹
  have hh : y ≤ 2 * ((j : ℝ) + 2) := by linarith
  rw [← div_eq_mul_inv]
  apply (div_le_div_iff₀ (by positivity) hy).2
  calc
    _ ≤ (1 + (3 : ℝ)^k * (C + 1)) * (2 * ((j : ℝ) + 2)) :=
      mul_le_mul_of_nonneg_left hh (by positivity)
    _ = _ := by ring

/-- The summable majorant for grid exceptional probabilities. -/
lemma summable_majorant {M : ℝ} (hM : 0 ≤ M) :
    Summable (fun j : ℕ => M / ((j : ℝ) + 2)^2) := by
  apply summable_of_sum_range_le (c := M) (fun j => by positivity)
  intro m
  let b := fun j : ℕ => M / ((j : ℝ) + 1)
  calc
    _ ≤ ∑ j ∈ Finset.range m, (b j - b (j + 1)) := by
      apply Finset.sum_le_sum
      intro j _
      unfold b
      rw [Nat.cast_add, Nat.cast_one, add_assoc (j : ℝ) 1 1, one_add_one_eq_two]
      field_simp
      linarith
    _ = b 0 - b m := Finset.sum_range_sub' b m
    _ ≤ M := by
      have hb : b 0 = M := by simp [b]
      have hb' : 0 ≤ b m := by unfold b; positivity
      linarith

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- Only integrability of the scalar errors is needed. The random values at
    different parameters need not be independent or jointly measurable. -/
def MeanBound (μ : Measure Ω) (N : Ω → ℝ → ℝ) (C : Ω → ℝ) (d M : ℝ) : Prop :=
  ∀ x : ℝ, 1 ≤ x →
    Integrable (fun ω => |N ω x / x - C ω|) μ ∧
      (∫ ω, |N ω x / x - C ω| ∂μ) ≤ M * x ^ (-d)

/-- Markov's inequality at a grid point. -/
lemma grid_tail {N : Ω → ℝ → ℝ} {C : Ω → ℝ} {d M : ℝ}
    (hmean : MeanBound μ N C d M) (hM : 0 ≤ M)
    {k : ℕ} (hkd : 3 ≤ (k : ℝ) * d) {n : ℝ} (hn : 1 ≤ n) :
    μ.real {ω | 1 / n ≤ |N ω (n^k) / (n^k) - C ω|} ≤ M / n^2 := by
  have hn' : 0 < n := by linarith
  obtain ⟨hint, hintbound⟩ := hmean (n^k) (one_le_pow₀ hn)
  have hmark := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all μ (fun ω => abs_nonneg (N ω (n^k) / (n^k) - C ω))) hint (1 / n)
  have hrpow : (n^k) ^ (-d) ≤ (n^3)⁻¹ := by
    rw [← Real.rpow_natCast_mul hn'.le]
    have h3 : n ^ (-(3 : ℝ)) = (n^3)⁻¹ := by
      rw [Real.rpow_neg hn'.le]
      norm_cast
    rw [← h3]
    exact Real.rpow_le_rpow_of_exponent_le hn (by linarith)
  have h := hmark.trans (hintbound.trans (mul_le_mul_of_nonneg_left hrpow hM))
  field_simp at h ⊢
  exact h

variable [IsFiniteMeasure μ]

/-- First Borel--Cantelli provides one full-measure event for the entire grid. -/
theorem ae_grid {N : Ω → ℝ → ℝ} {C : Ω → ℝ} {d M : ℝ}
    (hmean : MeanBound μ N C d M) (hM : 0 ≤ M)
    {k : ℕ} (hkd : 3 ≤ (k : ℝ) * d) :
    ∀ᵐ ω ∂μ, ∀ᶠ j : ℕ in atTop,
      |N ω (((j : ℝ) + 2)^k) / (((j : ℝ) + 2)^k) - C ω| ≤ 1 / ((j : ℝ) + 2) := by
  let bad := fun j : ℕ =>
    {ω | 1 / ((j : ℝ) + 2) ≤ |N ω (((j : ℝ) + 2)^k) / (((j : ℝ) + 2)^k) - C ω|}
  have hsum : (∑' j, μ (bad j)) ≠ ∞ := by
    refine ne_top_of_le_ne_top (summable_majorant hM).tsum_ofReal_ne_top
      (tsum_le_tsum fun j => ?_)
    have h := grid_tail hmean hM hkd (n := (j : ℝ) + 2)
      (by linarith [Nat.cast_nonneg (α := ℝ) j])
    rw [← ofReal_measureReal (measure_ne_top μ (bad j))]
    exact ENNReal.ofReal_le_ofReal h
  filter_upwards [ae_eventually_notMem hsum] with ω hω
  filter_upwards [hω] with j hj
  exact (lt_of_not_ge hj).le

/-- Explicit deterministic exponent for a given power saving in expectation.
    Monotonicity is required on one full-measure event for all parameters. -/
theorem ae_power_saving {N : Ω → ℝ → ℝ} {C : Ω → ℝ} {d M : ℝ}
    (hmean : MeanBound μ N C d M) (hM : 0 ≤ M)
    (hmono : ∀ᵐ ω ∂μ, MonotoneOn (N ω) (Set.Ici 1)) (hC : ∀ᵐ ω ∂μ, 0 ≤ C ω)
    {k : ℕ} (hk : 0 < k) (hkd : 3 ≤ (k : ℝ) * d) :
    ∀ᵐ ω ∂μ, ∀ᶠ x : ℝ in atTop,
      |N ω x / x - C ω| ≤ (2 * (1 + (3 : ℝ)^k * (C ω + 1))) * x ^ (-(k : ℝ)⁻¹) := by
  filter_upwards [ae_grid hmean hM hkd, hmono, hC] with ω hω hF hCω
  exact interpolate (N ω) hF hCω hk hω

/-- A power saving in normalized mean absolute error yields a deterministic
    positive power saving almost surely, for all sufficiently large reals.
    The last bound is the unnormalized counting-function statement. -/
theorem mean_to_pathwise (N : Ω → ℝ → ℝ) (C : Ω → ℝ)
    (hmono : ∀ᵐ ω ∂μ, MonotoneOn (N ω) (Set.Ici 1))
    (hC : ∀ᵐ ω ∂μ, 0 ≤ C ω)
    (hmean : ∃ d M : ℝ, 0 < d ∧ 0 ≤ M ∧ MeanBound μ N C d M) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᵐ ω ∂μ, ∃ K : ℝ, 0 < K ∧ ∀ᶠ x : ℝ in atTop,
      |N ω x / x - C ω| ≤ K * x ^ (-δ) ∧
      |N ω x - x * C ω| ≤ K * x ^ (1 - δ) := by
  obtain ⟨d, M, hd, hM, hmean'⟩ := hmean
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / d)
  have hk' : 0 < k := by
    exact Nat.cast_pos (α := ℝ) |>.mp (lt_trans (by positivity) hk)
  have hkd : 3 ≤ (k : ℝ) * d := ((div_lt_iff₀ hd).mp hk).le
  refine ⟨(k : ℝ)⁻¹, by positivity, ?_⟩
  filter_upwards [ae_power_saving hmean' hM hmono hC hk' hkd, hC] with ω hω hCω
  let K := 2 * (1 + (3 : ℝ)^k * (C ω + 1))
  refine ⟨K, by unfold K; positivity, ?_⟩
  filter_upwards [hω, eventually_gt_atTop (0 : ℝ)] with x hx hx'
  refine ⟨hx, ?_⟩
  calc
    _ = |x * (N ω x / x - C ω)| := by rw [mul_sub, mul_div_cancel₀ _ hx'.ne']
    _ = x * |N ω x / x - C ω| := by rw [abs_mul, abs_of_pos hx']
    _ ≤ x * (K * x ^ (-(k : ℝ)⁻¹)) := mul_le_mul_of_nonneg_left hx hx'.le
    _ = K * x ^ (1 - (k : ℝ)⁻¹) := by
      rw [sub_eq_add_neg, Real.rpow_add hx', Real.rpow_one]
      ring

/-- The mean estimate may be assumed just for large real parameters. This
    version uses a deterministic rescaling before applying the grid theorem. -/
theorem eventual_mean_to_pathwise (N : Ω → ℝ → ℝ) (C : Ω → ℝ)
    (hmono : ∀ᵐ ω ∂μ, MonotoneOn (N ω) (Set.Ici 1))
    (hC : ∀ᵐ ω ∂μ, 0 ≤ C ω)
    (hmean : ∃ d M : ℝ, 0 < d ∧ 0 ≤ M ∧ ∀ᶠ x : ℝ in atTop,
      Integrable (fun ω => |N ω x / x - C ω|) μ ∧
        (∫ ω, |N ω x / x - C ω| ∂μ) ≤ M * x ^ (-d)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᵐ ω ∂μ, ∃ K : ℝ, 0 < K ∧ ∀ᶠ x : ℝ in atTop,
      |N ω x / x - C ω| ≤ K * x ^ (-δ) ∧
      |N ω x - x * C ω| ≤ K * x ^ (1 - δ) := by
  obtain ⟨d, M, hd, hM, hm⟩ := hmean
  obtain ⟨T, hT⟩ := eventually_atTop.1 (hm.and (eventually_ge_atTop (1 : ℝ)))
  have hT1 : 1 ≤ T := (hT T le_rfl).2
  have hT0 : 0 < T := by linarith
  let G := fun (ω : Ω) (x : ℝ) => N ω (T * x) / T
  have hmonoG : ∀ᵐ ω ∂μ, MonotoneOn (G ω) (Set.Ici 1) := by
    filter_upwards [hmono] with ω hω
    intro x hx y hy hxy
    exact div_le_div_of_nonneg_right
      (hω (one_le_mul_of_one_le_of_one_le hT1 hx) (one_le_mul_of_one_le_of_one_le hT1 hy)
        (mul_le_mul_of_nonneg_left hxy hT0.le)) hT0.le
  have hmG : MeanBound μ G C d (M * T ^ (-d)) := by
    intro x hx
    have h := (hT (T * x) (le_mul_of_one_le_right hT0.le hx)).1
    rw [Real.mul_rpow hT0.le (le_trans zero_le_one hx), ← mul_assoc] at h
    simpa only [G, div_div] using h
  obtain ⟨δ, hδ, hout⟩ := mean_to_pathwise G C hmonoG hC
    ⟨d, M * T ^ (-d), hd, by positivity, hmG⟩
  refine ⟨δ, hδ, ?_⟩
  filter_upwards [hout] with ω hω
  obtain ⟨K, hK, hω⟩ := hω
  obtain ⟨a, ha⟩ := eventually_atTop.1 hω
  let B := K / T ^ (-δ)
  refine ⟨B, by unfold B; positivity, ?_⟩
  filter_upwards [eventually_ge_atTop (a * T), eventually_gt_atTop (0 : ℝ)] with x hx hx'
  have hb := (ha (x / T) ((le_div_iff₀ hT0).mpr hx)).1
  unfold G at hb
  rw [mul_div_cancel₀ _ hT0.ne', div_div, mul_div_cancel₀ _ hT0.ne',
    Real.div_rpow hx'.le hT0.le, ← mul_div_assoc, mul_comm K, mul_div_assoc] at hb
  have hs : |N ω x / x - C ω| ≤ B * x ^ (-δ) := by
    rw [mul_comm B]
    exact hb
  refine ⟨hs, ?_⟩
  calc
    _ = |x * (N ω x / x - C ω)| := by rw [mul_sub, mul_div_cancel₀ _ hx'.ne']
    _ = x * |N ω x / x - C ω| := by rw [abs_mul, abs_of_pos hx']
    _ ≤ x * (B * x ^ (-δ)) := mul_le_mul_of_nonneg_left hs hx'.le
    _ = B * x ^ (1 - δ) := by
      rw [sub_eq_add_neg, Real.rpow_add hx', Real.rpow_one]
      ring

#print axioms grid_gap
#print axioms between_powers
#print axioms interpolate
#print axioms summable_majorant
#print axioms grid_tail
#print axioms ae_grid
#print axioms ae_power_saving
#print axioms mean_to_pathwise
#print axioms eventual_mean_to_pathwise

end WeylRate
