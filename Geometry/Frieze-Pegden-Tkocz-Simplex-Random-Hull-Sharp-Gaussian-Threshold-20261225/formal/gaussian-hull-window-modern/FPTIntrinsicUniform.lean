module

public import FPTProductLebesgueDensity

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Open coordinate simplex in dimension m. Its omitted barycentric
coordinate is 1−sum z. Boundaries have zero Lebesgue measure. -/
def coordinateSimplex (m : ℕ) : Set (Fin m→ℝ) :=
  {z | (∀ i,0<z i) ∧ ∑ i,z i<1}

noncomputable def reducedNormalize {m : ℕ} (y : Fin (m+1)→ℝ) (i : Fin m) : ℝ :=
  y i.succ / (∑ j,y j)

theorem coordinateSimplex_measurable (m : ℕ) : MeasurableSet (coordinateSimplex m) := by
  have hP : MeasurableSet {z : Fin m→ℝ | ∀ i,0<z i} := by
    rw [show {z : Fin m→ℝ | ∀ i,0<z i}=(⋂ i : Fin m,{z : Fin m→ℝ | 0<z i}) by ext z; simp]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  exact hP.inter (measurableSet_lt (Finset.measurable_sum Finset.univ (fun i _=>measurable_pi_apply i)) measurable_const)

theorem reducedNormalize_measurable (m : ℕ) : Measurable (reducedNormalize (m:=m)) := by
  apply measurable_pi_lambda
  intro i
  exact (measurable_pi_apply i.succ).div (Finset.measurable_sum Finset.univ (fun j _=>measurable_pi_apply j))

/-- Scalar translation preserves Lebesgue integral. -/
theorem lintegral_translate_real (f : ℝ→ℝ≥0∞) (hf : Measurable f) (a : ℝ) :
    ∫⁻ x : ℝ,f (x+a) = ∫⁻ x : ℝ,f x := by
  have hmap : (∫⁻ x : ℝ,f x ∂Measure.map (fun x : ℝ=>x+a) volume) = ∫⁻ x : ℝ,f (x+a) :=
    lintegral_map (μ:=(volume : Measure ℝ)) hf (show Measurable (fun x : ℝ=>x+a) from measurable_id.add measurable_const)
  rw [map_add_right_eq_self volume a] at hmap
  exact hmap.symm

