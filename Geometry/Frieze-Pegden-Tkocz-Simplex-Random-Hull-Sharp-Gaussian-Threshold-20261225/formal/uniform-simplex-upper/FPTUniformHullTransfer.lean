import FPTIntrinsicUniform
import FPTSharpUpperLimit

open MeasureTheory ProbabilityTheory Set Finset Filter
open scoped ENNReal BigOperators Topology

namespace FPT

/-- Indexed finite convex hull, allowing repeated sample points, is the
image of the compact standard simplex of weights. -/
theorem indexed_convexHull_eq_weights {m N : ℕ} (Y : Fin N→Fin m→ℝ) :
    convexHull ℝ (Set.range Y) =
      (fun w : Fin N→ℝ=>∑ i,w i • Y i) '' stdSimplex ℝ (Fin N) := by
  classical
  let L : (Fin N→ℝ)→ₗ[ℝ](Fin m→ℝ) :=
    ∑ i : Fin N, (LinearMap.proj i : (Fin N→ℝ)→ₗ[ℝ]ℝ).smulRight (Y i)
  have hL (w : Fin N→ℝ) : L w=∑ i,w i • Y i := by
    simp [L,LinearMap.sum_apply]
  rw [show (fun w : Fin N→ℝ=>∑ i,w i • Y i)=(L : (Fin N→ℝ)→(Fin m→ℝ)) from funext (fun w=>(hL w).symm),
    ←convexHull_basis_eq_stdSimplex,LinearMap.image_convexHull,←Set.range_comp]
  congr 1
  have he (i : Fin N) : L (fun j=>if i=j then (1:ℝ) else 0) = Y i := by
    rw [hL,Finset.sum_eq_single i]
    · simp
    · intro j hj hji
      simp [Ne.symm hji]
    · simp
  rw [show (L : (Fin N→ℝ)→(Fin m→ℝ)) ∘ (fun i j : Fin N=>if i=j then (1:ℝ) else 0)=Y from funext he]

/-- The actual finite convex hull membership event is closed in the
Cartesian target/sample coordinates. Compact simplex of weights supplies
the finite-dimensional closed projection argument. -/
theorem finite_hull_hit_closed (m N : ℕ) :
    IsClosed {w : (Fin m→ℝ)×(Fin N→Fin m→ℝ) |
      w.1∈convexHull ℝ (Set.range w.2)} := by
  let Ω := (Fin m→ℝ)×(Fin N→Fin m→ℝ)
  let S := ↥(stdSimplex ℝ (Fin N))
  let T : Set (Ω×S) := {w | ∑ i,(w.2.val i) • w.1.2 i=w.1.1}
  have hT : IsClosed T := by
    apply isClosed_eq
    · apply continuous_finset_sum
      intro i hi
      exact ((continuous_apply i).comp (continuous_subtype_val.comp continuous_snd)).smul
        ((continuous_apply i).comp (continuous_snd.comp continuous_fst))
    · exact continuous_fst.comp continuous_fst
  have he : {w : Ω | w.1∈convexHull ℝ (Set.range w.2)}=Prod.fst '' T := by
    ext w
    rw [Set.mem_setOf_eq,indexed_convexHull_eq_weights]
    constructor
    · rintro ⟨v,hv,heq⟩
      exact ⟨(w,⟨v,hv⟩),heq,rfl⟩
    · rintro ⟨⟨w',v⟩,hv,hw⟩
      change w'=w at hw
      subst w'
      exact ⟨v.val,v.property,hv⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace T hT

