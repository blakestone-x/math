import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Tactic
open scoped InnerProductSpace
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
namespace SphereProjection

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

noncomputable def objective (A : E →ₗ[ℝ] E) (z h : E) : ℝ :=
  (1/2)*⟪h-z,A (h-z)⟫_ℝ

noncomputable def correction (μ z v : E) : ℝ := max ⟪μ,z⟫_ℝ 0 / ⟪μ,v⟫_ℝ

noncomputable def project (μ z v : E) : E := z-correction μ z v • v

theorem radial_positive (A : E →ₗ[ℝ] E) (μ v : E) (lam : ℝ)
    (hlam : 0<lam) (hμ : μ≠0) (hv : A v=μ)
    (hA : ∀ x, lam*‖x‖^2≤⟪x,A x⟫_ℝ) : 0<⟪μ,v⟫_ℝ := by
  have hv0 : v≠0 := by
    intro h
    exact hμ (hv.symm.trans (h ▸ A.map_zero))
  rw [real_inner_comm,←hv]
  exact (by positivity : 0<lam*‖v‖^2).trans_le (hA v)

theorem project_radial (μ z v : E) (hv : 0<⟪μ,v⟫_ℝ) :
    ⟪μ,project μ z v⟫_ℝ=min ⟪μ,z⟫_ℝ 0 := by
  unfold project correction
  rw [inner_sub_right,real_inner_smul_right]
  have h : (max ⟪μ,z⟫_ℝ 0 / ⟪μ,v⟫_ℝ)*⟪μ,v⟫_ℝ=max ⟪μ,z⟫_ℝ 0 :=
    div_mul_cancel₀ _ hv.ne'
  rw [h]
  by_cases hs : 0≤⟪μ,z⟫_ℝ
  · rw [max_eq_left hs,min_eq_right hs]
    ring
  · have hs' : ⟪μ,z⟫_ℝ≤0 := le_of_not_ge hs
    rw [max_eq_right hs',min_eq_left hs']
    ring

theorem project_feasible (μ z v : E) (hv : 0<⟪μ,v⟫_ℝ) :
    ⟪μ,project μ z v⟫_ℝ≤0 := by rw [project_radial μ z v hv]; exact min_le_right _ _

theorem project_complementarity (μ z v : E) (hv : 0<⟪μ,v⟫_ℝ) :
    correction μ z v≥0 ∧ correction μ z v*⟪μ,project μ z v⟫_ℝ=0 := by
  refine ⟨div_nonneg (le_max_right _ _) hv.le,?_⟩
  rw [project_radial μ z v hv]
  unfold correction
  by_cases hs : 0≤⟪μ,z⟫_ℝ
  · rw [min_eq_right hs,mul_zero]
  · rw [max_eq_right (le_of_not_ge hs),zero_div,zero_mul]

theorem quadratic_gap_identity (A : E →ₗ[ℝ] E) (z q h : E)
    (hsym : ∀ x y, ⟪x,A y⟫_ℝ=⟪y,A x⟫_ℝ) :
    objective A z h-objective A z q =
      (1/2)*⟪h-q,A (h-q)⟫_ℝ+⟪h-q,A (q-z)⟫_ℝ := by
  unfold objective
  rw [show h-z=(h-q)+(q-z) by abel]
  simp_rw [map_add,inner_add_left,inner_add_right]
  linear_combination (1/2 : ℝ)*(hsym (q-z) (h-q))