/-- Scaling of the reduced coordinate simplex cross sections. -/
theorem reduced_cross_section (m : ℕ) (A : Set (Fin m→ℝ)) (hA : MeasurableSet A)
    (t : ℝ) (ht : 0<t) :
    (volume : Measure (Fin m→ℝ)) {z | (∀ i,0<z i) ∧ (∑ i,z i<t) ∧
      (fun i=>z i/t)∈A} = ENNReal.ofReal (t^m)*volume (coordinateSimplex m∩A) := by
  let T : (Fin m→ℝ)→(Fin m→ℝ) := fun z i=>t⁻¹*z i
  have hT : Measurable T := measurable_pi_lambda _ fun i=>measurable_const.mul (measurable_pi_apply i)
  have hpre : {z : Fin m→ℝ | (∀ i,0<z i) ∧ (∑ i,z i<t) ∧ (fun i=>z i/t)∈A} =
      T ⁻¹' (coordinateSimplex m∩A) := by
    ext z
    simp only [Set.mem_setOf_eq,Set.mem_preimage,Set.mem_inter_iff,coordinateSimplex,T]
    have hsum : ∑ i,t⁻¹*z i=t⁻¹*∑ i,z i := (Finset.mul_sum _ _ _).symm
    rw [hsum]
    have he : (fun i=>t⁻¹*z i)=(fun i=>z i/t) := by funext i; rw [div_eq_mul_inv,mul_comm]
    rw [he]
    constructor
    · rintro ⟨hp,hs,ha⟩
      refine ⟨⟨fun i=>mul_pos (inv_pos.mpr ht) (hp i),?_⟩,ha⟩
      rw [mul_comm,←div_eq_mul_inv]
      exact (div_lt_one ht).mpr hs
    · rintro ⟨⟨hp,hs⟩,ha⟩
      refine ⟨fun i=>pos_of_mul_pos_right (hp i) (inv_pos.mpr ht).le,?_,ha⟩
      rw [mul_comm,←div_eq_mul_inv] at hs
      exact (div_lt_one ht).mp hs
  rw [hpre,←Measure.map_apply hT ((coordinateSimplex_measurable m).inter hA),
    volume_pi_scale m t⁻¹ (inv_ne_zero ht.ne'),inv_inv,abs_of_pos ht,Measure.smul_apply]
  rfl

/-- Exact Lebesgue density of normalized unit exponential barycentric
coordinates: the omitted-coordinate representation is uniform on the
open coordinate simplex, with density m!. This avoids a matrix Jacobian
by scalar translation, Fubini and homogeneous cross-section scaling. -/
theorem normalized_exp_reduced_uniform (m : ℕ) :
    Measure.map reducedNormalize (unitExpProduct (m+1)) =
      (m.factorial:ℝ≥0∞) • volume.restrict (coordinateSimplex m) := by
  classical
  ext A hA
  rw [Measure.map_apply (reducedNormalize_measurable m) hA,Measure.smul_apply,
    Measure.restrict_apply hA]
  let μ := unitExpProduct (m+1)
  let Pos : Set (Fin (m+1)→ℝ) := {y | ∀ i,0<y i}
  have hpos : ∀ᵐ y ∂μ,y∈Pos := unitExpProduct_coordinates_positive (m+1)
  have hP : MeasurableSet Pos := by
    rw [show Pos=(⋂ i : Fin (m+1),{y : Fin (m+1)→ℝ | 0<y i}) by ext y; simp [Pos]]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  let D := reducedNormalize ⁻¹' A
  have hD : MeasurableSet D := reducedNormalize_measurable m hA
  have hEq : μ D=μ (Pos∩D) := by
    apply measure_congr
    filter_upwards [hpos] with y hy
    apply propext
    change y∈D ↔ y∈Pos∩D
    rw [Set.mem_inter_iff]
    exact ⟨fun h=>⟨hy,h⟩,And.right⟩
  change μ D=_
  rw [hEq,show μ=unitExpProduct (m+1) from rfl,unitExpProduct_lebesgue_density,
    withDensity_apply _ (hP.inter hD),←lintegral_indicator (hP.inter hD)]
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m+1)=>ℝ) 0
  have hmp : MeasurePreserving e volume (volume.prod volume) :=
    volume_preserving_piFinSuccAbove (fun _ : Fin (m+1)=>ℝ) 0
  let F : ℝ×(Fin m→ℝ)→ℝ≥0∞ := fun w=>
    if 0<w.1 ∧ (∀ i,0<w.2 i) ∧ (fun i=>w.2 i/(w.1+∑ j,w.2 j))∈A
      then ENNReal.ofReal (Real.exp (-(w.1+∑ j,w.2 j))) else 0
  have hF : Measurable F := by
    unfold F
    apply Measurable.ite
    · have h1 : MeasurableSet {w : ℝ×(Fin m→ℝ) | ∀ i,0<w.2 i} := by
        rw [show {w : ℝ×(Fin m→ℝ) | ∀ i,0<w.2 i}=
          (⋂ i : Fin m,{w : ℝ×(Fin m→ℝ) | 0<w.2 i}) by ext w; simp]
        exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const ((measurable_pi_apply i).comp measurable_snd)
      have hs : Measurable (fun w : ℝ×(Fin m→ℝ)=>∑ i,w.2 i) :=
        Finset.measurable_sum Finset.univ (fun i _=>(measurable_pi_apply i).comp measurable_snd)
      exact (measurableSet_lt measurable_const measurable_fst).inter
        (h1.inter ((measurable_pi_lambda _ fun i=>
          ((measurable_pi_apply i).comp measurable_snd).div (measurable_fst.add hs)) hA))
    · exact ((measurable_fst.add (Finset.measurable_sum Finset.univ
        (fun i _=>(measurable_pi_apply i).comp measurable_snd))).neg.exp).ennreal_ofReal
    · exact measurable_const
  have he (y : Fin (m+1)→ℝ) :
      (Pos∩D).indicator (fun y=>∏ i,exponentialPDF 1 (y i)) y=F (e y) := by
    have hs : ∑ i,y i=y 0+∑ j : Fin m,y j.succ := Fin.sum_univ_succ y
    have hp : y∈Pos ↔ 0<y 0 ∧ ∀ i : Fin m,0<y i.succ := by
      unfold Pos
      simp only [mem_setOf_eq]
      exact Fin.forall_fin_succ
    have hcond : y∈Pos∩D ↔ 0<(e y).1 ∧ (∀ i,0<(e y).2 i) ∧
      (fun i=>(e y).2 i/((e y).1+∑ j,(e y).2 j))∈A := by
      rw [Set.mem_inter_iff,hp]
      unfold D
      rw [Set.mem_preimage]
      unfold reducedNormalize e
      simp [hs,Fin.tail]
      exact and_assoc
    by_cases hy : y∈Pos∩D
    · rw [indicator_of_mem hy]
      unfold F
      rw [if_pos (hcond.mp hy)]
      have hypos : ∀ i,0<y i := hy.1
      have hprod : (∏ i,exponentialPDF 1 (y i))=ENNReal.ofReal (Real.exp (-(∑ i,y i))) := by
        have hterm (i : Fin (m+1)) : exponentialPDF 1 (y i)=ENNReal.ofReal (Real.exp (-y i)) := by
          rw [exponentialPDF_of_nonneg (hypos i).le]
          simp only [one_mul]
        simp_rw [hterm]
        rw [←ENNReal.ofReal_prod_of_nonneg (fun _ _=>Real.exp_nonneg _),←Real.exp_sum,Finset.sum_neg_distrib]
      rw [hprod,hs]
      rfl
    · rw [indicator_of_notMem hy]
      unfold F
      rw [if_neg (fun h=>hy (hcond.mpr h))]
  let Q : ℝ×(Fin m→ℝ)→ℝ≥0∞ := fun w=>
    if (∀ i,0<w.2 i) ∧ (∑ i,w.2 i<w.1) ∧ (fun i=>w.2 i/w.1)∈A
      then ENNReal.ofReal (Real.exp (-w.1)) else 0
  have hQ : Measurable Q := by
    unfold Q
    apply Measurable.ite
    · have h1 : MeasurableSet {w : ℝ×(Fin m→ℝ) | ∀ i,0<w.2 i} := by
        rw [show {w : ℝ×(Fin m→ℝ) | ∀ i,0<w.2 i}=
          (⋂ i : Fin m,{w : ℝ×(Fin m→ℝ) | 0<w.2 i}) by ext w; simp]
        exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const ((measurable_pi_apply i).comp measurable_snd)
      exact h1.inter ((measurableSet_lt (Finset.measurable_sum Finset.univ
        (fun i _=>(measurable_pi_apply i).comp measurable_snd)) measurable_fst).inter
        ((measurable_pi_lambda _ fun i=>((measurable_pi_apply i).comp measurable_snd).div measurable_fst) hA))
    · exact measurable_fst.neg.exp.ennreal_ofReal
    · exact measurable_const
  have hFQ (z : Fin m→ℝ) (s : ℝ) : F (s,z)=Q (s+∑ i,z i,z) := by
    have hc : (0<s ∧ (∀ i,0<z i) ∧ (fun i=>z i/(s+∑ j,z j))∈A) ↔
        ((∀ i,0<z i) ∧ (∑ i,z i<s+∑ i,z i) ∧ (fun i=>z i/(s+∑ j,z j))∈A) := by
      constructor
      · rintro ⟨hs,hz,ha⟩; exact ⟨hz,by linarith,ha⟩
      · rintro ⟨hz,hs,ha⟩; exact ⟨by linarith,hz,ha⟩
    change (if 0<s ∧ (∀ i,0<z i) ∧ (fun i=>z i/(s+∑ j,z j))∈A
      then ENNReal.ofReal (Real.exp (-(s+∑ j,z j))) else 0) =
      (if (∀ i,0<z i) ∧ (∑ i,z i<s+∑ i,z i) ∧ (fun i=>z i/(s+∑ j,z j))∈A
      then ENNReal.ofReal (Real.exp (-(s+∑ j,z j))) else 0)
    simp only [hc]
  have hslice (t : ℝ) : (∫⁻ z : Fin m→ℝ,Q (t,z)) =
      if 0<t then ENNReal.ofReal (Real.exp (-t))*ENNReal.ofReal (t^m)*volume (coordinateSimplex m∩A) else 0 := by
    by_cases ht : 0<t
    · let S : Set (Fin m→ℝ) := {z | (∀ i,0<z i) ∧ ∑ i,z i<t ∧ (fun i=>z i/t)∈A}
      have hS : MeasurableSet S := by
        have hcond : S=(fun z : Fin m→ℝ=>fun i=>t⁻¹*z i) ⁻¹' (coordinateSimplex m∩A) := by
          ext z
          simp only [S,coordinateSimplex,Set.mem_setOf_eq,Set.mem_preimage,Set.mem_inter_iff,
            ←Finset.mul_sum]
          have h1 : (∀ i,0<t⁻¹*z i) ↔ ∀ i,0<z i := by
            constructor
            · intro h i; exact pos_of_mul_pos_right (h i) (inv_pos.mpr ht).le
            · intro h i; exact mul_pos (inv_pos.mpr ht) (h i)
          have h2 : t⁻¹*(∑ i,z i)<1 ↔ ∑ i,z i<t := by
            rw [mul_comm,←div_eq_mul_inv,div_lt_one ht]
          rw [h1,h2]
          simp_rw [mul_comm (t⁻¹),←div_eq_mul_inv]
          exact and_assoc.symm
        rw [hcond]
        exact (measurable_pi_lambda _ fun i=>measurable_const.mul (measurable_pi_apply i)) ((coordinateSimplex_measurable m).inter hA)
      have hQS : (fun z : Fin m→ℝ=>Q (t,z))=S.indicator (fun _=>ENNReal.ofReal (Real.exp (-t))) := by
        funext z
        by_cases hz : z∈S
        · rw [indicator_of_mem hz]
          unfold Q
          rw [if_pos (show (∀ i,0<z i) ∧ (∑ i,z i<t) ∧ (fun i=>z i/t)∈A from hz)]
        · rw [indicator_of_notMem hz]
          unfold Q
          rw [if_neg (show ¬((∀ i,0<z i) ∧ (∑ i,z i<t) ∧ (fun i=>z i/t)∈A) from hz)]
      rw [if_pos ht,hQS,lintegral_indicator hS,lintegral_const,Measure.restrict_apply_univ,
        reduced_cross_section m A hA t ht]
      rw [mul_assoc]
    · rw [if_neg ht]
      calc
        _=∫⁻ _ : Fin m→ℝ,(0:ℝ≥0∞) := lintegral_congr fun z=>by
          unfold Q
          rw [if_neg]
          rintro ⟨hp,hs,_⟩
          exact ht ((Finset.sum_nonneg fun i _=>(hp i).le).trans_lt hs)
        _=0 := lintegral_zero
  have hGamma : ∫⁻ t in Ioi (0:ℝ),ENNReal.ofReal (Real.exp (-t)*t^m)= (m.factorial:ℝ≥0∞) := by
    have hI := Real.GammaIntegral_convergent (s:=(m:ℝ)+1) (by positivity)
    simp only [add_sub_cancel_right,Real.rpow_natCast] at hI
    rw [←ofReal_integral_eq_lintegral_ofReal hI]
    · have he := Real.integral_rpow_mul_exp_neg_mul_Ioi (a:=(m:ℝ)+1) (by positivity) (by norm_num : 0<(1:ℝ))
      simp only [add_sub_cancel_right,Real.rpow_natCast,one_mul,div_one,Real.one_rpow,mul_one,Real.Gamma_nat_eq_factorial] at he
      rw [show (fun t : ℝ=>Real.exp (-t)*t^m)=(fun t=>t^m*Real.exp (-t)) by funext t; ring,he,ENNReal.ofReal_natCast]
    · exact ae_restrict_of_forall_mem measurableSet_Ioi (fun t ht=>mul_nonneg (Real.exp_nonneg _) (pow_nonneg ht.le _))
  calc
    _=∫⁻ y,F (e y) := lintegral_congr he
    _=∫⁻ w,F w ∂(volume.prod volume) := by
      rw [←hmp.map_eq,lintegral_map hF e.measurable]
    _=∫⁻ z : Fin m→ℝ,∫⁻ s : ℝ,F (s,z) := lintegral_prod_symm _ hF.aemeasurable
    _=∫⁻ z : Fin m→ℝ,∫⁻ t : ℝ,Q (t,z) := by
      apply lintegral_congr
      intro z
      simp_rw [hFQ]
      exact lintegral_translate_real (fun t=>Q (t,z)) (hQ.comp (measurable_id.prodMk measurable_const)) _
    _=∫⁻ w,Q w ∂(volume.prod volume) := (lintegral_prod_symm _ hQ.aemeasurable).symm
    _=∫⁻ t : ℝ,∫⁻ z : Fin m→ℝ,Q (t,z) := lintegral_prod _ hQ.aemeasurable
    _=∫⁻ t : ℝ,(Ioi (0:ℝ)).indicator
       (fun t=>ENNReal.ofReal (Real.exp (-t)*t^m)*volume (coordinateSimplex m∩A)) t := by
      apply lintegral_congr
      intro t
      rw [hslice]
      by_cases ht : 0<t
      · rw [if_pos ht,indicator_of_mem (show t∈Ioi (0:ℝ) from ht),ENNReal.ofReal_mul (Real.exp_nonneg _)]
      · rw [if_neg ht,indicator_of_notMem (show t∉Ioi (0:ℝ) from ht)]
    _=_ := by
      rw [lintegral_indicator measurableSet_Ioi,lintegral_mul_const _ (by fun_prop),hGamma,Set.inter_comm]
      rfl

