module

public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum

@[expose] public section

open MeasureTheory Set

namespace FPT

/-- Exponential convolution written as a one-sided weighted cumulative integral. -/
noncomputable def expSmooth (r : ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  r * Real.exp (-r*x) * ∫ t in Iic x, Real.exp (r*t) * f t

theorem expWeight_integrable_Iic (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t) (z : ℝ) :
    IntegrableOn (fun t => Real.exp (r*t) * f t) (Iic z) volume := by
  have hfI : IntegrableOn f (Iic z) volume := hf.integrableOn
  refine (hfI.const_mul (Real.exp (r*z))).mono' ?_ ?_
  · exact (((measurable_const.mul measurable_id).exp).mul hfm).aestronglyMeasurable
  · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Iic] with t ht
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (Real.exp_nonneg _) (hfn t))]
    exact mul_le_mul_of_nonneg_right
      (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht hr.le)) (hfn t)

theorem expWeight_Ioc_integral (r : ℝ) (hr : 0 < r) (x z : ℝ) (hxz : x ≤ z) :
    ∫ t in Ioc x z, Real.exp (r*t) = (Real.exp (r*z)-Real.exp (r*x))/r := by
  have h := setIntegral_union (Iic_disjoint_Ioc (le_refl x)) measurableSet_Ioc
    (integrableOn_exp_mul_Iic hr x)
    ((integrableOn_exp_mul_Iic hr z).mono_set Ioc_subset_Iic_self)
  rw [Iic_union_Ioc_eq_Iic hxz, integral_exp_mul_Iic hr x, integral_exp_mul_Iic hr z] at h
  calc
    _ = Real.exp (r*z)/r-Real.exp (r*x)/r := by linarith
    _ = _ := (sub_div _ _ _).symm

