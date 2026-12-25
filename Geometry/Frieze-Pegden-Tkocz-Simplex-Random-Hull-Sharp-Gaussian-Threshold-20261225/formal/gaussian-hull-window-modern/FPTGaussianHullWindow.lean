module

public import FPTCriticalWindowFinite
public import FPTCriticalWindowNumerics
public import FPTGaussianVariance430V4
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory Measure ProbabilityTheory Set Filter Finset
open scoped ENNReal Topology BigOperators

namespace FPT

open FPTGaussian

noncomputable def gaussianBarrierCDF (t : ℝ) : ℝ :=
  (gaussianReal 0 unitExpCostVariance.toNNReal).real (Iic t)

theorem gaussianBarrierCDF_continuous (t : ℝ) : ContinuousAt gaussianBarrierCDF t := by
  letI : NoAtoms (gaussianReal 0 unitExpCostVariance.toNNReal) :=
    noAtoms_gaussianReal (ne_of_gt (Real.toNNReal_pos.mpr unit_exp_cost_variance_pos))
  have hi : IntegrableOn (fun _ : ℝ=>(1:ℝ)) (Iic (t+1))
      (gaussianReal 0 unitExpCostVariance.toNNReal) := (integrable_const _).integrableOn
  have hc := hi.continuousOn_Iic_primitive_Iic
  have hct : ContinuousWithinAt (fun b : ℝ=>∫ x in Iic b,(1:ℝ)
      ∂gaussianReal 0 unitExpCostVariance.toNNReal) (Iic (t+1)) t :=
    hc t (show t≤t+1 by linarith)
  have hh := hct.continuousAt (Iic_mem_nhds (show t<t+1 by linarith))
  convert hh using 1
  funext b
  simp [gaussianBarrierCDF,Measure.real]

theorem normalized_law_430_eq (m : ℕ) :
    normalizedExpMeasure m=normalizedExpLaw430 m := rfl

theorem normalizedExpMeasure_probability_window (m : ℕ) :
    IsProbabilityMeasure (normalizedExpMeasure m) := by
  rw [normalized_law_430_eq]
  infer_instance

theorem normalizedExpMeasure_good_ae (m : ℕ) (hm : 0<m) :
    ∀ᵐ x ∂normalizedExpMeasure m,(∀ i,0<x i) ∧ ∑ i,x i=1 := by
  rw [normalized_law_430_eq]
  unfold normalizedExpLaw430
  have hmeas : MeasurableSet {x : Fin m→ℝ | (∀ i,0<x i) ∧ ∑ i,x i=1} := by
    have hp : MeasurableSet {x : Fin m→ℝ | ∀ i,0<x i} := by
      rw [show {x : Fin m→ℝ | ∀ i,0<x i}=(⋂ i : Fin m,{x : Fin m→ℝ | 0<x i}) by ext y; simp]
      exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
    exact hp.inter (measurableSet_eq_fun (by fun_prop) measurable_const)
  rw [ae_map_iff (simplexNormalize430_measurable m).aemeasurable hmeas]
  filter_upwards [finite_exp_all_coordinates_pos430 m] with y hy
  have hS : 0<∑ i,y i := Finset.sum_pos (fun i _=>hy i) ⟨⟨0,hm⟩,Finset.mem_univ _⟩
  exact ⟨fun i=>div_pos (hy i) hS,simplexNormalize_sum_one y hS⟩

noncomputable def barrierWindow (m : ℕ) (s : ℝ) : ℝ :=
  Real.eulerMascheroniConstant*(m:ℝ)+s*Real.sqrt (m:ℝ)

noncomputable def barrierCDFReal (m : ℕ) (s : ℝ) : ℝ :=
  (normalizedExpMeasure m).real {x | barrier x≤barrierWindow m s}

