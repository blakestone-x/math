import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

open MeasureTheory Set
open scoped Interval

namespace AlternatingPolicy

noncomputable def logPart (a b y : ℝ) : ℝ :=
  Real.log y + Real.log (1-y) - Real.log a - Real.log b

noncomputable def rawH (a b y : ℝ) : ℝ :=
  logPart a b y / 2 - 1/(2*(1-y)) + 1/(2*b)

noncomputable def primitiveH (a b y : ℝ) : ℝ :=
  y/2 * (logPart a b y - 2 + 1/b)

noncomputable def potential (a b y : ℝ) : ℝ :=
  if y ≤ a then 0 else rawH a b y

noncomputable def acceptProb (b y : ℝ) : ℝ := min b (1-y)

noncomputable def rate (a b : ℝ) : ℝ := a + (b-a)/(2*b)

theorem logPart_source (a b y : ℝ)
    (ha : 0<a) (hb : 0<b) (hy : 0<y) (hy1 : y<1) :
    logPart a b y = Real.log (y*(1-y)/(a*b)) := by
  have hz : 0<1-y := by linarith
  rw [Real.log_div (mul_ne_zero hy.ne' hz.ne') (mul_ne_zero ha.ne' hb.ne'),
    Real.log_mul hy.ne' hz.ne',Real.log_mul ha.ne' hb.ne']
  unfold logPart
  ring

theorem primitive_derivative (a b y : ℝ) (hb : b≠0) (hy : y≠0) (hy1 : 1-y≠0) :
    HasDerivAt (primitiveH a b) (rawH a b y) y := by
  have hlog1 := Real.hasDerivAt_log hy
  have hlog2 := ((hasDerivAt_id y).const_sub (1:ℝ)).log hy1
  have hlog := ((hlog1.add hlog2).sub_const (Real.log a)).sub_const (Real.log b)
  have hc := (hlog.sub_const (2:ℝ)).add_const (1/b)
  have hd := ((hasDerivAt_id y).div_const (2:ℝ)).mul hc
  convert hd using 1
  simp only [rawH,logPart,id_eq]
  field_simp
  ring


theorem rawH_continuousAt (a b y : ℝ) (hy : y≠0) (hy1 : 1-y≠0) :
    ContinuousAt (rawH a b) y := by
  have h1 : ContinuousAt Real.log y := Real.continuousAt_log hy
  have h2 : ContinuousAt (fun z : ℝ => 1-z) y :=
    continuousAt_const.sub continuousAt_id
  have h3 := h2.log hy1
  have hlog : ContinuousAt (logPart a b) y :=
    ((h1.add h3).sub continuousAt_const).sub continuousAt_const
  have hd : ContinuousAt (fun z : ℝ => 2*(1-z)) y :=
    continuousAt_const.mul h2
  have hdiv : ContinuousAt (fun z : ℝ => 1/(2*(1-z))) y :=
    continuousAt_const.div hd (mul_ne_zero (by norm_num) hy1)
  exact ((hlog.div_const 2).sub hdiv).add continuousAt_const

theorem rawH_at_a (a b : ℝ) (hab : a+b=1) (hb : b≠0) :
    rawH a b a=0 := by
  have h : 1-a=b := by linarith
  simp [rawH,logPart,h]

theorem rawH_at_b (a b : ℝ) (hab : a+b=1) :
    logPart a b b=0 := by
  have h : 1-b=a := by linarith
  simp [logPart,h]

theorem primitive_at_a (a b : ℝ) (hab : a+b=1) :
    primitiveH a b a = a/2*(-2+1/b) := by
  have h : 1-a=b := by linarith
  simp [primitiveH,logPart,h]

theorem primitive_at_b (a b : ℝ) (hab : a+b=1) :
    primitiveH a b b = b/2*(-2+1/b) := by
  unfold primitiveH
  rw [rawH_at_b a b hab]
  ring