theorem expSmooth_bridge (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (x z : ℝ) (hxz : x ≤ z) :
    expSmooth r f z =
      Real.exp (-r*(z-x)) * expSmooth r f x +
        r * Real.exp (-r*z) * ∫ t in Ioc x z, Real.exp (r*t) * f t := by
  have hxI := expWeight_integrable_Iic r hr f hf hfm hfn x
  have hzI := expWeight_integrable_Iic r hr f hf hfm hfn z
  have hi := setIntegral_union (Iic_disjoint_Ioc (le_refl x)) measurableSet_Ioc
    hxI (hzI.mono_set Ioc_subset_Iic_self)
  rw [Iic_union_Ioc_eq_Iic hxz] at hi
  have he : Real.exp (-r*(z-x)) * Real.exp (-r*x) = Real.exp (-r*z) := by
    rw [← Real.exp_add]
    congr 1
    ring
  unfold expSmooth
  rw [hi]
  calc
    _ = (r * Real.exp (-r*z)) * (∫ t in Iic x, Real.exp (r*t)*f t) +
      (r * Real.exp (-r*z)) * (∫ t in Ioc x z, Real.exp (r*t)*f t) := by ring
    _ = _ := by rw [← he]; ring

theorem expWeight_bridge_coeff (r : ℝ) (hr : 0 < r) (x z : ℝ) (hxz : x ≤ z) :
    r * Real.exp (-r*z) * (∫ t in Ioc x z, Real.exp (r*t)) =
      1 - Real.exp (-r*(z-x)) := by
  rw [expWeight_Ioc_integral r hr x z hxz]
  have he1 : Real.exp (-r*z) * Real.exp (r*z) = 1 := by
    rw [← Real.exp_add, show -r*z+r*z=0 by ring, Real.exp_zero]
  have he2 : Real.exp (-r*z) * Real.exp (r*x) = Real.exp (-r*(z-x)) := by
    rw [← Real.exp_add]
    congr 1
    ring
  calc
    _ = Real.exp (-r*z)*Real.exp (r*z) - Real.exp (-r*z)*Real.exp (r*x) := by
      field_simp [ne_of_gt hr]
    _ = _ := by rw [he1,he2]

/-- If the original density lies between L and U over (x,z], the smoothed
density is squeezed by the exact two endpoint exponential recurrence. -/
theorem expSmooth_bridge_bounds (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (x z L U : ℝ) (hxz : x ≤ z)
    (hL : ∀ t ∈ Ioc x z, L ≤ f t) (hU : ∀ t ∈ Ioc x z, f t ≤ U) :
    let w := Real.exp (-r*(z-x))
    w * expSmooth r f x + (1-w)*L ≤ expSmooth r f z ∧
      expSmooth r f z ≤ w * expSmooth r f x + (1-w)*U := by
  dsimp only
  have hbase := (integrableOn_exp_mul_Iic hr z).mono_set (Ioc_subset_Iic_self : Ioc x z ⊆ Iic z)
  have hfun := (expWeight_integrable_Iic r hr f hf hfm hfn z).mono_set
    (Ioc_subset_Iic_self : Ioc x z ⊆ Iic z)
  have hlow := setIntegral_mono_on (hbase.const_mul L) hfun measurableSet_Ioc
    (fun t ht => by
      rw [mul_comm L]
      exact mul_le_mul_of_nonneg_left (hL t ht) (Real.exp_nonneg _))
  have hupp := setIntegral_mono_on hfun (hbase.const_mul U) measurableSet_Ioc
    (fun t ht => by
      rw [mul_comm U]
      exact mul_le_mul_of_nonneg_left (hU t ht) (Real.exp_nonneg _))
  rw [integral_const_mul] at hlow hupp
  have hp : 0 ≤ r * Real.exp (-r*z) := mul_nonneg hr.le (Real.exp_nonneg _)
  have hlow' := mul_le_mul_of_nonneg_left hlow hp
  have hupp' := mul_le_mul_of_nonneg_left hupp hp
  have hcoef := expWeight_bridge_coeff r hr x z hxz
  have hbridge := expSmooth_bridge r hr f hf hfm hfn x z hxz
  constructor <;> rw [hbridge]
  · calc
      _ = Real.exp (-r*(z-x)) * expSmooth r f x +
          r * Real.exp (-r*z)*(L*(∫ t in Ioc x z, Real.exp (r*t))) := by
            rw [← hcoef]; ring
      _ ≤ _ := add_le_add_right hlow' _
  · calc
      _ ≤ Real.exp (-r*(z-x)) * expSmooth r f x +
          r * Real.exp (-r*z)*(U*(∫ t in Ioc x z, Real.exp (r*t))) := add_le_add_right hupp' _
      _ = _ := by rw [← hcoef]; ring

theorem expSmooth_le_f_before_mode (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (m x : ℝ) (hx : x ≤ m) (hinc : MonotoneOn f (Iic m)) :
    expSmooth r f x ≤ f x := by
  have hfun := expWeight_integrable_Iic r hr f hf hfm hfn x
  have hb := (integrableOn_exp_mul_Iic hr x).const_mul (f x)
  have hI := setIntegral_mono_on hfun hb measurableSet_Iic (fun t ht => by
    rw [mul_comm (f x)]
    exact mul_le_mul_of_nonneg_left (hinc (ht.trans hx) hx ht) (Real.exp_nonneg _))
  rw [integral_const_mul, integral_exp_mul_Iic hr x] at hI
  have hk := mul_le_mul_of_nonneg_left hI (mul_nonneg hr.le (Real.exp_nonneg (-r*x)))
  unfold expSmooth
  apply hk.trans
  have he : Real.exp (-r*x) * Real.exp (r*x) = 1 := by
    rw [← Real.exp_add, show -r*x+r*x=0 by ring, Real.exp_zero]
  calc
    _ = f x * (Real.exp (-r*x)*Real.exp (r*x)) := by
      field_simp [ne_of_gt hr]
    _ ≤ _ := by rw [he,mul_one]

theorem expSmooth_mono_before_mode (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (m : ℝ) (hinc : MonotoneOn f (Iic m)) :
    MonotoneOn (expSmooth r f) (Iic m) := by
  intro x hx z hz hxz
  have hl : ∀ t ∈ Ioc x z, f x ≤ f t := fun t ht => hinc hx (ht.2.trans hz) ht.1.le
  have hu : ∀ t ∈ Ioc x z, f t ≤ f z := fun t ht => hinc (ht.2.trans hz) hz ht.2
  have hb := (expSmooth_bridge_bounds r hr f hf hfm hfn x z (f x) (f z) hxz hl hu).1
  have hw : Real.exp (-r*(z-x)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hxz)])
  have hfx := expSmooth_le_f_before_mode r hr f hf hfm hfn m x hx hinc
  nlinarith [mul_nonneg (sub_nonneg.mpr hw) (sub_nonneg.mpr hfx)]

theorem expSmooth_no_valley_after_mode (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (m x z b : ℝ) (hdec : AntitoneOn f (Ici m))
    (hmx : m ≤ x) (hxz : x ≤ z) (hzb : z ≤ b)
    (hfall : expSmooth r f z < expSmooth r f x) :
    expSmooth r f b ≤ expSmooth r f z := by
  have hlow : ∀ t ∈ Ioc x z, f z ≤ f t := fun t ht =>
    hdec (hmx.trans ht.1.le) (hmx.trans hxz) ht.2
  have hupp : ∀ t ∈ Ioc x z, f t ≤ f x := fun t ht =>
    hdec hmx (hmx.trans ht.1.le) ht.1.le
  have hb := (expSmooth_bridge_bounds r hr f hf hfm hfn x z (f z) (f x) hxz hlow hupp).1
  have hw0 : 0 < Real.exp (-r*(z-x)) := Real.exp_pos _
  have hw1 : Real.exp (-r*(z-x)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hxz)])
  have hfz : f z ≤ expSmooth r f z := by
    by_contra hn
    have hfnz : expSmooth r f z < f z := lt_of_not_ge hn
    nlinarith [mul_pos hw0 (sub_pos.mpr hfall),
      mul_nonneg (sub_nonneg.mpr hw1) (sub_nonneg.mpr hfnz.le)]
  have hlow' : ∀ t ∈ Ioc z b, f b ≤ f t := fun t ht =>
    hdec ((hmx.trans hxz).trans ht.1.le) ((hmx.trans hxz).trans hzb) ht.2
  have hupp' : ∀ t ∈ Ioc z b, f t ≤ f z := fun t ht =>
    hdec (hmx.trans hxz) ((hmx.trans hxz).trans ht.1.le) ht.1.le
  have hb' := (expSmooth_bridge_bounds r hr f hf hfm hfn z b (f b) (f z) hzb hlow' hupp').2
  have hw : Real.exp (-r*(b-z)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hzb)])
  nlinarith [mul_nonneg (sub_nonneg.mpr hw) (sub_nonneg.mpr hfz)]