/-- Affine chart for the full barycentric simplex, with the first coordinate
determined by the other m. The normalized coordinate Lebesgue probability
is the intrinsic affine-volume law (constant affine Jacobian cancels). -/
noncomputable def simplexEmbed {m : ℕ} (z : Fin m→ℝ) : Fin (m+1)→ℝ :=
  Fin.cons (1-∑ i,z i) z

theorem simplexEmbed_measurable (m : ℕ) : Measurable (simplexEmbed (m:=m)) := by
  apply measurable_pi_lambda
  intro i
  induction i using Fin.cases with
  | zero =>
    unfold simplexEmbed
    simp only [Fin.cons_zero]
    exact measurable_const.sub (Finset.measurable_sum Finset.univ (fun j _=>measurable_pi_apply j))
  | succ i =>
    unfold simplexEmbed
    simp only [Fin.cons_succ]
    exact measurable_pi_apply i

/-- Exact full barycentric normalized exponential law is the affine chart
pushforward of uniform coordinate Lebesgue law. This identifies the
normalized law used by the hull and depth theorems. -/
theorem normalizedExpMeasure_eq_chart_uniform (m : ℕ) :
    normalizedExpMeasure (m+1) =
      Measure.map simplexEmbed ((m.factorial:ℝ≥0∞) • volume.restrict (coordinateSimplex m)) := by
  rw [←normalized_exp_reduced_uniform m,
    Measure.map_map (simplexEmbed_measurable m) (reducedNormalize_measurable m)]
  unfold normalizedExpMeasure
  change Measure.map simplexNormalize (unitExpProduct (m+1)) =
    Measure.map (simplexEmbed ∘ reducedNormalize) (unitExpProduct (m+1))
  apply Measure.map_congr
  filter_upwards [unitExpProduct_coordinates_positive (m+1)] with y hy
  have hS : 0<∑ i,y i := Finset.sum_pos (fun i _=>(hy i)) ⟨0,Finset.mem_univ _⟩
  have hsum := simplexNormalize_sum_one y hS
  funext i
  induction i using Fin.cases with
  | zero =>
    simp only [simplexEmbed,Function.comp_apply,Fin.cons_zero,reducedNormalize]
    rw [Fin.sum_univ_succ] at hsum
    change simplexNormalize y 0 = 1-∑ i : Fin m,simplexNormalize y i.succ
    linarith
  | succ i => rfl

#print axioms FPT.normalizedExpMeasure_eq_chart_uniform

#print axioms FPT.normalized_exp_reduced_uniform
end FPT
