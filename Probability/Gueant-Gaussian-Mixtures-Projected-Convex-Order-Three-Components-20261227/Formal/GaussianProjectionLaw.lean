import GaussianProjection
import Mathlib.Analysis.Convex.Continuous

open MeasureTheory ProbabilityTheory GaussianProjection
open scoped ENNReal NNReal
namespace GaussianProjectionLaw
noncomputable section

def sqNN (x : ℝ) : ℝ≥0 := ⟨x^2,sq_nonneg x⟩

theorem std_scale_law (a : ℝ) :
    std.map (fun z=>a*z)=gaussianReal 0 (sqNN a) := by
  unfold std sqNN
  simpa using gaussianReal_map_const_mul (μ:=0) (v:=1) a

theorem product_sum_law (μ ν : Measure ℝ) [SFinite μ] [SFinite ν]
    (f g : ℝ→ℝ) (hf : Measurable f) (hg : Measurable g) :
    (μ.prod ν).map (fun p=>f p.1+g p.2)=(μ.map f).conv (ν.map g) := by
  rw [Measure.conv,Measure.map_prod_map μ ν hf hg,Measure.map_map (by fun_prop) (hf.prodMap hg)]
  rfl

theorem pair_gaussian_law (a b : ℝ) :
    (std.prod std).map (fun p=>a*p.1+b*p.2)=gaussianReal 0 (sqNN a+sqNN b) := by
  rw [product_sum_law std std (fun z=>a*z) (fun z=>b*z) (by fun_prop) (by fun_prop)]
  rw [std_scale_law,std_scale_law,gaussianReal_conv_gaussianReal,add_zero]

theorem triple_gaussian_law (a b c : ℝ) :
    (std.prod (std.prod std)).map (fun p=>a*p.1+b*p.2.1+c*p.2.2)=
      gaussianReal 0 (sqNN a+sqNN b+sqNN c) := by
  have he : (fun p : ℝ×(ℝ×ℝ)=>a*p.1+b*p.2.1+c*p.2.2)=
      (fun p=>a*p.1+(b*p.2.1+c*p.2.2)) := by funext p; ring
  rw [he]
  have hmap : (std.prod (std.prod std)).map (fun p=>a*p.1+(b*p.2.1+c*p.2.2)) =
      (std.map (fun z=>a*z)).conv ((std.prod std).map (fun p=>b*p.1+c*p.2)) := by
    rw [Measure.conv,Measure.map_prod_map std (std.prod std) (by fun_prop) (by fun_prop),
      Measure.map_map (by fun_prop) (by fun_prop)]
    rfl
  rw [hmap,std_scale_law,pair_gaussian_law,gaussianReal_conv_gaussianReal,add_zero,add_assoc]

theorem source_projection_law (x y : ℝ) :
    (std.prod std).map (fun p=>x*p.1+y*p.2)=std.map (fun z=>Real.sqrt (x^2+y^2)*z) := by
  rw [pair_gaussian_law,std_scale_law]
  congr 1
  apply NNReal.eq
  change x^2+y^2=(Real.sqrt (x^2+y^2))^2
  rw [Real.sq_sqrt (by positivity)]

def noisyMap (σ a b : ℝ) (p : ℝ×(ℝ×ℝ)) : ℝ×ℝ :=
  (a*p.1+σ*p.2.1,b*p.1+σ*p.2.2)
def noisyLaw (σ a b : ℝ) : Measure (ℝ×ℝ) :=
  (std.prod (std.prod std)).map (noisyMap σ a b)
def proj (x y : ℝ) (p : ℝ×ℝ) := x*p.1+y*p.2

theorem noisy_projection_law (σ a b x y : ℝ) :
    (noisyLaw σ a b).map (proj x y)=std.map (fun z=>sd σ a b x y*z) := by
  unfold noisyLaw
  rw [Measure.map_map (by unfold proj; fun_prop) (by unfold noisyMap; fun_prop)]
  have he : proj x y ∘ noisyMap σ a b =
      (fun p : ℝ×(ℝ×ℝ)=>(a*x+b*y)*p.1+(σ*x)*p.2.1+(σ*y)*p.2.2) := by
    funext p
    unfold proj noisyMap Function.comp
    ring
  rw [he,triple_gaussian_law,std_scale_law]
  congr 1
  apply NNReal.eq
  change (a*x+b*y)^2+(σ*x)^2+(σ*y)^2=(Real.sqrt (quad σ a b x y))^2
  rw [Real.sq_sqrt (by unfold quad; positivity)]
  unfold quad
  ring

