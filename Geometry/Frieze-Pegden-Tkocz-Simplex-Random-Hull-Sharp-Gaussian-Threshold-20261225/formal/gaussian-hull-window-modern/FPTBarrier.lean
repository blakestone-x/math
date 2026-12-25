module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum
public import Mathlib.MeasureTheory.Integral.Lebesgue.Add
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

open Finset
open scoped BigOperators

namespace FPT

noncomputable def barrier {m : ℕ} (x : Fin m → ℝ) : ℝ :=
  -∑ i, Real.log ((m : ℝ) * x i)

noncomputable def tiltedRate {m : ℕ} (b : Fin m → ℝ) (t : ℝ) (i : Fin m) : ℝ :=
  1 - t * b i

theorem weighted_rate_sum {m : ℕ} (x b : Fin m → ℝ) (t : ℝ)
    (hxsum : ∑ i, x i = 1) (hbx : ∑ i, b i * x i = 0) :
    ∑ i, tiltedRate b t i * ((m : ℝ) * x i) = (m : ℝ) := by
  unfold tiltedRate
  calc
    (∑ i, (1 - t * b i) * ((m : ℝ) * x i)) =
        ∑ i, ((m : ℝ) * x i - ((m : ℝ) * t) * (b i * x i)) := by
          apply Finset.sum_congr rfl
          intro i hi
          ring
    _ = _ := by rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hxsum, hbx]; ring

/-- The key uniform exponential-tilt normalization in the lower depth bound. -/
theorem tilt_log_normalization {m : ℕ} (hm : 0 < m) (x b : Fin m → ℝ) (t : ℝ)
    (hx : ∀ i, 0 < x i) (hxsum : ∑ i, x i = 1)
    (hbx : ∑ i, b i * x i = 0) (hrate : ∀ i, 0 < tiltedRate b t i) :
    (∑ i, Real.log (tiltedRate b t i)) ≤ barrier x := by
  have hpos (i : Fin m) : 0 < ((m : ℝ) * x i) := mul_pos (by exact_mod_cast hm) (hx i)
  have hprodpos (i : Fin m) : 0 < tiltedRate b t i * ((m : ℝ) * x i) :=
    mul_pos (hrate i) (hpos i)
  have hs : (∑ i, Real.log (tiltedRate b t i * ((m : ℝ) * x i))) ≤
      ∑ i, (tiltedRate b t i * ((m : ℝ) * x i) - 1) :=
    Finset.sum_le_sum fun i _ => Real.log_le_sub_one_of_pos (hprodpos i)
  have hleft : (∑ i, Real.log (tiltedRate b t i * ((m : ℝ) * x i))) =
      (∑ i, Real.log (tiltedRate b t i)) + ∑ i, Real.log ((m : ℝ) * x i) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    exact Real.log_mul (ne_of_gt (hrate i)) (ne_of_gt (hpos i))
  have hright : (∑ i, (tiltedRate b t i * ((m : ℝ) * x i) - 1)) = 0 := by
    rw [Finset.sum_sub_distrib, weighted_rate_sum x b t hxsum hbx]
    simp
  rw [hleft, hright] at hs
  unfold barrier
  linarith

/-- At the centered tilted law, all reciprocals of rates sum to m. -/
theorem reciprocal_rate_sum {m : ℕ} (b : Fin m → ℝ) (t : ℝ)
    (hrate : ∀ i, 0 < tiltedRate b t i) (hc : ∑ i, b i / tiltedRate b t i = 0) :
    ∑ i, (tiltedRate b t i)⁻¹ = (m : ℝ) := by
  have he (i : Fin m) : (tiltedRate b t i)⁻¹ = 1 + t * (b i / tiltedRate b t i) := by
    field_simp [ne_of_gt (hrate i)]
    unfold tiltedRate
    ring
  calc
    (∑ i, (tiltedRate b t i)⁻¹) = ∑ i, (1 + t * (b i / tiltedRate b t i)) := by
      apply Finset.sum_congr rfl
      intro i hi
      exact he i
    _ = _ := by rw [Finset.sum_add_distrib, ← Finset.mul_sum, hc]; simp

