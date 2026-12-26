import Mathlib
open scoped BigOperators ENNReal Topology
open MeasureTheory Filter Set Finset
namespace MWWSelector

noncomputable def step (c : ℝ) : ℝ → ℝ := (Set.Ioc (0:ℝ) c).indicator (fun _ => 1)
noncomputable def first (p d : ℝ) (u : ℝ) : ℝ := (step (p-d) u+step (p+d) u)/2
noncomputable def second (p c : ℝ) (u : ℝ) : ℝ := (p/c)*step c u
noncomputable def remainder (w : ℝ → ℝ) (u : ℝ) : ℝ := step 1 u-w u
noncomputable def Q (q : ℝ → ℝ) (c : ℝ) : ℝ := ∫ u in (0:ℝ)..c,q u

def GoodWeight (w : ℝ → ℝ) : Prop :=
  ∃ l r h : ℝ, 0 ≤ l ∧ l < r ∧ r≤ 1 ∧ 0 < h ∧
    (∀ u ∈ Set.Ioc l r, h/2≤w u ∧ w u≤ h) ∧
    (∀ u ∉ Set.Ioc l r, w u=0)

theorem step_measurable (c : ℝ) : Measurable (step c) :=
  measurable_const.indicator measurableSet_Ioc

theorem step_nonneg (c u : ℝ) : 0 ≤ step c u := by
  unfold step
  exact indicator_nonneg (fun _ _ => by norm_num) _

theorem step_le_one (c u : ℝ) : step c u≤ 1 := by
  classical
  unfold step
  rw [indicator_apply]
  split <;> norm_num

theorem step_of_inside (c u : ℝ) (h : 0 < u ∧ u≤ c) : step c u=1 :=
  indicator_of_mem (show u ∈ Set.Ioc (0:ℝ) c from h) _

theorem step_of_outside (c u : ℝ) (h : ¬(0 < u ∧ u≤ c)) : step c u=0 :=
  indicator_of_notMem (show u ∉ Set.Ioc (0:ℝ) c from h) _

theorem step_integrable (c : ℝ) : Integrable (step c) volume :=
  (integrable_indicator_iff measurableSet_Ioc).mpr continuous_const.integrableOn_Ioc

theorem step_mass (c : ℝ) (hc : 0≤ c) : ∫ u,step c u=c := by
  unfold step
  rw [integral_indicator measurableSet_Ioc,setIntegral_const,Measure.real_def,Real.volume_Ioc,
    sub_zero,ENNReal.toReal_ofReal hc,smul_eq_mul,mul_one]

theorem Q_continuous (q : ℝ → ℝ) (hq : Continuous q) : Continuous (Q q) :=
  intervalIntegral.continuous_primitive (fun a b => hq.intervalIntegrable a b) 0

theorem step_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) :
    Integrable (fun u => q u*step c u) volume := by
  have he : (fun u => q u*step c u)=(Set.Ioc (0:ℝ) c).indicator q := by
    funext u
    by_cases hu : u ∈ Set.Ioc (0:ℝ) c
    · rw [step_of_inside c u hu,indicator_of_mem hu]
      ring
    · rw [step_of_outside c u hu,indicator_of_notMem hu,mul_zero]
  rw [he]
  exact (integrable_indicator_iff measurableSet_Ioc).mpr hq.integrableOn_Ioc

theorem step_weight_integral (q : ℝ → ℝ) (c : ℝ) (hc : 0≤ c) :
    (∫ u,q u*step c u)=Q q c := by
  have he : (fun u => q u*step c u)=(Set.Ioc (0:ℝ) c).indicator q := by
    funext u
    by_cases hu : u ∈ Set.Ioc (0:ℝ) c
    · rw [step_of_inside c u hu,indicator_of_mem hu]
      ring
    · rw [step_of_outside c u hu,indicator_of_notMem hu,mul_zero]
  rw [he,integral_indicator measurableSet_Ioc,Q,intervalIntegral.integral_of_le hc]

