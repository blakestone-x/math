import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

noncomputable section
open MeasureTheory Set intervalIntegral
open scoped Interval
namespace FinColumn

/-- Integral Cauchy–Schwarz against the constant function, derived by
integrating the nonnegative square (f-mean)^2. -/
theorem integral_square_bound (f : ℝ → ℝ) (a b : ℝ) (hab : a<b)
    (hf : IntervalIntegrable f volume a b)
    (hf2 : IntervalIntegrable (fun z=>f z^2) volume a b) :
    (∫ z in a..b,f z)^2 ≤ (b-a)*(∫ z in a..b,f z^2) := by
  let I := ∫ z in a..b,f z
  let c := I/(b-a)
  have hpos : 0<b-a := sub_pos.mpr hab
  have h0 : 0≤∫ z in a..b,(f z-c)^2 :=
    integral_nonneg_of_forall hab.le (fun z=>sq_nonneg _)
  have he : (fun z=>(f z-c)^2)=(fun z=>(f z^2-2*c*f z)+c^2) := by
    funext z; ring
  rw [he,integral_add (hf2.sub (hf.const_mul (2*c))) intervalIntegrable_const,
    integral_sub hf2 (hf.const_mul (2*c)),intervalIntegral.integral_const_mul,intervalIntegral.integral_const] at h0
  simp only [smul_eq_mul] at h0
  change 0≤(∫ z in a..b,f z^2)-2*c*I+(b-a)*c^2 at h0
  have hh := mul_nonneg hpos.le h0
  have hc : c*(b-a)=I := by
    dsimp [c]; field_simp
  nlinarith [congrArg (fun x:ℝ=>x*c*(b-a)) hc,congrArg (fun x:ℝ=>x*I) hc]