/-- Nonnegativity of the simplex barrier, without any probability hypothesis. -/
theorem barrier_nonnegative {m : ℕ} (hm : 0 < m) (x : Fin m → ℝ)
    (hx : ∀ i, 0 < x i) (hxsum : ∑ i, x i = 1) :
    0 ≤ barrier x := by
  let b : Fin m → ℝ := fun _ => 0
  have h := tilt_log_normalization hm x b 0 hx hxsum (by simp [b]) (by simp [tiltedRate])
  simpa [tiltedRate] using h

/-- The centered exponential tilt variance has the uniform dimension bound m². -/
theorem tilted_variance_bound {m : ℕ} (b : Fin m → ℝ) (t : ℝ)
    (hrate : ∀ i, 0 < tiltedRate b t i)
    (hc : ∑ i, b i / tiltedRate b t i = 0) :
    (∑ i, ((tiltedRate b t i)⁻¹ - 1)^2) ≤ (m : ℝ)^2 := by
  let r : Fin m → ℝ := fun i => (tiltedRate b t i)⁻¹
  have hrpos (i : Fin m) : 0 < r i := inv_pos.mpr (hrate i)
  have hrsum : (∑ i, r i) = (m : ℝ) := reciprocal_rate_sum b t hrate hc
  have hrle (i : Fin m) : r i ≤ (m : ℝ) := by
    rw [← hrsum]
    exact Finset.single_le_sum (fun j _ => le_of_lt (hrpos j)) (Finset.mem_univ i)
  have hsquare : (∑ i, (r i)^2) ≤ (m : ℝ)^2 := by
    calc
      (∑ i, (r i)^2) ≤ ∑ i, (m : ℝ) * r i := by
        apply Finset.sum_le_sum
        intro i hi
        nlinarith [mul_nonneg (sub_nonneg.mpr (hrle i)) (le_of_lt (hrpos i))]
      _ = _ := by rw [← Finset.mul_sum, hrsum]; ring
  change (∑ i, (r i - 1)^2) ≤ _
  have he : (∑ i, (r i - 1)^2) =
      (∑ i, (r i)^2) - 2 * (∑ i, r i) + (m : ℝ) := by
    calc
      (∑ i, (r i - 1)^2) = ∑ i, ((r i)^2 - 2 * r i + 1) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]; simp
  rw [he, hrsum]
  have hm : (0 : ℝ) ≤ (m : ℝ) := by positivity
  linarith

/-- Scalar Cramér-rate optimization as used in the upper transform bound. -/
theorem cramer_rate_scalar (x rate : ℝ) (hx : 0 < x) (hrate : 0 < rate) :
    Real.log rate - rate * x ≤ -1 - Real.log x := by
  have h := Real.log_le_sub_one_of_pos (mul_pos hrate hx)
  rw [Real.log_mul (ne_of_gt hrate) (ne_of_gt hx)] at h
  linarith

/-- Equality in the scalar choice at the reciprocal coordinate. -/
theorem cramer_rate_reciprocal (x : ℝ) (hx : 0 < x) :
    Real.log (x⁻¹) - x⁻¹ * x = -1 - Real.log x := by
  rw [Real.log_inv, inv_mul_cancel₀ (ne_of_gt hx)]
  ring

/-- Joint exponential density in coordinate form, without a support indicator. -/
noncomputable def expProductDensity {m : ℕ} (rate y : Fin m → ℝ) : ℝ :=
  (∏ i, rate i) * Real.exp (-(∑ i, rate i * y i))

noncomputable def zTilt {m : ℕ} (b : Fin m → ℝ) (t : ℝ) (y : Fin m → ℝ) : ℝ :=
  t * ∑ i, b i * y i