/-- Actual sample-law normalization is the product of its normalized
coordinate laws, verified on finite measurable rectangles. -/
theorem map_sample_normalization (m N : ℕ) :
    Measure.map (fun Y : Fin N→Fin m→ℝ=>fun i=>simplexNormalize (Y i)) (unitExpSample m N) =
      Measure.pi (fun _ : Fin N=>normalizedExpMeasure m) := by
  letI : IsProbabilityMeasure (normalizedExpMeasure m) := by
    unfold normalizedExpMeasure
    change IsProbabilityMeasure (Measure.map simplexNormalize (unitExpProduct m))
    exact isProbabilityMeasure_map simplexNormalize_measurable.aemeasurable
  let T : (Fin N→Fin m→ℝ)→(Fin N→Fin m→ℝ) := fun Y i=>simplexNormalize (Y i)
  have hT : Measurable T := measurable_pi_lambda _ fun i=>simplexNormalize_measurable.comp (measurable_pi_apply i)
  symm
  apply Measure.pi_eq
  intro A hA
  change Measure.map T (unitExpSample m N) (Set.pi Set.univ A)=_
  rw [Measure.map_apply hT (MeasurableSet.pi Set.countable_univ (fun i _=>hA i))]
  have hpre : T ⁻¹' Set.pi Set.univ A=
      Set.pi Set.univ (fun i=>simplexNormalize ⁻¹' A i) := by
    ext Y
    simp [T,Set.mem_pi]
  rw [hpre]
  unfold unitExpSample normalizedExpMeasure
  rw [Measure.pi_pi]
  apply Finset.prod_congr rfl
  intro i hi
  rw [Measure.map_apply simplexNormalize_measurable (hA i)]
  rfl

noncomputable def uniformBarycentricChart (m : ℕ) : Measure (Fin (m+1)→ℝ) :=
  Measure.map simplexEmbed ((m.factorial:ℝ≥0∞) • volume.restrict (coordinateSimplex m))

/-- The actual independent normalized target/sample miss probability
equals the true convex-hull miss under the product uniform simplex law. -/
theorem normalized_hull_miss_eq_uniform_chart (m N : ℕ) :
    ((normalizedExpMeasure (m+1)).prod (unitExpSample (m+1) N))
      {w : (Fin (m+1)→ℝ)×(Fin N→Fin (m+1)→ℝ) |
        w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))} =
    ((uniformBarycentricChart m).prod (Measure.pi (fun _ : Fin N=>uniformBarycentricChart m)))
      {w : (Fin (m+1)→ℝ)×(Fin N→Fin (m+1)→ℝ) |
        w.1∉convexHull ℝ (Set.range w.2)} := by
  let μ := unitExpSample (m+1) N
  let ν := normalizedExpMeasure (m+1)
  letI : IsProbabilityMeasure ν := by
    unfold ν normalizedExpMeasure
    change IsProbabilityMeasure (Measure.map simplexNormalize (unitExpProduct (m+1)))
    exact isProbabilityMeasure_map simplexNormalize_measurable.aemeasurable
  letI inst : ∀ _ : Fin N, IsProbabilityMeasure (unitExpProduct (m+1)) := fun _=>unitExpProduct_probability (m+1)
  letI instσ : ∀ _ : Fin N,SigmaFinite (unitExpProduct (m+1)) := fun i => by
    letI := inst i
    infer_instance
  letI : IsProbabilityMeasure μ :=
    @MeasureTheory.Measure.pi.instIsProbabilityMeasure _ _ _ _ (fun _ : Fin N=>unitExpProduct (m+1)) instσ inst
  let T : (Fin N→Fin (m+1)→ℝ)→(Fin N→Fin (m+1)→ℝ) := fun Y i=>simplexNormalize (Y i)
  have hT : Measurable T := measurable_pi_lambda _ fun i=>simplexNormalize_measurable.comp (measurable_pi_apply i)
  let F : Set ((Fin (m+1)→ℝ)×(Fin N→Fin (m+1)→ℝ)) :=
    {w | w.1∉convexHull ℝ (Set.range w.2)}
  have hF : MeasurableSet F := (finite_hull_hit_closed (m+1) N).measurableSet.compl
  have hν : ν=uniformBarycentricChart m := normalizedExpMeasure_eq_chart_uniform m
  rw [←hν]
  have he : Measure.map T μ=Measure.pi (fun _ : Fin N=>ν) := map_sample_normalization (m+1) N
  rw [←he]
  have hmap := Measure.map_prod_map ν μ measurable_id hT
  rw [Measure.map_id] at hmap
  rw [hmap,Measure.map_apply (measurable_id.prodMap hT) hF]
  rfl

/-- Fully transferred FPT upper threshold in the uniform simplex affine
chart model, with d=m−1 coordinates. Sample sizes and exponent may be
indexed by m (number of barycentric coordinates). -/
theorem uniform_chart_simplex_sharp_upper_limit (N : ℕ→ℕ) (ε : ℝ) (hε : 0<ε)
    (hN : ∀ᶠ m : ℕ in atTop,Real.exp ((m:ℝ)*(Real.eulerMascheroniConstant+2*ε))≤(N m:ℝ)) :
    Tendsto (fun d : ℕ=>
      ((uniformBarycentricChart d).prod (Measure.pi (fun _ : Fin (N (d+1))=>uniformBarycentricChart d)))
      {w : (Fin (d+1)→ℝ)×(Fin (N (d+1))→Fin (d+1)→ℝ) |
        w.1∉convexHull ℝ (Set.range w.2)}) atTop (𝓝 0) := by
  have h := normalized_exp_sharp_upper_limit N ε hε hN
  have hs := h.comp (tendsto_add_atTop_nat 1)
  convert hs using 1
  funext d
  exact (normalized_hull_miss_eq_uniform_chart d (N (d+1))).symm