/-- Actual AC one-dimensional column inequality; squared derivative is
integrable and the reaction term involves the actual squared temperature. -/
theorem column_energy_lower (m : ℝ → ℝ) (r k h : ℝ)
    (hr : 0<r) (hr1 : r≤1) (hk : 0<k) (hh : 0<h) (hm : m 0=1)
    (ha : AbsolutelyContinuousOnInterval m 0 (r+Real.sqrt r))
    (hd : IntervalIntegrable (fun z=>deriv m z^2) volume 0 (r+Real.sqrt r))
    (hm2 : IntervalIntegrable (fun z=>m z^2) volume r (r+Real.sqrt r)) :
    min k h/(8*Real.sqrt r) ≤
      k*(∫ z in 0..(r+Real.sqrt r),deriv m z^2) +
        (h/(2*r))*(∫ z in r..(r+Real.sqrt r),m z^2) := by
  have hs : 0<Real.sqrt r := Real.sqrt_pos.2 hr
  have hsq := Real.sq_sqrt hr.le
  have hsr : r≤Real.sqrt r := by nlinarith
  have htot : 0<r+Real.sqrt r := by positivity
  have hax : 0≤∫ z in 0..(r+Real.sqrt r),deriv m z^2 :=
    integral_nonneg_of_forall htot.le (fun z=>sq_nonneg _)
  have hre : 0≤∫ z in r..(r+Real.sqrt r),m z^2 :=
    integral_nonneg_of_forall (by linarith) (fun z=>sq_nonneg _)
  by_cases hsmall : ∃ z∈Icc r (r+Real.sqrt r), |m z|≤1/2
  · obtain ⟨z,hz,hzv⟩ := hsmall
    have hz0 : 0<z := lt_of_lt_of_le hr hz.1
    have hsub : uIcc 0 z ⊆ uIcc 0 (r+Real.sqrt r) := by
      rw [uIcc_of_le hz0.le,uIcc_of_le htot.le]
      exact Icc_subset_Icc le_rfl hz.2
    have haz := ha.mono hsub
    have hdz : IntervalIntegrable (fun t=>deriv m t^2) volume 0 z := hd.mono hsub le_rfl
    have hCS := integral_square_bound (deriv m) 0 z hz0 haz.intervalIntegrable_deriv hdz
    rw [haz.integral_deriv_eq_sub,hm,sub_zero] at hCS
    have hmono : (∫ t in 0..z,deriv m t^2)≤∫ t in 0..(r+Real.sqrt r),deriv m t^2 :=
      integral_mono_interval le_rfl hz0.le hz.2 (Filter.Eventually.of_forall (fun t=>sq_nonneg _)) hd
    have hC : 1/4≤(m z-1)^2 := by
      have hmle := (abs_le.mp hzv).2
      nlinarith
    have hbound : 1/4≤(2*Real.sqrt r)*(∫ t in 0..(r+Real.sqrt r),deriv m t^2) := by
      calc
        1/4≤(m z-1)^2 := hC
        _≤z*(∫ t in 0..z,deriv m t^2) := hCS
        _≤z*(∫ t in 0..(r+Real.sqrt r),deriv m t^2) :=
          mul_le_mul_of_nonneg_left hmono hz0.le
        _≤_ := mul_le_mul_of_nonneg_right (by linarith [hz.2,hsr]) hax
    have ha' : 1/(8*Real.sqrt r)≤∫ t in 0..(r+Real.sqrt r),deriv m t^2 := by
      apply (div_le_iff₀ (by positivity)).2
      linarith
    calc
      min k h/(8*Real.sqrt r) ≤ k/(8*Real.sqrt r) :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by positivity)
      _≤k*(∫ t in 0..(r+Real.sqrt r),deriv m t^2) := by
        rw [div_eq_mul_inv,←one_div]
        exact mul_le_mul_of_nonneg_left ha' hk.le
      _≤_ := le_add_of_nonneg_right (mul_nonneg (by positivity) hre)
  · have hlarge : ∀ z∈Icc r (r+Real.sqrt r), (1/4:ℝ)≤m z^2 := by
      intro z hz
      have hh' : ¬ |m z|≤1/2 := fun hh=>hsmall ⟨z,hz,hh⟩
      have hh'' : 1/2 < |m z| := lt_of_not_ge hh'
      rw [←sq_abs]
      nlinarith
    have H : (∫ z in r..(r+Real.sqrt r),(1/4:ℝ))≤∫ z in r..(r+Real.sqrt r),m z^2 :=
      integral_mono_on (by linarith) intervalIntegrable_const hm2 hlarge
    rw [intervalIntegral.integral_const,smul_eq_mul] at H
    have H' : Real.sqrt r/4≤∫ z in r..(r+Real.sqrt r),m z^2 := by linarith
    have hcalc : h/(8*Real.sqrt r)=(h/(2*r))*(Real.sqrt r/4) := by
      field_simp
      nlinarith
    calc
      min k h/(8*Real.sqrt r)≤h/(8*Real.sqrt r) :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by positivity)
      _=(h/(2*r))*(Real.sqrt r/4) := hcalc
      _≤_ := by
        have hmul := mul_le_mul_of_nonneg_left H' (show 0≤h/(2*r) by positivity)
        linarith [mul_nonneg hk.le hax]

/-- Actual transverse one-coordinate trace inequality; before Fubini over
other coordinates this is the scalar estimate in source Eq.(7). -/
theorem interval_trace_square (f : ℝ → ℝ) (r : ℝ) (hr : 0<r)
    (ha : AbsolutelyContinuousOnInterval f 0 r)
    (hd : IntervalIntegrable (fun z=>deriv f z^2) volume 0 r)
    (hf : IntervalIntegrable (fun z=>f z^2) volume 0 r) :
    (∫ z in 0..r,f z^2)≤2*r*(f 0)^2+2*r^2*(∫ z in 0..r,deriv f z^2) := by
  let E := ∫ z in 0..r,deriv f z^2
  have hE : 0≤E := integral_nonneg_of_forall hr.le (fun z=>sq_nonneg _)
  have hpt : ∀ z∈Icc 0 r,f z^2≤2*(f 0)^2+2*r*E := by
    intro z hz
    by_cases hzero:z=0
    · subst z
      nlinarith [sq_nonneg (f 0),mul_nonneg hr.le hE]
    · have hz0 : 0<z := lt_of_le_of_ne hz.1 (Ne.symm hzero)
      have hsub : uIcc 0 z⊆uIcc 0 r := by
        rw [uIcc_of_le hz0.le,uIcc_of_le hr.le]
        exact Icc_subset_Icc le_rfl hz.2
      have haz := ha.mono hsub
      have hdz : IntervalIntegrable (fun t=>deriv f t^2) volume 0 z := hd.mono hsub le_rfl
      have H := integral_square_bound (deriv f) 0 z hz0 haz.intervalIntegrable_deriv hdz
      rw [haz.integral_deriv_eq_sub,sub_zero] at H
      have hmono : (∫ t in 0..z,deriv f t^2)≤E :=
        integral_mono_interval le_rfl hz0.le hz.2 (Filter.Eventually.of_forall (fun t=>sq_nonneg _)) hd
      have hbound : (f z-f 0)^2≤r*E := calc
        (f z-f 0)^2≤z*(∫ t in 0..z,deriv f t^2) := H
        _≤z*E := mul_le_mul_of_nonneg_left hmono hz0.le
        _≤r*E := mul_le_mul_of_nonneg_right hz.2 hE
      nlinarith [sq_nonneg (f z-2*f 0)]
  have H := integral_mono_on hr.le hf (intervalIntegrable_const (c:=2*(f 0)^2+2*r*E)) hpt
  rw [intervalIntegral.integral_const,smul_eq_mul,sub_zero] at H
  change _≤2*r*(f 0)^2+2*r^2*E
  linarith