/-- Exact likelihood ratio between product exponential densities. On the
nonnegative orthant they are the usual joint densities. -/
theorem tilted_density_identity {m : ℕ} (b : Fin m → ℝ) (t : ℝ) (y : Fin m → ℝ)
    (hrate : ∀ i, 0 < tiltedRate b t i) :
    expProductDensity (fun _ => 1) y =
      Real.exp (-(∑ i, Real.log (tiltedRate b t i)) - zTilt b t y) *
        expProductDensity (tiltedRate b t) y := by
  have hprod : (∏ i, tiltedRate b t i) =
      Real.exp (∑ i, Real.log (tiltedRate b t i)) := by
    rw [Real.exp_sum]
    apply Finset.prod_congr rfl
    intro i hi
    exact (Real.exp_log (hrate i)).symm
  have hsum : (∑ i, tiltedRate b t i * y i) =
      (∑ i, y i) - zTilt b t y := by
    unfold tiltedRate zTilt
    calc
      (∑ i, (1 - t * b i) * y i) = ∑ i, (y i - t * (b i * y i)) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
  unfold expProductDensity
  rw [hprod, hsum]
  simp only [Finset.prod_const_one, one_mul]
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  ring

/-- Pointwise density domination with the exact simplex barrier multiplier. -/
theorem tilted_density_dominates {m : ℕ} (hm : 0 < m) (x b : Fin m → ℝ)
    (t : ℝ) (y : Fin m → ℝ) (hx : ∀ i, 0 < x i)
    (hxsum : ∑ i, x i = 1) (hbx : ∑ i, b i * x i = 0)
    (hrate : ∀ i, 0 < tiltedRate b t i) :
    Real.exp (-barrier x) * (Real.exp (-zTilt b t y) *
      expProductDensity (tiltedRate b t) y) ≤ expProductDensity (fun _ => 1) y := by
  rw [tilted_density_identity b t y hrate, ← mul_assoc, ← Real.exp_add]
  have hn : 0 ≤ expProductDensity (tiltedRate b t) y := by
    unfold expProductDensity
    exact mul_nonneg (Finset.prod_nonneg fun i _ => le_of_lt (hrate i)) (Real.exp_nonneg _)
  apply mul_le_mul_of_nonneg_right _ hn
  apply Real.exp_le_exp.mpr
  have h := tilt_log_normalization hm x b t hx hxsum hbx hrate
  linarith

open MeasureTheory
open scoped ENNReal

/-- Integral transfer for the actual tilted-density comparison, for any base
measure restricted to any measurable event (in particular the positive orthant
halfspace). The analytic lower bound on the tilted integral remains separate. -/
theorem tilted_integral_transfer {m : ℕ} (hm : 0 < m) (x b : Fin m → ℝ) (t : ℝ)
    (hx : ∀ i, 0 < x i) (hxsum : ∑ i, x i = 1)
    (hbx : ∑ i, b i * x i = 0)
    (hrate : ∀ i, 0 < tiltedRate b t i) (μ : Measure (Fin m → ℝ)) :
    ENNReal.ofReal (Real.exp (-barrier x)) *
      (∫⁻ y, ENNReal.ofReal (Real.exp (-zTilt b t y) *
        expProductDensity (tiltedRate b t) y) ∂μ) ≤
      ∫⁻ y, ENNReal.ofReal (expProductDensity (fun _ => 1) y) ∂μ := by
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_mono
  intro y
  dsimp only
  rw [← ENNReal.ofReal_mul (Real.exp_nonneg _)]
  exact ENNReal.ofReal_le_ofReal (tilted_density_dominates hm x b t y hx hxsum hbx hrate)