def σ : ℝ := 1/10^15
def third : ℝ≥0∞ := ENNReal.ofReal (1/3)
def targetLaw : Measure (ℝ×ℝ) :=
  third • noisyLaw σ (1/2) 0 + third • noisyLaw σ (35/8) (12/8) +
    third • noisyLaw σ (35/8) (-12/8)
def sourceLaw : Measure (ℝ×ℝ) := std.prod std

theorem noisyMap_measurable (σ a b : ℝ) : Measurable (noisyMap σ a b) := by
  unfold noisyMap; fun_prop

instance noisyLaw_probability (σ a b : ℝ) : IsProbabilityMeasure (noisyLaw σ a b) :=
  Measure.isProbabilityMeasure_map (noisyMap_measurable σ a b).aemeasurable

theorem third_ne_zero : third≠0 := by unfold third; positivity
theorem third_ne_top : third≠⊤ := ENNReal.ofReal_ne_top
theorem third_toReal : third.toReal=1/3 := by unfold third; rw [ENNReal.toReal_ofReal (by norm_num)]

instance target_probability : IsProbabilityMeasure targetLaw := by
  constructor
  unfold targetLaw
  simp only [Measure.add_apply,Measure.smul_apply,measure_univ,smul_eq_mul,mul_one]
  unfold third
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num

theorem mixture_integrable_iff {α : Type*} [MeasurableSpace α]
    (μ₁ μ₂ μ₃ : Measure α) (f : α→ℝ) :
    Integrable f (third • μ₁+third • μ₂+third • μ₃) ↔
      Integrable f μ₁ ∧ Integrable f μ₂ ∧ Integrable f μ₃ := by
  rw [integrable_add_measure,integrable_add_measure,integrable_smul_measure third_ne_zero third_ne_top,
    integrable_smul_measure third_ne_zero third_ne_top,integrable_smul_measure third_ne_zero third_ne_top,
    and_assoc]

theorem mixture_integral {α : Type*} [MeasurableSpace α]
    (μ₁ μ₂ μ₃ : Measure α) (f : α→ℝ)
    (h₁ : Integrable f μ₁) (h₂ : Integrable f μ₂) (h₃ : Integrable f μ₃) :
    (∫ z, f z ∂(third • μ₁+third • μ₂+third • μ₃)) =
      ((∫ z, f z ∂μ₁)+(∫ z, f z ∂μ₂)+(∫ z, f z ∂μ₃))/3 := by
  have ha := (integrable_smul_measure third_ne_zero third_ne_top).mpr h₁
  have hb := (integrable_smul_measure third_ne_zero third_ne_top).mpr h₂
  have hc := (integrable_smul_measure third_ne_zero third_ne_top).mpr h₃
  rw [integral_add_measure (ha.add_measure hb) hc,integral_add_measure ha hb]
  simp only [integral_smul_measure,smul_eq_mul,third_toReal]
  ring

theorem target_projection_law (x y : ℝ) :
    targetLaw.map (proj x y)=
      third • std.map (fun z=>sd σ (1/2) 0 x y*z) +
      third • std.map (fun z=>sd σ (35/8) (12/8) x y*z) +
      third • std.map (fun z=>sd σ (35/8) (-12/8) x y*z) := by
  unfold targetLaw
  rw [Measure.map_add _ _ (by unfold proj; fun_prop),Measure.map_add _ _ (by unfold proj; fun_prop)]
  simp only [Measure.map_smul,noisy_projection_law]

theorem sourceLaw_projection_law (x y : ℝ) :
    sourceLaw.map (proj x y)=std.map (fun z=>Real.sqrt (x^2+y^2)*z) :=
  source_projection_law x y

theorem scale_integrable {f : ℝ→ℝ} (a : ℝ)
    (_hf : Measurable f)
    (h : Integrable f (std.map (fun z=>a*z))) : Integrable (fun z=>f (a*z)) std :=
  h.comp_measurable (by fun_prop)

theorem scale_integral (f : ℝ→ℝ) (a : ℝ) (hf : Measurable f) :
    (∫ z, f z ∂std.map (fun z=>a*z))=projMean f a := by
  unfold projMean
  exact integral_map (by fun_prop) hf.aestronglyMeasurable