theorem projected_gap (A : E →ₗ[ℝ] E) (μ z v h : E) (lam : ℝ)
    (hlam : 0<lam) (hμ : μ≠0) (hv : A v=μ)
    (hA : ∀ x, lam*‖x‖^2≤⟪x,A x⟫_ℝ)
    (hsym : ∀ x y, ⟪x,A y⟫_ℝ=⟪y,A x⟫_ℝ)
    (hh : ⟪μ,h⟫_ℝ≤0) :
    (lam/2)*‖h-project μ z v‖^2 ≤
      objective A z h-objective A z (project μ z v) := by
  have hpos := radial_positive A μ v lam hlam hμ hv hA
  obtain ⟨hc,hc0⟩ := project_complementarity μ z v hpos
  let q := project μ z v
  let c := correction μ z v
  have hq : A (q-z)=(-c)•μ := by
    have he : q-z=(-c)•v := by dsimp [q,project,c]; rw [neg_smul]; abel
    rw [he,map_smul,hv]
  rw [quadratic_gap_identity A z q h hsym,hq,real_inner_smul_right,
    real_inner_comm μ (h-q),inner_sub_right]
  change (lam/2)*‖h-q‖^2 ≤ (1/2)*⟪h-q,A (h-q)⟫_ℝ + (-c)*(⟪μ,h⟫_ℝ-⟪μ,q⟫_ℝ)
  have h0 : c*⟪μ,q⟫_ℝ=0 := hc0
  have hnon := mul_nonneg hc (neg_nonneg.mpr hh)
  nlinarith [hA (h-q)]

theorem project_unique_minimum (A : E →ₗ[ℝ] E) (μ z v : E) (lam : ℝ)
    (hlam : 0<lam) (hμ : μ≠0) (hv : A v=μ)
    (hA : ∀ x, lam*‖x‖^2≤⟪x,A x⟫_ℝ)
    (hsym : ∀ x y, ⟪x,A y⟫_ℝ=⟪y,A x⟫_ℝ) :
    ⟪μ,project μ z v⟫_ℝ≤0 ∧
    (∀ h, ⟪μ,h⟫_ℝ≤0 → objective A z (project μ z v)≤objective A z h) ∧
    (∀ h, ⟪μ,h⟫_ℝ≤0 → objective A z h=objective A z (project μ z v) → h=project μ z v) := by
  refine ⟨project_feasible μ z v (radial_positive A μ v lam hlam hμ hv hA),?_,?_⟩
  · intro h hh
    have hg := projected_gap A μ z v h lam hlam hμ hv hA hsym hh
    have h0 : 0≤(lam/2)*‖h-project μ z v‖^2 := by positivity
    linarith
  · intro h hh he
    have hg := projected_gap A μ z v h lam hlam hμ hv hA hsym hh
    rw [he,sub_self] at hg
    have hz : ‖h-project μ z v‖=0 := by
      by_contra hn
      have hn' : 0<‖h-project μ z v‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hn)
      have hp : 0<(lam/2)*‖h-project μ z v‖^2 := by positivity
      linarith
    exact sub_eq_zero.mp (norm_eq_zero.mp hz)

theorem lift_ball (z e : E) (hz : ‖z‖≤1) (he : ‖e‖=1)
    (ho : ⟪z,e⟫_ℝ=0) : ‖z+Real.sqrt (1-‖z‖^2)•e‖=1 := by
  have hsq : 0≤1-‖z‖^2 := by nlinarith [norm_nonneg z]
  have hcross : ⟪z,Real.sqrt (1-‖z‖^2)•e⟫_ℝ=0 := by rw [real_inner_smul_right,ho,mul_zero]
  have h := norm_add_sq_real z (Real.sqrt (1-‖z‖^2)•e)
  rw [hcross,norm_smul,Real.norm_eq_abs,abs_of_nonneg (Real.sqrt_nonneg _),he,mul_one,
    Real.sq_sqrt hsq] at h
  nlinarith [norm_nonneg (z+Real.sqrt (1-‖z‖^2)•e)]

noncomputable def ballNormalize (x : E) : E := (max 1 ‖x‖)⁻¹•x

theorem ballNormalize_feasible (x : E) : ‖ballNormalize x‖≤1 := by
  have hp : 0<max 1 ‖x‖ := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  rw [ballNormalize,norm_smul,Real.norm_eq_abs,abs_of_nonneg (inv_nonneg.mpr hp.le),←div_eq_inv_mul]
  apply (div_le_iff₀ hp).mpr
  simp

