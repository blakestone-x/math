module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

open MeasureTheory
open scoped ENNReal

namespace FPT

/-- Moment lower bound by elementary truncation, avoiding any need for a
separate Hölder interpolation theorem. -/
theorem moment_abs_lower {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (Z : Ω → ℝ) (K : ℝ) (hK : 1 ≤ K)
    (ha : Integrable (fun z => |Z z|) μ)
    (h2 : Integrable (fun z => (Z z)^2) μ)
    (h4 : Integrable (fun z => (Z z)^4) μ)
    (hv : ∫ z, (Z z)^2 ∂μ = 1)
    (hfour : ∫ z, (Z z)^4 ∂μ ≤ K) :
    1/(4*K) ≤ ∫ z, |Z z| ∂μ := by
  have hkp : 0 < K := lt_of_lt_of_le (by norm_num) hK
  let R : ℝ := 2*K
  have hR : 0 < R := by unfold R; linarith
  have hp (z : Ω) : (Z z)^2 ≤ R * |Z z| + (R^2)⁻¹ * (Z z)^4 := by
    have ha0 : 0 ≤ |Z z| := abs_nonneg _
    have ha2 : |Z z|^2 = (Z z)^2 := sq_abs _
    have ha4 : |Z z|^4 = (Z z)^4 := by rw [show |Z z|^4 = (|Z z|^2)^2 by ring, ha2]; ring
    by_cases hi : |Z z| ≤ R
    · have hmain : (Z z)^2 ≤ R * |Z z| := by
        rw [← ha2]
        nlinarith [mul_nonneg (sub_nonneg.mpr hi) ha0]
      have hrem : 0 ≤ (R^2)⁻¹ * (Z z)^4 := by positivity
      linarith
    · have hi' : R ≤ |Z z| := le_of_lt (lt_of_not_ge hi)
      have hmain : (Z z)^2 ≤ (R^2)⁻¹ * (Z z)^4 := by
        rw [← ha2, ← ha4, ← div_eq_inv_mul]
        apply (le_div_iff₀ (sq_pos_of_pos hR)).mpr
        have hsq : R^2 ≤ |Z z|^2 := by nlinarith
        nlinarith [mul_nonneg (sub_nonneg.mpr hsq) (sq_nonneg |Z z|)]
      linarith [mul_nonneg (le_of_lt hR) ha0]
  have hint : (∫ z, (Z z)^2 ∂μ) ≤ ∫ z, (R * |Z z| + (R^2)⁻¹ * (Z z)^4) ∂μ :=
    integral_mono h2 ((ha.const_mul R).add (h4.const_mul (R^2)⁻¹)) hp
  rw [integral_add (ha.const_mul R) (h4.const_mul (R^2)⁻¹),
    integral_const_mul, integral_const_mul, hv] at hint
  have hsmall : (R^2)⁻¹ * K ≤ 1/2 := by
    rw [← div_eq_inv_mul]
    apply (div_le_iff₀ (sq_pos_of_pos hR)).mpr
    unfold R
    nlinarith
  have hpart : (R^2)⁻¹ * (∫ z, (Z z)^4 ∂μ) ≤ 1/2 :=
    (mul_le_mul_of_nonneg_left hfour (by positivity)).trans hsmall
  apply (div_le_iff₀ (show 0 < 4*K by linarith)).mpr
  unfold R at hint
  linarith

#print axioms FPT.moment_abs_lower
/-- A centered, variance-one law with bounded fourth moment has genuine
positive mass in a fixed compact interval strictly to the right of its mean.
The bound is uniform in the law. -/
theorem centered_right_mass {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (Z : Ω → ℝ) (K : ℝ) (hK : 1 ≤ K)
    (hZ : Measurable Z) (hZi : Integrable Z μ)
    (ha : Integrable (fun z => |Z z|) μ)
    (h2 : Integrable (fun z => (Z z)^2) μ)
    (h4 : Integrable (fun z => (Z z)^4) μ)
    (hm : ∫ z, Z z ∂μ = 0)
    (hv : ∫ z, (Z z)^2 ∂μ = 1)
    (hfour : ∫ z, (Z z)^4 ∂μ ≤ K) :
    1/(512*K^2) ≤ μ.real {z | Z z ∈ Set.Icc (1/(32*K)) (32*K)} := by
  have hkp : 0 < K := lt_of_lt_of_le (by norm_num) hK
  let R : ℝ := 32*K
  let δ : ℝ := 1/R
  have hR : 0 < R := by unfold R; linarith
  have hδ : 0 < δ := by unfold δ; positivity
  have habs := moment_abs_lower μ Z K hK ha h2 h4 hv hfour
  let A : Set Ω := {z | Z z ∈ Set.Icc δ R}
  have hA : MeasurableSet A := measurableSet_Icc.preimage hZ
  let I : Ω → ℝ := A.indicator (fun _ => 1)
  have hI : Integrable I μ := (integrable_const (1:ℝ)).indicator hA
  let P : Ω → ℝ := fun z => (|Z z| + Z z) / 2
  have hP : Integrable P μ := by
    have hi := (ha.add hZi).const_mul (1/2 : ℝ)
    convert hi using 1
    ext z
    unfold P
    simp only [Pi.add_apply]
    ring
  have hPint : (∫ z, P z ∂μ) = (∫ z, |Z z| ∂μ)/2 := by
    unfold P
    rw [show (fun z => (|Z z| + Z z)/2) = fun z => (1/2 : ℝ) * (|Z z| + Z z) by ext z; ring]
    rw [integral_const_mul, integral_add ha hZi, hm]
    ring
  have hpoint (z : Ω) : P z ≤ δ + R * I z + R⁻¹ * (Z z)^2 := by
    have hI0 : 0 ≤ I z := by
      unfold I
      by_cases hz : z ∈ A <;> simp [Set.indicator, hz]
    have htail0 : 0 ≤ R⁻¹ * (Z z)^2 := by positivity
    by_cases hp : 0 ≤ Z z
    · have hPz : P z = Z z := by unfold P; rw [abs_of_nonneg hp]; ring
      rw [hPz]
      by_cases hsmall : Z z < δ
      · linarith [mul_nonneg (le_of_lt hR) hI0]
      · by_cases hlarge : R < Z z
        · have hz : Z z ≤ R⁻¹ * (Z z)^2 := by
            rw [← div_eq_inv_mul]
            apply (le_div_iff₀ hR).mpr
            nlinarith [mul_nonneg hp (sub_nonneg.mpr (le_of_lt hlarge))]
          linarith [mul_nonneg (le_of_lt hR) hI0]
        · have hzA : z ∈ A := ⟨le_of_not_gt hsmall, le_of_not_gt hlarge⟩
          have hIz : I z = 1 := Set.indicator_of_mem hzA _
          rw [hIz]
          linarith
    · have hPz : P z = 0 := by unfold P; rw [abs_of_neg (lt_of_not_ge hp)]; ring
      rw [hPz]
      linarith [mul_nonneg (le_of_lt hR) hI0]
  have hsumInt : Integrable (fun z => δ + R * I z + R⁻¹ * (Z z)^2) μ :=
    ((integrable_const δ).add (hI.const_mul R)).add (h2.const_mul R⁻¹)
  have ht := integral_mono hP hsumInt hpoint
  have hleft : Integrable (fun z => δ + R * I z) μ := (integrable_const δ).add (hI.const_mul R)
  rw [integral_add hleft (h2.const_mul R⁻¹),
    integral_add (integrable_const δ) (hI.const_mul R), integral_const,
    integral_const_mul, integral_const_mul, hv, hPint] at ht
  have hIint : (∫ z, I z ∂μ) = μ.real A := integral_indicator_one hA
  rw [hIint] at ht
  simp at ht
  have hRinv : R⁻¹ = δ := by unfold δ; exact (one_div R).symm
  rw [hRinv] at ht
  have hmass : (1/(16*K)) ≤ R * μ.real A := by
    have hh : (1/(4*K))/2 - 2*δ = 1/(16*K) := by
      unfold δ R
      field_simp [ne_of_gt hkp]
      ring
    linarith
  have hmass2 : 1/(512*K^2) ≤ μ.real A := by
    apply (div_le_iff₀ (show 0 < 512*K^2 by positivity)).mpr
    have hmult := mul_le_mul_of_nonneg_right hmass (show 0 ≤ 16*K by positivity)
    have hcalc : (1/(16*K))*(16*K) = 1 := by field_simp [ne_of_gt hkp]
    rw [hcalc] at hmult
    unfold R at hmult
    nlinarith
  exact hmass2

#print axioms FPT.centered_right_mass
/-- The corresponding negative interval has the same uniform mass bound. -/
theorem centered_left_mass {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (Z : Ω → ℝ) (K : ℝ) (hK : 1 ≤ K)
    (hZ : Measurable Z) (hZi : Integrable Z μ)
    (ha : Integrable (fun z => |Z z|) μ)
    (h2 : Integrable (fun z => (Z z)^2) μ)
    (h4 : Integrable (fun z => (Z z)^4) μ)
    (hm : ∫ z, Z z ∂μ = 0)
    (hv : ∫ z, (Z z)^2 ∂μ = 1)
    (hfour : ∫ z, (Z z)^4 ∂μ ≤ K) :
    1/(512*K^2) ≤ μ.real {z | Z z ∈ Set.Icc (-(32*K)) (-(1/(32*K)))} := by
  have h := centered_right_mass μ (fun z => -Z z) K hK hZ.neg hZi.neg
    (by simpa only [abs_neg] using ha)
    (by simpa only [neg_sq] using h2)
    (by simpa only [show (- (2:ℝ))^4 = (2:ℝ)^4 by norm_num, neg_pow, show (4:ℕ) % 2 = 0 by decide,
      Even.neg_pow (by decide : Even (4:ℕ))] using h4)
    (by rw [integral_neg, hm, neg_zero])
    (by simpa only [neg_sq] using hv)
    (by simpa only [Even.neg_pow (by decide : Even (4:ℕ))] using hfour)
  convert h using 2
  ext z
  simp only [Set.mem_setOf_eq, Set.mem_Icc]
  constructor <;> intro hz <;> constructor <;> linarith [hz.1,hz.2]

#print axioms FPT.centered_left_mass
/-- A positive amount of density mass on a finite interval forces a point
with positive density bounded below in terms of interval length. -/
theorem density_point_of_interval_mass (f : ℝ → ℝ) (a b R q : ℝ)
    (hab : a ≤ b) (hlen : b-a ≤ R) (hR : 0 < R) (hq : 0 < q)
    (hf : Integrable f volume)
    (hmass : q ≤ ∫ z in Set.Icc a b, f z) :
    ∃ z ∈ Set.Icc a b, q/(2*R) ≤ f z := by
  by_contra h
  push_neg at h
  have hc : IntegrableOn (fun _ : ℝ => q/(2*R)) (Set.Icc a b) volume :=
    integrableOn_const isCompact_Icc.measure_lt_top.ne
  have hi := setIntegral_mono_on hf.integrableOn hc measurableSet_Icc
    (fun z hz => le_of_lt (h z hz))
  rw [setIntegral_const, smul_eq_mul, Real.volume_real_Icc_of_le hab] at hi
  have hs : 0 ≤ q/(2*R) := by positivity
  have hc2 : (b-a) * (q/(2*R)) ≤ q/2 := by
    calc
      _ ≤ R * (q/(2*R)) := mul_le_mul_of_nonneg_right hlen hs
      _ = _ := by field_simp [ne_of_gt hR]
  linarith

/-- A genuine central density bound for any centered variance-one density
with finite bounded fourth moment and interval-quasiconcavity (unimodality).
This gives an elementary alternative to the more powerful classical
log-concavity theorem used in the paper. -/
theorem centered_unimodal_density_lower
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (f : ℝ → ℝ) (K : ℝ) (hK : 1 ≤ K)
    (hZi : Integrable (fun z : ℝ => z) μ)
    (ha : Integrable (fun z : ℝ => |z|) μ)
    (h2 : Integrable (fun z : ℝ => z^2) μ)
    (h4 : Integrable (fun z : ℝ => z^4) μ)
    (hm : ∫ z, z ∂μ = 0) (hv : ∫ z, z^2 ∂μ = 1)
    (hfour : ∫ z, z^4 ∂μ ≤ K)
    (hf : Integrable f volume)
    (hdensity : ∀ a b : ℝ, μ.real (Set.Icc a b) = ∫ z in Set.Icc a b, f z)
    (hunimodal : ∀ a b z : ℝ, a ≤ z → z ≤ b → min (f a) (f b) ≤ f z) :
    ∀ z ∈ Set.Icc (-(1/(32*K))) (1/(32*K)), 1/(32768*K^3) ≤ f z := by
  let R : ℝ := 32*K
  let δ : ℝ := 1/R
  let q : ℝ := 1/(512*K^2)
  have hkp : 0 < K := by linarith
  have hR : 0 < R := by unfold R; linarith
  have hδ : 0 < δ := by unfold δ; positivity
  have hq : 0 < q := by unfold q; positivity
  have hδR : δ ≤ R := by
    unfold δ
    apply (div_le_iff₀ hR).mpr
    unfold R
    nlinarith
  have hmR : q ≤ ∫ z in Set.Icc δ R, f z := by
    rw [← hdensity]
    exact centered_right_mass μ (fun z : ℝ => z) K hK measurable_id hZi ha h2 h4 hm hv hfour
  have hmL : q ≤ ∫ z in Set.Icc (-R) (-δ), f z := by
    rw [← hdensity]
    exact centered_left_mass μ (fun z : ℝ => z) K hK measurable_id hZi ha h2 h4 hm hv hfour
  obtain ⟨x, hx, hfx⟩ := density_point_of_interval_mass f (-R) (-δ) R q
    (by linarith) (by linarith) hR hq hf hmL
  obtain ⟨y, hy, hfy⟩ := density_point_of_interval_mass f δ R R q
    hδR (by linarith) hR hq hf hmR
  have hc : q/(2*R) = 1/(32768*K^3) := by
    unfold q R
    field_simp [ne_of_gt hkp]
    ring
  intro z hz
  rw [← hc]
  exact (le_min hfx hfy).trans (hunimodal x y z (hx.2.trans hz.1) (hz.2.trans hy.1))

#print axioms FPT.density_point_of_interval_mass
#print axioms FPT.centered_unimodal_density_lower
end FPT