theorem barrierCDFReal_limit (s : ℝ) :
    Tendsto (fun m : ℕ=>barrierCDFReal m s) atTop (𝓝 (gaussianBarrierCDF s)) := by
  have h := normalized_exp_simplex_barrier_cdf_limit s
  have hreal := (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h
  apply hreal.congr'
  filter_upwards [eventually_ge_atTop (1:ℕ)] with m hm
  unfold barrierCDFReal Measure.real
  rw [normalized_law_430_eq]
  apply congrArg ENNReal.toReal
  apply congrArg (fun S : Set (Fin m→ℝ)=> normalizedExpLaw430 m S)
  ext x
  change ((Real.sqrt (m:ℝ))⁻¹*(barrier x-(m:ℝ)*Real.eulerMascheroniConstant)≤s) ↔
    barrier x≤barrierWindow m s
  have hS : 0<Real.sqrt (m:ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast (show 0<m by omega))
  unfold barrierWindow
  rw [inv_mul_eq_div,div_le_iff₀ hS]
  constructor <;> intro h <;> linarith

noncomputable def rawJointHullHit (m N : ℕ) : Set ((Fin m→ℝ)×(Fin N→Fin m→ℝ)) :=
  {w|w.1∈convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))}

theorem rawJointHullHit_measurable (m N : ℕ) : MeasurableSet (rawJointHullHit m N) := by
  let T : (Fin N→Fin m→ℝ)→(Fin N→Fin m→ℝ) :=
    fun Y i=>simplexNormalize (Y i)
  have hT : Measurable T := by
    apply measurable_pi_lambda
    intro i
    exact simplexNormalize_measurable.comp (measurable_pi_apply i)
  exact (measurable_fst.prodMk (hT.comp measurable_snd)) (finite_hull_hit_closed m N).measurableSet

noncomputable def expectedRawHit (m N : ℕ) : ℝ :=
  ((normalizedExpMeasure m).prod (unitExpSample m N)).real (rawJointHullHit m N)

noncomputable def goodLowWindow (m : ℕ) (s : ℝ) : Set (Fin m→ℝ) :=
  {x | (∀ i,0<x i) ∧ (∑ i,x i=1) ∧ barrier x≤barrierWindow m s}

noncomputable def goodHighWindow (m : ℕ) (s : ℝ) : Set (Fin m→ℝ) :=
  {x | (∀ i,0<x i) ∧ (∑ i,x i=1) ∧ barrierWindow m s < barrier x}

theorem goodLowWindow_measurable (m : ℕ) (s : ℝ) : MeasurableSet (goodLowWindow m s) := by
  have hp : MeasurableSet {x : Fin m→ℝ | ∀ i,0<x i} := by
    rw [show {x : Fin m→ℝ | ∀ i,0<x i}=(⋂ i : Fin m,{x : Fin m→ℝ | 0<x i}) by ext x; simp]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  unfold goodLowWindow
  exact hp.inter ((measurableSet_eq_fun (by fun_prop) measurable_const).inter
    (measurableSet_le (show Measurable (barrier (m:=m)) by unfold barrier; fun_prop) measurable_const))

theorem goodHighWindow_measurable (m : ℕ) (s : ℝ) : MeasurableSet (goodHighWindow m s) := by
  have hp : MeasurableSet {x : Fin m→ℝ | ∀ i,0<x i} := by
    rw [show {x : Fin m→ℝ | ∀ i,0<x i}=(⋂ i : Fin m,{x : Fin m→ℝ | 0<x i}) by ext x; simp]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  unfold goodHighWindow
  exact hp.inter ((measurableSet_eq_fun (by fun_prop) measurable_const).inter
    (measurableSet_lt measurable_const (show Measurable (barrier (m:=m)) by unfold barrier; fun_prop)))

