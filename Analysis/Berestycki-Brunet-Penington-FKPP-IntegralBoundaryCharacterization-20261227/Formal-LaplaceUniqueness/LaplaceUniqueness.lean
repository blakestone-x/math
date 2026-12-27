import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic

noncomputable section
open MeasureTheory Set Filter
open scoped Polynomial
namespace LaplaceUniqueness

abbrev UnitI := Set.Icc (0:ℝ) 1
abbrev PosTime := Set.Ici (0:ℝ)

instance : PolishSpace PosTime := isClosed_Ici.polishSpace

def integrate (μ : Measure UnitI) [IsFiniteMeasure μ] : C(UnitI,ℝ) →L[ℝ] ℝ :=
  (L1.integralCLM (α:=UnitI) (E:=ℝ) (μ:=μ)).comp (ContinuousMap.toLp 1 μ ℝ)

theorem integrate_apply (μ : Measure UnitI) [IsFiniteMeasure μ] (f : C(UnitI,ℝ)) :
    integrate μ f = ∫ x,f x ∂μ := by
  change L1.integralCLM (ContinuousMap.toLp 1 μ ℝ f) = _
  rw [←L1.integral_eq,L1.integral_eq_integral]
  exact integral_congr_ae (ContinuousMap.coeFn_toLp (p:=1) (𝕜:=ℝ) μ f)

theorem integral_all_polynomials (μ ν : Measure UnitI) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ n : ℕ, (∫ x : UnitI,(x:ℝ)^n ∂μ)=∫ x : UnitI,(x:ℝ)^n ∂ν) :
    ∀ p : ℝ[X], integrate μ (p.toContinuousMapOn UnitI) = integrate ν (p.toContinuousMapOn UnitI) := by
  intro p
  induction p using Polynomial.induction_on' with
  | add a b ha hb =>
    have he : (a+b).toContinuousMapOn UnitI=a.toContinuousMapOn UnitI+b.toContinuousMapOn UnitI :=
      map_add (Polynomial.toContinuousMapOnAlgHom UnitI) a b
    rw [he,map_add,map_add,ha,hb]
  | monomial n a =>
    rw [integrate_apply,integrate_apply]
    simp only [Polynomial.toContinuousMapOn_apply,Polynomial.toContinuousMap_apply,Polynomial.eval_monomial]
    rw [integral_const_mul,integral_const_mul,h n]

theorem unit_measure_moments_determine (μ ν : Measure UnitI) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ n : ℕ, (∫ x : UnitI,(x:ℝ)^n ∂μ)=∫ x : UnitI,(x:ℝ)^n ∂ν) : μ=ν := by
  have hc : IsClosed {f : C(UnitI,ℝ) | integrate μ f = integrate ν f} :=
    isClosed_eq (integrate μ).continuous (integrate ν).continuous
  have hs : (polynomialFunctions UnitI : Set C(UnitI,ℝ)) ⊆ {f | integrate μ f=integrate ν f} := by
    rw [polynomialFunctions_coe]
    rintro f ⟨p,rfl⟩
    exact integral_all_polynomials μ ν h p
  have he : ∀ f : C(UnitI,ℝ), integrate μ f=integrate ν f := by
    intro f
    exact closure_minimal hs hc (continuousMap_mem_polynomialFunctions_closure 0 1 f)
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  simpa only [integrate_apply] using he f.toContinuousMap

def expMap (t : PosTime) : UnitI :=
  ⟨Real.exp (-(t:ℝ)), (Real.exp_pos _).le, Real.exp_le_one_iff.mpr (neg_nonpos.mpr t.2)⟩

theorem expMap_injective : Function.Injective expMap := by
  intro a b h
  have he := congrArg Subtype.val h
  change Real.exp (-(a:ℝ))=Real.exp (-(b:ℝ)) at he
  exact Subtype.ext (neg_injective (Real.exp_injective he))

theorem expMap_continuous : Continuous expMap := by
  exact (Real.continuous_exp.comp continuous_subtype_val.neg).subtype_mk _

theorem expMap_measEmbedding : MeasurableEmbedding expMap :=
  expMap_continuous.measurableEmbedding expMap_injective

