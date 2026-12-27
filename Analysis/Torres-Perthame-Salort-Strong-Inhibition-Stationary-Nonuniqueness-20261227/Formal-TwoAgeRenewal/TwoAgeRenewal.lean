import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic

noncomputable section
open Real Set MeasureTheory Filter
open scoped Topology
set_option linter.unnecessarySeqFocus false
namespace TwoAgeRenewal

def survival (a b L c t : ℝ) : ℝ :=
  exp (-(c*a*min t L+c*b*max (t-L) 0))

theorem survival_before (a b L c t : ℝ) (ht : t≤L) :
    survival a b L c t=exp (-(c*a)*t) := by
  unfold survival
  rw [min_eq_left ht,max_eq_right (sub_nonpos.mpr ht)]
  ring_nf

theorem survival_after (a b L c t : ℝ) (ht : L≤t) :
    survival a b L c t=exp (-(c*a*L))*exp (-(c*b)*(t-L)) := by
  unfold survival
  rw [min_eq_right ht,max_eq_left (sub_nonneg.mpr ht),←exp_add]
  congr 1
  ring

theorem exp_primitive_deriv (a t : ℝ) (ha : 0<a) :
    HasDerivAt (fun x : ℝ=>-exp (-a*x)/a) (exp (-a*t)) t := by
  simpa [ha.ne'] using ((hasDerivAt_id t).const_mul a).neg.exp.neg.div_const a

theorem exp_integral_interval (a L : ℝ) (ha : 0<a) :
    (∫ t in (0:ℝ)..L, exp (-a*t))=(1-exp (-a*L))/a := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=0) (b:=L)
    (f:=fun t : ℝ=>-exp (-a*t)/a)
    (fun x _=>exp_primitive_deriv a x ha)
    ((Real.continuous_exp.comp (continuous_const.mul continuous_id : Continuous (fun x : ℝ => -a*x))).intervalIntegrable _ _)
  convert h using 1 <;> simp <;> ring

theorem exp_integral_tail (a L : ℝ) (ha : 0<a) :
    (∫ t in Ioi L,exp (-a*(t-L)))=1/a := by
  have ht : Tendsto (fun t : ℝ=>-exp (-a*(t-L))/a) atTop (𝓝 0) := by
    have h1 : Tendsto (fun t : ℝ=>t-L) atTop atTop := tendsto_atTop_add_const_right _ _ tendsto_id
    have h2 : Tendsto (fun t : ℝ=>-a*(t-L)) atTop atBot :=
      h1.const_mul_atTop_of_neg (neg_lt_zero.mpr ha)
    simpa using (Real.tendsto_exp_atBot.comp h2).neg.div_const a
  have hd (t : ℝ) : HasDerivAt (fun x : ℝ=>-exp (-a*(x-L))/a) (exp (-a*(t-L))) t := by
    simpa using (exp_primitive_deriv a (t-L) ha).comp t ((hasDerivAt_id t).sub_const L)
  have he := integral_Ioi_of_hasDerivAt_of_nonneg' (a:=L) (fun t _=>hd t)
    (fun t _=>(exp_pos _).le) ht
  rw [he]
  simp
  ring

theorem exp_shift_integrable (a L : ℝ) (ha : 0<a) :
    IntegrableOn (fun t : ℝ=>exp (-a*(t-L))) (Ioi L) := by
  have h := (exp_neg_integrableOn_Ioi L ha).const_mul (exp (a*L))
  apply h.congr
  filter_upwards with t
  rw [←exp_add]
  congr 1
  ring

def holding (a b L c : ℝ) : ℝ := ∫ t in Ioi (0:ℝ), survival a b L c t