theorem raw_integral (a b c : ℝ) (ha : 0<a) (hab : a+b=1)
    (hac : a≤c) (hcb : c≤b) :
    (∫ z in a..c, rawH a b z) = primitiveH a b c - primitiveH a b a := by
  have hb : 0<b := by linarith
  have hc : ContinuousOn (rawH a b) (uIcc a c) := by
    rw [uIcc_of_le hac]
    intro z hz
    exact (rawH_continuousAt a b z (by have := hz.1; linarith)
      (by have := hz.2; linarith)).continuousWithinAt
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  · intro y hy
    rw [uIcc_of_le hac] at hy
    exact primitive_derivative a b y hb.ne'
      (by have := hy.1; linarith) (by have := hy.2; linarith)
  · exact hc.intervalIntegrable

theorem potential_integral (a b c : ℝ) (ha : 0<a) (hab : a+b=1)
    (hac : a≤c) (hcb : c≤b) :
    (∫ z in (0 : ℝ)..c, potential a b z) = primitiveH a b c - primitiveH a b a := by
  have hb : 0<b := by linarith
  have h0 : Set.EqOn (potential a b) (fun _ => (0:ℝ)) (uIcc 0 a) := by
    rw [uIcc_of_le ha.le]
    intro z hz
    simp [potential,hz.2]
  have h1 : Set.EqOn (potential a b) (rawH a b) (uIcc a c) := by
    rw [uIcc_of_le hac]
    intro z hz
    by_cases hza : z≤a
    · have he : z=a := le_antisymm hza hz.1
      subst z
      simp [potential,rawH_at_a a b hab hb.ne']
    · simp [potential,hza]
  have hI0 : IntervalIntegrable (potential a b) volume 0 a :=
    ((continuousOn_const : ContinuousOn (fun _ : ℝ => (0:ℝ)) (uIcc 0 a)).congr h0).intervalIntegrable
  have hC : ContinuousOn (rawH a b) (uIcc a c) := by
    rw [uIcc_of_le hac]
    intro z hz
    exact (rawH_continuousAt a b z (by have := hz.1; linarith)
      (by have := hz.2; linarith)).continuousWithinAt
  have hI1 : IntervalIntegrable (potential a b) volume a c :=
    (hC.congr h1).intervalIntegrable
  rw [←intervalIntegral.integral_add_adjacent_intervals hI0 hI1,
    intervalIntegral.integral_congr h0,intervalIntegral.integral_zero,
    intervalIntegral.integral_congr h1,zero_add,raw_integral a b c ha hab hac hcb]

theorem rawH_reflection_log (a b y : ℝ) :
    logPart a b (1-y) = logPart a b y := by
  unfold logPart
  have h : 1-(1-y)=y := by ring
  rw [h]
  ring

/-- The exact Poisson equation for all nondegenerate constant thresholds.
    q h - integral_0^q h is (I-P)h for the stated reflected chain. -/
theorem poisson_equation (a b y : ℝ)
    (ha : 0<a) (hab : a+b=1) (hab2 : a≤b) (hy0 : 0≤y) (hyb : y≤b) :
    acceptProb b y * potential a b y -
      (∫ z in (0 : ℝ)..acceptProb b y, potential a b z) =
      acceptProb b y - rate a b := by
  have hb : 0<b := by linarith
  have h1 : 0<1-y := by linarith
  by_cases hya : y≤a
  · have hq : acceptProb b y=b := by
      unfold acceptProb
      exact min_eq_left (by linarith)
    rw [hq,potential_integral a b b ha hab hab2 le_rfl,
      primitive_at_a a b hab,primitive_at_b a b hab]
    simp [potential,hya,rate]
    field_simp
    ring
  · have hay : a<y := lt_of_not_ge hya
    have hq : acceptProb b y=1-y := by
      unfold acceptProb
      exact min_eq_right (by linarith)
    rw [hq,potential_integral a b (1-y) ha hab (by linarith) (by linarith),
      primitive_at_a a b hab]
    simp only [potential,if_neg hya,rawH,primitiveH,rawH_reflection_log,rate]
    field_simp
    ring


noncomputable def momentPoly (m x : ℝ) : ℝ := x*x/2-m*x

noncomputable def varianceIntegrand (a b m x : ℝ) : ℝ :=
  (x-m)*(logPart a b x - 1/x + 1/b)

noncomputable def variancePrimitive (a b m x : ℝ) : ℝ :=
  momentPoly m x * logPart a b x - x*x/2 - (1/2-2*m)*x -
  (1/2-m)*Real.log (1-x) - x + m*Real.log x + momentPoly m x/b

theorem momentPoly_derivative (m x : ℝ) :
    HasDerivAt (momentPoly m) (x-m) x := by
  have h := (((hasDerivAt_id x).mul (hasDerivAt_id x)).div_const 2).sub
    ((hasDerivAt_id x).const_mul m)
  convert h using 1
  simp [id]

theorem variance_primitive_derivative (a b m x : ℝ)
    (hb : b≠0) (hx : x≠0) (hx1 : 1-x≠0) :
    HasDerivAt (variancePrimitive a b m) (varianceIntegrand a b m x) x := by
  have hlog1 := Real.hasDerivAt_log hx
  have hlog2 := ((hasDerivAt_id x).const_sub (1:ℝ)).log hx1
  have hlog : HasDerivAt (logPart a b) (x⁻¹ + -1/(1-x)) x :=
    ((hlog1.add hlog2).sub_const (Real.log a)).sub_const (Real.log b)
  have hp := momentPoly_derivative m x
  have h := ((((((hp.mul hlog).sub (((hasDerivAt_id x).mul
    (hasDerivAt_id x)).div_const 2)).sub
    ((hasDerivAt_id x).const_mul (1/2-2*m))).sub
    (hlog2.const_mul (1/2-m))).sub (hasDerivAt_id x)).add
    (hlog1.const_mul m)).add (hp.div_const b)
  convert h using 1
  simp only [varianceIntegrand,momentPoly,id_eq]
  field_simp
  ring


theorem variance_integrand_continuousAt (a b m x : ℝ) (hx : x≠0) (hx1 : 1-x≠0) :
    ContinuousAt (varianceIntegrand a b m) x := by
  have h1 : ContinuousAt Real.log x := Real.continuousAt_log hx
  have h2 : ContinuousAt (fun z : ℝ => 1-z) x :=
    continuousAt_const.sub continuousAt_id
  have h3 := h2.log hx1
  have hlog : ContinuousAt (logPart a b) x :=
    ((h1.add h3).sub continuousAt_const).sub continuousAt_const
  have hdiv : ContinuousAt (fun z : ℝ => 1/z) x :=
    continuousAt_const.div continuousAt_id hx
  exact (continuousAt_id.sub continuousAt_const).mul
    ((hlog.sub hdiv).add continuousAt_const)

theorem variance_integral_exact (a b m : ℝ) (ha : 0<a) (hab : a+b=1) (hle : a≤b) :
    (∫ x in a..b, varianceIntegrand a b m x) =
      (Real.log (b/a))/2 + (1/2-m)*(b-a)*(-2+1/b) - (b-a) := by
  have hb : 0<b := by linarith
  have hC : ContinuousOn (varianceIntegrand a b m) (uIcc a b) := by
    rw [uIcc_of_le hle]
    intro x hx
    exact (variance_integrand_continuousAt a b m x
      (by have := hx.1; linarith) (by have := hx.2; linarith)).continuousWithinAt
  have hI : (∫ x in a..b, varianceIntegrand a b m x) =
      variancePrimitive a b m b - variancePrimitive a b m a := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt (f := variancePrimitive a b m) (f' := varianceIntegrand a b m)
    · intro x hx
      rw [uIcc_of_le hle] at hx
      exact variance_primitive_derivative a b m x hb.ne'
        (by have := hx.1; linarith) (by have := hx.2; linarith)
    · exact hC.intervalIntegrable
  rw [hI]
  have h1 : 1-a=b := by linarith
  have h2 : 1-b=a := by linarith
  have hla : logPart a b a=0 := by simp [logPart,h1]
  unfold variancePrimitive
  rw [rawH_at_b a b hab,hla,h1,h2,Real.log_div hb.ne' ha.ne']
  unfold momentPoly
  have hb1 : b=1-a := h1.symm
  rw [hb1]
  have hne : 1-a≠0 := by linarith
  field_simp
  ring

theorem variance_source_integral (a b m : ℝ) (ha : 0<a) (hab : a+b=1) (hle : a≤b) :
    (∫ x in a..b, (x-m)*(Real.log (x*(1-x)/(a*b))-1/x+1/b)) =
      Real.log (b/a)/2+(1/2-m)*(b-a)*(-2+1/b)-(b-a) := by
  rw [←variance_integral_exact a b m ha hab hle]
  apply intervalIntegral.integral_congr
  rw [uIcc_of_le hle]
  intro x hx
  have hb : 0<b := by linarith
  have hx0 : 0<x := by have := hx.1; linarith
  have hx1 : x<1 := by have := hx.2; linarith
  unfold varianceIntegrand
  rw [logPart_source a b x ha hb hx0 hx1]


/-- Evaluate the actual potential-covariance integral on the stationary
    uniform state space, including the piecewise-zero part and reflection. -/
theorem potential_correction (a b m : ℝ) (ha : 0<a) (hab : a+b=1) (hle : a≤b) :
    (2/b)*(∫ y in (0 : ℝ)..b, potential a b y*(acceptProb b y-m)) =
      (1/b)*(Real.log (b/a)/2+(1/2-m)*(b-a)*(-2+1/b)-(b-a)) := by
  have hb : 0<b := by linarith
  let f := fun y : ℝ => potential a b y*(acceptProb b y-m)
  have h0 : Set.EqOn f (fun _ => (0:ℝ)) (uIcc 0 a) := by
    rw [uIcc_of_le ha.le]
    intro y hy
    simp [f,potential,hy.2]
  have h1 : Set.EqOn f (fun y => rawH a b y*(1-y-m)) (uIcc a b) := by
    rw [uIcc_of_le hle]
    intro y hy
    have hq : acceptProb b y=1-y := min_eq_right (by have := hy.1; linarith)
    by_cases hya : y≤a
    · have he : y=a := le_antisymm hya hy.1
      subst y
      simp [f,potential,rawH_at_a a b hab hb.ne']
    · simp [f,potential,hya,hq]
  have hI0 : IntervalIntegrable f volume 0 a :=
    ((continuousOn_const : ContinuousOn (fun _ : ℝ => (0:ℝ)) (uIcc 0 a)).congr h0).intervalIntegrable
  have hC : ContinuousOn (fun y => rawH a b y*(1-y-m)) (uIcc a b) := by
    rw [uIcc_of_le hle]
    intro y hy
    have hr := rawH_continuousAt a b y (by have := hy.1; linarith) (by have := hy.2; linarith)
    have hlin : ContinuousAt (fun y : ℝ => 1-y-m) y :=
      (continuousAt_const.sub continuousAt_id).sub continuousAt_const
    exact (hr.mul hlin).continuousWithinAt
  have hI1 : IntervalIntegrable f volume a b := (hC.congr h1).intervalIntegrable
  change (2/b)*(∫ y in (0 : ℝ)..b, f y) = _
  rw [←intervalIntegral.integral_add_adjacent_intervals hI0 hI1,
    intervalIntegral.integral_congr h0,intervalIntegral.integral_zero,zero_add,
    intervalIntegral.integral_congr h1]
  have hmul : (2/b : ℝ) = (1/b)*2 := by ring
  rw [hmul,mul_assoc,←intervalIntegral.integral_const_mul]
  have hreflect : Set.EqOn (fun y => 2*(rawH a b y*(1-y-m)))
      (fun y => varianceIntegrand a b m (1-y)) (uIcc a b) := by
    rw [uIcc_of_le hle]
    intro y hy
    unfold rawH varianceIntegrand
    dsimp only
    rw [rawH_reflection_log]
    field_simp [show 1-y≠0 by have := hy.2; linarith, hb.ne']
    ring
  rw [intervalIntegral.integral_congr hreflect,
    intervalIntegral.integral_comp_sub_left]
  have ha' : 1-b=a := by linarith
  have hb' : 1-a=b := by linarith
  rw [ha',hb',variance_integral_exact a b m ha hab hle]

noncomputable def varianceFormula (a b : ℝ) : ℝ :=
  rate a b * (1-rate a b) + (1/b)*
    (Real.log (b/a)/2+(1/2-rate a b)*(b-a)*(-2+1/b)-(b-a))

theorem variance_formula_from_potential (a b : ℝ) (ha : 0<a) (hab : a+b=1) (hle : a≤b) :
    rate a b*(1-rate a b)+(2/b)*
      (∫ y in (0 : ℝ)..b, potential a b y*(acceptProb b y-rate a b)) =
      varianceFormula a b := by
  rw [potential_correction a b (rate a b) ha hab hle]
  rfl


theorem optimal_variance_parameterized (r : ℝ) (hr : 0<r) (hs : r^2=2) :
    varianceFormula (1-1/r) (1/r) =
      11-8*r+Real.log (1+r)/r := by
  have hr0 : r≠0 := hr.ne'
  have hr1 : 1<r := by nlinarith
  have hpos : 0<1-1/r := by
    have h : 1/r<1 := (div_lt_iff₀ hr).mpr (by simpa using hr1)
    linarith
  have hr3 : r^3=2*r := by calc
    r^3 = r^2*r := by ring
    _ = 2*r := by rw [hs]
  have hr4 : r^4=4 := by calc
    r^4 = (r^2)^2 := by ring
    _ = 4 := by rw [hs]; norm_num
  have hratio : (1/r)/(1-1/r)=1+r := by
    have hne : r-1≠0 := by linarith
    field_simp [hr0,hpos.ne',hne]
    nlinarith
  have hm : rate (1-1/r) (1/r)=2-r := by
    unfold rate
    field_simp
    nlinarith
  have hl : (1/r)-(1-1/r)=r-1 := by
    field_simp
    nlinarith
  unfold varianceFormula
  rw [hm,hratio,hl]
  simp only [one_div_one_div]
  have hp : (2-r)*(1-(2-r))+r*((1/2-(2-r))*(r-1)*(-2+r)-(r-1))=11-8*r := by
    ring_nf
    nlinarith
  have hlog : r*(Real.log (1+r)/2)=Real.log (1+r)/r := by
    field_simp
    have hh : r*r=2 := by nlinarith
    calc
      _ = (r*r)*Real.log (1+r) := by ac_rfl
      _ = _ := by rw [hh]; ring
  calc
    _ = ((2-r)*(1-(2-r))+r*((1/2-(2-r))*(r-1)*(-2+r)-(r-1)))+
        r*(Real.log (1+r)/2) := by ring
    _ = _ := by rw [hp,hlog]

theorem optimal_variance_exact :
    varianceFormula (1-1/Real.sqrt 2) (1/Real.sqrt 2) =
      11-8*Real.sqrt 2+Real.log (1+Real.sqrt 2)/Real.sqrt 2 := by
  exact optimal_variance_parameterized (Real.sqrt 2) (Real.sqrt_pos.mpr (by norm_num))
    (Real.sq_sqrt (by norm_num))


/-- The acceptance rate used above is exactly the uniform state mean. -/
theorem stationary_rate_integral (a b : ℝ)
    (ha : 0<a) (hab : a+b=1) (hle : a≤b) :
    (1/b)*(∫ y in (0 : ℝ)..b, acceptProb b y)=rate a b := by
  have hb : 0<b := by linarith
  have h0 : Set.EqOn (acceptProb b) (fun _ => b) (uIcc 0 a) := by
    rw [uIcc_of_le ha.le]
    intro y hy
    unfold acceptProb
    exact min_eq_left (by have := hy.2; linarith)
  have h1 : Set.EqOn (acceptProb b) (fun y => 1-y) (uIcc a b) := by
    rw [uIcc_of_le hle]
    intro y hy
    unfold acceptProb
    exact min_eq_right (by have := hy.1; linarith)
  have hI0 : IntervalIntegrable (acceptProb b) volume 0 a :=
    ((continuousOn_const : ContinuousOn (fun _ : ℝ => b) (uIcc 0 a)).congr h0).intervalIntegrable
  have hlin : ContinuousOn (fun y : ℝ => 1-y) (uIcc a b) :=
    (continuous_const.sub continuous_id).continuousOn
  have hI1 : IntervalIntegrable (acceptProb b) volume a b :=
    (hlin.congr h1).intervalIntegrable
  have hint : (∫ y in a..b, (1-y : ℝ)) = (b-b*b/2)-(a-a*a/2) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => x-x*x/2)
        (f' := fun x => (1-x : ℝ))
    · intro x hx
      have h := (hasDerivAt_id x).sub ((((hasDerivAt_id x).mul
        (hasDerivAt_id x))).div_const 2)
      convert h using 1
      simp [id]
    · exact hlin.intervalIntegrable
  rw [←intervalIntegral.integral_add_adjacent_intervals hI0 hI1,
    intervalIntegral.integral_congr h0,intervalIntegral.integral_congr h1,
    intervalIntegral.integral_const,hint]
  simp [rate]
  have he : b=1-a := by linarith
  rw [he]
  have hne : 1-a≠0 := by linarith
  field_simp
  ring

theorem optimal_integral_evaluation :
    let a : ℝ := 1-1/Real.sqrt 2
    let b : ℝ := 1/Real.sqrt 2
    rate a b*(1-rate a b)+(2/b)*
      (∫ y in (0 : ℝ)..b, potential a b y*(acceptProb b y-rate a b)) =
      11-8*Real.sqrt 2+Real.log (1+Real.sqrt 2)/Real.sqrt 2 := by
  dsimp only
  have hr : 0<Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hr1 : 1<Real.sqrt 2 := by nlinarith
  have hr2 : Real.sqrt 2≤2 := by nlinarith
  have ha : 0<1-1/Real.sqrt 2 := by
    have h : 1/Real.sqrt 2<1 := (div_lt_iff₀ hr).mpr (by simpa using hr1)
    linarith
  have hab : 1-1/Real.sqrt 2 + 1/Real.sqrt 2=1 := by ring
  have hle : 1-1/Real.sqrt 2≤1/Real.sqrt 2 := by
    have h : (Real.sqrt 2-1)/Real.sqrt 2≤1/Real.sqrt 2 :=
      (div_le_div_iff_of_pos_right hr).mpr (by linarith)
    have he : 1-1/Real.sqrt 2=(Real.sqrt 2-1)/Real.sqrt 2 := by field_simp
    rwa [he]
  rw [variance_formula_from_potential _ _ ha hab hle,optimal_variance_exact]

#print axioms stationary_rate_integral
#print axioms optimal_integral_evaluation
#print axioms optimal_variance_exact
#print axioms variance_formula_from_potential
#print axioms potential_correction
#print axioms variance_source_integral
#print axioms variance_primitive_derivative
#print axioms poisson_equation
#print axioms primitive_derivative
end AlternatingPolicy