theorem actual_projected_convex_order (x y : ℝ) (f : ℝ→ℝ)
    (hf : ConvexOn ℝ Set.univ f) (hm : Measurable f)
    (h₀ : Integrable f (sourceLaw.map (proj x y)))
    (h₁ : Integrable f (targetLaw.map (proj x y))) :
    (∫ z, f z ∂sourceLaw.map (proj x y)) ≤ ∫ z, f z ∂targetLaw.map (proj x y) := by
  rw [sourceLaw_projection_law] at h₀ ⊢
  rw [target_projection_law] at h₁ ⊢
  obtain ⟨ha,hb,hc⟩ := (mixture_integrable_iff _ _ _ _).mp h₁
  rw [mixture_integral _ _ _ _ ha hb hc,scale_integral _ _ hm,scale_integral _ _ hm,
    scale_integral _ _ hm,scale_integral _ _ hm]
  exact actual_equal_weight_scalar_order x y hf (scale_integrable _ hm h₀)
    (scale_integrable _ hm ha) (scale_integrable _ hm hb) (scale_integrable _ hm hc)

theorem convexTest_noisy_integrable (σ a b : ℝ) :
    Integrable convexTest (noisyLaw σ a b) := by
  let ξ := std.prod (std.prod std)
  have hZ : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.1|) ξ := std_abs_integrable.comp_fst _
  have hU : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.2.1|) ξ := (std_abs_integrable.comp_fst std).comp_snd std
  have hV : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.2.2|) ξ := (std_abs_integrable.comp_snd std).comp_snd std
  apply (integrable_map_measure (by unfold convexTest test; fun_prop) (noisyMap_measurable σ a b).aemeasurable).mpr
  have hI : Integrable (fun p : ℝ×(ℝ×ℝ) =>
      (|b|+eqA*|a|)*|p.1|+eqA * |σ| * |p.2.1| + |σ| * |p.2.2|) ξ :=
    ((hZ.const_mul _).add (hU.const_mul _)).add (hV.const_mul _)
  apply hI.mono' (by unfold Function.comp convexTest test noisyMap; fun_prop)
  exact ae_of_all _ fun p => by
    change ‖test eqA (a*p.1+σ*p.2.1) (b*p.1+σ*p.2.2)‖ ≤ _
    rw [Real.norm_eq_abs,abs_of_nonneg (test_nonneg _ _ _)]
    have h := test_upper (a:=eqA) (by norm_num [eqA]) (a*p.1+σ*p.2.1) (b*p.1+σ*p.2.2)
    have hx := abs_add_le (a*p.1) (σ*p.2.1)
    have hy := abs_add_le (b*p.1) (σ*p.2.2)
    rw [abs_mul,abs_mul] at hx hy
    have hxx := mul_le_mul_of_nonneg_left hx (by norm_num [eqA] : 0≤eqA)
    linarith

theorem convexTest_noisy_integral (σ a b : ℝ) :
    (∫ p, convexTest p ∂noisyLaw σ a b)=noiseMean σ a b := by
  unfold noisyLaw noiseMean
  rw [integral_map (noisyMap_measurable σ a b).aemeasurable (by unfold convexTest test; fun_prop)]
  rfl

theorem convexTest_source_integrable : Integrable convexTest sourceLaw :=
  test_integrable_prod std std_abs_integrable (by norm_num [eqA])

theorem convexTest_target_integrable : Integrable convexTest targetLaw :=
  (mixture_integrable_iff _ _ _ _).mpr ⟨convexTest_noisy_integrable _ _ _,
    convexTest_noisy_integrable _ _ _,convexTest_noisy_integrable _ _ _⟩

theorem actual_multivariate_failure :
    (∫ p, convexTest p ∂targetLaw)<∫ p, convexTest p ∂sourceLaw := by
  unfold targetLaw
  rw [mixture_integral _ _ _ _ (convexTest_noisy_integrable _ _ _) (convexTest_noisy_integrable _ _ _) (convexTest_noisy_integrable _ _ _),
    convexTest_noisy_integral,convexTest_noisy_integral,convexTest_noisy_integral]
  have h := actual_strict_gap
  change noisyMixture σ<sourceMean std eqA at h
  unfold noisyMixture at h
  change _ < sourceMean std eqA
  linarith

instance source_probability : IsProbabilityMeasure sourceLaw := by unfold sourceLaw; infer_instance