theorem holding_exact (a b L c : ℝ) (ha : 0<a) (hb : 0<b) (hL : 0<L) (hc : 0<c) :
    holding a b L c = (1-exp (-(c*a)*L))/(c*a)+exp (-(c*a*L))/(c*b) := by
  have hsets : Ioc (0:ℝ) L ∪ Ioi L=Ioi 0 := by
    ext t
    simp
    constructor
    · rintro (⟨h,_⟩|h) <;> linarith
    · intro h
      by_cases ht:t≤L
      · exact Or.inl ⟨h,ht⟩
      · exact Or.inr (lt_of_not_ge ht)
  have hdis : Disjoint (Ioc (0:ℝ) L) (Ioi L) := by
    rw [Set.disjoint_left]; intro t ht1 ht2; exact not_lt_of_ge ht1.2 ht2
  have h1 : IntegrableOn (survival a b L c) (Ioc (0:ℝ) L) := by
    apply IntegrableOn.congr_fun ?_ (fun t ht=> (survival_before a b L c t ht.2).symm) measurableSet_Ioc
    exact (Real.continuous_exp.comp (continuous_const.mul continuous_id : Continuous (fun x : ℝ=>-(c*a)*x))).integrableOn_Icc.mono_set Ioc_subset_Icc_self
  have h2 : IntegrableOn (survival a b L c) (Ioi L) := by
    apply IntegrableOn.congr_fun ((exp_shift_integrable (c*b) L (mul_pos hc hb)).const_mul (exp (-(c*a*L)))) ?_ measurableSet_Ioi
    intro t ht
    exact (survival_after a b L c t ht.le).symm
  unfold holding
  rw [←hsets,setIntegral_union hdis measurableSet_Ioi h1 h2]
  have e1 : (∫ t in Ioc (0:ℝ) L,survival a b L c t)=∫ t in (0:ℝ)..L,exp (-(c*a)*t) := by
    rw [intervalIntegral.integral_of_le hL.le]
    apply setIntegral_congr_fun measurableSet_Ioc
    intro t ht
    exact survival_before a b L c t ht.2
  have e2 : (∫ t in Ioi L,survival a b L c t)=exp (-(c*a*L))*(1/(c*b)) := by
    calc
      _ = ∫ t in Ioi L,exp (-(c*a*L))* exp (-(c*b)*(t-L)) := by
        apply setIntegral_congr_fun measurableSet_Ioi
        intro t ht
        exact survival_after a b L c t ht.le
      _ = _ := by rw [integral_const_mul,exp_integral_tail _ _ (mul_pos hc hb)]
  rw [e1,e2,exp_integral_interval _ _ (mul_pos hc ha)]
  ring

-- Exact source short/long gap chain.
def qA (c : ℝ) := 1-exp (-c*(1/1000000))
def qB (c : ℝ) := 1-exp (-c)
def w (c : ℝ) := qB c/(1-qA c+qB c)

theorem q_bounds (c : ℝ) (hc : 0<c) : 0<qA c ∧ qA c<1 ∧ 0<qB c ∧ qB c<1 := by
  have hA : exp (-c*(1/1000000))<1 := by
    exact exp_lt_one_iff.mpr (by nlinarith)
  have hB : exp (-c)<1 := by exact exp_lt_one_iff.mpr (by linarith)
  unfold qA qB
  constructor
  · linarith
  constructor
  · linarith [exp_pos (-c*(1/1000000))]
  constructor
  · linarith
  · linarith [exp_pos (-c)]

theorem invariant_short_mass (c : ℝ) (hc : 0<c) :
    0<w c ∧ w c<1 ∧ w c=w c*qA c+(1-w c)*qB c := by
  obtain ⟨h1,h2,h3,h4⟩ := q_bounds c hc
  have hd : 0<1-qA c+qB c := by linarith
  refine ⟨?_,?_,?_⟩
  · unfold w; positivity
  · unfold w; apply (div_lt_iff₀ hd).2; linarith
  · unfold w; field_simp; ring

def uA (c : ℝ) := holding (1/1000000) 1000 100 c
def uB (c : ℝ) := holding 1 1000 1 c
def meanGap (c : ℝ) := w c*uA c+(1-w c)*uB c
def activity (c : ℝ) := (meanGap c)⁻¹

theorem holding_bounds (a b L c : ℝ) (ha : 0<a) (hb : 0<b) (hL : 0<L) (hc : 0<c) :
    L*exp (-(c*a)*L) ≤ holding a b L c ∧ holding a b L c ≤ L+1/(c*b) := by
  rw [holding_exact a b L c ha hb hL hc]
  have h1 : 0<exp (-(c*a)*L) := exp_pos _
  have h2 : exp (-(c*a)*L) ≤ 1 := by exact exp_le_one_iff.mpr (by nlinarith [mul_pos hc ha])
  have h3 := Real.add_one_le_exp (-(c*a)*L)
  have h4 := Real.add_one_le_exp ((c*a)*L)
  have h5 : exp ((c*a)*L)*exp (-(c*a)*L)=1 := by rw [←exp_add]; simp
  have h6 : (1+(c*a)*L)*exp (-(c*a)*L) ≤ 1 := by
    have hh := mul_le_mul_of_nonneg_right h4 h1.le
    rw [h5] at hh
    convert hh using 1 <;> ring
  have h7 : L*exp (-(c*a)*L) ≤ (1-exp (-(c*a)*L))/(c*a) := by
    apply (le_div_iff₀ (mul_pos hc ha)).2; nlinarith
  have h8 : (1-exp (-(c*a)*L))/(c*a)≤L := by
    apply (div_le_iff₀ (mul_pos hc ha)).2; linarith
  have htail : exp (-(c*a*L))/(c*b)≤1/(c*b) := div_le_div_of_nonneg_right (by simpa using h2) (mul_pos hc hb).le
  constructor
  · exact le_trans h7 (le_add_of_nonneg_right (by positivity))
  · exact add_le_add h8 htail

