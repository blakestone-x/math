import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Exact period-two algebraic entropy-passage moment envelopes. Here c = coth(A/4) > 1,
and the positive-rate ratio formula is the normalized two-channel source discriminant. -/
namespace EntropyRingTwo
noncomputable section
set_option linter.unnecessarySeqFocus false
set_option linter.unusedVariables false

def affinityParam (c : ℝ) : ℝ := (c^2+1)/(2*c)
def rateB (c s t : ℝ) : ℝ := 2*s*t/(c*(s+t)^2)
def variance (c s t : ℝ) : ℝ := affinityParam c - rateB c s t
def inverseVariance (c s t : ℝ) : ℝ := (variance c s t)⁻¹
def skewSquared (a x : ℝ) : ℝ := x*(3*a-x)^2
def kurt (a x : ℝ) : ℝ := (12*a^2-6)*x+3*a-3*a*x^2
def kurtVertex (a : ℝ) : ℝ := (2*a^2-1)/a

theorem affinityParam_gt_one {c : ℝ} (hc : 1 < c) : 1 < affinityParam c := by
  unfold affinityParam
  apply (lt_div_iff₀ (by positivity)).2
  nlinarith [sq_pos_of_ne_zero (show c-1 ≠ 0 by linarith)]

theorem affinityParam_identity {c : ℝ} (hc : 0 < c) :
    affinityParam c - 1/(2*c) = c/2 := by
  unfold affinityParam
  field_simp
  <;> ring

theorem rateB_range {c s t : ℝ} (hc : 0 < c) (hs : 0 < s) (ht : 0 < t) :
    0 < rateB c s t ∧ rateB c s t ≤ 1/(2*c) := by
  unfold rateB
  constructor
  · positivity
  · apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    nlinarith [mul_nonneg hc.le (sq_nonneg (s-t))]

theorem rateB_surjective {c b : ℝ} (hc : 0 < c) (hb : 0 < b) (hbu : b ≤ 1/(2*c)) :
    ∃ s t : ℝ, 0 < s ∧ 0 < t ∧ rateB c s t = b := by
  have hprod : 2*c*b ≤ 1 := by
    have hh := (le_div_iff₀ (by positivity : 0 < 2*c)).1 hbu
    nlinarith
  let z := Real.sqrt (1-2*c*b)
  have hz0 : 0 ≤ z := Real.sqrt_nonneg _
  have hzsq : z^2 = 1-2*c*b := Real.sq_sqrt (by linarith)
  have hz1 : z < 1 := by
    have hh : 0 < 2*c*b := by positivity
    by_contra! hz
    nlinarith [sq_nonneg (z-1)]
  refine ⟨1+z,1-z,by linarith,by linarith,?_⟩
  unfold rateB
  have hsum : (1+z)+(1-z)=2 := by ring
  rw [hsum]
  apply (div_eq_iff (by positivity)).2
  nlinarith [hzsq]

theorem inverseVariance_range {c s t : ℝ} (hc : 1 < c) (hs : 0 < s) (ht : 0 < t) :
    1/affinityParam c < inverseVariance c s t ∧ inverseVariance c s t ≤ 2/c := by
  have hc0 : 0 < c := by linarith
  obtain ⟨hb,hbu⟩ := rateB_range hc0 hs ht
  have hv0 : c/2 ≤ variance c s t := by
    unfold variance
    rw [← affinityParam_identity hc0]
    linarith
  have hva : variance c s t < affinityParam c := by unfold variance; linarith
  have hv : 0 < variance c s t := by linarith
  have ha : 0 < affinityParam c := (affinityParam_gt_one hc).trans' zero_lt_one
  unfold inverseVariance
  constructor
  · rw [one_div, inv_lt_inv₀ ha hv]
    exact hva
  · have h₂ : 0 < c/2 := by positivity
    have hh := (inv_le_inv₀ hv h₂).2 hv0
    convert hh using 1
    field_simp

