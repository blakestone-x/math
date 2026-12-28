import Mathlib.Analysis.Complex.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Finite variation obstruction for Cauchy representations

We check the variation argument at the sampled radial parameters.
The real sequence proof takes a numerical approximation bound as input.
The complex pole proof works with arbitrary decreasing nonnegative sample depths.
It assumes the geometric pole separation along the segment. The reconstruction
of the harmonic function, verification of integrability, and derivation of
the numerical approximation bound from the rational series are external.
-/

namespace Packing
noncomputable section

/-- Total variation along the first n consecutive steps. -/
def sampleVariation (u : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Finset.range n, |u (k + 1) - u k|

/-- The error allowance in the rational example retains at least half of
the harmonic jump scale for every index from 2 onwards. -/
theorem sample_step (n : ℕ) (hn : 2 ≤ n) (x y a b : ℝ)
    (hj : |b - a| = 1 / ((n : ℝ) + 1))
    (hx : |x - a| ≤ 1 / (25 * (n : ℝ)))
    (hy : |y - b| ≤ 1 / (25 * ((n : ℝ) + 1))) :
    1 / (2 * (n : ℝ)) ≤ |y - x| := by
  have hr : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn' : (0 : ℝ) < n := by linarith
  have he : 1 / (2 * (n : ℝ)) + 1 / (25 * n) + 1 / (25 * ((n : ℝ) + 1))
      ≤ 1 / ((n : ℝ) + 1) := by
    field_simp
    linarith
  have ht : |b - a| ≤ |y - b| + |y - x| + |x - a| := by
    calc
      |b - a| = |(b - y + (y - x)) + (x - a)| := by congr 1; ring
      _ ≤ |b - y + (y - x)| + |x - a| := abs_add_le _ _
      _ ≤ |b - y| + |y - x| + |x - a| := add_le_add_left (abs_add_le _ _) _
      _ = _ := by rw [abs_sub_comm b y]
  linarith

/-- A dyadic block beyond the error threshold adds at least one quarter. -/
theorem sample_block (u : ℕ → ℝ) (n : ℕ) (hn : 0 < n)
    (hu : ∀ k ≥ n, 1 / (2 * (k : ℝ)) ≤ |u (k + 1) - u k|) :
    sampleVariation u n + 1 / 4 ≤ sampleVariation u (n + n) := by
  unfold sampleVariation
  rw [Finset.sum_range_add]
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have he : (1 : ℝ) / 4 = ∑ _i ∈ Finset.range n, 1 / (4 * (n : ℝ)) := by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    field_simp
  rw [he]
  gcongr with i hi
  have hi' : i < n := Finset.mem_range.mp hi
  apply le_trans _ (hu (n + i) (Nat.le_add_right _ _))
  apply one_div_le_one_div_of_le
  · positivity
  · push_cast
    have hi'' : (i : ℝ) < n := by exact_mod_cast hi'
    linarith

/-- A quantitative lower bound after k doublings from any admissible start. -/
theorem sample_doublings (u : ℕ → ℝ) (n : ℕ) (hn : 0 < n)
    (hu : ∀ m ≥ n, 1 / (2 * (m : ℝ)) ≤ |u (m + 1) - u m|) (k : ℕ) :
    sampleVariation u n + (k : ℝ) / 4 ≤ sampleVariation u (n * 2 ^ k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hp : n ≤ n * 2 ^ k := Nat.le_mul_of_pos_right n (by positivity)
    have hb := sample_block u (n * 2 ^ k) (lt_of_lt_of_le hn hp)
      (fun m hm => hu m (le_trans hp hm))
    rw [pow_succ, ← mul_assoc, Nat.mul_two]
    push_cast
    linarith

/-- Any sequence with eventually harmonic jumps observed to the stated
accuracy has arbitrarily large total variation on finite ranges. -/
theorem sampled_unbounded (S u : ℕ → ℝ)
    (hj : ∀ᶠ n in Filter.atTop, |S (n + 1) - S n| = 1 / ((n : ℝ) + 1))
    (he : ∀ᶠ n in Filter.atTop, |u n - S n| ≤ 1 / (25 * (n : ℝ)))
    (B : ℝ) : ∃ n, B < sampleVariation u n := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hj.and he)
  let m := N + 2
  have hu : ∀ n ≥ m, 1 / (2 * (n : ℝ)) ≤ |u (n + 1) - u n| := by
    intro n hn
    have ha : N ≤ n := by omega
    refine sample_step n (by omega) _ _ (S n) (S (n + 1)) (hN n ha).1 (hN n ha).2 ?_
    simpa using (hN (n + 1) (by omega)).2
  obtain ⟨k, hk⟩ := exists_nat_gt (4 * (B - sampleVariation u m))
  refine ⟨m * 2 ^ k, lt_of_lt_of_le ?_ (sample_doublings u m (by omega) hu k)⟩
  linarith

#print axioms sample_step
#print axioms sample_block
#print axioms sample_doublings
#print axioms sampled_unbounded


/-- One radial quotient of a pole, up to a phase of modulus one. -/
def poleQuotient (d γ : ℂ) (t : ℝ) := 1 / (d * (d + γ * t))

/-- A telescoping majorant for the oscillation of one pole. -/
def poleCredit (d : ℂ) (t : ℝ) : ℝ := 9 / (‖d‖ * (‖d‖ + t))

/-- The separation input implies a denominator bound that retains both
the depth and the modulus of the pole offset. -/
theorem pole_separation (d γ : ℂ) (t : ℝ) (hγ : ‖γ‖ ≤ 1)
    (ht : 0 ≤ t) (hst : t ≤ ‖d + γ * t‖) :
    ‖d‖ + t ≤ 3 * ‖d + γ * t‖ := by
  have hf : ‖γ * (t : ℂ)‖ ≤ t := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht]
    simpa using mul_le_mul_of_nonneg_right hγ ht
  have hh := norm_sub_le (d + γ * t) (γ * t)
  rw [add_sub_cancel_right] at hh
  linarith