theorem exp_neg_one_lt_half : exp (-1) < 1/2 := by
  have h := Real.add_one_lt_exp (show (1:ℝ)≠0 by norm_num)
  have hh : 2<exp 1 := by linarith
  rw [exp_neg,inv_eq_one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) hh

theorem slow_weight_bound : w (1/100)<1/50 := by
  have hA : 1/2 < exp (-(1/100)*(1/1000000)) := by
    have h := Real.add_one_le_exp (-(1/100:ℝ)*(1/1000000))
    norm_num at h ⊢
    linarith
  have hB : qB (1/100)≤1/100 := by
    unfold qB
    have h := Real.add_one_le_exp (-(1/100:ℝ))
    norm_num at h ⊢
    linarith
  have hb : 0<qB (1/100) := (q_bounds _ (by norm_num)).2.2.1
  unfold w
  apply (div_lt_iff₀ ?_).2
  · unfold qA; linarith
  · unfold qA; linarith

theorem fast_weight_bound : (1/3:ℝ)<w 1 := by
  have hA : exp (-(1:ℝ)*(1/1000000))<1 := exp_lt_one_iff.mpr (by norm_num)
  have hB : 1/2<qB 1 := by unfold qB; linarith [exp_neg_one_lt_half]
  have hp : 0<exp (-(1:ℝ)*(1/1000000)) := exp_pos _
  unfold w
  apply (lt_div_iff₀ ?_).2 <;> unfold qA <;> linarith

theorem means_positive (c : ℝ) (hc : 0<c) :
    0<uA c ∧ 0<uB c ∧ 0<meanGap c := by
  have ha := (holding_bounds (1/1000000) 1000 100 c (by norm_num) (by norm_num) (by norm_num) hc).1
  have hb := (holding_bounds 1 1000 1 c (by norm_num) (by norm_num) (by norm_num) hc).1
  have ha' : 0<uA c := lt_of_lt_of_le (by positivity) ha
  have hb' : 0<uB c := lt_of_lt_of_le (by positivity) hb
  obtain ⟨w0,w1,_⟩ := invariant_short_mass c hc
  refine ⟨ha',hb',?_⟩
  unfold meanGap
  exact add_pos_of_pos_of_nonneg (mul_pos w0 ha') (mul_nonneg (sub_nonneg.mpr w1.le) hb'.le)