theorem expMap_power (t : PosTime) (n : ℕ) :
    (expMap t:ℝ)^n = Real.exp (-(n:ℝ)*(t:ℝ)) := by
  change (Real.exp (-(t:ℝ)))^n = _
  rw [←Real.exp_nat_mul]
  congr 1
  ring

theorem laplace_at_integers_unique (μ ν : Measure PosTime)
    [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ n : ℕ, (∫ t : PosTime,Real.exp (-(n:ℝ)*(t:ℝ)) ∂μ)=
      ∫ t : PosTime,Real.exp (-(n:ℝ)*(t:ℝ)) ∂ν) :
    μ=ν := by
  have hmap := expMap_measEmbedding
  apply hmap.map_injective
  apply unit_measure_moments_determine
  intro n
  rw [hmap.integral_map,hmap.integral_map]
  simpa only [expMap_power] using h n

/-- The signed-density version of the transform uniqueness step. -/
theorem integrable_density_laplace_zero (μ : Measure PosTime) [SigmaFinite μ]
    (f : PosTime → ℝ) (hf : Integrable f μ)
    (h : ∀ n : ℕ, (∫ t : PosTime, Real.exp (-(n:ℝ)*(t:ℝ))*f t ∂μ)=0) :
    f =ᵐ[μ] 0 := by
  let pos : PosTime → ℝ := fun t=>max (f t) 0
  let neg : PosTime → ℝ := fun t=>max (-f t) 0
  have hp : Integrable pos μ := hf.pos_part
  have hn : Integrable neg μ := hf.neg_part
  have hpos : ∀ t,0≤pos t := by intro t; exact le_max_right _ _
  have hneg : ∀ t,0≤neg t := by intro t; exact le_max_right _ _
  let μp := μ.withDensity (fun t=>ENNReal.ofReal (pos t))
  let μn := μ.withDensity (fun t=>ENNReal.ofReal (neg t))
  haveI : IsFiniteMeasure μp := by
    constructor
    rw [show μp univ = ∫⁻ t, ENNReal.ofReal (pos t) ∂μ by simp [μp,withDensity_apply]]
    exact lt_top_iff_ne_top.mpr ((lintegral_ofReal_ne_top_iff_integrable hp.aestronglyMeasurable (Eventually.of_forall hpos)).2 hp)
  haveI : IsFiniteMeasure μn := by
    constructor
    rw [show μn univ = ∫⁻ t, ENNReal.ofReal (neg t) ∂μ by simp [μn,withDensity_apply]]
    exact lt_top_iff_ne_top.mpr ((lintegral_ofReal_ne_top_iff_integrable hn.aestronglyMeasurable (Eventually.of_forall hneg)).2 hn)
  have hmeasp : AEMeasurable (fun t=>ENNReal.ofReal (pos t)) μ :=
    ENNReal.continuous_ofReal.measurable.comp_aemeasurable hp.aemeasurable
  have hmeasn : AEMeasurable (fun t=>ENNReal.ofReal (neg t)) μ :=
    ENNReal.continuous_ofReal.measurable.comp_aemeasurable hn.aemeasurable
  have heq : μp=μn := by
    apply laplace_at_integers_unique
    intro n
    let g : PosTime → ℝ := fun t=>Real.exp (-(n:ℝ)*(t:ℝ))
    have hg : Continuous g := by unfold g; fun_prop
    have hgb : ∀ t,‖g t‖≤1 := by
      intro t
      rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
      exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg n)) t.2
    have hp' : Integrable (fun t=>g t*pos t) μ :=
      hp.bdd_mul hg.aestronglyMeasurable (Eventually.of_forall hgb)
    have hn' : Integrable (fun t=>g t*neg t) μ :=
      hn.bdd_mul hg.aestronglyMeasurable (Eventually.of_forall hgb)
    change (∫ t,g t ∂μp)=∫ t,g t ∂μn
    unfold μp μn
    rw [integral_withDensity_eq_integral_toReal_smul₀ hmeasp (Eventually.of_forall (fun t=>ENNReal.ofReal_lt_top)) g,
      integral_withDensity_eq_integral_toReal_smul₀ hmeasn (Eventually.of_forall (fun t=>ENNReal.ofReal_lt_top)) g]
    simp only [ENNReal.toReal_ofReal (hpos _),ENNReal.toReal_ofReal (hneg _),smul_eq_mul]
    simp_rw [mul_comm (pos _),mul_comm (neg _)]
    apply sub_eq_zero.mp
    rw [←integral_sub hp' hn']
    have he : (fun t=>g t*pos t-g t*neg t) = fun t=>g t*f t := by
      funext t
      have hh : pos t-neg t=f t := by
        unfold pos neg
        by_cases ht : 0≤f t
        · rw [max_eq_left ht,max_eq_right (neg_nonpos.mpr ht),sub_zero]
        · have ht' : f t≤0 := le_of_not_ge ht
          rw [max_eq_right ht',max_eq_left (neg_nonneg.mpr ht')]; ring
      rw [←mul_sub,hh]
    rw [he]
    exact h n
  have hh := (withDensity_eq_iff_of_sigmaFinite hmeasp hmeasn).mp heq
  filter_upwards [hh] with t ht
  have eq' := congrArg ENNReal.toReal ht
  rw [ENNReal.toReal_ofReal (hpos t),ENNReal.toReal_ofReal (hneg t)] at eq'
  change f t=0
  unfold pos neg at eq'
  by_cases hft : 0≤f t
  · rw [max_eq_left hft,max_eq_right (neg_nonpos.mpr hft)] at eq'
    exact eq'
  · have hft' : f t≤0 := le_of_not_ge hft
    rw [max_eq_right hft',max_eq_left (neg_nonneg.mpr hft')] at eq'
    linarith

