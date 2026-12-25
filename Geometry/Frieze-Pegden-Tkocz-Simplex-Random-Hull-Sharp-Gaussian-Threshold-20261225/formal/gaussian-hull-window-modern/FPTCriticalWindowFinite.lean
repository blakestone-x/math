module

public import FPTGaussianHullTransferBase

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset Filter
open scoped ENNReal BigOperators Topology

namespace FPT

/-- General finite product marginal, same proof as scalar finite_pi_coordinate_law. -/
theorem finite_pi_coordinate_law_general {ι E : Type*} [Fintype ι] [MeasurableSpace E]
    (ν : ι→Measure E) [∀ i,IsProbabilityMeasure (ν i)] (i : ι) :
    Measure.map (fun x : ι→E=>x i) (Measure.pi ν)=ν i := by
  classical
  ext s hs
  rw [Measure.map_apply (measurable_pi_apply i) hs]
  have hrect : (fun x : ι→E=>x i) ⁻¹' s =
      Set.pi Set.univ (fun j=>if j=i then s else Set.univ) := by
    ext x
    simp only [Set.mem_preimage,Set.mem_pi,Set.mem_univ,true_implies]
    constructor
    · intro hx j
      by_cases h : j=i
      · subst j; simpa using hx
      · simp [h]
    · intro hx
      simpa using hx i
  rw [hrect,Measure.pi_pi]
  calc
    _=∏ j : ι,if j=i then ν i s else 1 := by
      apply Finset.prod_congr rfl
      intro j hj
      by_cases h : j=i
      · subst j; simp
      · simp [h]
    _=_ := by simp