/-- FPT upper conjecture in the usual dimension d parameterization:
any fixed exponential base strictly above e^γ suffices. -/
theorem uniform_chart_simplex_upper_dimension (N : ℕ→ℕ) (δ : ℝ) (hδ : 0<δ)
    (hN : ∀ᶠ d : ℕ in atTop,Real.exp ((d:ℝ)*(Real.eulerMascheroniConstant+δ))≤(N d:ℝ)) :
    Tendsto (fun d : ℕ=>
      ((uniformBarycentricChart d).prod (Measure.pi (fun _ : Fin (N d)=>uniformBarycentricChart d)))
      {w : (Fin (d+1)→ℝ)×(Fin (N d)→Fin (d+1)→ℝ) |
        w.1∉convexHull ℝ (Set.range w.2)}) atTop (𝓝 0) := by
  let N' : ℕ→ℕ := fun m=>N (m-1)
  have hN' : ∀ᶠ m : ℕ in atTop, Real.exp ((m:ℝ)*(Real.eulerMascheroniConstant+2*(δ/4)))≤(N' m:ℝ) := by
    have hbig : ∀ᶠ m : ℕ in atTop, (Real.eulerMascheroniConstant+δ)/(δ/2)≤(m:ℝ) :=
      (tendsto_atTop.1 (tendsto_natCast_atTop_atTop : Tendsto (fun m : ℕ=>(m:ℝ)) atTop atTop)) _
    filter_upwards [(tendsto_sub_atTop_nat 1).eventually hN,hbig,eventually_ge_atTop (1:ℕ)] with m hmN hmBig hm
    have hmd : ((m-1:ℕ):ℝ)=(m:ℝ)-1 := by rw [Nat.cast_sub hm,Nat.cast_one]
    have hδ2 : 0<δ/2 := by positivity
    have hb := (div_le_iff₀ hδ2).mp hmBig
    have he : (m:ℝ)*(Real.eulerMascheroniConstant+2*(δ/4))≤((m-1:ℕ):ℝ)*(Real.eulerMascheroniConstant+δ) := by
      rw [hmd]
      nlinarith
    exact (Real.exp_le_exp.mpr he).trans hmN
  have h := uniform_chart_simplex_sharp_upper_limit N' (δ/4) (by positivity) hN'
  simpa [N'] using h

instance uniformBarycentricChart_probability (d : ℕ) : IsProbabilityMeasure (uniformBarycentricChart d) := by
  unfold uniformBarycentricChart
  rw [←normalizedExpMeasure_eq_chart_uniform]
  unfold normalizedExpMeasure
  change IsProbabilityMeasure (Measure.map simplexNormalize (unitExpProduct (d+1)))
  exact isProbabilityMeasure_map simplexNormalize_measurable.aemeasurable

/-- Exact Fubini identity: joint miss probability equals the actual expected
uncovered uniform simplex mass. -/
theorem uniform_chart_hull_joint_eq_expected_missing_mass (d N : ℕ) :
    ((uniformBarycentricChart d).prod (Measure.pi (fun _ : Fin N=>uniformBarycentricChart d)))
      {w : (Fin (d+1)→ℝ)×(Fin N→Fin (d+1)→ℝ) | w.1∉convexHull ℝ (Set.range w.2)} =
      ∫⁻ Y : Fin N→Fin (d+1)→ℝ,
        uniformBarycentricChart d (convexHull ℝ (Set.range Y))ᶜ
        ∂Measure.pi (fun _ : Fin N=>uniformBarycentricChart d) := by
  have hF : MeasurableSet {w : (Fin (d+1)→ℝ)×(Fin N→Fin (d+1)→ℝ) |
      w.1∉convexHull ℝ (Set.range w.2)} := (finite_hull_hit_closed (d+1) N).measurableSet.compl
  rw [Measure.prod_apply_symm hF]
  rfl

/-- The full sharp upper conjecture for expected relative uniform simplex
volume: above any fixed exponential base e^(γ+δ), expected missing mass
tends to zero. The measure is normalized affine Lebesgue volume via the
standard simplex coordinate chart. -/
theorem uniform_chart_expected_missing_mass_upper_dimension (N : ℕ→ℕ) (δ : ℝ) (hδ : 0<δ)
    (hN : ∀ᶠ d : ℕ in atTop,Real.exp ((d:ℝ)*(Real.eulerMascheroniConstant+δ))≤(N d:ℝ)) :
    Tendsto (fun d : ℕ=>∫⁻ Y : Fin (N d)→Fin (d+1)→ℝ,
        uniformBarycentricChart d (convexHull ℝ (Set.range Y))ᶜ
        ∂Measure.pi (fun _ : Fin (N d)=>uniformBarycentricChart d)) atTop (𝓝 0) := by
  have h := uniform_chart_simplex_upper_dimension N δ hδ hN
  exact h.congr (fun d=>uniform_chart_hull_joint_eq_expected_missing_mass d (N d))

#print axioms FPT.uniform_chart_expected_missing_mass_upper_dimension

#print axioms FPT.uniform_chart_simplex_sharp_upper_limit
end FPT