theorem ballNormalize_error (x : E) :
    ‖ballNormalize x-x‖=max (‖x‖-1) 0 := by
  by_cases hx : ‖x‖≤1
  · rw [ballNormalize,max_eq_left hx,max_eq_right (sub_nonpos.mpr hx),inv_one,one_smul,sub_self,norm_zero]
  · have hp : 1<‖x‖ := lt_of_not_ge hx
    rw [ballNormalize,max_eq_right hp.le,max_eq_left (sub_nonneg.mpr hp.le)]
    rw [show ‖x‖⁻¹•x-x=(‖x‖⁻¹-1)•x by rw [sub_smul,one_smul],norm_smul,Real.norm_eq_abs,abs_of_nonpos]
    · field_simp <;> ring
    · exact sub_nonpos.mpr ((inv_le_one₀ (by positivity : 0<‖x‖)).mpr hp.le)

theorem ball_slack (μ h : E) (s : ℝ) (hs : 0<s) (hμ : ‖μ‖=1) :
    1-‖μ+s⁻¹•h‖^2 = -2*s⁻¹*⟪μ,h⟫_ℝ - (s⁻¹)^2*‖h‖^2 := by
  rw [norm_add_sq_real,real_inner_smul_right,norm_smul,Real.norm_eq_abs,abs_of_nonneg (inv_nonneg.mpr hs.le),hμ]
  ring