/-- Existence of the positive centered tilt, in the nontrivial negative-mean
case. This supplies the exact intermediate-value step of the lower depth proof. -/
theorem exists_centered_tilt {m : ℕ} (b : Fin m → ℝ)
    (hneg : ∑ i, b i < 0) (hpos : ∃ i, 0 < b i) :
    ∃ t : ℝ, 0 < t ∧ (∀ i, 0 < tiltedRate b t i) ∧
      ∑ i, b i / tiltedRate b t i = 0 := by
  classical
  obtain ⟨i0, hi0⟩ := hpos
  obtain ⟨j, hj, hjmax⟩ := Finset.exists_max_image Finset.univ b ⟨i0, Finset.mem_univ i0⟩
  let B : ℝ := b j
  have hB : 0 < B := hi0.trans_le (hjmax i0 (Finset.mem_univ i0))
  let S : ℝ := 1 + ∑ i, |b i|
  have hS : 0 < S := by
    unfold S
    have h : (0 : ℝ) ≤ ∑ i, |b i| := Finset.sum_nonneg fun i _ => abs_nonneg _
    linarith
  let T : ℝ := S / (B * (S + B))
  have hSB : 0 < S + B := add_pos hS hB
  have hT : 0 < T := div_pos hS (mul_pos hB hSB)
  have hTB : T * B = S / (S+B) := by
    unfold T
    field_simp [ne_of_gt hB, ne_of_gt hSB]
  have hTsmall : T * B < 1 := by
    rw [hTB]
    exact (div_lt_one hSB).mpr (by linarith)
  have hrate (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) T) (i : Fin m) :
      0 < tiltedRate b t i := by
    have h1 : t * b i ≤ t * B := mul_le_mul_of_nonneg_left (hjmax i (Finset.mem_univ i)) ht.1
    have h2 : t * B ≤ T * B := mul_le_mul_of_nonneg_right ht.2 (le_of_lt hB)
    unfold tiltedRate
    linarith
  let f : ℝ → ℝ := fun t => ∑ i, b i / tiltedRate b t i
  have hf : ContinuousOn f (Set.Icc 0 T) := by
    unfold f
    apply continuousOn_finset_sum
    intro i hi
    apply ContinuousOn.div continuousOn_const
    · unfold tiltedRate
      exact (continuous_const.sub (continuous_id.mul continuous_const)).continuousOn
    · intro t ht
      exact ne_of_gt (hrate t ht i)
  have hzero : f 0 < 0 := by simpa [f, tiltedRate] using hneg
  have hTmem : T ∈ Set.Icc (0 : ℝ) T := ⟨le_of_lt hT, le_rfl⟩
  have hjrate : tiltedRate b T j = B / (S+B) := by
    change 1 - T * B = _
    rw [hTB]
    field_simp [ne_of_gt hSB]
    ring
  have hjterm : b j / tiltedRate b T j = S+B := by
    rw [hjrate]
    change B / (B / (S+B)) = _
    field_simp [ne_of_gt hB, ne_of_gt hSB]
  have hother (i : Fin m) : -|b i| ≤ b i / tiltedRate b T i := by
    have hr := hrate T hTmem i
    by_cases hi : 0 ≤ b i
    · exact (neg_nonpos.mpr (abs_nonneg _)).trans (div_nonneg hi (le_of_lt hr))
    · have hib : b i < 0 := lt_of_not_ge hi
      rw [abs_of_neg hib, neg_neg]
      apply (le_div_iff₀ hr).mpr
      unfold tiltedRate
      nlinarith [mul_nonneg (le_of_lt hT) (sq_nonneg (b i))]
  have hsumother : (∑ i ∈ Finset.univ.erase j, -|b i|) ≤
      ∑ i ∈ Finset.univ.erase j, b i / tiltedRate b T i :=
    Finset.sum_le_sum fun i _ => hother i
  have hpartial : (∑ i ∈ Finset.univ.erase j, |b i|) ≤ ∑ i, |b i| :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset j Finset.univ)
      (fun i _ _ => abs_nonneg _)
  have hsumT : f T > 0 := by
    unfold f
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j), hjterm]
    rw [Finset.sum_neg_distrib] at hsumother
    unfold S at *
    linarith
  have hIV : (0 : ℝ) ∈ f '' Set.Icc 0 T :=
    intermediate_value_Icc (le_of_lt hT) hf ⟨le_of_lt hzero, le_of_lt hsumT⟩
  obtain ⟨t, ht, hft⟩ := hIV
  have htpos : 0 < t := by
    apply lt_of_le_of_ne ht.1
    intro he
    rw [← he] at hft
    linarith
  exact ⟨t, htpos, hrate t ht, hft⟩