/-- A finite independent convex hull can hit x only if it hits every closed
affine halfspace through x. Union bound and infimum give N times Tukey depth. -/
theorem finite_normalized_hull_hit_le_depth {m N : ℕ} (hN : 0<N) (x : Fin m→ℝ) :
    (Measure.pi (fun _ : Fin N=>normalizedExpMeasure m))
      {Y : Fin N→Fin m→ℝ|x∈convexHull ℝ (Set.range Y)}
      ≤ (N:ℝ≥0∞)*normalizedExpDepth x := by
  classical
  let ν := normalizedExpMeasure m
  letI : IsProbabilityMeasure ν := by
    unfold ν normalizedExpMeasure
    letI : ∀ _ : Fin m,IsProbabilityMeasure (expMeasure 1) := fun _=>isProbabilityMeasure_expMeasure zero_lt_one
    exact Measure.isProbabilityMeasure_map simplexNormalize_measurable.aemeasurable
  let μ := Measure.pi (fun _ : Fin N=>ν)
  let F : Set (Fin N→Fin m→ℝ) := {Y|x∈convexHull ℝ (Set.range Y)}
  change μ F≤(N:ℝ≥0∞)*normalizedExpDepth x
  unfold normalizedExpDepth
  rw [ENNReal.mul_iInf_of_ne (by exact_mod_cast (Nat.ne_of_gt hN)) (ENNReal.natCast_ne_top N)]
  apply le_iInf
  intro θ
  let L : (Fin m→ℝ)→ₗ[ℝ]ℝ := ∑ i : Fin m,θ i • LinearMap.proj i
  have hL (y : Fin m→ℝ) : L y=∑ i,θ i*y i := by
    simp [L,LinearMap.sum_apply,LinearMap.smul_apply,smul_eq_mul]
  let H : Set (Fin m→ℝ) := {y|0≤∑ i,(y i-x i)*θ i}
  have hHe : H={y|L x≤L y} := by
    ext y
    change (0≤∑ i,(y i-x i)*θ i) ↔ L x≤L y
    rw [hL,hL,show (∑ i,(y i-x i)*θ i)=(∑ i,θ i*y i)-(∑ i,θ i*x i) by
      rw [←Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring]
    exact sub_nonneg
  have hH : MeasurableSet H := by
    rw [hHe]
    simp_rw [hL]
    exact measurableSet_le measurable_const (Finset.measurable_sum Finset.univ
      (fun i _=>measurable_const.mul (measurable_pi_apply i)))
  have hSub : F⊆⋃ n : Fin N,{Y|Y n∈H} := by
    intro Y hY
    by_cases hhit : ∃ i : Fin N,Y i∈H
    · obtain ⟨i,hi⟩:=hhit
      exact Set.mem_iUnion.mpr ⟨i,hi⟩
    · exfalso
      have hAll (i : Fin N) : L (Y i)<L x := by
        apply lt_of_not_ge
        intro hh
        apply hhit
        exact ⟨i,by rw [hHe];exact hh⟩
      have hcv : Convex ℝ {z : Fin m→ℝ|L z<L x} :=
        convex_halfSpace_lt L.isLinear _
      have hRange : Set.range Y⊆{z : Fin m→ℝ|L z<L x} := by
        rintro z ⟨i,rfl⟩
        exact hAll i
      have hx := convexHull_min hRange hcv hY
      exact (lt_irrefl (L x)) hx
  calc
    μ F≤μ (⋃ n : Fin N,{Y|Y n∈H}) := measure_mono hSub
    _≤∑ n : Fin N,μ {Y|Y n∈H} := measure_iUnion_fintype_le _ _
    _=∑ _ : Fin N,ν H := by
      apply Finset.sum_congr rfl
      intro n hn
      have hmap := finite_pi_coordinate_law_general (fun _ : Fin N=>ν) n
      rw [←hmap,Measure.map_apply (measurable_pi_apply n) hH]
      rfl
    _=(N:ℝ≥0∞)*ν H := by simp

/-- Raw exponential sample version of N times depth, using actual
normalization transport. -/
theorem raw_exp_hull_hit_le_barrier {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (x : Fin m→ℝ) (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) :
    (unitExpSample m N) {Y : Fin N→Fin m→ℝ |
      x∈convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n)))}
      ≤ (N:ℝ≥0∞)*ENNReal.ofReal (Real.exp (-barrier x)) := by
  let T : (Fin N→Fin m→ℝ)→(Fin N→Fin m→ℝ) := fun Y i=>simplexNormalize (Y i)
  let F : Set (Fin N→Fin m→ℝ) := {Y|x∈convexHull ℝ (Set.range Y)}
  have hT : Measurable T := measurable_pi_lambda _ fun i=>
    simplexNormalize_measurable.comp (measurable_pi_apply i)
  have hF : MeasurableSet F := (measurable_const.prodMk measurable_id)
    (finite_hull_hit_closed m N).measurableSet
  change (unitExpSample m N) (T ⁻¹' F)≤_
  rw [←Measure.map_apply hT hF,map_sample_normalization]
  exact (finite_normalized_hull_hit_le_depth hN x).trans
    (mul_le_mul_left' (normalizedExpDepth_barrier hm x hx hxsum).2 _)

/-- The measurable finite target law capture upper bound on a high-barrier
region. This supplies the other side of a Gaussian-window sandwich, without
assuming independent halfspace witnesses or measurable choice of directions. -/
theorem joint_exp_hull_hit_high_barrier {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (ν : Measure (Fin m→ℝ)) [IsProbabilityMeasure ν]
    (A : Set (Fin m→ℝ)) (hA : MeasurableSet A) (b : ℝ)
    (hgood : ∀ x∈A,(∀ i,0<x i) ∧ (∑ i,x i=1) ∧ b≤barrier x) :
    (ν.prod (unitExpSample m N))
      {w : (Fin m→ℝ)×(Fin N→Fin m→ℝ)|
        w.1∈convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))}
      ≤ν Aᶜ+(N:ℝ≥0∞)*ENNReal.ofReal (Real.exp (-b)) := by
  let Ω := Fin N→Fin m→ℝ
  let μ := unitExpSample m N
  letI inst : ∀ _ : Fin N,IsProbabilityMeasure (unitExpProduct m) := fun _=>unitExpProduct_probability m
  letI : IsProbabilityMeasure μ := by unfold μ unitExpSample; infer_instance
  let T : Ω→Ω := fun Y i=>simplexNormalize (Y i)
  have hT : Measurable T := measurable_pi_lambda _ fun i=>
    simplexNormalize_measurable.comp (measurable_pi_apply i)
  let F : Set ((Fin m→ℝ)×Ω) := {w|w.1∈convexHull ℝ (Set.range (T w.2))}
  have hF : MeasurableSet F := (measurable_fst.prodMk (hT.comp measurable_snd))
    (finite_hull_hit_closed m N).measurableSet
  let G : Set ((Fin m→ℝ)×Ω) := {w|w.1∈A ∧ w∈F}
  have hG : MeasurableSet G := (measurable_fst hA).inter hF
  have hSub : F⊆(Aᶜ×ˢ Set.univ)∪G := by
    intro w hw
    by_cases hx : w.1∈A
    · right; exact ⟨hx,hw⟩
    · left; exact ⟨hx,Set.mem_univ _⟩
  have hBound : (ν.prod μ) G≤(N:ℝ≥0∞)*ENNReal.ofReal (Real.exp (-b)) := by
    rw [Measure.prod_apply hG]
    calc
      _≤∫⁻ _ : Fin m→ℝ,(N:ℝ≥0∞)*ENNReal.ofReal (Real.exp (-b)) ∂ν := by
        apply lintegral_mono
        intro x
        change μ (Prod.mk x ⁻¹' G) ≤ (N:ℝ≥0∞)*ENNReal.ofReal (Real.exp (-b))
        by_cases hx : x∈A
        · obtain ⟨hp,hs,hb⟩:=hgood x hx
          have he : Prod.mk x ⁻¹' G={Y : Ω|x∈convexHull ℝ
            (Set.range (fun n=>simplexNormalize (Y n)))} := by
            ext Y
            simp [G,F,T,hx]
          rw [he]
          exact (raw_exp_hull_hit_le_barrier hm hN x hp hs).trans
            (mul_le_mul_left' (ENNReal.ofReal_le_ofReal
              (Real.exp_le_exp.mpr (by linarith))) _)
        · have he : Prod.mk x ⁻¹' G=∅ := by ext Y; simp [G,hx]
          rw [he,measure_empty]
          exact zero_le _
      _=_ := by rw [lintegral_const,measure_univ,mul_one]
  calc
    (ν.prod μ) F≤(ν.prod μ) ((Aᶜ×ˢ Set.univ)∪G) := measure_mono hSub
    _≤(ν.prod μ) (Aᶜ×ˢ Set.univ)+(ν.prod μ) G := measure_union_le _ _
    _≤_ := by rw [Measure.prod_prod,measure_univ,mul_one]; exact add_le_add_right hBound _

#print axioms finite_normalized_hull_hit_le_depth
#print axioms raw_exp_hull_hit_le_barrier
#print axioms joint_exp_hull_hit_high_barrier
end FPT