theorem convex_real_measurable (f : ℝ→ℝ) (hf : ConvexOn ℝ Set.univ f) : Measurable f :=
  (continuousOn_univ.mp (hf.continuousOn isOpen_univ)).measurable

theorem linear_projection_rep (L : (ℝ×ℝ) →ₗ[ℝ] ℝ) :
    (L : ℝ×ℝ→ℝ) = proj (L (1,0)) (L (0,1)) := by
  funext p
  have hp : p = p.1 • (1,0) + p.2 • (0,1) := by ext <;> simp
  unfold proj
  calc L p = L (p.1 • (1,0) + p.2 • (0,1)) := congrArg L hp
    _ = L (1,0)*p.1 + L (0,1)*p.2 := by rw [map_add,map_smul,map_smul]; simp only [smul_eq_mul]; ring

theorem all_linear_projected_order (L : (ℝ×ℝ) →ₗ[ℝ] ℝ) (f : ℝ→ℝ)
    (hf : ConvexOn ℝ Set.univ f)
    (h₀ : Integrable f (sourceLaw.map L))
    (h₁ : Integrable f (targetLaw.map L)) :
    (∫ z, f z ∂sourceLaw.map L) ≤ ∫ z, f z ∂targetLaw.map L := by
  rw [linear_projection_rep L] at h₀ h₁ ⊢
  exact actual_projected_convex_order _ _ f hf (convex_real_measurable f hf) h₀ h₁

def quadNN (σ a b x y : ℝ) : ℝ≥0 := ⟨quad σ a b x y,by unfold quad; positivity⟩

theorem component_gaussian (σ a b x y : ℝ) :
    (noisyLaw σ a b).map (proj x y)=gaussianReal 0 (quadNN σ a b x y) := by
  rw [noisy_projection_law,std_scale_law]
  congr 1
  apply NNReal.eq
  change (Real.sqrt (quad σ a b x y))^2=quad σ a b x y
  rw [Real.sq_sqrt (by unfold quad; positivity)]

theorem source_gaussian (x y : ℝ) :
    sourceLaw.map (proj x y)=gaussianReal 0 ⟨x^2+y^2,by positivity⟩ := by
  rw [sourceLaw_projection_law,std_scale_law]
  congr 1
  apply NNReal.eq
  change (Real.sqrt (x^2+y^2))^2=x^2+y^2
  rw [Real.sq_sqrt (by positivity)]

theorem covariance_entries (x y : ℝ) :
    quad σ (1/2) 0 x y = (1/4+1/10^30)*x^2+(1/10^30)*y^2 ∧
    quad σ (35/8) (12/8) x y =
      (1225/64+1/10^30)*x^2+2*(420/64)*x*y+(144/64+1/10^30)*y^2 ∧
    quad σ (35/8) (-12/8) x y =
      (1225/64+1/10^30)*x^2-2*(420/64)*x*y+(144/64+1/10^30)*y^2 := by
  unfold quad σ
  constructor
  · ring
  · constructor <;> ring

theorem distinct_component_laws :
    noisyLaw σ (1/2) 0 ≠ noisyLaw σ (35/8) (12/8) ∧
    noisyLaw σ (1/2) 0 ≠ noisyLaw σ (35/8) (-12/8) ∧
    noisyLaw σ (35/8) (12/8) ≠ noisyLaw σ (35/8) (-12/8) := by
  constructor
  · intro h
    have hh := congrArg (fun μ : Measure (ℝ×ℝ) => μ.map (proj 0 1)) h
    dsimp at hh
    rw [component_gaussian,component_gaussian,gaussianReal_ext_iff] at hh
    have he := congrArg NNReal.toReal hh.2
    change quad σ (1/2) 0 0 1 = quad σ (35/8) (12/8) 0 1 at he
    norm_num [quad,σ] at he
  · constructor
    · intro h
      have hh := congrArg (fun μ : Measure (ℝ×ℝ) => μ.map (proj 0 1)) h
      dsimp at hh
      rw [component_gaussian,component_gaussian,gaussianReal_ext_iff] at hh
      have he := congrArg NNReal.toReal hh.2
      change quad σ (1/2) 0 0 1 = quad σ (35/8) (-12/8) 0 1 at he
      norm_num [quad,σ] at he
    · intro h
      have hh := congrArg (fun μ : Measure (ℝ×ℝ) => μ.map (proj 1 1)) h
      dsimp at hh
      rw [component_gaussian,component_gaussian,gaussianReal_ext_iff] at hh
      have he := congrArg NNReal.toReal hh.2
      change quad σ (35/8) (12/8) 1 1 = quad σ (35/8) (-12/8) 1 1 at he
      norm_num [quad,σ] at he