theorem goodLowWindow_mass (m : ℕ) (hm : 0<m) (s : ℝ) :
    (normalizedExpMeasure m).real (goodLowWindow m s)=barrierCDFReal m s := by
  unfold barrierCDFReal Measure.real
  congr 1
  apply measure_congr
  filter_upwards [normalizedExpMeasure_good_ae m hm] with x hx
  change ((∀ i,0<x i) ∧ (∑ i,x i=1) ∧ barrier x≤barrierWindow m s) = (barrier x≤barrierWindow m s)
  simp [hx.1,hx.2]

theorem goodHighWindow_compl_mass (m : ℕ) (hm : 0<m) (s : ℝ) :
    (normalizedExpMeasure m).real (goodHighWindow m s)ᶜ=barrierCDFReal m s := by
  unfold barrierCDFReal Measure.real
  congr 1
  apply measure_congr
  filter_upwards [normalizedExpMeasure_good_ae m hm] with x hx
  change (¬ ((∀ i,0<x i) ∧ (∑ i,x i=1) ∧ barrierWindow m s<barrier x)) = (barrier x≤barrierWindow m s)
  simp [hx.1,hx.2,not_lt]

noncomputable def windowDepthConstant : ℝ := Real.exp (-1)/(1048576*(9:ℝ)^4)

theorem windowDepthConstant_pos : 0<windowDepthConstant := by
  unfold windowDepthConstant
  positivity

theorem windowDepthConstant_le_one : windowDepthConstant≤1 := by
  unfold windowDepthConstant
  apply (div_le_one (by positivity)).mpr
  linarith [Real.exp_le_one_iff.mpr (by norm_num : -(1:ℝ)≤0)]

noncomputable def windowDepth (m : ℕ) (s : ℝ) : ℝ :=
  windowDepthConstant*Real.exp (-barrierWindow m s)/(1+(m:ℝ))

noncomputable def lowWindowErr (m N : ℕ) (s : ℝ) : ℝ :=
  Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/(windowDepth m s)^2)-(N:ℝ)*windowDepth m s/2)

theorem hit_lower_window (m N : ℕ) (hm : 0<m) (hN : 0<N) (s : ℝ)
    (hb : 0≤barrierWindow m s) :
    barrierCDFReal m s-lowWindowErr m N s≤expectedRawHit m N := by
  letI : IsProbabilityMeasure (normalizedExpMeasure m) := normalizedExpMeasure_probability_window m
  letI : ∀ _ : Fin N,IsProbabilityMeasure (unitExpProduct m) := fun _=>unitExpProduct_probability m
  letI : IsProbabilityMeasure (unitExpSample m N) := by unfold unitExpSample; infer_instance
  let q := windowDepth m s
  have hq : 0<q := by unfold q windowDepth; exact div_pos (mul_pos windowDepthConstant_pos (Real.exp_pos _)) (by positivity)
  have hq1 : q≤1 := by
    unfold q windowDepth
    apply (div_le_one (by positivity)).mpr
    have he : Real.exp (-barrierWindow m s)≤1 := Real.exp_le_one_iff.mpr (by linarith)
    have hh : windowDepthConstant*Real.exp (-barrierWindow m s)≤1 := by
      simpa using mul_le_mul windowDepthConstant_le_one he (Real.exp_nonneg _) (by norm_num : (0:ℝ)≤1)
    linarith
  have hgood : ∀ x∈goodLowWindow m s,(∀ i,0<x i) ∧ (∑ i,x i=1) ∧
      ENNReal.ofReal q≤exponentialSimplexDepth x := by
    intro x hx
    refine ⟨hx.1,hx.2.1,?_⟩
    apply le_trans _ (exponentialSimplexDepth_lower hm x hx.1 hx.2.1)
    apply ENNReal.ofReal_le_ofReal
    unfold q windowDepth windowDepthConstant
    have he := Real.exp_le_exp.mpr (show -barrierWindow m s≤-barrier x by linarith [hx.2.2])
    have heq : Real.exp (-barrierWindow m s)*Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))=
        Real.exp (-1)/(1048576*(9:ℝ)^4)*Real.exp (-barrierWindow m s)/(1+(m:ℝ)) := by
      field_simp [show 1+(m:ℝ)≠0 by positivity]
    rw [←heq]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right he (Real.exp_nonneg _)) (by positivity)
  have h := joint_normalized_exp_hull_miss_exp_bound hm hN (normalizedExpMeasure m)
    (goodLowWindow m s) (goodLowWindow_measurable m s) q hq hq1 hgood
  have hr := ENNReal.toReal_mono (by finiteness) h
  rw [ENNReal.toReal_add (by finiteness) ENNReal.ofReal_ne_top,
    ENNReal.toReal_ofReal (Real.exp_nonneg _)] at hr
  change ((normalizedExpMeasure m).prod (unitExpSample m N)).real (rawJointHullHit m N)ᶜ≤
    ((normalizedExpMeasure m).real (goodLowWindow m s)ᶜ)+lowWindowErr m N s at hr
  rw [measureReal_compl (rawJointHullHit_measurable m N),
      measureReal_compl (goodLowWindow_measurable m s),
      probReal_univ,probReal_univ,
      goodLowWindow_mass m hm s] at hr
  unfold expectedRawHit
  linarith

