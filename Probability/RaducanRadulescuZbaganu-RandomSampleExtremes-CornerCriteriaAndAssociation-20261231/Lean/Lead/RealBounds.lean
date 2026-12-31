import Lead.CornerBounds
import Mathlib.Analysis.SpecialFunctions.Exp
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

theorem upper_real (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ) (t : ℝ)
    (ht : 0≤t) (ht1 : t≤1) (h : ∀ j, μ.real {x | z x j < u j} ≤ 1-t) :
    (iid (I:=I) μ).real (leader z) ≤ (Fintype.card J : ℝ)*(1-t)^Fintype.card I + (Fintype.card I : ℝ)*μ.real (upper z u) := by
  have H := upper_bound (I:=I) μ z u (ENNReal.ofReal t) (fun j => by
    rw [← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ ht]
    exact (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) (by linarith)).mpr (h j))
  have H' := ENNReal.toReal_mono (by
    apply ENNReal.add_ne_top.mpr
    exact ⟨ENNReal.mul_ne_top (by simp) (ENNReal.pow_ne_top (ENNReal.sub_ne_top (by simp))), ENNReal.mul_ne_top (by simp) (measure_ne_top μ _)⟩) H
  rw [ENNReal.toReal_add (ENNReal.mul_ne_top (by simp) (ENNReal.pow_ne_top (ENNReal.sub_ne_top (by simp)))) (ENNReal.mul_ne_top (by simp) (measure_ne_top μ _))] at H'
  simpa [measureReal_def,ENNReal.toReal_mul,ENNReal.toReal_pow,← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ ht,ENNReal.toReal_ofReal (sub_nonneg.mpr ht1)] using H'

theorem lower_real (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ) (t c : ℝ)
    (hz : ∀ j, Measurable (fun x => z x j)) (ht : 0≤t) (hc : 0<c) (hsmall : (Fintype.card J : ℝ)*t+c≤1)
    (h : ∀ j, μ.real {x | u j < z x j} ≤ t) (hca : c ≤ μ.real (upper z u)) :
    (Fintype.card I : ℝ)*c*(1-((Fintype.card J : ℝ)*t+c))^(Fintype.card I-1) ≤ (iid (I:=I) μ).real (leader z) := by
  have hc0 : ENNReal.ofReal c ≠ 0 := by intro he; have H := congrArg ENNReal.toReal he; simp [ENNReal.toReal_ofReal hc.le] at H; linarith
  have H := lower_bound (I:=I) μ z u (ENNReal.ofReal t) (ENNReal.ofReal c) hz
    (fun j => (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) ht).mpr (h j)) hc0
    ((ENNReal.ofReal_le_iff_le_toReal (measure_ne_top μ _)).mpr hca)
  letI : IsProbabilityMeasure (iid (I:=I) μ) := by unfold iid; infer_instance
  have H' := ENNReal.toReal_mono (measure_ne_top _ _) H
  have he : (Fintype.card J : ℝ≥0∞)*ENNReal.ofReal t+ENNReal.ofReal c = ENNReal.ofReal ((Fintype.card J : ℝ)*t+c) := by
    rw [ENNReal.ofReal_add (by positivity) hc.le,ENNReal.ofReal_mul (by positivity)]
    simp
  rw [he,← ENNReal.ofReal_one,← ENNReal.ofReal_sub _ (by positivity : 0≤(Fintype.card J : ℝ)*t+c)] at H'
  simpa [measureReal_def,ENNReal.toReal_mul,ENNReal.toReal_pow,ENNReal.toReal_ofReal hc.le,ENNReal.toReal_ofReal (sub_nonneg.mpr hsmall)] using H'

theorem exp_lower_base (x : ℝ) (hx : 0≤x) (hx1 : x≤1/2) : Real.exp (-2*x) ≤ 1-x := by
  have H : 1 ≤ (1-x)*(1+2*x) := by nlinarith [mul_nonneg hx (show 0≤1-2*x by linarith)]
  have he := Real.add_one_le_exp (2*x)
  have H' : 1 ≤ (1-x)*Real.exp (2*x) := le_trans H (mul_le_mul_of_nonneg_left (by linarith) (by linarith))
  rw [show -2*x = -(2*x) by ring,Real.exp_neg,inv_eq_one_div]
  exact (div_le_iff₀ (Real.exp_pos _)).mpr H'

theorem exp_lower_power (D : ℝ) (n m : ℕ) (hD : 0≤D) (hn : 0<(n:ℝ)) (hsmall : 2*D≤n) (hm : m≤n) :
    Real.exp (-2*D) ≤ (1-D/n)^m := by
  have hx : 0≤D/n := div_nonneg hD hn.le
  have hx1 : D/n≤1/2 := (div_le_iff₀ hn).mpr (by linarith)
  calc
    Real.exp (-2*D) ≤ Real.exp ((m:ℝ)*(-2*(D/n))) := Real.exp_le_exp.mpr (by
      have hm' : (m:ℝ)≤n := by exact_mod_cast hm
      have hmul := mul_le_mul_of_nonneg_right hm' hD
      have H : (-2*D)*(n:ℝ) ≤ (m:ℝ)*(-2*D) := by nlinarith
      apply (le_div_iff₀ hn).mpr at H
      calc
        _ ≤ (m:ℝ)*(-2*D)/n := H
        _ = _ := by ring)
    _ = (Real.exp (-2*(D/n)))^m := Real.exp_nat_mul _ _
    _ ≤ _ := pow_le_pow_left₀ (Real.exp_pos _).le (exp_lower_base _ hx hx1) _

end Lead

#print axioms Lead.upper_real
#print axioms Lead.lower_real
#print axioms Lead.exp_lower_base
#print axioms Lead.exp_lower_power