theorem inverseVariance_surjective {c x : ℝ} (hc : 1 < c)
    (hx : 1/affinityParam c < x) (hxu : x ≤ 2/c) :
    ∃ s t : ℝ, 0 < s ∧ 0 < t ∧ inverseVariance c s t = x := by
  have hc0 : 0 < c := by linarith
  have ha : 0 < affinityParam c := (affinityParam_gt_one hc).trans' zero_lt_one
  have hx0 : 0 < x := (by positivity : 0 < 1/affinityParam c).trans hx
  let v := x⁻¹
  let b := affinityParam c - v
  have hva : v < affinityParam c := by
    dsimp [v]
    have hh := (inv_lt_inv₀ hx0 (inv_pos.mpr ha)).2 (by simpa only [one_div] using hx)
    simpa only [inv_inv] using hh
  have hv0 : c/2 ≤ v := by
    dsimp [v]
    have hh := (inv_le_inv₀ (by positivity : 0 < 2/c) hx0).2 hxu
    convert hh using 1
    field_simp
  have hb : 0 < b := by dsimp [b]; linarith
  have hbu : b ≤ 1/(2*c) := by
    dsimp [b]
    linarith [affinityParam_identity hc0]
  obtain ⟨s,t,hs,ht,hbt⟩ := rateB_surjective hc0 hb hbu
  refine ⟨s,t,hs,ht,?_⟩
  rw [inverseVariance, variance, hbt]
  dsimp [b,v]
  simp

theorem skew_sq_gap (a x : ℝ) :
    skewSquared a a - skewSquared a x = (a-x)^2*(4*a-x) := by
  unfold skewSquared
  ring

theorem skew_global {a x : ℝ} (ha : 0 ≤ a) (hx : x ≤ 4*a) :
    skewSquared a x ≤ skewSquared a a := by
  have h := mul_nonneg (sq_nonneg (a-x)) (sub_nonneg.mpr hx)
  rw [← skew_sq_gap] at h
  linarith

theorem skew_mono_left {a x y : ℝ} (ha : 0 ≤ a) (hxy : x ≤ y) (hy : y ≤ a) :
    skewSquared a x ≤ skewSquared a y := by
  have hq : (a-y)^2 ≤ (a-x)^2 := by
    nlinarith [sub_nonneg.mpr hy, sub_nonneg.mpr (hxy.trans hy),
      mul_nonneg (sub_nonneg.mpr hxy) (show 0 ≤ 2*a-x-y by linarith)]
  have hf : 4*a-y ≤ 4*a-x := by linarith
  have hp : 0 ≤ 4*a-x := by linarith
  have h := mul_le_mul hq hf (by linarith : 0 ≤ 4*a-y) (sq_nonneg (a-x))
  rw [← skew_sq_gap, ← skew_sq_gap] at h
  linarith

theorem skew_truncated_max {a L x : ℝ} (ha : 0 ≤ a) (hL : L ≤ 4*a) (hx : x ≤ L) :
    skewSquared a x ≤ skewSquared a (min L a) := by
  by_cases h : L ≤ a
  · rw [min_eq_left h]
    exact skew_mono_left ha hx h
  · rw [min_eq_right (le_of_not_ge h)]
    exact skew_global ha (hx.trans hL)

theorem kurt_gap {a : ℝ} (ha : 0 < a) (x : ℝ) :
    kurt a (kurtVertex a) - kurt a x = 3*a*(kurtVertex a-x)^2 := by
  unfold kurt kurtVertex
  field_simp
  <;> ring

theorem kurt_truncated_max {a L x : ℝ} (ha : 0 < a) (hx : x ≤ L) :
    kurt a x ≤ kurt a (min L (kurtVertex a)) := by
  by_cases h : L ≤ kurtVertex a
  · rw [min_eq_left h]
    have hq : (kurtVertex a-L)^2 ≤ (kurtVertex a-x)^2 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hx)
          (show 0 ≤ 2*kurtVertex a-x-L by linarith)]
    have hh := mul_le_mul_of_nonneg_left hq (by positivity : 0 ≤ 3*a)
    rw [← kurt_gap ha, ← kurt_gap ha] at hh
    linarith
  · rw [min_eq_right (le_of_not_ge h)]
    have hh := mul_nonneg (by positivity : 0 ≤ 3*a) (sq_nonneg (kurtVertex a-x))
    rw [← kurt_gap ha] at hh
    linarith