theorem hit_upper_window (m N : ℕ) (hm : 0<m) (hN : 0<N) (s : ℝ) :
    expectedRawHit m N≤barrierCDFReal m s+(N:ℝ)*Real.exp (-barrierWindow m s) := by
  letI : IsProbabilityMeasure (normalizedExpMeasure m) := normalizedExpMeasure_probability_window m
  have hgood : ∀ x∈goodHighWindow m s,(∀ i,0<x i) ∧ (∑ i,x i=1) ∧ barrierWindow m s≤barrier x := by
    intro x hx
    exact ⟨hx.1,hx.2.1,hx.2.2.le⟩
  have h := joint_exp_hull_hit_high_barrier hm hN (normalizedExpMeasure m)
    (goodHighWindow m s) (goodHighWindow_measurable m s) (barrierWindow m s) hgood
  have hr := ENNReal.toReal_mono (by finiteness) h
  rw [ENNReal.toReal_add (by finiteness) (by finiteness),ENNReal.toReal_mul,
    ENNReal.toReal_natCast,ENNReal.toReal_ofReal (Real.exp_nonneg _)] at hr
  change expectedRawHit m N≤(normalizedExpMeasure m).real (goodHighWindow m s)ᶜ+_ at hr
  rw [goodHighWindow_compl_mass m hm s] at hr
  exact hr