theorem transverse_robin_coercivity (f : ℝ → ℝ) (r h k : ℝ)
    (hr : 0<r) (hh : 0<h) (hhk : h*r≤k)
    (ha : AbsolutelyContinuousOnInterval f 0 r)
    (hd : IntervalIntegrable (fun z=>deriv f z^2) volume 0 r)
    (hf : IntervalIntegrable (fun z=>f z^2) volume 0 r) :
    h/(2*r)*(∫ z in 0..r,f z^2)≤h*(f 0)^2+k*(∫ z in 0..r,deriv f z^2) := by
  have h0 := interval_trace_square f r hr ha hd hf
  have hE : 0≤∫ z in 0..r,deriv f z^2 := integral_nonneg_of_forall hr.le (fun z=>sq_nonneg _)
  have H := mul_le_mul_of_nonneg_left h0 (show 0≤h/(2*r) by positivity)
  have he : h/(2*r)*(2*r*(f 0)^2+2*r^2*(∫ z in 0..r,deriv f z^2))
    = h*(f 0)^2+(h*r)*(∫ z in 0..r,deriv f z^2) := by field_simp
  rw [he] at H
  exact H.trans (add_le_add_right (mul_le_mul_of_nonneg_right hhk hE) _)

/-- Sum the exact column bounds with their cross-sectional measure. The
geometric packing provides card*area≥packing; no PDE assumptions hidden. -/
theorem packed_columns_energy_lower {ι : Type*} [Fintype ι]
    (m : ι → ℝ → ℝ) (r k h area packing : ℝ)
    (hr : 0<r) (hr1 : r≤1) (hk : 0<k) (hh : 0<h) (harea : 0≤area)
    (hp : packing≤(Fintype.card ι:ℝ)*area)
    (hm : ∀ i,m i 0=1)
    (ha : ∀ i,AbsolutelyContinuousOnInterval (m i) 0 (r+Real.sqrt r))
    (hd : ∀ i,IntervalIntegrable (fun z=>deriv (m i) z^2) volume 0 (r+Real.sqrt r))
    (hm2 : ∀ i,IntervalIntegrable (fun z=>m i z^2) volume r (r+Real.sqrt r)) :
    packing*(min k h/(8*Real.sqrt r)) ≤
      ∑ i : ι, area*(k*(∫ z in 0..(r+Real.sqrt r),deriv (m i) z^2) +
        (h/(2*r))*(∫ z in r..(r+Real.sqrt r),m i z^2)) := by
  have hs : 0≤min k h/(8*Real.sqrt r) := by positivity
  calc
    packing*(min k h/(8*Real.sqrt r))
      ≤ ((Fintype.card ι:ℝ)*area)*(min k h/(8*Real.sqrt r)) :=
        mul_le_mul_of_nonneg_right hp hs
    _ = ∑ _i : ι,area*(min k h/(8*Real.sqrt r)) := by
      simp [Finset.sum_const,nsmul_eq_mul,mul_assoc]
    _ ≤ _ := Finset.sum_le_sum fun i _=>
      mul_le_mul_of_nonneg_left (column_energy_lower (m i) r k h hr hr1 hk hh (hm i) (ha i) (hd i) (hm2 i)) harea

#print axioms packed_columns_energy_lower
#print axioms integral_square_bound
#print axioms column_energy_lower
#print axioms interval_trace_square
#print axioms transverse_robin_coercivity

end FinColumn