theorem skew_rate_maximum {c : ℝ} (hc : 1 < c) :
    (∀ s t : ℝ, 0 < s → 0 < t →
      skewSquared (affinityParam c) (inverseVariance c s t) ≤
        skewSquared (affinityParam c) (min (2/c) (affinityParam c))) ∧
    (∃ s t : ℝ, 0 < s ∧ 0 < t ∧ inverseVariance c s t = min (2/c) (affinityParam c)) := by
  have hc0 : 0 < c := by linarith
  have ha := affinityParam_gt_one hc
  have htop : 2/c ≤ 4*affinityParam c := by
    unfold affinityParam
    apply (div_le_iff₀ hc0).2
    field_simp
    nlinarith
  constructor
  · intro s t hs ht
    exact skew_truncated_max (by linarith) htop (inverseVariance_range hc hs ht).2
  · apply inverseVariance_surjective hc
    · apply lt_min
      · apply (div_lt_div_iff₀ (by linarith) hc0).2
        unfold affinityParam
        field_simp
        nlinarith
      · apply (div_lt_iff₀ (by linarith)).2
        nlinarith
    · exact min_le_left _ _

theorem kurt_rate_maximum {c : ℝ} (hc : 1 < c) :
    (∀ s t : ℝ, 0 < s → 0 < t →
      kurt (affinityParam c) (inverseVariance c s t) ≤
        kurt (affinityParam c) (min (2/c) (kurtVertex (affinityParam c)))) ∧
    (∃ s t : ℝ, 0 < s ∧ 0 < t ∧ inverseVariance c s t = min (2/c) (kurtVertex (affinityParam c))) := by
  have hc0 : 0 < c := by linarith
  have ha := affinityParam_gt_one hc
  constructor
  · intro s t hs ht
    exact kurt_truncated_max (by linarith) (inverseVariance_range hc hs ht).2
  · apply inverseVariance_surjective hc
    · apply lt_min
      · apply (div_lt_div_iff₀ (by linarith) hc0).2
        unfold affinityParam
        field_simp
        nlinarith
      · unfold kurtVertex
        apply (div_lt_div_iff_of_pos_right (by linarith)).2
        nlinarith
    · exact min_le_left _ _

theorem skew_kink_condition {c : ℝ} (hc : 1 < c) :
    2/c ≤ affinityParam c ↔ 3 ≤ c^2 := by
  have hc0 : 0 < c := by linarith
  unfold affinityParam
  rw [div_le_div_iff₀ hc0 (by positivity)]
  constructor <;> intro h <;> nlinarith

theorem kurt_kink_condition {c : ℝ} (hc : 1 < c) :
    2/c ≤ kurtVertex (affinityParam c) ↔ 0 ≤ c^4-2*c^2-1 := by
  have hc0 : 0 < c := by linarith
  have ha := affinityParam_gt_one hc
  unfold kurtVertex
  rw [div_le_div_iff₀ hc0 (by linarith)]
  unfold affinityParam
  field_simp
  constructor <;> intro h <;> nlinarith

theorem skew_original_formula {a v : ℝ} (hv : 0 < v) :
    skewSquared a v⁻¹ = (3*a*v-1)^2/v^3 := by
  unfold skewSquared
  field_simp <;> ring

theorem kurt_original_formula {a v : ℝ} (hv : 0 < v) :
    kurt a v⁻¹ = ((12*a^2-6)*v+3*a*v^2-3*a)/v^2 := by
  unfold kurt
  field_simp <;> ring

theorem skew_vertex_value (a : ℝ) : skewSquared a a = 4*a^3 := by
  unfold skewSquared
  ring

theorem kurt_vertex_value {a : ℝ} (ha : 0 < a) :
    kurt a (kurtVertex a) = 12*a^3-9*a+3/a := by
  unfold kurt kurtVertex
  field_simp <;> ring