/-- A continuous distribution-function squeeze with arbitrary fixed positive
windows, stated as an elementary real convergence lemma. -/
theorem real_window_squeeze (H : ℕ→ℝ) (G : ℝ→ℝ) (t : ℝ)
    (hc : ContinuousAt G t)
    (hlo : ∀ d>0,∃ L : ℕ→ℝ,Tendsto L atTop (𝓝 (G (t-d))) ∧ ∀ᶠ m in atTop,L m≤H m)
    (hhi : ∀ d>0,∃ U : ℕ→ℝ,Tendsto U atTop (𝓝 (G (t+d))) ∧ ∀ᶠ m in atTop,H m≤U m) :
    Tendsto H atTop (𝓝 (G t)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨r,hr,hclose⟩ := (Metric.continuousAt_iff.mp hc) (ε/2) (by positivity)
  let d:=r/2
  have hd : 0<d := by positivity
  have hclo : dist (G (t-d)) (G t)<ε/2 := hclose (by
    rw [Real.dist_eq,show t-d-t= -d by ring,abs_neg,abs_of_pos hd]
    unfold d
    linarith)
  have hchi : dist (G (t+d)) (G t)<ε/2 := hclose (by
    rw [Real.dist_eq,show t+d-t=d by ring,abs_of_pos hd]
    unfold d
    linarith)
  obtain ⟨L,hL,hLH⟩:=hlo d hd
  obtain ⟨U,hU,hHU⟩:=hhi d hd
  filter_upwards [hLH,hHU,(Metric.tendsto_nhds.mp hL) (ε/2) (by positivity),
    (Metric.tendsto_nhds.mp hU) (ε/2) (by positivity)] with m hmL hmU hl hu
  rw [Real.dist_eq] at hclo hchi hl hu ⊢
  exact abs_lt.mpr ⟨by linarith [(abs_lt.mp hclo).1,(abs_lt.mp hl).1],
    by linarith [(abs_lt.mp hchi).2,(abs_lt.mp hu).2]⟩

/-- Gaussian transition in actual normalized exponential hull capture. The
sample-count hypotheses are the usual log N=mγ+t√m+o(√m) sandwich. -/
theorem normalized_exp_hull_gaussian_window (N : ℕ→ℕ) (t : ℝ)
    (hNlo : ∀ d>0,∀ᶠ m : ℕ in atTop,
      Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t-d)*Real.sqrt (m:ℝ))≤(N m:ℝ))
    (hNhi : ∀ d>0,∀ᶠ m : ℕ in atTop,
      (N m:ℝ)≤Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t+d)*Real.sqrt (m:ℝ))) :
    Tendsto (fun m=>expectedRawHit m (N m)) atTop (𝓝 (gaussianBarrierCDF t)) := by
  have hγ : 0<Real.eulerMascheroniConstant :=
    (by norm_num : (0:ℝ)<1/2).trans Real.one_half_lt_eulerMascheroniConstant
  apply real_window_squeeze _ _ t (gaussianBarrierCDF_continuous t)
  · intro d hd
    have hd2 : 0<d/2 := by positivity
    have hN := hNlo (d/2) hd2
    have herr := sqrt_window_grid_error_tends_zero N Real.eulerMascheroniConstant (t-d/2) (d/2)
      windowDepthConstant hγ hd2 windowDepthConstant_pos windowDepthConstant_le_one hN
    have herr' : Tendsto (fun m=>lowWindowErr m (N m) (t-d)) atTop (𝓝 0) := by
      convert herr using 1
      funext m
      unfold lowWindowErr windowDepth barrierWindow
      rw [show t-d/2-d/2=t-d by ring]
    refine ⟨fun m=>barrierCDFReal m (t-d)-lowWindowErr m (N m) (t-d),?_ ,?_⟩
    · simpa using (barrierCDFReal_limit (t-d)).sub herr'
    · have hsqrt : Tendsto (fun m : ℕ=>Real.sqrt (m:ℝ)) atTop atTop :=
        Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
      have hbig := (tendsto_atTop.1 hsqrt) (|t-d|/Real.eulerMascheroniConstant)
      filter_upwards [hN,hbig,eventually_ge_atTop (1:ℕ)] with m hmN hmBig hm
      have hmpos : 0<m := by omega
      have hNpos : 0<N m := by exact_mod_cast (lt_of_lt_of_le (Real.exp_pos _) hmN)
      have hb : 0≤barrierWindow m (t-d) := by
        have h1 := (div_le_iff₀ hγ).mp hmBig
        have h2 := mul_le_mul_of_nonneg_right h1 (Real.sqrt_nonneg (m:ℝ))
        have h3 := mul_le_mul_of_nonneg_right (neg_abs_le (t-d)) (Real.sqrt_nonneg (m:ℝ))
        unfold barrierWindow
        nlinarith [Real.sq_sqrt (by positivity : 0≤(m:ℝ))]
      exact hit_lower_window m (N m) hmpos hNpos (t-d) hb
  · intro d hd
    have hd2 : 0<d/2 := by positivity
    have hN := hNhi (d/2) hd2
    have herr := sqrt_window_high_barrier_error_tends_zero N Real.eulerMascheroniConstant
      (t+d/2) (d/2) hd2 hN
    have herr' : Tendsto (fun m=>(N m:ℝ)*Real.exp (-barrierWindow m (t+d))) atTop (𝓝 0) := by
      convert herr using 1
      funext m
      unfold barrierWindow
      rw [show t+d/2+d/2=t+d by ring]
    refine ⟨fun m=>barrierCDFReal m (t+d)+(N m:ℝ)*Real.exp (-barrierWindow m (t+d)),?_ ,?_⟩
    · simpa using (barrierCDFReal_limit (t+d)).add herr'
    · filter_upwards [hNlo (d/2) hd2,eventually_ge_atTop (1:ℕ)] with m hmN hm
      have hmpos : 0<m := by omega
      have hNpos : 0<N m := by exact_mod_cast (lt_of_lt_of_le (Real.exp_pos _) hmN)
      exact hit_upper_window m (N m) hmpos hNpos (t+d)