/-- Each sampled change costs at most the increment of a positive
bounded credit. This does not assume a geometric progression of depths. -/
theorem pole_step (d γ : ℂ) (s t : ℝ) (hd : d ≠ 0) (hγ : ‖γ‖ ≤ 1)
    (ht : 0 ≤ t) (hst : t ≤ s)
    (hds : s ≤ ‖d + γ * s‖) (hdt : t ≤ ‖d + γ * t‖) :
    ‖poleQuotient d γ t - poleQuotient d γ s‖ ≤ poleCredit d t - poleCredit d s := by
  have hs := ht.trans hst
  have hp : 0 < ‖d‖ := norm_pos_iff.mpr hd
  have hu := pole_separation d γ s hγ hs hds
  have hv := pole_separation d γ t hγ ht hdt
  have hs' : 0 < ‖d + γ * s‖ := by linarith
  have ht' : 0 < ‖d + γ * t‖ := by linarith
  have hsne := norm_pos_iff.mp hs'
  have htne := norm_pos_iff.mp ht'
  have he : poleQuotient d γ t - poleQuotient d γ s =
      γ * ((s : ℂ) - t) / (d * (d + γ * t) * (d + γ * s)) := by
    unfold poleQuotient
    field_simp
    ring
  rw [he, norm_div, norm_mul, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (sub_nonneg.mpr hst), norm_mul, norm_mul d]
  have hbound : (‖d‖ + t) * (‖d‖ + s) ≤ 9 * (‖d + γ * t‖ * ‖d + γ * s‖) := by
    have h := mul_le_mul hv hu (by positivity) (by positivity)
    linarith
  calc
    _ ≤ (s - t) / (‖d‖ * ‖d + γ * t‖ * ‖d + γ * s‖) := by
      apply div_le_div_of_nonneg_right _ (by positivity)
      simpa using mul_le_mul_of_nonneg_right hγ (sub_nonneg.mpr hst)
    _ ≤ 9 * (s - t) / (‖d‖ * (‖d‖ + t) * (‖d‖ + s)) := by
      apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
      have hh := mul_le_mul_of_nonneg_left hbound (mul_nonneg (sub_nonneg.mpr hst) hp.le)
      linarith
    _ = _ := by
      unfold poleCredit
      field_simp
      ring