theorem first_properties (p d : ℝ) (hp : 0 < p) (hp' : p≤ 1/2) (hd : 0≤ d) (hd' : d≤ p) :
    GoodWeight (first p d) ∧ GoodWeight (remainder (first p d)) ∧
    Measurable (first p d) ∧ Integrable (first p d) volume ∧
    (∫ u,first p d u)=p := by
  have hpd0 : 0≤ p-d := by linarith
  have hpd1 : p+d≤ 1 := by linarith
  have hgood1 : GoodWeight (first p d) := by
    refine ⟨0,p+d,1,le_rfl,by linarith,hpd1,by norm_num,?_,?_⟩
    · intro u hu
      have hh := step_of_inside (p+d) u hu
      unfold first
      rw [hh]
      have h0 := step_nonneg (p-d) u
      have h1 := step_le_one (p-d) u
      constructor <;> linarith
    · intro u hu
      have h2 := step_of_outside (p+d) u hu
      have h1 : ¬(0 < u ∧ u≤ p-d) := by
        intro h
        exact hu ⟨h.1,by linarith [h.2]⟩
      unfold first
      rw [step_of_outside _ _ h1,h2]
      norm_num
  have hgood2 : GoodWeight (remainder (first p d)) := by
    refine ⟨p-d,1,1,hpd0,by linarith,le_rfl,by norm_num,?_,?_⟩
    · intro u hu
      rcases hu with ⟨hlo,hhi⟩
      have hupos : 0 < u := by linarith
      have h1 : step 1 u=1 := step_of_inside _ _ ⟨hupos,hhi⟩
      have h0 : step (p-d) u=0 := step_of_outside _ _ (by rintro ⟨_,h⟩;linarith)
      unfold remainder first
      rw [h1,h0]
      have hx0 := step_nonneg (p+d) u
      have hx1 := step_le_one (p+d) u
      constructor <;> linarith
    · intro u hu
      by_cases h : 0 < u ∧ u≤ 1
      · have hle : u≤ p-d := by by_contra! hh; exact hu ⟨hh,h.2⟩
        unfold remainder first
        rw [step_of_inside _ _ h,step_of_inside _ _ ⟨h.1,hle⟩,
          step_of_inside _ _ ⟨h.1,by linarith⟩]
        norm_num
      · have hh : ¬(0 < u ∧ u≤ p+d) := by intro hh; exact h ⟨hh.1,by linarith [hh.2]⟩
        have hh' : ¬(0 < u ∧ u≤ p-d) := by intro hj; exact hh ⟨hj.1,by linarith [hj.2]⟩
        unfold remainder first
        rw [step_of_outside _ _ h,step_of_outside _ _ hh,step_of_outside _ _ hh']
        norm_num
  refine ⟨hgood1,hgood2,?_,?_,?_⟩
  · unfold first
    exact (step_measurable _ |>.add (step_measurable _)).div_const _
  · unfold first
    exact (step_integrable _ |>.add (step_integrable _)).div_const _
  · unfold first
    rw [integral_div,integral_add (step_integrable _) (step_integrable _),
      step_mass _ hpd0,step_mass _ (by linarith)]
    ring

theorem first_moment (q : ℝ → ℝ) (hq : Continuous q) (p d : ℝ) (hp : 0 < p)
    (hd : 0≤ d) (hd' : d≤ p) :
    (∫ u,q u*first p d u)=(Q q (p-d)+Q q (p+d))/2 := by
  have he : (fun u => q u*first p d u)=(fun u => (q u*step (p-d) u+q u*step (p+d) u)/2) := by
    funext u
    unfold first
    ring
  rw [he,integral_div,integral_add (step_weight_integrable q hq _) (step_weight_integrable q hq _),
    step_weight_integral q _ (by linarith),step_weight_integral q _ (by linarith)]

theorem second_properties (p c : ℝ) (hp : 0 < p) (hc : 2*p≤ c) (hc' : c≤ 1) :
    GoodWeight (second p c) ∧ GoodWeight (remainder (second p c)) ∧
    Measurable (second p c) ∧ Integrable (second p c) volume ∧
    (∫ u,second p c u)=p := by
  have hc0 : 0 < c := by linarith
  have hh : 0 < p/c := div_pos hp hc0
  have hh' : p/c≤ 1/2 := (div_le_iff₀ hc0).mpr (by linarith)
  refine ⟨?_,?_,?_,?_,?_⟩
  · refine ⟨0,c,p/c,le_rfl,hc0,hc',hh,?_,?_⟩
    · intro u hu
      unfold second
      rw [step_of_inside _ _ hu,mul_one]
      constructor <;> linarith
    · intro u hu
      unfold second
      rw [step_of_outside _ _ hu,mul_zero]
  · refine ⟨0,1,1,le_rfl,by norm_num,le_rfl,by norm_num,?_,?_⟩
    · intro u hu
      unfold remainder second
      rw [step_of_inside _ _ hu]
      have h0 := mul_nonneg hh.le (step_nonneg c u)
      have h1 := mul_le_mul_of_nonneg_left (step_le_one c u) hh.le
      rw [mul_one] at h1
      constructor <;> linarith
    · intro u hu
      have hcU : ¬(0 < u ∧ u≤ c) := by intro h; exact hu ⟨h.1,le_trans h.2 hc'⟩
      unfold remainder second
      rw [step_of_outside _ _ hu,step_of_outside _ _ hcU,mul_zero,sub_zero]
  · exact (step_measurable _).const_mul _
  · exact (step_integrable _).const_mul _
  · unfold second
    rw [integral_const_mul,step_mass _ hc0.le]
    field_simp

theorem second_moment (q : ℝ → ℝ) (c p : ℝ) (hc : 0≤ c) :
    (∫ u,q u*second p c u)=(p/c)*Q q c := by
  have he : (fun u => q u*second p c u)=(fun u => (p/c)*(q u*step c u)) := by
    funext u
    unfold second
    ring
  rw [he,integral_const_mul,step_weight_integral q c hc]

theorem good_nonneg {w : ℝ → ℝ} (hw : GoodWeight w) (u : ℝ) : 0 ≤ w u := by
  obtain ⟨l,r,h,hl,hlr,hr,hh,hin,hout⟩ := hw
  by_cases hu : u ∈ Set.Ioc l r
  · have h1 := (hin u hu).1
    linarith
  · rw [hout u hu]

theorem good_supported {w : ℝ → ℝ} (hw : GoodWeight w) (u : ℝ)
    (hu : u ∉ Set.Ioc (0:ℝ) 1) : w u=0 := by
  obtain ⟨l,r,h,hl,hlr,hr,hh,hin,hout⟩ := hw
  apply hout
  intro he
  exact hu ⟨lt_of_le_of_lt hl he.1,le_trans he.2 hr⟩

theorem good_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (w : ℝ → ℝ)
    (hw : GoodWeight w) (hm : Measurable w) :
    Integrable (fun u => q u*w u) volume := by
  obtain ⟨l,r,h,hl,hlr,hr,hh,hin,hout⟩ := hw
  have he : (fun u => q u*w u)=(Set.Ioc l r).indicator (fun u => q u*w u) := by
    funext u
    by_cases hu : u ∈ Set.Ioc l r
    · rw [indicator_of_mem hu]
    · rw [indicator_of_notMem hu,hout u hu,mul_zero]
  rw [he,integrable_indicator_iff measurableSet_Ioc]
  have hqint : IntegrableOn q (Set.Ioc l r) volume := hq.integrableOn_Ioc
  apply Integrable.mono' (hqint.abs.const_mul h) (hq.measurable.mul hm).aestronglyMeasurable
  filter_upwards [ae_restrict_mem (μ:=volume) (measurableSet_Ioc (a:=l) (b:=r))] with u hu
  have hnon : 0 ≤ w u := by linarith [(hin u hu).1]
  have hupper := (hin u hu).2
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg hnon,mul_comm h]
  exact mul_le_mul_of_nonneg_left hupper (abs_nonneg _)

def Selector (q : ℝ → ℝ) (p x : ℝ) (w : ℝ → ℝ) : Prop :=
  GoodWeight w ∧ GoodWeight (remainder w) ∧ Measurable w ∧
  (∀ u, 0 ≤ w u ∧ w u≤ step 1 u) ∧
  Integrable w volume ∧ Integrable (fun u => q u*w u) volume ∧
  (∫ u,w u)=p ∧ (∫ u,q u*w u)=p*x

theorem selectors_from_regimes (q : ℝ → ℝ) (hq : Continuous q) (p x : ℝ)
    (w : ℝ → ℝ) (h : GoodWeight w ∧ GoodWeight (remainder w) ∧ Measurable w ∧ Integrable w volume ∧
      (∫ u,w u)=p) (hm : (∫ u,q u*w u)=p*x) :
    Selector q p x w := by
  obtain ⟨hw,hr,hmw,hi,hint⟩ := h
  refine ⟨hw,hr,hmw,?_,hi,good_weight_integrable q hq w hw hmw,hint,hm⟩
  intro u
  have hrv := good_nonneg hr u
  exact ⟨good_nonneg hw u, by unfold remainder at hrv; linarith⟩

theorem selector_path_exists (q : ℝ → ℝ) (hq : Continuous q) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤ 1/2) (hxlo : Q q p≤ p*x) (hxhi : p*x≤ p*Q q 1) :
    ∃ w, Selector q p x w := by
  let f := fun d : ℝ => (Q q (p-d)+Q q (p+d))/2
  let g := fun c : ℝ => (p/c)*Q q c
  have hf : Continuous f := by
    unfold f
    exact (((Q_continuous q hq).comp (continuous_const.sub continuous_id)).add
      ((Q_continuous q hq).comp (continuous_const.add continuous_id))).div_const _
  have hg : ContinuousOn g (Set.Icc (2*p) 1) := by
    unfold g
    exact (continuous_const.continuousOn.div continuous_id.continuousOn
      (fun c hc => by change c ≠ 0; have h := hc.1; linarith)).mul (Q_continuous q hq).continuousOn
  have h0 : f 0=Q q p := by
    simp [f]
  have hp2 : f p=Q q (2*p)/2 := by
    unfold f
    rw [sub_self,show Q q 0=0 by simp [Q],zero_add,show p+p=2*p by ring]
  have h2p : g (2*p)=f p := by
    rw [hp2]
    unfold g
    field_simp
  have h1 : g 1=p*Q q 1 := by simp [g]
  by_cases hmid : p*x≤ f p
  · have h : p*x∈Set.Icc (f 0) (f p) := ⟨by simpa only [h0] using hxlo,hmid⟩
    obtain ⟨d,hd,hfd⟩ := intermediate_value_Icc hp.le hf.continuousOn h
    refine ⟨first p d,selectors_from_regimes q hq p x _ (first_properties p d hp hp' hd.1 hd.2) ?_⟩
    rw [first_moment q hq p d hp hd.1 hd.2]
    exact hfd
  · have h : p*x∈Set.Icc (g (2*p)) (g 1) := ⟨by rw [h2p]; linarith,by simpa only [h1] using hxhi⟩
    obtain ⟨c,hc,hgc⟩ := intermediate_value_Icc (show 2*p≤ 1 by linarith) hg h
    refine ⟨second p c,selectors_from_regimes q hq p x _ (second_properties p c hp hc.1 hc.2) ?_⟩
    rw [second_moment q c p (by linarith [hc.1])]
    exact hgc

theorem selector_remainder_moments (q : ℝ → ℝ) (hq : Continuous q)
    (p x y : ℝ) (w : ℝ → ℝ) (hw : Selector q p x w)
    (hmean : p*x+(1-p)*y=Q q 1) :
    (∫ u,remainder w u)=1-p ∧ (∫ u,q u*remainder w u)=(1-p)*y := by
  obtain ⟨hg,hgr,hm,hbounds,hi,hqi,hp,hx⟩ := hw
  constructor
  · unfold remainder
    rw [integral_sub (step_integrable 1) hi,step_mass _ (by norm_num),hp]
  · have he : (fun u => q u*remainder w u)=(fun u=>q u*step 1 u-q u*w u) := by
      funext u
      unfold remainder
      ring
    rw [he,integral_sub (step_weight_integrable q hq 1) hqi,step_weight_integral q 1 (by norm_num),hx]
    linarith

noncomputable def rightStep (c : ℝ) (u : ℝ) : ℝ := step 1 u-step (1-c) u
noncomputable def rightFirst (p d : ℝ) (u : ℝ) : ℝ :=
  (rightStep (p-d) u+rightStep (p+d) u)/2
noncomputable def rightSecond (p c : ℝ) (u : ℝ) : ℝ := (p/c)*rightStep c u

theorem rightStep_exact (c : ℝ) (hc : 0≤ c) (hc' : c≤ 1) (u : ℝ) :
    rightStep c u=(Set.Ioc (1-c) 1).indicator (fun _=>1) u := by
  classical
  unfold rightStep
  by_cases h : u ∈ Set.Ioc (1-c) 1
  · have hlo : 0<u := by linarith [h.1]
    rw [step_of_inside 1 u ⟨hlo,h.2⟩,step_of_outside _ _ (by rintro ⟨_,hh⟩;linarith [h.1]),
      indicator_of_mem h]
    norm_num
  · rw [indicator_of_notMem h]
    by_cases hu : 0<u ∧ u≤ 1
    · have hle : u≤ 1-c := by by_contra! hh;exact h ⟨hh,hu.2⟩
      rw [step_of_inside _ _ hu,step_of_inside _ _ ⟨hu.1,hle⟩,sub_self]
    · have hu' : ¬(0<u ∧ u≤ 1-c) := by intro hh; exact hu ⟨hh.1,by linarith [hh.2]⟩
      rw [step_of_outside _ _ hu,step_of_outside _ _ hu',sub_self]

theorem rightStep_nonneg (c : ℝ) (hc : 0≤ c) (hc' : c≤ 1) (u : ℝ) : 0 ≤ rightStep c u := by
  rw [rightStep_exact c hc hc']
  exact indicator_nonneg (fun _ _=>by norm_num) _

theorem rightStep_le_one (c : ℝ) (hc : 0≤ c) (hc' : c≤ 1) (u : ℝ) : rightStep c u≤ 1 := by
  classical
  rw [rightStep_exact c hc hc',indicator_apply]
  split <;> norm_num

theorem rightStep_integrable (c : ℝ) : Integrable (rightStep c) volume :=
  (step_integrable 1).sub (step_integrable (1-c))

theorem rightStep_measurable (c : ℝ) : Measurable (rightStep c) :=
  (step_measurable 1).sub (step_measurable (1-c))

theorem rightStep_mass (c : ℝ) (hc' : c≤ 1) : ∫ u,rightStep c u=c := by
  unfold rightStep
  rw [integral_sub (step_integrable 1) (step_integrable _),step_mass _ (by norm_num),step_mass _ (by linarith)]
  ring

theorem rightStep_weight_integrable (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) :
    Integrable (fun u=>q u*rightStep c u) volume := by
  have he : (fun u => q u*rightStep c u)=(fun u => q u*step 1 u-q u*step (1-c) u) := by
    funext u; unfold rightStep; ring
  rw [he]
  exact (step_weight_integrable q hq _).sub (step_weight_integrable q hq _)

theorem rightStep_weight_integral (q : ℝ → ℝ) (hq : Continuous q) (c : ℝ) (hc' : c≤ 1) :
    (∫ u,q u*rightStep c u)=Q q 1-Q q (1-c) := by
  have he : (fun u => q u*rightStep c u)=(fun u => q u*step 1 u-q u*step (1-c) u) := by
    funext u; unfold rightStep;ring
  rw [he,integral_sub (step_weight_integrable q hq _) (step_weight_integrable q hq _),
    step_weight_integral q _ (by norm_num),step_weight_integral q _ (by linarith)]

theorem rightFirst_properties (p d : ℝ) (hp : 0 < p) (hp' : p≤ 1/2) (hd : 0≤d) (hd' : d≤ p) :
    GoodWeight (rightFirst p d) ∧ GoodWeight (remainder (rightFirst p d)) ∧
    Measurable (rightFirst p d) ∧ Integrable (rightFirst p d) volume ∧
    (∫ u,rightFirst p d u)=p := by
  have h1 : 0≤ p-d := by linarith
  have h2 : p-d≤ 1 := by linarith
  have h3 : 0≤ p+d := by linarith
  have h4 : p+d≤ 1 := by linarith
  have he : rightFirst p d = remainder (first (1-p) d) := by
    funext u
    unfold rightFirst rightStep remainder first
    have e1 : 1-(p-d)=1-p+d := by ring
    have e2 : 1-(p+d)=1-p-d := by ring
    rw [e1,e2]
    ring
  -- first properties use only 0<=d<=min(p,1-p), so direct interval proof below
  refine ⟨?_,?_,?_,?_,?_⟩
  · refine ⟨1-(p+d),1,1,by linarith,by linarith,le_rfl,by norm_num,?_,?_⟩
    · intro u hu
      unfold rightFirst
      rw [rightStep_exact _ h1 h2,rightStep_exact _ h3 h4,indicator_of_mem hu]
      have ha := rightStep_nonneg _ h1 h2 u
      have hb := rightStep_le_one _ h1 h2 u
      rw [rightStep_exact _ h1 h2] at ha hb
      constructor <;> linarith
    · intro u hu
      have hu' : u ∉ Set.Ioc (1-(p-d)) 1 := by intro h; exact hu ⟨by linarith [h.1],h.2⟩
      unfold rightFirst
      rw [rightStep_exact _ h1 h2,rightStep_exact _ h3 h4,indicator_of_notMem hu,indicator_of_notMem hu']
      norm_num
  · refine ⟨0,1-(p-d),1,le_rfl,by linarith,by linarith,by norm_num,?_,?_⟩
    · intro u hu
      have hstep : step 1 u=1 := step_of_inside _ _ ⟨hu.1,by linarith [hu.2]⟩
      have hleft : u ∉ Set.Ioc (1-(p-d)) 1 := by intro h;linarith [h.1,hu.2]
      unfold remainder rightFirst
      rw [hstep,rightStep_exact _ h1 h2,rightStep_exact _ h3 h4,indicator_of_notMem hleft]
      have h0 := rightStep_nonneg _ h3 h4 u
      have hh := rightStep_le_one _ h3 h4 u
      rw [rightStep_exact _ h3 h4] at h0 hh
      constructor <;> linarith
    · intro u hu
      by_cases h : 0<u ∧ u≤ 1
      · have hlo : 1-(p-d)<u := by by_contra! hh;exact hu ⟨h.1,hh⟩
        unfold remainder rightFirst
        rw [step_of_inside _ _ h,rightStep_exact _ h1 h2,rightStep_exact _ h3 h4,
          indicator_of_mem (show u ∈ Set.Ioc (1-(p-d)) 1 from ⟨hlo,h.2⟩),
          indicator_of_mem (show u ∈ Set.Ioc (1-(p+d)) 1 from ⟨by linarith,h.2⟩)]
        norm_num
      · have ha : u ∉ Set.Ioc (1-(p-d)) 1 := by intro hh;exact h ⟨by linarith [hh.1],hh.2⟩
        have hb : u ∉ Set.Ioc (1-(p+d)) 1 := by intro hh;exact h ⟨by linarith [hh.1],hh.2⟩
        unfold remainder rightFirst
        rw [step_of_outside _ _ h,rightStep_exact _ h1 h2,rightStep_exact _ h3 h4,
          indicator_of_notMem ha,indicator_of_notMem hb]
        norm_num
  · exact ((rightStep_measurable _).add (rightStep_measurable _)).div_const _
  · exact ((rightStep_integrable _).add (rightStep_integrable _)).div_const _
  · unfold rightFirst
    rw [integral_div,integral_add (rightStep_integrable _) (rightStep_integrable _),
      rightStep_mass _ h2,rightStep_mass _ h4]
    ring

theorem rightFirst_moment (q : ℝ → ℝ) (hq : Continuous q) (p d : ℝ)
    (hp : 0 < p) (hp' : p≤ 1/2) (hd : 0≤d) (hd' : d≤ p) :
    (∫ u,q u*rightFirst p d u)=Q q 1-(Q q (1-(p-d))+Q q (1-(p+d)))/2 := by
  have he : (fun u => q u*rightFirst p d u)=(fun u => (q u*rightStep (p-d) u+q u*rightStep (p+d) u)/2) := by
    funext u; unfold rightFirst;ring
  rw [he,integral_div,integral_add (rightStep_weight_integrable q hq _) (rightStep_weight_integrable q hq _),
    rightStep_weight_integral q hq _ (by linarith),rightStep_weight_integral q hq _ (by linarith)]
  ring

theorem rightSecond_properties (p c : ℝ) (hp : 0 < p) (hc : 2*p≤ c) (hc' : c≤ 1) :
    GoodWeight (rightSecond p c) ∧ GoodWeight (remainder (rightSecond p c)) ∧
    Measurable (rightSecond p c) ∧ Integrable (rightSecond p c) volume ∧
    (∫ u,rightSecond p c u)=p := by
  have hc0 : 0 < c := by linarith
  have hh : 0 < p/c := div_pos hp hc0
  have hh' : p/c≤ 1/2 := (div_le_iff₀ hc0).mpr (by linarith)
  refine ⟨?_,?_,?_,?_,?_⟩
  · refine ⟨1-c,1,p/c,by linarith,by linarith,le_rfl,hh,?_,?_⟩
    · intro u hu
      unfold rightSecond
      rw [rightStep_exact c hc0.le hc',indicator_of_mem hu,mul_one]
      constructor <;> linarith
    · intro u hu
      unfold rightSecond
      rw [rightStep_exact c hc0.le hc',indicator_of_notMem hu,mul_zero]
  · refine ⟨0,1,1,le_rfl,by norm_num,le_rfl,by norm_num,?_,?_⟩
    · intro u hu
      unfold remainder rightSecond
      rw [step_of_inside _ _ hu]
      have h0 := mul_nonneg hh.le (rightStep_nonneg c hc0.le hc' u)
      have h1 := mul_le_mul_of_nonneg_left (rightStep_le_one c hc0.le hc' u) hh.le
      rw [mul_one] at h1
      constructor <;> linarith
    · intro u hu
      have hcU : u ∉ Set.Ioc (1-c) 1 := by intro h; exact hu ⟨by linarith [h.1],h.2⟩
      unfold remainder rightSecond
      rw [step_of_outside _ _ hu,rightStep_exact c hc0.le hc',indicator_of_notMem hcU,mul_zero,sub_zero]
  · exact (rightStep_measurable _).const_mul _
  · exact (rightStep_integrable _).const_mul _
  · unfold rightSecond
    rw [integral_const_mul,rightStep_mass _ hc']
    field_simp

theorem rightSecond_moment (q : ℝ → ℝ) (hq : Continuous q) (c p : ℝ) (hc : c≤ 1) :
    (∫ u,q u*rightSecond p c u)=(p/c)*(Q q 1-Q q (1-c)) := by
  have he : (fun u => q u*rightSecond p c u)=(fun u => (p/c)*(q u*rightStep c u)) := by
    funext u; unfold rightSecond;ring
  rw [he,integral_const_mul,rightStep_weight_integral q hq c hc]

theorem upper_selector_path_exists (q : ℝ → ℝ) (hq : Continuous q) (p y : ℝ)
    (hp : 0 < p) (hp' : p≤ 1/2) (hylo : p*Q q 1≤ p*y)
    (hyhi : p*y≤ Q q 1-Q q (1-p)) :
    ∃ w, Selector q p y w := by
  let f := fun d : ℝ => Q q 1-(Q q (1-(p-d))+Q q (1-(p+d)))/2
  let g := fun c : ℝ => (p/c)*(Q q 1-Q q (1-c))
  have hf : Continuous f := by
    unfold f
    exact continuous_const.sub ((((Q_continuous q hq).comp (continuous_const.sub
      (continuous_const.sub continuous_id))).add ((Q_continuous q hq).comp
        (continuous_const.sub (continuous_const.add continuous_id)))).div_const _)
  have hg : ContinuousOn g (Set.Icc (2*p) 1) := by
    unfold g
    exact (continuous_const.continuousOn.div continuous_id.continuousOn
      (fun c hc => by change c ≠ 0; have h := hc.1; linarith)).mul
      (continuous_const.sub ((Q_continuous q hq).comp (continuous_const.sub continuous_id))).continuousOn
  have h0 : f 0=Q q 1-Q q (1-p) := by simp [f]
  have hp2 : f p=(Q q 1-Q q (1-2*p))/2 := by
    unfold f
    rw [sub_self,sub_zero,show p+p=2*p by ring]
    ring
  have h2p : g (2*p)=f p := by
    rw [hp2]
    unfold g
    field_simp
  have h1 : g 1=p*Q q 1 := by simp [g,Q]
  by_cases hmid : f p≤ p*y
  · have h : p*y∈Set.Icc (f p) (f 0) := ⟨hmid,by simpa only [h0] using hyhi⟩
    obtain ⟨d,hd,hfd⟩ := intermediate_value_Icc' hp.le hf.continuousOn h
    refine ⟨rightFirst p d,selectors_from_regimes q hq p y _ (rightFirst_properties p d hp hp' hd.1 hd.2) ?_⟩
    rw [rightFirst_moment q hq p d hp hp' hd.1 hd.2]
    exact hfd
  · have h : p*y∈Set.Icc (g 1) (g (2*p)) := ⟨by simpa only [h1] using hylo,by rw [h2p]; linarith⟩
    obtain ⟨c,hc,hgc⟩ := intermediate_value_Icc' (show 2*p≤ 1 by linarith) hg h
    refine ⟨rightSecond p c,selectors_from_regimes q hq p y _ (rightSecond_properties p c hp hc.1 hc.2) ?_⟩
    rw [rightSecond_moment q hq c p hc.2]
    exact hgc

theorem remainder_involution (w : ℝ → ℝ) : remainder (remainder w)=w := by
  funext u
  unfold remainder
  ring

theorem all_probabilities_selector (q : ℝ → ℝ) (hq : Continuous q)
    (p x y : ℝ) (hp : 0 < p) (hp' : p < 1) (hxy : x≤ y)
    (hmean : p*x+(1-p)*y=Q q 1)
    (hxlo : Q q p≤ p*x) :
    ∃ w, Selector q p x w ∧
      (∫ u,remainder w u)=1-p ∧ (∫ u,q u*remainder w u)=(1-p)*y := by
  by_cases hhalf : p≤ 1/2
  · have hxhi : p*x≤ p*Q q 1 := by
      have h1 := mul_nonneg (sub_nonneg.mpr hp'.le) (sub_nonneg.mpr hxy)
      have h2 := mul_nonneg hp.le h1
      nlinarith
    obtain ⟨w,hw⟩ := selector_path_exists q hq p x hp hhalf hxlo hxhi
    exact ⟨w,hw,selector_remainder_moments q hq p x y w hw hmean⟩
  · have hplo : 0<1-p := by linarith
    have hphi : 1-p≤ 1/2 := by linarith
    have hylo : (1-p)*Q q 1≤(1-p)*y := by
      have h1 := mul_nonneg hp.le (sub_nonneg.mpr hxy)
      have h2 := mul_nonneg hplo.le h1
      nlinarith
    have hyhi : (1-p)*y≤ Q q 1-Q q (1-(1-p)) := by
      rw [show 1-(1-p)=p by ring]
      linarith
    obtain ⟨v,hv⟩ := upper_selector_path_exists q hq (1-p) y hplo hphi hylo hyhi
    have hr := selector_remainder_moments q hq (1-p) y x v hv (by rw [show 1-(1-p)=p by ring];linarith)
    rw [show 1-(1-p)=p by ring] at hr
    have hvmass := hv.2.2.2.2.2.2.1
    have hvmom := hv.2.2.2.2.2.2.2
    have hw : Selector q p x (remainder v) := by
      apply selectors_from_regimes q hq p x _
      · refine ⟨hv.2.1,?_,?_,?_,hr.1⟩
        · rw [remainder_involution];exact hv.1
        · exact (step_measurable _).sub hv.2.2.1
        · exact (step_integrable _).sub hv.2.2.2.2.1
      · exact hr.2
    exact ⟨remainder v,hw,by rw [remainder_involution]; exact ⟨hvmass,hvmom⟩⟩

theorem monotone_quantile_put (q : ℝ → ℝ) (hq : Continuous q) (hmono : Monotone q)
    (p : ℝ) (hp : 0 ≤ p) (hp' : p≤ 1) :
    (∫ u in (0:ℝ)..1,max (q p-q u) 0)=p*q p-Q q p := by
  have hcont : Continuous (fun u => max (q p-q u) 0) :=
    (continuous_const.sub hq).max continuous_const
  have hsplit := intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable (μ:=volume) 0 p)
    (hcont.intervalIntegrable p 1)
  have hlo : (∫ u in (0:ℝ)..p,max (q p-q u) 0)=∫ u in (0:ℝ)..p,q p-q u := by
    apply intervalIntegral.integral_congr
    intro u hu
    rw [Set.uIcc_of_le hp] at hu
    exact max_eq_left (sub_nonneg.mpr (hmono hu.2))
  have hhi : (∫ u in p..1,max (q p-q u) 0)=0 := by
    calc
      _ = ∫ u in p..1, (0:ℝ) := by
        apply intervalIntegral.integral_congr
        intro u hu
        rw [Set.uIcc_of_le hp'] at hu
        exact max_eq_right (sub_nonpos.mpr (hmono hu.1))
      _ = _ := intervalIntegral.integral_zero
  rw [hlo,hhi,add_zero,intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _) (hq.intervalIntegrable _ _),
    intervalIntegral.integral_const,sub_zero,smul_eq_mul] at hsplit
  exact hsplit.symm

theorem convex_order_put_implies_selector (q : ℝ → ℝ) (hq : Continuous q)
    (hmono : Monotone q) (p x y : ℝ) (hp : 0 < p) (hp' : p < 1) (hxy : x≤ y)
    (hmean : p*x+(1-p)*y=Q q 1)
    (hput : p*max (q p-x) 0+(1-p)*max (q p-y) 0≤
      ∫ u in (0:ℝ)..1,max (q p-q u) 0) :
    ∃ w, Selector q p x w ∧ (∫ u,remainder w u)=1-p ∧
      (∫ u,q u*remainder w u)=(1-p)*y := by
  apply all_probabilities_selector q hq p x y hp hp' hxy hmean
  rw [monotone_quantile_put q hq hmono p hp.le hp'.le] at hput
  have h1 := mul_le_mul_of_nonneg_left (le_max_left (q p-x) 0) hp.le
  have h2 := mul_nonneg (sub_nonneg.mpr hp'.le) (le_max_right (q p-y) 0)
  nlinarith

#print axioms step_measurable
#print axioms step_nonneg
#print axioms step_le_one
#print axioms step_of_inside
#print axioms step_of_outside
#print axioms step_integrable
#print axioms step_mass
#print axioms Q_continuous
#print axioms step_weight_integrable
#print axioms step_weight_integral
#print axioms first_properties
#print axioms first_moment
#print axioms second_properties
#print axioms second_moment
#print axioms good_nonneg
#print axioms good_supported
#print axioms good_weight_integrable
#print axioms selectors_from_regimes
#print axioms selector_path_exists
#print axioms selector_remainder_moments
#print axioms rightStep_exact
#print axioms rightStep_nonneg
#print axioms rightStep_le_one
#print axioms rightStep_integrable
#print axioms rightStep_measurable
#print axioms rightStep_mass
#print axioms rightStep_weight_integrable
#print axioms rightStep_weight_integral
#print axioms rightFirst_properties
#print axioms rightFirst_moment
#print axioms rightSecond_properties
#print axioms rightSecond_moment
#print axioms upper_selector_path_exists
#print axioms remainder_involution
#print axioms all_probabilities_selector
#print axioms monotone_quantile_put
#print axioms convex_order_put_implies_selector
end MWWSelector