def ProjectedConvexOrder (P Q : Measure (ℝ×ℝ)) : Prop :=
  ∀ (L : (ℝ×ℝ) →ₗ[ℝ] ℝ) (f : ℝ→ℝ), ConvexOn ℝ Set.univ f →
    Integrable f (P.map L) → Integrable f (Q.map L) →
    (∫ z, f z ∂P.map L) ≤ ∫ z, f z ∂Q.map L
def FullConvexOrder (P Q : Measure (ℝ×ℝ)) : Prop :=
  ∀ f : ℝ×ℝ→ℝ, ConvexOn ℝ Set.univ f → Integrable f P → Integrable f Q →
    (∫ p, f p ∂P) ≤ ∫ p, f p ∂Q

theorem planar_three_gaussian_counterexample :
    ProjectedConvexOrder sourceLaw targetLaw ∧ ¬FullConvexOrder sourceLaw targetLaw ∧
      (∀ x y : ℝ, x≠0 ∨ y≠0 →
        0<quad σ (1/2) 0 x y ∧ 0<quad σ (35/8) (12/8) x y ∧
          0<quad σ (35/8) (-12/8) x y) ∧
      noisyLaw σ (1/2) 0 ≠ noisyLaw σ (35/8) (12/8) ∧
      noisyLaw σ (1/2) 0 ≠ noisyLaw σ (35/8) (-12/8) ∧
      noisyLaw σ (35/8) (12/8) ≠ noisyLaw σ (35/8) (-12/8) := by
  refine ⟨all_linear_projected_order,?_,?_,distinct_component_laws⟩
  · intro h
    exact (not_le_of_gt actual_multivariate_failure)
      (h convexTest convexTest_convex convexTest_source_integrable convexTest_target_integrable)
  · intro x y hn
    exact ⟨quad_pos (by unfold σ; positivity) _ _ _ _ hn,
      quad_pos (by unfold σ; positivity) _ _ _ _ hn,quad_pos (by unfold σ; positivity) _ _ _ _ hn⟩

end
end GaussianProjectionLaw

#print axioms GaussianProjectionLaw.std_scale_law
#print axioms GaussianProjectionLaw.product_sum_law
#print axioms GaussianProjectionLaw.pair_gaussian_law
#print axioms GaussianProjectionLaw.triple_gaussian_law
#print axioms GaussianProjectionLaw.source_projection_law
#print axioms GaussianProjectionLaw.noisy_projection_law
#print axioms GaussianProjectionLaw.noisyMap_measurable
#print axioms GaussianProjectionLaw.third_ne_zero
#print axioms GaussianProjectionLaw.third_ne_top
#print axioms GaussianProjectionLaw.third_toReal
#print axioms GaussianProjectionLaw.mixture_integrable_iff
#print axioms GaussianProjectionLaw.mixture_integral
#print axioms GaussianProjectionLaw.target_projection_law
#print axioms GaussianProjectionLaw.sourceLaw_projection_law
#print axioms GaussianProjectionLaw.scale_integrable
#print axioms GaussianProjectionLaw.scale_integral
#print axioms GaussianProjectionLaw.actual_projected_convex_order
#print axioms GaussianProjectionLaw.convexTest_noisy_integrable
#print axioms GaussianProjectionLaw.convexTest_noisy_integral
#print axioms GaussianProjectionLaw.convexTest_source_integrable
#print axioms GaussianProjectionLaw.convexTest_target_integrable
#print axioms GaussianProjectionLaw.actual_multivariate_failure
#print axioms GaussianProjectionLaw.convex_real_measurable
#print axioms GaussianProjectionLaw.linear_projection_rep
#print axioms GaussianProjectionLaw.all_linear_projected_order
#print axioms GaussianProjectionLaw.component_gaussian
#print axioms GaussianProjectionLaw.source_gaussian
#print axioms GaussianProjectionLaw.covariance_entries
#print axioms GaussianProjectionLaw.distinct_component_laws
#print axioms GaussianProjectionLaw.planar_three_gaussian_counterexample