theorem halfspace_approximation (μ h : E) (s : ℝ) (hs : 0<s)
    (hμ : ‖μ‖=1) (hh : ⟪μ,h⟫_ℝ≤0) :
    ‖ballNormalize (μ+s⁻¹•h)‖≤1 ∧
    ‖s•(ballNormalize (μ+s⁻¹•h)-μ)-h‖≤‖h‖^2/(2*s) := by
  let x := μ+s⁻¹•h
  refine ⟨ballNormalize_feasible x,?_⟩
  have hsl := ball_slack μ h s hs hμ
  change 1-‖x‖^2 = -2*s⁻¹*⟪μ,h⟫_ℝ - (s⁻¹)^2*‖h‖^2 at hsl
  have hupper : ‖x‖^2≤1+(s⁻¹)^2*‖h‖^2 := by
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (by positivity : 0≤s⁻¹) hh]
  have hnorm : max (‖x‖-1) 0 ≤ (s⁻¹)^2*‖h‖^2/2 := by
    apply max_le
    · nlinarith [sq_nonneg (‖x‖-1)]
    · positivity
  have he : s•(ballNormalize x-μ)-h = s•(ballNormalize x-x) := by
    have hh' : s•(x-μ)=h := by
      dsimp [x]
      rw [add_sub_cancel_left,smul_smul,mul_inv_cancel₀ hs.ne',one_smul]
    rw [←hh',←smul_sub]
    congr 1
    abel
  rw [he,norm_smul,Real.norm_eq_abs,abs_of_nonneg hs.le,ballNormalize_error]
  calc
    _ ≤ s*((s⁻¹)^2*‖h‖^2/2) := mul_le_mul_of_nonneg_left hnorm hs.le
    _ = ‖h‖^2/(2*s) := by field_simp <;> ring

noncomputable def rootRadius (x : ℝ) : ℝ := Real.sqrt (2*max (-x) 0)

theorem project_radius (μ z v : E) (hv : 0<⟪μ,v⟫_ℝ) :
    Real.sqrt (2*(-⟪μ,project μ z v⟫_ℝ))=rootRadius ⟪μ,z⟫_ℝ := by
  rw [project_radial μ z v hv]
  unfold rootRadius
  by_cases h : 0≤⟪μ,z⟫_ℝ
  · rw [min_eq_right h,max_eq_right (neg_nonpos.mpr h),neg_zero]
  · rw [min_eq_left (le_of_not_ge h),max_eq_left (neg_nonneg.mpr (le_of_not_ge h))]

theorem rootRadius_zero (x : ℝ) : rootRadius x=0 ↔ 0≤x := by
  unfold rootRadius
  by_cases hx : 0≤x
  · rw [max_eq_right (neg_nonpos.mpr hx),mul_zero,Real.sqrt_zero]
    simp [hx]
  · rw [max_eq_left (neg_nonneg.mpr (le_of_not_ge hx))]
    have hh : 0<2*(-x) := by linarith
    exact ⟨fun h => False.elim ((Real.sqrt_pos.2 hh).ne' h),fun h => False.elim (hx h)⟩

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal NNReal

theorem gaussian_half (v : ℝ≥0) (hv : v≠0) :
    gaussianReal 0 v (Ici 0)=1/2 := by
  let μ := gaussianReal 0 v
  letI : NoAtoms μ := noAtoms_gaussianReal hv
  have hm : μ.map (fun x : ℝ => -x)=μ := by
    dsimp [μ]
    simpa using gaussianReal_map_neg (μ:=0) (v:=v)
  have h1 := congrArg (fun m : Measure ℝ => m (Ici 0)) hm
  change (μ.map (fun x : ℝ => -x)) (Ici 0)=μ (Ici 0) at h1
  rw [Measure.map_apply measurable_neg measurableSet_Ici] at h1
  have hset : (fun x : ℝ => -x) ⁻¹' Ici 0=Iic 0 := by ext x; simp
  rw [hset] at h1
  have h2 : μ (Iic 0)=μ (Iio 0) := by
    rw [show Iic (0:ℝ)=Iio 0 ∪ {0} by ext x; simp,
      measure_union (by simp [Set.disjoint_singleton_right]) (measurableSet_singleton 0),
      measure_singleton,add_zero]
  have hsum : μ (Iio 0)+μ (Ici 0)=1 := by
    rw [←measure_union (by simp [Set.disjoint_left]) measurableSet_Ici,
      show Iio (0:ℝ) ∪ Ici 0=univ by ext x; simp,
      measure_univ]
  rw [←h2,h1] at hsum
  change μ (Ici 0)=_
  rw [←two_mul] at hsum
  exact (ENNReal.eq_div_iff (by norm_num : (2:ℝ≥0∞)≠0) (by norm_num : (2:ℝ≥0∞)≠∞)).2 (by simpa [mul_comm] using hsum)

theorem gaussian_root_atom (v : ℝ≥0) (hv : v≠0) :
    gaussianReal 0 v {x | rootRadius x=0}=1/2 := by
  rw [show {x | rootRadius x=0}=Ici 0 by ext x; exact rootRadius_zero x]
  exact gaussian_half v hv

theorem rootRadius_sq (x : ℝ) : rootRadius x^2=2*max (-x) 0 := by
  unfold rootRadius
  exact Real.sq_sqrt (by positivity)


theorem gaussian_tail_primitive (b : ℝ) (hb : 0<b) :
    (∫ x : ℝ in Ioi 0, x*Real.exp (-b*x^2))=(2*b)⁻¹ := by
  rw [← RCLike.ofReal_inj (K := ℂ),←integral_ofReal,←RCLike.algebraMap_eq_ofReal,Complex.coe_algebraMap]
  convert integral_mul_cexp_neg_mul_sq (b:=(b:ℂ)) (by simpa using hb) using 1 <;> push_cast <;> simp <;> rfl

theorem gaussian_positive_part_moment (v : ℝ≥0) (hv : v≠0) :
    (∫ x, max x 0 ∂gaussianReal 0 v)=(v:ℝ)/Real.sqrt (2*Real.pi*v) := by
  have hv' : 0<(v:ℝ) := by exact_mod_cast (pos_iff_ne_zero.mpr hv)
  rw [integral_gaussianReal_eq_integral_smul hv]
  have he : (fun x : ℝ => gaussianPDFReal 0 v x • max x 0)=
      (Ioi (0:ℝ)).indicator (fun x => gaussianPDFReal 0 v x*x) := by
    funext x
    rw [smul_eq_mul]
    by_cases h : 0<x
    · simp [max_eq_left h.le,Set.indicator_of_mem (show x∈Ioi (0:ℝ) from h)]
    · simp [max_eq_right (le_of_not_gt h),Set.indicator_of_notMem (show x∉Ioi (0:ℝ) from h)]
  rw [he,integral_indicator measurableSet_Ioi]
  let b := (1/(2*(v:ℝ)))
  have hb : 0<b := by dsimp [b]; positivity
  have hf : (fun x => gaussianPDFReal 0 v x*x) =
      fun x => (Real.sqrt (2*Real.pi*v))⁻¹*(x*Real.exp (-b*x^2)) := by
    funext x
    unfold gaussianPDFReal
    rw [sub_zero]
    have hh : -(x^2)/(2*(v:ℝ)) = -b*x^2 := by dsimp [b]; ring
    rw [hh]
    ring
  rw [hf,integral_const_mul,gaussian_tail_primitive b hb]
  dsimp [b]
  have hv0 : (v:ℝ)≠0 := hv'.ne'
  have hsq : Real.sqrt (2*Real.pi*v)≠0 := (Real.sqrt_pos.2 (by positivity)).ne'
  field_simp

theorem gaussian_root_second_moment (v : ℝ≥0) (hv : v≠0) :
    (∫ x, rootRadius x^2 ∂gaussianReal 0 v)=2*Real.sqrt v/Real.sqrt (2*Real.pi) := by
  have hm : (gaussianReal 0 v).map (fun x : ℝ => -x)=gaussianReal 0 v := by simpa using gaussianReal_map_neg (μ:=0) (v:=v)
  have hmeas : Measurable (fun x : ℝ => max x 0) := measurable_id.max measurable_const
  have hsym := integral_map measurable_neg.aemeasurable (hmeas.aestronglyMeasurable (μ:=(gaussianReal 0 v).map (fun x : ℝ => -x)))
  rw [hm] at hsym
  simp_rw [rootRadius_sq]
  rw [integral_const_mul,←hsym,gaussian_positive_part_moment v hv]
  have hv' : 0<(v:ℝ) := by exact_mod_cast (pos_iff_ne_zero.mpr hv)
  have hs : 0<Real.sqrt (v:ℝ) := Real.sqrt_pos.2 hv'
  have hp : 0<Real.sqrt (2*Real.pi) := by positivity
  rw [Real.sqrt_mul (by positivity : 0≤2*Real.pi)]
  have hv2 := Real.sq_sqrt hv'.le
  field_simp
  nlinarith


end SphereProjection

#print axioms SphereProjection.objective
#print axioms SphereProjection.correction
#print axioms SphereProjection.project
#print axioms SphereProjection.radial_positive
#print axioms SphereProjection.project_radial
#print axioms SphereProjection.project_feasible
#print axioms SphereProjection.project_complementarity
#print axioms SphereProjection.quadratic_gap_identity
#print axioms SphereProjection.projected_gap
#print axioms SphereProjection.project_unique_minimum
#print axioms SphereProjection.lift_ball
#print axioms SphereProjection.ballNormalize
#print axioms SphereProjection.ballNormalize_feasible
#print axioms SphereProjection.ballNormalize_error
#print axioms SphereProjection.ball_slack
#print axioms SphereProjection.halfspace_approximation
#print axioms SphereProjection.rootRadius
#print axioms SphereProjection.project_radius
#print axioms SphereProjection.rootRadius_zero
#print axioms SphereProjection.gaussian_half
#print axioms SphereProjection.gaussian_root_atom
#print axioms SphereProjection.rootRadius_sq
#print axioms SphereProjection.gaussian_tail_primitive
#print axioms SphereProjection.gaussian_positive_part_moment
#print axioms SphereProjection.gaussian_root_second_moment