/-- In a negative-mean through-point halfspace, positivity of every simplex
coordinate guarantees at least one positive coefficient. -/
theorem through_point_has_positive {m : ℕ} (x b : Fin m → ℝ)
    (hx : ∀ i, 0 < x i) (hbx : ∑ i, b i * x i = 0)
    (hneg : ∑ i, b i < 0) : ∃ i, 0 < b i := by
  classical
  by_contra h
  push_neg at h
  have hsome : ∃ i, b i < 0 := by
    by_contra hn
    push_neg at hn
    have h := Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => hn i)
    linarith
  obtain ⟨j, hj⟩ := hsome
  have hstrict : (∑ i, b i * x i) < ∑ i : Fin m, (0 : ℝ) := by
    apply Finset.sum_lt_sum
    · intro i hi
      exact mul_nonpos_of_nonpos_of_nonneg (h i) (le_of_lt (hx i))
    · exact ⟨j, Finset.mem_univ j, mul_neg_of_neg_of_pos hj (hx j)⟩
  simp [hbx] at hstrict

/-- Assemble the exact centered tilt algebra and integral comparison. The
remaining analytic input is a lower bound for the tilted Laplace integral. -/
theorem through_point_centered_tilt {m : ℕ} (hm : 0 < m) (x b : Fin m → ℝ)
    (hx : ∀ i, 0 < x i) (hxsum : ∑ i, x i = 1)
    (hbx : ∑ i, b i * x i = 0) (hneg : ∑ i, b i < 0) :
    ∃ t : ℝ, 0 < t ∧ (∀ i, 0 < tiltedRate b t i) ∧
      (∑ i, b i / tiltedRate b t i = 0) ∧
      (∑ i, ((tiltedRate b t i)⁻¹ - 1)^2) ≤ (m : ℝ)^2 ∧
      ∀ μ : Measure (Fin m → ℝ),
        ENNReal.ofReal (Real.exp (-barrier x)) *
          (∫⁻ y, ENNReal.ofReal (Real.exp (-zTilt b t y) *
            expProductDensity (tiltedRate b t) y) ∂μ) ≤
          ∫⁻ y, ENNReal.ofReal (expProductDensity (fun _ => 1) y) ∂μ := by
  obtain ⟨t, ht, hr, hc⟩ :=
    exists_centered_tilt b hneg (through_point_has_positive x b hx hbx hneg)
  exact ⟨t, ht, hr, hc, tilted_variance_bound b t hr hc,
    fun μ => tilted_integral_transfer hm x b t hx hxsum hbx hr μ⟩

section Capture
variable {E : Type*} [AddCommMonoid E] [Module ℝ E]

/-- The covered point event for independent blocks of samples. -/
def blockMiss (r : ℕ) (x : E) : Set (Fin r → E) :=
  {sample | x ∉ convexHull ℝ (Set.range sample)}

def allBlockMiss (k r : ℕ) (x : E) : Set (Fin k → (Fin r → E)) :=
  {sample | x ∉ convexHull ℝ (Set.range (fun q : Fin k × Fin r => sample q.1 q.2))}

/-- If the hull of every sample misses x, each block's hull misses x. -/
theorem allBlockMiss_subset (k r : ℕ) (x : E) :
    allBlockMiss k r x ⊆ Set.pi Set.univ (fun _ : Fin k => blockMiss r x) := by
  intro sample hs i hi
  intro hx
  apply hs
  apply convexHull_mono _ hx
  intro z hz
  rcases hz with ⟨j, rfl⟩
  exact ⟨(i,j), rfl⟩

