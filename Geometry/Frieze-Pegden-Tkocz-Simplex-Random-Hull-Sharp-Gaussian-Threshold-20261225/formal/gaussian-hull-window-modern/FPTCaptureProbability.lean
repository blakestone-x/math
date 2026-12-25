module

public import FPTGridCapture

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

noncomputable def unitExpSample (m N : ℕ) : Measure (Fin N→Fin m→ℝ) :=
  Measure.pi (fun _ : Fin N=>unitExpProduct m)

theorem unitExpSample_positive (m N : ℕ) :
    ∀ᵐ Y ∂unitExpSample m N, ∀ n i,0<Y n i := by
  let P : Set (Fin m→ℝ) := {y | ∀ i,0<y i}
  have hP : MeasurableSet P := by
    rw [show P=(⋂ i : Fin m,{y : Fin m→ℝ | 0<y i}) by ext y; simp [P]]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  have hP1 : (unitExpProduct m) P=1 := by
    have h := unitExpProduct_coordinates_positive m
    exact (mem_ae_iff_prob_eq_one hP).mp h
  have hPP : {Y : Fin N→Fin m→ℝ | ∀ n i,0<Y n i} = Set.pi Set.univ (fun _ : Fin N=>P) := by
    ext Y
    simp [P,Set.mem_pi]
  have h1 : unitExpSample m N {Y | ∀ n i,0<Y n i}=1 := by
    rw [hPP]
    unfold unitExpSample
    rw [Measure.pi_pi]
    simp [hP1]
  letI inst : ∀ _ : Fin N, IsProbabilityMeasure (unitExpProduct m) := fun _=>unitExpProduct_probability m
  letI instσ : ∀ _ : Fin N,SigmaFinite (unitExpProduct m) := fun i => by
    letI := inst i
    infer_instance
  letI : IsProbabilityMeasure (unitExpSample m N) :=
    @MeasureTheory.Measure.pi.instIsProbabilityMeasure _ _ _ _ (fun _ : Fin N=>unitExpProduct m) inst
  apply (mem_ae_iff_prob_eq_one ?_).mpr h1
  rw [hPP]
  exact MeasurableSet.pi Set.countable_univ (fun _ _=>hP)

/-- Finite-dimensional capture bound for the actual independent normalized
exponential points. This is an elementary grid replacement for the
abstract median-sample Tukey-depth estimate. -/
theorem normalized_exp_hull_miss_bound {m N K : ℕ} (hm : 0<m) (hN : 0<N)
    (hK : 4≤K) (x : Fin m→ℝ) (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1)
    (q : ℝ) (hq : 0<q) (hqD : ENNReal.ofReal q≤exponentialSimplexDepth x)
    (hKq : 2/(K:ℝ)*(4*(m:ℝ)/q)≤q/8) :
    unitExpSample m N {Y | x∉convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n)))} ≤
      (2*K+1 : ℝ≥0∞)^m*(1-ENNReal.ofReal (q/2))^N := by
  classical
  let μ := unitExpProduct m
  let ν := unitExpSample m N
  let B : Set (Fin N→Fin m→ℝ) := {Y | ¬∀ n i,0<Y n i}
  have hB : ν B=0 := by
    have h := unitExpSample_positive m N
    rw [ae_iff] at h
    exact h
  let G := Fin m→Fin (2*K+1)
  let valid : G→Prop := fun g=>∃ j,1/2≤|centeredGrid x g j|
  let Hit : G→Set (Fin m→ℝ) := fun g=>{y | (∀ i,0<y i) ∧
    q/8<∑ i,centeredGrid x g i*y i ∧ ∑ i,y i≤4*(m:ℝ)/q}
  let Bad : G→Set (Fin N→Fin m→ℝ) := fun g=>
    if valid g then Set.pi Set.univ (fun _ : Fin N=> (Hit g)ᶜ) else ∅
  have hHm (g : G) : MeasurableSet (Hit g) := by
    have hmP : MeasurableSet {y : Fin m→ℝ | ∀ i,0<y i} := by
      rw [show {y : Fin m→ℝ | ∀ i,0<y i}=(⋂ i : Fin m,{y : Fin m→ℝ | 0<y i}) by ext y; simp]
      exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
    have hT : Measurable (fun y : Fin m→ℝ=>∑ i,centeredGrid x g i*y i) :=
      Finset.measurable_sum Finset.univ (fun i _=>measurable_const.mul (measurable_pi_apply i))
    have hS : Measurable (fun y : Fin m→ℝ=>∑ i,y i) :=
      Finset.measurable_sum Finset.univ (fun i _=>measurable_pi_apply i)
    exact hmP.inter ((measurableSet_lt measurable_const hT).inter (measurableSet_le hS measurable_const))
  have hbad (g : G) : ν (Bad g)≤(1-ENNReal.ofReal (q/2))^N := by
    by_cases hg : valid g
    · obtain ⟨j,hj⟩ := hg
      have hh := unit_exp_margin_hit hm x (centeredGrid x g) hx hxsum
        (centeredGrid_dot_zero x g hxsum) q hq hqD j hj
      have hcompl : μ (Hit g)ᶜ≤1-ENNReal.ofReal (q/2) :=
        prob_compl_le_one_sub_of_le_prob hh (hHm g)
      unfold ν unitExpSample Bad
      rw [if_pos (show valid g from ⟨j,hj⟩),Measure.pi_pi]
      simpa only [Finset.prod_const,Finset.card_univ,Fintype.card_fin,μ] using
        pow_le_pow_left' hcompl N
    · simp [Bad,hg]
  have hsub : {Y : Fin N→Fin m→ℝ | x∉convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n)))}⊆
      B∪⋃ g : G,Bad g := by
    intro Y hmiss
    by_cases hy : ∀ n i,0<Y n i
    · refine Or.inr ?_
      apply Classical.byContradiction
      intro hn
      have hW (g : G) (hg : valid g) :
          ∃ n, q/8<∑ i,centeredGrid x g i*Y n i ∧ ∑ i,Y n i≤4*(m:ℝ)/q := by
        have hnot : Y∉Bad g := fun h=>hn (mem_iUnion.mpr ⟨g,h⟩)
        rw [show Bad g=Set.pi Set.univ (fun _ : Fin N=>(Hit g)ᶜ) by simp [Bad,hg]] at hnot
        have hh : ∃ n,Y n∈Hit g := by
          apply Classical.byContradiction
          intro h
          push_neg at h
          exact hnot (by simp [Set.mem_pi,h])
        obtain ⟨n,hn⟩ := hh
        exact ⟨n,hn.2⟩
      exact hmiss (finite_grid_witness_capture hm hN hK x (fun i=>(hx i).le) hxsum Y hy q hq hKq hW)
    · exact Or.inl hy
  calc
    _≤ν (B∪⋃ g : G,Bad g) := measure_mono hsub
    _≤ν B+ν (⋃ g : G,Bad g) := measure_union_le _ _
    _≤∑ g : G, (1-ENNReal.ofReal (q/2))^N := by
      rw [hB,zero_add]
      exact (measure_iUnion_fintype_le ν Bad).trans
        (Finset.sum_le_sum fun g _=>hbad g)
    _=_ := by simp [G,Finset.sum_const,Fintype.card_fun,nsmul_eq_mul]

#print axioms FPT.normalized_exp_hull_miss_bound
end FPT