/-- Same Gaussian window in actual uniform intrinsic affine simplex volume,
with d+1 barycentric coordinates and sample count N(d+1). -/
theorem uniform_chart_expected_missing_gaussian_window (N : ℕ→ℕ) (t : ℝ)
    (hNlo : ∀ d>0,∀ᶠ m : ℕ in atTop,
      Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t-d)*Real.sqrt (m:ℝ))≤(N m:ℝ))
    (hNhi : ∀ d>0,∀ᶠ m : ℕ in atTop,
      (N m:ℝ)≤Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t+d)*Real.sqrt (m:ℝ))) :
    Tendsto (fun d : ℕ=>(∫⁻ Y : Fin (N (d+1))→Fin (d+1)→ℝ,
        uniformBarycentricChart d (convexHull ℝ (Set.range Y))ᶜ
        ∂Measure.pi (fun _ : Fin (N (d+1))=>uniformBarycentricChart d)).toReal)
      atTop (𝓝 (1-(gaussianReal 0 (Real.pi^2/6-1).toNNReal).real (Iic t))) := by
  have h := normalized_exp_hull_gaussian_window N t hNlo hNhi
  have hconst : Tendsto (fun _ : ℕ=>(1:ℝ)) atTop (𝓝 (1:ℝ)) := tendsto_const_nhds
  have h' := hconst.sub (h.comp (tendsto_add_atTop_nat 1))
  have hlim : 1-gaussianBarrierCDF t =
      1-(gaussianReal 0 (Real.pi^2/6-1).toNNReal).real (Iic t) := by
    unfold gaussianBarrierCDF
    rw [unitExpCostVariance_exact]
  rw [hlim] at h'
  apply h'.congr
  intro d
  let m := d+1
  let n := N m
  letI : IsProbabilityMeasure (normalizedExpMeasure m) := normalizedExpMeasure_probability_window m
  letI : ∀ _ : Fin n,IsProbabilityMeasure (unitExpProduct m) := fun _=>unitExpProduct_probability m
  letI : IsProbabilityMeasure (unitExpSample m n) := by unfold unitExpSample; infer_instance
  change 1-expectedRawHit m n=_
  unfold expectedRawHit
  have hcomp := measureReal_compl (μ:=((normalizedExpMeasure m).prod (unitExpSample m n)))
    (rawJointHullHit_measurable m n)
  rw [probReal_univ] at hcomp
  rw [←hcomp]
  unfold Measure.real rawJointHullHit
  change (((normalizedExpMeasure (d+1)).prod (unitExpSample (d+1) (N (d+1))))
    {w | w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))}).toReal=_
  rw [normalized_hull_miss_eq_uniform_chart d (N (d+1)),
    uniform_chart_hull_joint_eq_expected_missing_mass d (N (d+1))]

#print axioms normalized_exp_hull_gaussian_window
#print axioms uniform_chart_expected_missing_gaussian_window
end FPT