/-- The actual one-sided exponential convolution of any nonnegative integrable
unimodal density has the interval quasiconcavity needed by the uniform central
density theorem. No logarithmic concavity is assumed in this proof. -/
theorem expSmooth_quasiconcave (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (m : ℝ) (hinc : MonotoneOn f (Iic m)) (hdec : AntitoneOn f (Ici m)) :
    ∀ a z b : ℝ, a ≤ z → z ≤ b →
      min (expSmooth r f a) (expSmooth r f b) ≤ expSmooth r f z := by
  intro a z b haz hzb
  by_cases ha : expSmooth r f a ≤ expSmooth r f z
  · exact (min_le_left _ _).trans ha
  have hfall : expSmooth r f z < expSmooth r f a := lt_of_not_ge ha
  have hmz : m ≤ z := by
    by_contra hm
    exact ha (expSmooth_mono_before_mode r hr f hf hfm hfn m hinc
      (haz.trans (le_of_lt (lt_of_not_ge hm))) (le_of_lt (lt_of_not_ge hm)) haz)
  let x := max a m
  have hmx : m ≤ x := le_max_right _ _
  have hxz : x ≤ z := max_le haz hmz
  have hax : expSmooth r f a ≤ expSmooth r f x := by
    rcases le_total a m with ham | hma
    · rw [show x=m from max_eq_right ham]
      exact expSmooth_mono_before_mode r hr f hf hfm hfn m hinc ham (Set.mem_Iic.mpr (le_refl m)) ham
    · rw [show x=a from max_eq_left hma]
  have hb := expSmooth_no_valley_after_mode r hr f hf hfm hfn m x z b hdec
    hmx hxz hzb (hfall.trans_le hax)
  exact (min_le_right _ _).trans hb

#print axioms FPT.expSmooth_bridge
#print axioms FPT.expSmooth_bridge_bounds
#print axioms FPT.expSmooth_quasiconcave
/-- A single lower recurrence, requiring no upper bound on f. -/
theorem expSmooth_bridge_lower (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (x z L : ℝ) (hxz : x ≤ z) (hL : ∀ t ∈ Ioc x z, L ≤ f t) :
    Real.exp (-r*(z-x)) * expSmooth r f x +
      (1-Real.exp (-r*(z-x)))*L ≤ expSmooth r f z := by
  have hbase := (integrableOn_exp_mul_Iic hr z).mono_set (Ioc_subset_Iic_self : Ioc x z ⊆ Iic z)
  have hfun := (expWeight_integrable_Iic r hr f hf hfm hfn z).mono_set
    (Ioc_subset_Iic_self : Ioc x z ⊆ Iic z)
  have hlow := setIntegral_mono_on (hbase.const_mul L) hfun measurableSet_Ioc
    (fun t ht => by rw [mul_comm L]; exact mul_le_mul_of_nonneg_left (hL t ht) (Real.exp_nonneg _))
  rw [integral_const_mul] at hlow
  have hlow' := mul_le_mul_of_nonneg_left hlow (mul_nonneg hr.le (Real.exp_nonneg (-r*z)))
  have hcoef := expWeight_bridge_coeff r hr x z hxz
  rw [expSmooth_bridge r hr f hf hfm hfn x z hxz]
  calc
    _ = Real.exp (-r*(z-x)) * expSmooth r f x +
          r * Real.exp (-r*z)*(L*(∫ t in Ioc x z, Real.exp (r*t))) := by
            rw [← hcoef]; ring
    _ ≤ _ := add_le_add_right hlow' _

/-- A single upper recurrence, requiring no lower bound beyond nonnegativity. -/
theorem expSmooth_bridge_upper (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (x z U : ℝ) (hxz : x ≤ z) (hU : ∀ t ∈ Ioc x z, f t ≤ U) :
    expSmooth r f z ≤ Real.exp (-r*(z-x)) * expSmooth r f x +
      (1-Real.exp (-r*(z-x)))*U :=
  (expSmooth_bridge_bounds r hr f hf hfm hfn x z 0 U hxz (fun t _ => hfn t) hU).2

/-- The smoothed value cannot exceed a uniform upper bound for all earlier
values of the original density. -/
theorem expSmooth_le_f_if_left_bound (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (x : ℝ) (hbound : ∀ t ≤ x, f t ≤ f x) : expSmooth r f x ≤ f x := by
  have hfun := expWeight_integrable_Iic r hr f hf hfm hfn x
  have hb := (integrableOn_exp_mul_Iic hr x).const_mul (f x)
  have hI := setIntegral_mono_on hfun hb measurableSet_Iic (fun t ht => by
    rw [mul_comm (f x)]
    exact mul_le_mul_of_nonneg_left (hbound t ht) (Real.exp_nonneg _))
  rw [integral_const_mul, integral_exp_mul_Iic hr x] at hI
  have hk := mul_le_mul_of_nonneg_left hI (mul_nonneg hr.le (Real.exp_nonneg (-r*x)))
  unfold expSmooth
  apply hk.trans
  have he : Real.exp (-r*x) * Real.exp (r*x) = 1 := by
    rw [← Real.exp_add, show -r*x+r*x=0 by ring, Real.exp_zero]
  calc
    _ = f x * (Real.exp (-r*x)*Real.exp (r*x)) := by field_simp [ne_of_gt hr]
    _ ≤ _ := by rw [he,mul_one]

/-- Stronger direct convolution quasiconcavity: no existence of a mode,
continuity, or attainment hypothesis. It therefore applies iteratively to
nonnegative integrable quasiconcave densities. -/
theorem expSmooth_quasiconcave_general (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ t, 0 ≤ f t)
    (hqc : ∀ a z b : ℝ, a ≤ z → z ≤ b → min (f a) (f b) ≤ f z) :
    ∀ a z b : ℝ, a ≤ z → z ≤ b →
      min (expSmooth r f a) (expSmooth r f b) ≤ expSmooth r f z := by
  intro a z b haz hzb
  by_cases ha : expSmooth r f a ≤ expSmooth r f z
  · exact (min_le_left _ _).trans ha
  have hfall : expSmooth r f z < expSmooth r f a := lt_of_not_ge ha
  have hw0 : 0 < Real.exp (-r*(z-a)) := Real.exp_pos _
  have hw1 : Real.exp (-r*(z-a)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr haz)])
  have haf : f z ≤ f a := by
    by_contra hh
    have hlt : f a < f z := lt_of_not_ge hh
    have hbound : ∀ t ≤ a, f t ≤ f a := by
      intro t ht
      by_contra ht'
      exact (not_lt_of_ge (hqc t a z ht haz)) (lt_min (lt_of_not_ge ht') hlt)
    have hya := expSmooth_le_f_if_left_bound r hr f hf hfm hfn a hbound
    have hL : ∀ t ∈ Ioc a z, f a ≤ f t := by
      intro t ht
      simpa only [min_eq_left hlt.le] using hqc a t z ht.1.le ht.2
    have hbridge := expSmooth_bridge_lower r hr f hf hfm hfn a z (f a) haz hL
    nlinarith [mul_nonneg (sub_nonneg.mpr hw1) (sub_nonneg.mpr hya)]
  have hL : ∀ t ∈ Ioc a z, f z ≤ f t := by
    intro t ht
    simpa only [min_eq_right haf] using hqc a t z ht.1.le ht.2
  have hbridge := expSmooth_bridge_lower r hr f hf hfm hfn a z (f z) haz hL
  have hfz : f z ≤ expSmooth r f z := by
    by_contra hn
    have hfnz : expSmooth r f z < f z := lt_of_not_ge hn
    nlinarith [mul_pos hw0 (sub_pos.mpr hfall),
      mul_nonneg (sub_nonneg.mpr hw1) (sub_nonneg.mpr hfnz.le)]
  have hlater : ∀ t ≥ z, f t ≤ f z := by
    intro t ht
    by_contra hh
    have hlt : f z < f t := lt_of_not_ge hh
    have hbound : ∀ q ≤ z, f q ≤ f z := by
      intro q hq
      by_contra hh'
      exact (not_lt_of_ge (hqc q z t hq ht)) (lt_min (lt_of_not_ge hh') hlt)
    have hinc : MonotoneOn f (Iic z) := by
      intro q hq u hu hqu
      have hqt : f q ≤ f t := (hbound q hq).trans hlt.le
      simpa only [min_eq_left hqt] using hqc q u t hqu (hu.trans ht)
    exact ha (expSmooth_mono_before_mode r hr f hf hfm hfn z hinc
      haz (Set.mem_Iic.mpr (le_refl z)) haz)
  have hub : ∀ t ∈ Ioc z b, f t ≤ f z := fun t ht => hlater t ht.1.le
  have hupper := expSmooth_bridge_upper r hr f hf hfm hfn z b (f z) hzb hub
  have hw : Real.exp (-r*(b-z)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hzb)])
  have hyb : expSmooth r f b ≤ expSmooth r f z := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hw) (sub_nonneg.mpr hfz)]
  exact (min_le_right _ _).trans hyb

#print axioms FPT.expSmooth_quasiconcave_general
end FPT
