import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.SpecialFunctions.Basic
import Mathlib.Tactic

open MeasureTheory Set
namespace RobinRadius

theorem strictConvex_negativePower (r : ℝ) (hr : r < 0) :
    StrictConvexOn ℝ (Ioi 0) (fun x : ℝ => x ^ r) := by
  apply strictConvexOn_of_deriv2_pos' (convex_Ioi _)
  · intro x hx
    exact (Real.continuousAt_rpow_const _ _ (Or.inl (ne_of_gt hx))).continuousWithinAt
  · intro x hx
    change 0 < deriv (deriv (fun x : ℝ => x ^ r)) x
    rw [Real.deriv_rpow_const', deriv_const_mul_field, Real.deriv_rpow_const]
    have hp := Real.rpow_pos_of_pos hx (r - 1 - 1)
    have hr' : r-1 < 0 := by linarith
    have hprod : 0 < r*(r-1) := mul_pos_of_neg_of_neg hr hr'
    nlinarith [mul_pos hprod hp]

theorem negativePower_jensen (r : ℝ) (hr : r < 0) (a b c d : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (hcd : c+d=1) :
    (c*a+d*b)^r ≤ c*a^r+d*b^r ∧
    ((c*a+d*b)^r = c*a^r+d*b^r ↔ a=b) := by
  have h := strictConvex_negativePower r hr
  refine ⟨?_,?_⟩
  · exact h.convexOn.2 ha hb hc.le hd.le hcd
  · constructor
    · intro he
      by_contra hab
      exact (ne_of_lt (h.2 ha hb hab hc hd hcd)) he
    · intro hab
      rw [hab, ← add_mul, hcd, one_mul, ← add_mul, hcd, one_mul]

variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)

noncomputable def powerMean (r : ℝ) (U : Ω → ℝ) : ℝ :=
  (∫ x, (U x)^r ∂μ)^(r⁻¹)

theorem powerMean_pos (r : ℝ) (U : Ω → ℝ)
    (h : 0 < ∫ x, (U x)^r ∂μ) : 0 < powerMean μ r U :=
  Real.rpow_pos_of_pos h _

theorem powerMean_inverse (r : ℝ) (hr : r ≠ 0) (U : Ω → ℝ)
    (h : 0 ≤ ∫ x, (U x)^r ∂μ) :
    (powerMean μ r U)^r = ∫ x, (U x)^r ∂μ := by
  unfold powerMean
  exact Real.rpow_inv_rpow h hr

theorem normalized_mean (r : ℝ) (hr : r < 0) (U V : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hV : ∀ x, 0 < V x)
    (iU : Integrable (fun x => (U x)^r) μ)
    (iV : Integrable (fun x => (V x)^r) μ)
    (c d : ℝ) (hc : 0 < c) (hd : 0 < d) (hcd : c+d=1)
    (mU : ∫ x, (U x)^r ∂μ = 1) (mV : ∫ x, (V x)^r ∂μ = 1)
    (iMix : Integrable (fun x => (c*U x+d*V x)^r) μ) :
    (∫ x, (c*U x+d*V x)^r ∂μ) ≤ 1 ∧
    ((∫ x, (c*U x+d*V x)^r ∂μ) = 1 ↔ U =ᵐ[μ] V) := by
  let f : Ω → ℝ := fun x => c*(U x)^r+d*(V x)^r
  let g : Ω → ℝ := fun x => (c*U x+d*V x)^r
  have iF : Integrable f μ := (iU.const_mul c).add (iV.const_mul d)
  have hF : ∫ x, f x ∂μ = 1 := by
    dsimp [f]
    rw [integral_add (iU.const_mul c) (iV.const_mul d), integral_const_mul,
      integral_const_mul,mU,mV,mul_one,mul_one,hcd]
  have hle : ∀ x, g x ≤ f x := fun x =>
    (negativePower_jensen r hr (U x) (V x) c d (hU x) (hV x) hc hd hcd).1
  have iD : Integrable (fun x => f x-g x) μ := iF.sub iMix
  have hD : ∀ x, 0 ≤ f x-g x := fun x => sub_nonneg.mpr (hle x)
  have dI : (∫ x, f x-g x ∂μ) = 1 - ∫ x, g x ∂μ := by
    rw [integral_sub iF iMix,hF]
  refine ⟨?_,?_⟩
  · change (∫ x, g x ∂μ) ≤ 1
    rw [← hF]
    exact integral_mono iMix iF hle
  · change ((∫ x, g x ∂μ)=1 ↔ U =ᵐ[μ] V)
    constructor
    · intro he
      have hz : ∫ x, f x-g x ∂μ = 0 := by rw [dI,he,sub_self]
      have ha := (integral_eq_zero_iff_of_nonneg_ae (Filter.Eventually.of_forall hD) iD).1 hz
      filter_upwards [ha] with x hx
      apply (negativePower_jensen r hr (U x) (V x) c d (hU x) (hV x) hc hd hcd).2.1
      exact (sub_eq_zero.mp hx).symm
    · intro he
      rw [←hF]
      apply integral_congr_ae
      filter_upwards [he] with x hx
      exact (negativePower_jensen r hr (U x) (V x) c d (hU x) (hV x) hc hd hcd).2.2 hx

theorem positivePower_measurable (r : ℝ) (U : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hm : Measurable U) :
    Measurable (fun x => (U x)^r) := by
  simp only [Real.rpow_def_of_pos (hU _)]
  exact Real.measurable_exp.comp ((Real.measurable_log.comp hm).mul_const r)

theorem positivePower_integral_pos [NeZero μ] (r : ℝ) (U : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (iU : Integrable (fun x => (U x)^r) μ) :
    0 < ∫ x, (U x)^r ∂μ := by
  rw [integral_pos_iff_support_of_nonneg (fun x => (Real.rpow_pos_of_pos (hU x) r).le) iU]
  have h : Function.support (fun x => (U x)^r) = univ := by
    ext x
    simp [Function.mem_support, (Real.rpow_pos_of_pos (hU x) r).ne']
  rw [h]
  exact pos_iff_ne_zero.mpr (Measure.measure_univ_ne_zero.mpr (NeZero.ne μ))

theorem mix_integrable (r : ℝ) (hr : r < 0) (U V : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hV : ∀ x, 0 < V x)
    (mU : Measurable U) (mV : Measurable V)
    (iU : Integrable (fun x => (U x)^r) μ)
    (iV : Integrable (fun x => (V x)^r) μ)
    (c d : ℝ) (hc : 0 < c) (hd : 0 < d) (hcd : c+d=1) :
    Integrable (fun x => (c*U x+d*V x)^r) μ := by
  have hp (x : Ω) : 0 < c*U x+d*V x := add_pos (mul_pos hc (hU x)) (mul_pos hd (hV x))
  have hm : Measurable (fun x => c*U x+d*V x) := (mU.const_mul c).add (mV.const_mul d)
  apply ((iU.const_mul c).add (iV.const_mul d)).mono'
  · exact (positivePower_measurable r _ hp hm).aestronglyMeasurable
  · apply Filter.Eventually.of_forall
    intro x
    rw [Real.norm_of_nonneg (Real.rpow_pos_of_pos (hp x) r).le]
    exact (negativePower_jensen r hr (U x) (V x) c d (hU x) (hV x) hc hd hcd).1

theorem normalized_div (r : ℝ) (hr : r < 0) (U : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (iU : Integrable (fun x => (U x)^r) μ)
    (hI : 0 < ∫ x, (U x)^r ∂μ) :
    Integrable (fun x => (U x / powerMean μ r U)^r) μ ∧
    (∫ x, (U x / powerMean μ r U)^r ∂μ) = 1 := by
  have ha := powerMean_pos μ r U hI
  have he := powerMean_inverse μ r hr.ne U hI.le
  simp_rw [Real.div_rpow (hU _).le ha.le, he]
  refine ⟨iU.div_const _, ?_⟩
  rw [integral_div]
  exact div_self hI.ne'

theorem powerMean_concave_strict [NeZero μ] (r : ℝ) (hr : r < 0) (U V : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hV : ∀ x, 0 < V x)
    (mU : Measurable U) (mV : Measurable V)
    (iU : Integrable (fun x => (U x)^r) μ)
    (iV : Integrable (fun x => (V x)^r) μ)
    (c d : ℝ) (hc : 0 < c) (hd : 0 < d) (hcd : c+d=1) :
    c*powerMean μ r U + d*powerMean μ r V ≤ powerMean μ r (fun x => c*U x+d*V x) ∧
    (c*powerMean μ r U + d*powerMean μ r V = powerMean μ r (fun x => c*U x+d*V x) ↔
      (fun x => U x / powerMean μ r U) =ᵐ[μ] (fun x => V x / powerMean μ r V)) := by
  let a := powerMean μ r U
  let b := powerMean μ r V
  let m := c*a+d*b
  have hIU := positivePower_integral_pos μ r U hU iU
  have hIV := positivePower_integral_pos μ r V hV iV
  have ha : 0 < a := powerMean_pos μ r U hIU
  have hb : 0 < b := powerMean_pos μ r V hIV
  have hm : 0 < m := add_pos (mul_pos hc ha) (mul_pos hd hb)
  let C := c*a/m
  let D := d*b/m
  have hC : 0 < C := div_pos (mul_pos hc ha) hm
  have hD : 0 < D := div_pos (mul_pos hd hb) hm
  have hCD : C+D=1 := by
    dsimp [C,D]
    rw [←add_div]
    exact div_self hm.ne'
  let U' : Ω → ℝ := fun x => U x/a
  let V' : Ω → ℝ := fun x => V x/b
  have hU' (x : Ω) : 0 < U' x := div_pos (hU x) ha
  have hV' (x : Ω) : 0 < V' x := div_pos (hV x) hb
  obtain ⟨iU',nU⟩ := normalized_div μ r hr U hU iU hIU
  obtain ⟨iV',nV⟩ := normalized_div μ r hr V hV iV hIV
  have iMix := mix_integrable μ r hr U V hU hV mU mV iU iV c d hc hd hcd
  have hMix (x : Ω) : 0 < c*U x+d*V x := add_pos (mul_pos hc (hU x)) (mul_pos hd (hV x))
  have iMix' := mix_integrable μ r hr U' V' hU' hV'
    (mU.div_const a) (mV.div_const b) iU' iV' C D hC hD hCD
  have hh := normalized_mean μ r hr U' V' hU' hV' iU' iV' C D hC hD hCD nU nV iMix'
  have he (x : Ω) : C*U' x+D*V' x=(c*U x+d*V x)/m := by
    dsimp [C,D,U',V']
    field_simp
  have hI : (∫ x, (C*U' x+D*V' x)^r ∂μ) =
      (∫ x, (c*U x+d*V x)^r ∂μ)/m^r := by
    simp_rw [he,Real.div_rpow (hMix _).le hm.le]
    rw [integral_div]
  rw [hI] at hh
  let M := powerMean μ r (fun x => c*U x+d*V x)
  have hIM := positivePower_integral_pos μ r _ hMix iMix
  have hM : 0 < M := powerMean_pos μ r _ hIM
  have hpM : M^r = ∫ x, (c*U x+d*V x)^r ∂μ :=
    powerMean_inverse μ r hr.ne _ hIM.le
  rw [←hpM] at hh
  change m ≤ M ∧ (m=M ↔ U' =ᵐ[μ] V')
  have hpow : 0 < m^r := Real.rpow_pos_of_pos hm r
  have H : M^r ≤ m^r := by simpa using (div_le_iff₀ hpow).1 hh.1
  have ha' : m ≤ M := (Real.rpow_le_rpow_iff_of_neg hM hm hr).mp H
  refine ⟨ha',?_⟩
  rw [←hh.2]
  constructor
  · intro h
    rw [h]
    exact div_self (Real.rpow_pos_of_pos hM r).ne'
  · intro h
    have H' : M^r=m^r := by
      have T := (div_eq_iff hpow.ne').mp h
      simpa using T
    exact (le_antisymm ha' ((Real.rpow_le_rpow_iff_of_neg hm hM hr).mp H'.ge))

theorem powerMean_monotone_strict [NeZero μ] (r : ℝ) (hr : r < 0) (U V : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hV : ∀ x, 0 < V x)
    (iU : Integrable (fun x => (U x)^r) μ)
    (iV : Integrable (fun x => (V x)^r) μ)
    (hle : U ≤ᵐ[μ] V) :
    powerMean μ r U ≤ powerMean μ r V ∧
      (powerMean μ r U = powerMean μ r V ↔ U =ᵐ[μ] V) := by
  have hrinv : r⁻¹ < 0 := inv_lt_zero.mpr hr
  have pU := positivePower_integral_pos μ r U hU iU
  have pV := positivePower_integral_pos μ r V hV iV
  have ant := Real.antitoneOn_rpow_Ioi_of_exponent_nonpos hr.le
  have hpow : (fun x => (V x)^r) ≤ᵐ[μ] (fun x => (U x)^r) := by
    filter_upwards [hle] with x hx
    exact ant (hU x) (hV x) hx
  have Hi := integral_mono_ae iV iU hpow
  refine ⟨Real.antitoneOn_rpow_Ioi_of_exponent_nonpos hrinv.le pV pU Hi,?_⟩
  constructor
  · intro h
    have he := congrArg (fun x : ℝ => x^r) h
    dsimp only at he
    rw [powerMean_inverse μ r hr.ne U pU.le,powerMean_inverse μ r hr.ne V pV.le] at he
    have hz : ∫ x, (U x)^r-(V x)^r ∂μ = 0 := by rw [integral_sub iU iV,he,sub_self]
    have hD : 0 ≤ᵐ[μ] (fun x => (U x)^r-(V x)^r) := by
      filter_upwards [hpow] with x hx using sub_nonneg.mpr hx
    have HA := (integral_eq_zero_iff_of_nonneg_ae hD (iU.sub iV)).1 hz
    filter_upwards [HA] with x hx
    exact (Real.strictAntiOn_rpow_Ioi_of_exponent_neg hr).injOn (hU x) (hV x) (sub_eq_zero.mp hx)
  · intro he
    unfold powerMean
    congr 1
    apply integral_congr_ae
    filter_upwards [he] with x hx using congrArg (fun x : ℝ => x^r) hx

theorem fitting_mean_inequality [NeZero μ] (r : ℝ) (hr : r < 0) (U V W : Ω → ℝ)
    (hU : ∀ x, 0 < U x) (hV : ∀ x, 0 < V x) (hW : ∀ x, 0 < W x)
    (mU : Measurable U) (mV : Measurable V)
    (iU : Integrable (fun x => (U x)^r) μ)
    (iV : Integrable (fun x => (V x)^r) μ)
    (iW : Integrable (fun x => (W x)^r) μ)
    (c d : ℝ) (hc : 0 < c) (hd : 0 < d) (hcd : c+d=1)
    (hle : (fun x => c*U x+d*V x) ≤ᵐ[μ] W) :
    c*powerMean μ r U + d*powerMean μ r V ≤ powerMean μ r W ∧
    (c*powerMean μ r U + d*powerMean μ r V = powerMean μ r W ↔
      (fun x => U x/powerMean μ r U) =ᵐ[μ] (fun x => V x/powerMean μ r V) ∧
      (fun x => c*U x+d*V x) =ᵐ[μ] W) := by
  let X : Ω → ℝ := fun x => c*U x+d*V x
  have hX (x : Ω) : 0 < X x := add_pos (mul_pos hc (hU x)) (mul_pos hd (hV x))
  have iX := mix_integrable μ r hr U V hU hV mU mV iU iV c d hc hd hcd
  obtain ⟨hl,he⟩ := powerMean_concave_strict μ r hr U V hU hV mU mV iU iV c d hc hd hcd
  obtain ⟨hl',he'⟩ := powerMean_monotone_strict μ r hr X W hX hW iX iW hle
  change _ ≤ _ ∧ (_ = _ ↔ _ ∧ X =ᵐ[μ] W)
  refine ⟨hl.trans hl',?_⟩
  constructor
  · intro h
    exact ⟨he.mp (le_antisymm hl (by linarith only [h,hl'])),
      he'.mp (le_antisymm hl' (by linarith only [h,hl]))⟩
  · rintro ⟨h,h'⟩
    exact (he.mpr h).trans (he'.mpr h')

#print axioms fitting_mean_inequality
#print axioms powerMean_monotone_strict
#print axioms powerMean_concave_strict
#print axioms normalized_mean
#print axioms strictConvex_negativePower
#print axioms negativePower_jensen
#print axioms powerMean_inverse
end RobinRadius