/-- Uniform finite-range bound for each pole. -/
theorem pole_variation (d γ : ℂ) (t : ℕ → ℝ) (hd : d ≠ 0) (hγ : ‖γ‖ ≤ 1)
    (ht : ∀ n, 0 ≤ t n) (hdec : ∀ n, t (n + 1) ≤ t n)
    (hsep : ∀ n, t n ≤ ‖d + γ * t n‖) (N : ℕ) :
    (∑ n ∈ Finset.range N, ‖poleQuotient d γ (t (n + 1)) - poleQuotient d γ (t n)‖) ≤
     9 / ‖d‖ ^ 2 := by
  have hp : 0 < ‖d‖ := norm_pos_iff.mpr hd
  have hcredit : poleCredit d (t N) ≤ 9 / ‖d‖ ^ 2 := by
    unfold poleCredit
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    nlinarith [mul_nonneg hp.le (ht N)]
  have hfirst : 0 ≤ poleCredit d (t 0) := by
    unfold poleCredit
    have hzero := ht 0
    positivity
  calc
    _ ≤ ∑ n ∈ Finset.range N, (poleCredit d (t (n + 1)) - poleCredit d (t n)) :=
      Finset.sum_le_sum fun n _ =>
        pole_step d γ (t n) (t (n + 1)) hd hγ (ht (n + 1)) (hdec n) (hsep n) (hsep (n + 1))
    _ = poleCredit d (t N) - poleCredit d (t 0) :=
      Finset.sum_range_sub (fun n => poleCredit d (t n)) N
    _ ≤ _ := by linarith

#print axioms pole_separation
#print axioms pole_step
#print axioms pole_variation


open MeasureTheory
variable {Ω : Type*} [MeasurableSpace Ω]