/-- Actual finite-product probability amplification for convex-hull capture,
using k independent blocks with common block law ν. This is Eq.(14)'s
combinatorial-probabilistic step; the half-depth sampling theorem is not assumed
proved here. -/
theorem block_capture_amplification [MeasurableSpace E] (k r : ℕ) (x : E)
    (ν : Measure (Fin r → E)) [IsProbabilityMeasure ν]
    (hmiss : ν (blockMiss r x) ≤ (1 / 2 : ℝ≥0∞)) :
    Measure.pi (fun _ : Fin k => ν) (allBlockMiss k r x) ≤ (1 / 2 : ℝ≥0∞)^k := by
  calc
    _ ≤ Measure.pi (fun _ : Fin k => ν) (Set.pi Set.univ (fun _ : Fin k => blockMiss r x)) :=
      measure_mono (allBlockMiss_subset k r x)
    _ = ∏ i : Fin k, ν (blockMiss r x)  := Measure.pi_pi _ _
    _ = (ν (blockMiss r x))^k := by simp
    _ ≤ _ := pow_le_pow_left' hmiss k

end Capture

/-- Uniform tilted Laplace-integral estimate conditional on a local density
lower bound. This is the integration step after the cited log-concavity estimate;
it does not assert that a given density is log-concave. -/
theorem tilted_laplace_lower (s c : ℝ) (hs : 0 < s) (hc : 0 ≤ c)
    (f : ℝ → ℝ) (hlocal : ∀ z ∈ Set.Icc 0 (s/9), c/s ≤ f z) :
    ENNReal.ofReal (c * Real.exp (-1) / (9*(1+s))) ≤
      ∫⁻ z in Set.Ici 0, ENNReal.ofReal (Real.exp (-z) * f z) := by
  let w : ℝ := min (s/9) 1
  have hw0 : 0 < w := lt_min (by positivity) (by norm_num)
  have hw1 : w ≤ 1 := min_le_right _ _
  have hwS : w ≤ s/9 := min_le_left _ _
  have hweight : 0 ≤ Real.exp (-1) * (c/s) := mul_nonneg (Real.exp_nonneg _) (div_nonneg hc (le_of_lt hs))
  have hcomp (z : ℝ) (hz : z ∈ Set.Icc 0 w) :
      Real.exp (-1) * (c/s) ≤ Real.exp (-z) * f z := by
    have hl := hlocal z ⟨hz.1, hz.2.trans hwS⟩
    have hf : 0 ≤ f z := (div_nonneg hc (le_of_lt hs)).trans hl
    exact mul_le_mul (Real.exp_le_exp.mpr (by linarith [hz.2, hw1])) hl (div_nonneg hc (le_of_lt hs)) (Real.exp_nonneg _)
  have hwratio : 1 / (9 * (1+s)) ≤ w/s := by
    apply (le_div_iff₀ hs).mpr
    have hh : 0 < 9*(1+s) := by positivity
    rw [div_mul_eq_mul_div, one_mul]
    apply (div_le_iff₀ hh).mpr
    unfold w
    rcases le_total (s/9) 1 with h | h
    · rw [min_eq_left h]
      nlinarith [sq_nonneg s]
    · rw [min_eq_right h]
      linarith
  have hscalar : c * Real.exp (-1) / (9*(1+s)) ≤
      (Real.exp (-1) * (c/s)) * w := by
    calc
      _ = (c * Real.exp (-1)) * (1/(9*(1+s))) := by ring
      _ ≤ (c * Real.exp (-1)) * (w/s) :=
        mul_le_mul_of_nonneg_left hwratio (mul_nonneg hc (Real.exp_nonneg _))
      _ = _ := by ring
  calc
    _ ≤ ENNReal.ofReal ((Real.exp (-1) * (c/s)) * w) := ENNReal.ofReal_le_ofReal hscalar
    _ = ∫⁻ _ in Set.Icc 0 w, ENNReal.ofReal (Real.exp (-1) * (c/s)) := by
      rw [lintegral_const, Measure.restrict_apply_univ, Real.volume_Icc, sub_zero,
        ENNReal.ofReal_mul hweight]
    _ ≤ ∫⁻ z in Set.Icc 0 w, ENNReal.ofReal (Real.exp (-z) * f z) := by
      apply setLIntegral_mono' measurableSet_Icc
      intro z hz
      exact ENNReal.ofReal_le_ofReal (hcomp z hz)
    _ ≤ _ := lintegral_mono_set (fun z hz => hz.1)