theorem slow_mean_upper : meanGap (1/100)<4 := by
  have ha := (holding_bounds (1/1000000) 1000 100 (1/100) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  have hb := (holding_bounds 1 1000 1 (1/100) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  have ha' : uA (1/100)≤1001/10 := by unfold uA; convert ha using 1 <;> norm_num
  have hb' : uB (1/100)≤11/10 := by unfold uB; convert hb using 1 <;> norm_num
  obtain ⟨w0,w1,_⟩ := invariant_short_mass (1/100) (by norm_num)
  obtain ⟨ua,ub,_⟩ := means_positive (1/100) (by norm_num)
  have h1 := mul_le_mul_of_nonneg_left ha' w0.le
  have h2 := mul_le_mul_of_nonneg_left hb' (sub_nonneg.mpr w1.le)
  unfold meanGap
  linarith [slow_weight_bound]

theorem fast_mean_lower : 33<meanGap 1 := by
  have ha := (holding_bounds (1/1000000) 1000 100 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  have hA : 99<uA 1 := by
    unfold uA
    have h := Real.add_one_le_exp (-(1*(1/1000000):ℝ)*100)
    linarith
  obtain ⟨w0,w1,_⟩ := invariant_short_mass 1 (by norm_num)
  obtain ⟨ua,ub,_⟩ := means_positive 1 (by norm_num)
  have h1 := mul_lt_mul_of_pos_left hA w0
  have h2 := mul_nonneg (sub_nonneg.mpr w1.le) ub.le
  unfold meanGap
  linarith [fast_weight_bound]

theorem actual_scalar_acceleration_reverses_activity :
    (1/4:ℝ)<activity (1/100) ∧ activity 1<1/33 := by
  have h0 := (means_positive (1/100) (by norm_num)).2.2
  have h1 := (means_positive 1 (by norm_num)).2.2
  constructor
  · unfold activity
    rw [←one_div]
    exact one_div_lt_one_div_of_lt h0 slow_mean_upper
  · unfold activity
    rw [←one_div]
    exact one_div_lt_one_div_of_lt (by norm_num) fast_mean_lower

def hazard (a b L c t : ℝ) : ℝ := if t≤L then c*a else c*b

theorem hazard_integral (a b L c t : ℝ) (hL : 0≤L) (ht : 0≤t) :
    (∫ s in (0:ℝ)..t,hazard a b L c s)=c*a*min t L+c*b*max (t-L) 0 := by
  by_cases h : t≤L
  · rw [min_eq_left h,max_eq_right (sub_nonpos.mpr h),mul_zero,add_zero]
    rw [intervalIntegral.integral_of_le ht]
    calc
      _ = ∫ s in Ioc (0:ℝ) t,c*a := by
        apply setIntegral_congr_fun measurableSet_Ioc
        intro s hs
        simp [hazard,hs.2.trans h]
      _ = _ := by rw [←intervalIntegral.integral_of_le ht]; simp; ring
  · have hlt : L≤t := le_of_not_ge h
    rw [min_eq_right hlt,max_eq_left (sub_nonneg.mpr hlt),intervalIntegral.integral_of_le ht]
    have hsets : Ioc (0:ℝ) L ∪ Ioc L t = Ioc 0 t := by
      ext s
      simp
      constructor
      · rintro (⟨h1,h2⟩|⟨h1,h2⟩) <;> constructor <;> linarith
      · rintro ⟨h1,h2⟩
        by_cases hs : s≤L
        · exact Or.inl ⟨h1,hs⟩
        · exact Or.inr ⟨lt_of_not_ge hs,h2⟩
    have hdis : Disjoint (Ioc (0:ℝ) L) (Ioc L t) := by
      rw [Set.disjoint_left]
      intro s hs hs'
      exact not_lt_of_ge hs.2 hs'.1
    have he1 : EqOn (fun _ : ℝ=>c*a) (hazard a b L c) (Ioc 0 L) := by
      intro x hx; simp [hazard,hx.2]
    have he2 : EqOn (fun _ : ℝ=>c*b) (hazard a b L c) (Ioc L t) := by
      intro x hx; simp [hazard,not_le_of_gt hx.1]
    have h1 : IntegrableOn (hazard a b L c) (Ioc (0:ℝ) L) :=
      ((continuous_const : Continuous (fun _ : ℝ=>c*a)).integrableOn_Icc.mono_set Ioc_subset_Icc_self).congr_fun he1 measurableSet_Ioc
    have h2 : IntegrableOn (hazard a b L c) (Ioc L t) :=
      ((continuous_const : Continuous (fun _ : ℝ=>c*b)).integrableOn_Icc.mono_set Ioc_subset_Icc_self).congr_fun he2 measurableSet_Ioc
    rw [←hsets,setIntegral_union hdis measurableSet_Ioc h1 h2,
      setIntegral_congr_fun measurableSet_Ioc he1.symm,
      setIntegral_congr_fun measurableSet_Ioc he2.symm,
      ←intervalIntegral.integral_of_le hL,←intervalIntegral.integral_of_le hlt]
    simp
    ring

theorem actual_survival_integral (a b L c t : ℝ) (hL : 0≤L) (ht : 0≤t) :
    survival a b L c t=exp (-(∫ s in (0:ℝ)..t,hazard a b L c s)) := by
  rw [hazard_integral a b L c t hL ht]; rfl

theorem short_probabilities_exact (c : ℝ) :
    qA c = 1-survival (1/1000000) 1000 100 c 1 ∧
    qB c = 1-survival 1 1000 1 c 1 := by
  rw [survival_before _ _ _ _ _ (by norm_num : (1:ℝ)≤100),
    survival_before _ _ _ _ _ (by norm_num : (1:ℝ)≤1)]
  simp [qA,qB]

theorem scalar_survival_order (a b L c1 c2 t : ℝ)
    (ha : 0≤a) (hb : 0≤b) (hL : 0≤L) (ht : 0≤t) (hc : c1≤c2) :
    survival a b L c2 t ≤ survival a b L c1 t := by
  unfold survival
  apply exp_le_exp.mpr
  have h1 : 0≤a*min t L := mul_nonneg ha (le_min ht hL)
  have h2 : 0≤b*max (t-L) 0 := mul_nonneg hb (le_max_right _ _)
  have hh := mul_nonneg (sub_nonneg.mpr hc) (add_nonneg h1 h2)
  nlinarith

#print axioms survival_before
#print axioms survival_after
#print axioms exp_primitive_deriv
#print axioms exp_integral_interval
#print axioms exp_integral_tail
#print axioms exp_shift_integrable
#print axioms holding_exact
#print axioms q_bounds
#print axioms invariant_short_mass
#print axioms holding_bounds
#print axioms exp_neg_one_lt_half
#print axioms slow_weight_bound
#print axioms fast_weight_bound
#print axioms means_positive
#print axioms slow_mean_upper
#print axioms fast_mean_lower
#print axioms actual_scalar_acceleration_reverses_activity
#print axioms hazard_integral
#print axioms actual_survival_integral
#print axioms short_probabilities_exact
#print axioms scalar_survival_order

end TwoAgeRenewal