/-- A real exponential tilt can shift a half-line of Laplace
zeroes to the integer evaluation points in the preceding theorem. -/
theorem integrable_tilt_laplace_zero (μ : Measure PosTime) [SigmaFinite μ]
    (f : PosTime → ℝ) (lam : ℝ)
    (hf : Integrable (fun t : PosTime=>Real.exp (-lam*(t:ℝ))*f t) μ)
    (h : ∀ n : ℕ, (∫ t : PosTime,Real.exp (-(lam+n)*(t:ℝ))*f t ∂μ)=0) :
    f =ᵐ[μ] 0 := by
  have hh : (fun t : PosTime=>Real.exp (-lam*(t:ℝ))*f t) =ᵐ[μ] 0 := by
    apply integrable_density_laplace_zero μ _ hf
    intro n
    simp_rw [←mul_assoc,←Real.exp_add]
    have he (t : PosTime) : -(n:ℝ)*(t:ℝ)+(-lam)*(t:ℝ)=-(lam+n)*(t:ℝ) := by ring
    simp_rw [he]
    exact h n
  filter_upwards [hh] with t ht
  exact (mul_eq_zero.mp ht).resolve_left (Real.exp_ne_zero _)

theorem positive_time_pointwise_laplace_zero (μ : Measure PosTime) [SigmaFinite μ]
    [μ.IsOpenPosMeasure] (f : PosTime → ℝ) (lam : ℝ)
    (hf : Integrable (fun t : PosTime=>Real.exp (-lam*(t:ℝ))*f t) μ)
    (h : ∀ n : ℕ, (∫ t : PosTime,Real.exp (-(lam+n)*(t:ℝ))*f t ∂μ)=0)
    (hcont : ContinuousOn f {t : PosTime | 0<(t:ℝ)}) :
    ∀ t : PosTime, 0<(t:ℝ) → f t=0 := by
  have hae := integrable_tilt_laplace_zero μ f lam hf h
  have hopen : IsOpen {t : PosTime | 0<(t:ℝ)} :=
    isOpen_lt continuous_const continuous_subtype_val
  exact Measure.eqOn_open_of_ae_eq (ae_restrict_of_ae hae) hopen hcont continuousOn_const

#print axioms integrate_apply
#print axioms integral_all_polynomials
#print axioms unit_measure_moments_determine
#print axioms expMap_injective
#print axioms expMap_continuous
#print axioms expMap_measEmbedding
#print axioms expMap_power
#print axioms laplace_at_integers_unique
#print axioms integrable_density_laplace_zero
#print axioms integrable_tilt_laplace_zero
#print axioms positive_time_pointwise_laplace_zero

end LaplaceUniqueness