/-- Exact barrier identity for a normalized positive vector, used for the
exponential-to-simplex Gaussian comparison (Eq.15). -/
theorem barrier_normalized_identity {m : ℕ} (hm : 0 < m) (e : Fin m → ℝ)
    (he : ∀ i, 0 < e i) :
    barrier (fun i => e i / (∑ j, e j)) =
      (m : ℝ) * Real.log ((∑ j, e j)/(m : ℝ)) - ∑ i, Real.log (e i) := by
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hs : 0 < ∑ j, e j := by
    exact Finset.sum_pos (fun i _ => he i) ⟨⟨0, hm⟩, Finset.mem_univ _⟩
  unfold barrier
  have hlog (i : Fin m) :
      Real.log ((m : ℝ) * (e i / (∑ j, e j))) =
        Real.log (e i) - Real.log ((∑ j, e j)/(m : ℝ)) := by
    rw [Real.log_mul (ne_of_gt hmR) (ne_of_gt (div_pos (he i) hs)),
      Real.log_div (ne_of_gt (he i)) (ne_of_gt hs),
      Real.log_div (ne_of_gt hs) (ne_of_gt hmR)]
    ring
  rw [show (∑ i, Real.log ((m : ℝ) * (e i / (∑ j, e j)))) =
    ∑ i, (Real.log (e i) - Real.log ((∑ j, e j)/(m : ℝ))) by
      apply Finset.sum_congr rfl; intro i hi; exact hlog i]
  rw [Finset.sum_sub_distrib]
  simp

/-- The barrier is bounded by the additive iid-cost expression, deterministically;
this is the inequality used for the exponential large-deviation upper error. -/
theorem barrier_normalized_upper {m : ℕ} (hm : 0 < m) (e : Fin m → ℝ)
    (he : ∀ i, 0 < e i) :
    barrier (fun i => e i / (∑ j, e j)) ≤ ∑ i, (e i - 1 - Real.log (e i)) := by
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hs : 0 < ∑ j, e j := Finset.sum_pos (fun i _ => he i) ⟨⟨0, hm⟩, Finset.mem_univ _⟩
  rw [barrier_normalized_identity hm e he]
  have h := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos hs hmR)) (le_of_lt hmR)
  have hcancel : (m : ℝ) * ((∑ j, e j)/(m : ℝ) - 1) = ∑ j, e j - (m : ℝ) := by
    field_simp [ne_of_gt hmR]
  rw [hcancel] at h
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  simp
  linarith

end FPT

#print axioms FPT.tilt_log_normalization
#print axioms FPT.reciprocal_rate_sum
#print axioms FPT.barrier_nonnegative

#print axioms FPT.tilted_variance_bound
#print axioms FPT.cramer_rate_scalar
#print axioms FPT.cramer_rate_reciprocal

#print axioms FPT.tilted_density_identity
#print axioms FPT.tilted_density_dominates
#print axioms FPT.tilted_integral_transfer

#print axioms FPT.exists_centered_tilt

#print axioms FPT.through_point_has_positive
#print axioms FPT.through_point_centered_tilt
#print axioms FPT.block_capture_amplification

#print axioms FPT.tilted_laplace_lower

#print axioms FPT.barrier_normalized_identity
#print axioms FPT.barrier_normalized_upper