/-- Given a sampled integral representation with complex weights, the total
variation on every finite range is bounded by a single integral. No finiteness
of the underlying positive measure is assumed. -/
theorem integral_pole_variation (μ : Measure Ω) (w d γ : Ω → ℂ)
    (t u : ℕ → ℝ) (c : ℂ) (ht : ∀ n, 0 ≤ t n) (hdec : ∀ n, t (n + 1) ≤ t n)
    (hgeom : ∀ᵐ x ∂μ, d x ≠ 0 ∧ ‖γ x‖ ≤ 1 ∧ ∀ n, t n ≤ ‖d x + γ x * t n‖)
    (hbudget : Integrable (fun x => ‖w x‖ * (9 / ‖d x‖ ^ 2)) μ)
    (hint : ∀ n, Integrable (fun x => w x * poleQuotient (d x) (γ x) (t n)) μ)
    (hrep : ∀ n, (u n : ℂ) = c + ∫ x, w x * poleQuotient (d x) (γ x) (t n) ∂μ)
    (N : ℕ) : sampleVariation u N ≤ ∫ x, ‖w x‖ * (9 / ‖d x‖ ^ 2) ∂μ := by
  let F : ℕ → Ω → ℂ := fun n x => w x * poleQuotient (d x) (γ x) (t n)
  let G : ℕ → Ω → ℝ := fun n x => ‖F (n+1) x - F n x‖
  have hG (n : ℕ) : Integrable (G n) μ := ((hint (n+1)).sub (hint n)).norm
  have hstep (n : ℕ) : |u (n + 1) - u n| ≤ ∫ x, G n x ∂μ := by
    have he : (↑(u (n + 1) - u n) : ℂ) = ∫ x, F (n+1) x - F n x ∂μ := by
      rw [Complex.ofReal_sub, hrep, hrep, add_sub_add_left_eq_sub,
        integral_sub (show Integrable (F (n+1)) μ from hint (n+1)) (hint n)]
    rw [← Real.norm_eq_abs, ← Complex.norm_real, he]
    exact norm_integral_le_integral_norm _
  calc
    sampleVariation u N ≤ ∑ n ∈ Finset.range N, ∫ x, G n x ∂μ :=
      Finset.sum_le_sum fun n _ => hstep n
    _ = ∫ x, ∑ n ∈ Finset.range N, G n x ∂μ :=
      (integral_finsetSum (Finset.range N) (fun n _ => hG n)).symm
    _ ≤ _ := by
      apply integral_mono_ae (integrable_finsetSum _ (fun n _ => hG n)) hbudget
      filter_upwards [hgeom] with x hx
      simp only [G, F, ← mul_sub, norm_mul, ← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left
        (pole_variation _ _ t hx.1 hx.2.1 ht hdec hx.2.2 N) (norm_nonneg _)

/-- The sampled harmonic jumps and a Cauchy representation with a finite
pole budget are incompatible. -/
theorem cauchy_variation_obstruction (μ : Measure Ω) (w d γ : Ω → ℂ)
    (t S u : ℕ → ℝ) (c : ℂ) (ht : ∀ n, 0 ≤ t n) (hdec : ∀ n, t (n + 1) ≤ t n)
    (hj : ∀ᶠ n in Filter.atTop, |S (n + 1) - S n| = 1 / ((n : ℝ) + 1))
    (he : ∀ᶠ n in Filter.atTop, |u n - S n| ≤ 1 / (25 * (n : ℝ)))
    (hgeom : ∀ᵐ x ∂μ, d x ≠ 0 ∧ ‖γ x‖ ≤ 1 ∧ ∀ n, t n ≤ ‖d x + γ x * t n‖)
    (hbudget : Integrable (fun x => ‖w x‖ * (9 / ‖d x‖ ^ 2)) μ)
    (hint : ∀ n, Integrable (fun x => w x * poleQuotient (d x) (γ x) (t n)) μ) :
    ¬ ∀ n, (u n : ℂ) = c + ∫ x, w x * poleQuotient (d x) (γ x) (t n) ∂μ := by
  intro hrep
  obtain ⟨N, hN⟩ := sampled_unbounded S u hj he (∫ x, ‖w x‖ * (9 / ‖d x‖ ^ 2) ∂μ)
  exact (not_le.mpr hN) (integral_pole_variation μ w d γ t u c ht hdec hgeom hbudget hint hrep N)

#print axioms integral_pole_variation
#print axioms cauchy_variation_obstruction


/-- The disk pole separation holds for every offset of this form.
The exterior case has a = ξ, b = 1. The interior case has a = 1, b = ξ. -/
theorem disk_pole_geometry (a b : ℂ) (ha : 1 ≤ ‖a‖) (hb : ‖b‖ ≤ 1)
    (hne : a ≠ b) (t : ℕ → ℝ) (ht : ∀ n, t n ≤ 1) :
    a - b ≠ 0 ∧ ‖b‖ ≤ 1 ∧ ∀ n, t n ≤ ‖(a - b) + b * t n‖ := by
  refine ⟨sub_ne_zero.mpr hne, hb, fun n => ?_⟩
  have hz : ‖b * (1 - (t n : ℂ))‖ ≤ 1 - t n := by
    rw [norm_mul, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (ht n))]
    simpa using mul_le_mul_of_nonneg_right hb (sub_nonneg.mpr (ht n))
  have hl := norm_sub_norm_le a (b * (1 - (t n : ℂ)))
  rw [show (a - b) + b * (t n : ℂ) = a - b * (1 - (t n : ℂ)) by ring]
  linarith

/-- The two half-plane pole geometries in one statement. -/
theorem line_pole_geometry (d γ : ℂ)
    (h : (0 < d.im ∧ γ = Complex.I) ∨ (d.im < 0 ∧ γ = -Complex.I)) (t : ℕ → ℝ) :
    d ≠ 0 ∧ ‖γ‖ ≤ 1 ∧ ∀ n, t n ≤ ‖d + γ * t n‖ := by
  constructor
  · intro hz
    subst d
    simp at h
  rcases h with ⟨hd, rfl⟩ | ⟨hd, rfl⟩
  · refine ⟨by simp, fun n => ?_⟩
    have hi := Complex.im_le_norm (d + Complex.I * t n)
    rw [Complex.add_im, Complex.mul_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im] at hi
    linarith
  · refine ⟨by simp, fun n => ?_⟩
    have hi := (abs_le.mp (Complex.abs_im_le_norm (d + -Complex.I * t n))).1
    rw [Complex.add_im, Complex.mul_im, Complex.neg_re, Complex.neg_im,
      Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im] at hi
    linarith

#print axioms disk_pole_geometry
#print axioms line_pole_geometry

end
end Packing
