import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic
open MeasureTheory Set Filter
open scoped Topology
namespace AldousSemigroup

theorem primitive_interval (S U : ℝ→ℝ) (t : ℝ)
    (hS : Continuous S) (hd : ∀u,HasDerivAt U (-S u) u) :
    (∫ u in 0..t,S u)=U 0-U t := by
  have H:=intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=0) (b:=t)
    (fun u _=>hd u) (hS.neg.intervalIntegrable 0 t)
  rw [intervalIntegral.integral_neg] at H
  linarith

theorem primitive_positive_integral (S U : ℝ→ℝ) (M : ℝ)
    (hS : Continuous S) (hd : ∀u,HasDerivAt U (-S u) u)
    (hn : ∀u≥0,0≤S u) (hU : ∀u≥0,0≤U u) (hM : 0≤M)
    (hb : ∀u≥0,U u≤M*S u) (hm : AntitoneOn S (Ici 0)) :
    IntegrableOn S (Ioi 0) ∧ Tendsto S atTop (𝓝 0) ∧ Tendsto U atTop (𝓝 0) ∧
      (∫u in Ioi 0,S u)=U 0 := by
  have hI : IntegrableOn S (Ioi 0) := by
    apply integrableOn_Ioi_of_intervalIntegral_norm_bounded (I:=U 0) (a:=0)
      (b:=fun t : ℝ=>t) (l:=atTop)
    · intro t; exact (hS.intervalIntegrable 0 t).1
    · exact tendsto_id
    · filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
      have H : (∫ u in 0..t,‖S u‖)=(∫u in 0..t,S u) := by
        apply intervalIntegral.integral_congr
        intro u hu
        rw [uIcc_of_le ht] at hu
        exact Real.norm_of_nonneg (hn u hu.1)
      rw [H,primitive_interval S U t hS hd]
      linarith [hU t ht]
  have hbound (t : ℝ) (ht : 0<t) : S t≤U 0/t := by
    have H : (∫ u in 0..t,S t)≤(∫ u in 0..t,S u) :=
      intervalIntegral.integral_mono_on ht.le
        (continuous_const.intervalIntegrable 0 t) (hS.intervalIntegrable 0 t)
        (fun u hu=>hm hu.1 ht.le hu.2)
    rw [intervalIntegral.integral_const,primitive_interval S U t hS hd] at H
    simp only [sub_zero,smul_eq_mul] at H
    exact (le_div_iff₀ ht).mpr (by linarith [hU t ht.le])
  have hlim : Tendsto U atTop (𝓝 0) := by
    apply squeeze_zero' (g:=fun t=>M*U 0/t)
    · filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
      exact hU t ht
    · filter_upwards [eventually_ge_atTop (1:ℝ)] with t ht
      have hp : 0<t := by linarith
      exact (hb t hp.le).trans (by convert mul_le_mul_of_nonneg_left (hbound t hp) hM using 1; ring)
    · simpa [div_eq_mul_inv] using tendsto_inv_atTop_zero.const_mul (M*U 0)
  have H:=intervalIntegral_tendsto_integral_Ioi 0 hI (b:=fun t : ℝ=>t) tendsto_id
  have H' : Tendsto (fun t=>∫u in 0..t,S u) atTop (𝓝 (U 0)) := by
    convert (tendsto_const_nhds.sub hlim : Tendsto (fun t=>U 0-U t) atTop (𝓝 (U 0-0))) using 1
    · funext t; exact primitive_interval S U t hS hd
    · simp
  have hSlim : Tendsto S atTop (𝓝 0) := by
    apply squeeze_zero' (g:=fun t=>U 0/t)
    · filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
      exact hn t ht
    · filter_upwards [eventually_ge_atTop (1:ℝ)] with t ht
      exact hbound t (by linarith)
    · simpa [div_eq_mul_inv] using tendsto_inv_atTop_zero.const_mul (U 0)
  exact ⟨hI,hSlim,hlim,tendsto_nhds_unique H H'⟩

end AldousSemigroup

#print axioms AldousSemigroup.primitive_interval
#print axioms AldousSemigroup.primitive_positive_integral