theorem kurt_kink_sqrt {c : ℝ} (hc : 1 < c) :
    2/c ≤ kurtVertex (affinityParam c) ↔ 1+Real.sqrt 2 ≤ c^2 := by
  rw [kurt_kink_condition hc]
  have hcs : 0 ≤ c^2-1 := by nlinarith
  have hs : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg _
  have hssq : (Real.sqrt 2)^2 = 2 := Real.sq_sqrt (by norm_num)
  constructor
  · intro h
    have hh : (Real.sqrt 2)^2 ≤ (c^2-1)^2 := by rw [hssq]; nlinarith
    have h' := (sq_le_sq₀ hs hcs).mp hh
    linarith
  · intro h
    have hh := (sq_le_sq₀ hs hcs).mpr (show Real.sqrt 2 ≤ c^2-1 by linarith)
    rw [hssq] at hh
    nlinarith

def sourceSkew (a v : ℝ) : ℝ := (3*a*v-1)/Real.sqrt (v^3)

theorem sourceSkew_square {a v : ℝ} (hv : 0 < v) :
    sourceSkew a v ^ 2 = skewSquared a v⁻¹ := by
  rw [skew_original_formula hv]
  unfold sourceSkew
  rw [div_pow, Real.sq_sqrt (by positivity)]

theorem sourceSkew_nonneg {c v : ℝ} (hc : 1 < c) (hv : c/2 ≤ v) :
    0 ≤ sourceSkew (affinityParam c) v := by
  have hc0 : 0 < c := by linarith
  have ha : 0 ≤ affinityParam c := by linarith [affinityParam_gt_one hc]
  have hprod := mul_le_mul_of_nonneg_left hv ha
  have heq : affinityParam c * (c/2) = (c^2+1)/4 := by
    unfold affinityParam
    field_simp <;> ring
  rw [heq] at hprod
  unfold sourceSkew
  exact div_nonneg (by nlinarith) (Real.sqrt_nonneg _)

theorem sourceSkew_rate_maximum {c : ℝ} (hc : 1 < c) :
    ∃ s t : ℝ, 0 < s ∧ 0 < t ∧
      inverseVariance c s t = min (2/c) (affinityParam c) ∧
      ∀ u v : ℝ, 0 < u → 0 < v →
        sourceSkew (affinityParam c) (variance c u v) ≤
          sourceSkew (affinityParam c) (variance c s t) := by
  have hh := skew_rate_maximum hc
  obtain ⟨s,t,hs,ht,hst⟩ := hh.2
  refine ⟨s,t,hs,ht,hst,?_⟩
  intro u v hu hv
  have hcv : 0 < c := by linarith
  have hlow (p q : ℝ) (hp : 0 < p) (hq : 0 < q) : c/2 ≤ variance c p q := by
    have hb := (rateB_range hcv hp hq).2
    unfold variance
    linarith [affinityParam_identity hcv]
  have hvuv := hlow u v hu hv
  have hvst := hlow s t hs ht
  apply (sq_le_sq₀ (sourceSkew_nonneg hc hvuv) (sourceSkew_nonneg hc hvst)).mp
  rw [sourceSkew_square (by linarith : 0 < variance c u v),
    sourceSkew_square (by linarith : 0 < variance c s t)]
  change skewSquared (affinityParam c) (inverseVariance c u v) ≤
    skewSquared (affinityParam c) (inverseVariance c s t)
  rw [hst]
  exact hh.1 u v hu hv

#print axioms kurt_kink_sqrt
#print axioms sourceSkew_square
#print axioms sourceSkew_nonneg
#print axioms sourceSkew_rate_maximum
#print axioms skew_original_formula
#print axioms kurt_original_formula
#print axioms skew_vertex_value
#print axioms kurt_vertex_value
#print axioms rateB_surjective
#print axioms inverseVariance_range
#print axioms inverseVariance_surjective
#print axioms skew_rate_maximum
#print axioms kurt_rate_maximum
#print axioms skew_kink_condition
#print axioms kurt_kink_condition
end
end EntropyRingTwo
