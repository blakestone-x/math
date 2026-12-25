module

public import FPTCaptureExponential

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Uniform finite-dimensional hull-capture bound averaged over an arbitrary
independent target probability law. Using explicit measurable grid failure
events avoids assuming measurability of a random hull. -/
theorem joint_normalized_exp_hull_miss_bound {m N K : ℕ} (hm : 0<m) (hN : 0<N)
    (hK : 4≤K) (ν : Measure (Fin m→ℝ)) [IsProbabilityMeasure ν]
    (A : Set (Fin m→ℝ)) (hA : MeasurableSet A)
    (q : ℝ) (hq : 0<q) (hKq : 2/(K:ℝ)*(4*(m:ℝ)/q)≤q/8)
    (hgood : ∀ x∈A,(∀ i,0<x i) ∧ (∑ i,x i=1) ∧ ENNReal.ofReal q≤exponentialSimplexDepth x) :
    (ν.prod (unitExpSample m N))
      {w : (Fin m→ℝ)×(Fin N→Fin m→ℝ) |
        w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))} ≤
      ν Aᶜ+(2*K+1:ℝ≥0∞)^m*(1-ENNReal.ofReal (q/2))^N := by
  classical
  let Ω := Fin N→Fin m→ℝ
  let μ := unitExpSample m N
  letI inst : ∀ _ : Fin N, IsProbabilityMeasure (unitExpProduct m) := fun _=>unitExpProduct_probability m
  letI instσ : ∀ _ : Fin N,SigmaFinite (unitExpProduct m) := fun i => by
    letI := inst i
    infer_instance
  letI : IsProbabilityMeasure μ :=
    @MeasureTheory.Measure.pi.instIsProbabilityMeasure _ _ _ _ (fun _ : Fin N=>unitExpProduct m) inst
  let B : Set Ω := {Y | ¬∀ n i,0<Y n i}
  have hB : μ B=0 := by
    have h := unitExpSample_positive m N
    rw [ae_iff] at h
    exact h
  let G := Fin m→Fin (2*K+1)
  let valid (g : G) (x : Fin m→ℝ) := ∃ j,1/2≤|centeredGrid x g j|
  let Hit (x : Fin m→ℝ) (g : G) : Set (Fin m→ℝ) := {y | (∀ i,0<y i) ∧
    q/8<∑ i,centeredGrid x g i*y i ∧ ∑ i,y i≤4*(m:ℝ)/q}
  let E (g : G) : Set ((Fin m→ℝ)×Ω) := {w | w.1∈A ∧ valid g w.1 ∧ ∀ n,w.2 n∉Hit w.1 g}
  have hCenter (g : G) (i : Fin m) : Measurable (fun x : Fin m→ℝ=>centeredGrid x g i) := by
    unfold centeredGrid
    exact measurable_const.sub (Finset.measurable_sum Finset.univ
      (fun j _=>measurable_const.mul (measurable_pi_apply j)))
  have hValid (g : G) : MeasurableSet {x : Fin m→ℝ | valid g x} := by
    rw [show {x : Fin m→ℝ | valid g x}=(⋃ j : Fin m,{x : Fin m→ℝ | 1/2≤|centeredGrid x g j|}) by ext x; simp [valid]]
    exact MeasurableSet.iUnion fun j=>measurableSet_le measurable_const (continuous_abs.measurable.comp (hCenter g j))
  have hHit (g : G) : MeasurableSet {w : (Fin m→ℝ)×(Fin m→ℝ) | w.2∈Hit w.1 g} := by
    have hP : MeasurableSet {w : (Fin m→ℝ)×(Fin m→ℝ) | ∀ i,0<w.2 i} := by
      rw [show {w : (Fin m→ℝ)×(Fin m→ℝ) | ∀ i,0<w.2 i}=
        (⋂ i : Fin m,{w : (Fin m→ℝ)×(Fin m→ℝ) | 0<w.2 i}) by ext w; simp]
      exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const ((measurable_pi_apply i).comp measurable_snd)
    have hT : Measurable (fun w : (Fin m→ℝ)×(Fin m→ℝ)=>∑ i,centeredGrid w.1 g i*w.2 i) :=
      Finset.measurable_sum Finset.univ (fun i _=>((hCenter g i).comp measurable_fst).mul
        ((measurable_pi_apply i).comp measurable_snd))
    have hS : Measurable (fun w : (Fin m→ℝ)×(Fin m→ℝ)=>∑ i,w.2 i) :=
      Finset.measurable_sum Finset.univ (fun i _=>(measurable_pi_apply i).comp measurable_snd)
    exact hP.inter ((measurableSet_lt measurable_const hT).inter (measurableSet_le hS measurable_const))
  have hEm (g : G) : MeasurableSet (E g) := by
    have hT : MeasurableSet {w : (Fin m→ℝ)×Ω | ∀ n,w.2 n∉Hit w.1 g} := by
      rw [show {w : (Fin m→ℝ)×Ω | ∀ n,w.2 n∉Hit w.1 g}=
        (⋂ n : Fin N,{w : (Fin m→ℝ)×Ω | w.2 n∉Hit w.1 g}) by ext w; simp]
      apply MeasurableSet.iInter
      intro n
      change MeasurableSet ((fun w : (Fin m→ℝ)×Ω => (w.1,w.2 n)) ⁻¹' {w : (Fin m→ℝ)×(Fin m→ℝ) | w.2∈Hit w.1 g}ᶜ)
      exact (measurable_fst.prodMk ((measurable_pi_apply n).comp measurable_snd)) (hHit g).compl
    exact (measurable_fst hA).inter ((measurable_fst (hValid g)).inter hT)
  have hE (g : G) : (ν.prod μ) (E g)≤(1-ENNReal.ofReal (q/2))^N := by
    rw [Measure.prod_apply (hEm g)]
    calc
      _≤∫⁻ _ : Fin m→ℝ,(1-ENNReal.ofReal (q/2))^N ∂ν := by
        apply lintegral_mono
        intro x
        change μ (Prod.mk x ⁻¹' E g)≤_
        by_cases hx : x∈A ∧ valid g x
        · obtain ⟨hxA,⟨j,hj⟩⟩ := hx
          have hX := hgood x hxA
          have hhit := unit_exp_margin_hit hm x (centeredGrid x g) hX.1 hX.2.1
            (centeredGrid_dot_zero x g hX.2.1) q hq hX.2.2 j hj
          have hHm : MeasurableSet (Hit x g) := by
            exact (measurable_const.prodMk measurable_id) (hHit g)
          have hcompl : (unitExpProduct m) (Hit x g)ᶜ≤1-ENNReal.ofReal (q/2) :=
            prob_compl_le_one_sub_of_le_prob hhit hHm
          rw [show Prod.mk x ⁻¹' E g=Set.pi Set.univ (fun _ : Fin N=>(Hit x g)ᶜ) by
            ext Y
            change (x∈A ∧ valid g x ∧ ∀ n,Y n∉Hit x g) ↔ Y∈Set.pi Set.univ (fun _ : Fin N=>(Hit x g)ᶜ)
            simp only [hxA,show valid g x from ⟨j,hj⟩,true_and]
            constructor
            · intro h n hn; exact h n
            · intro h n; exact h n (Set.mem_univ n)]
          unfold μ unitExpSample
          rw [Measure.pi_pi]
          simpa only [Finset.prod_const,Finset.card_univ,Fintype.card_fin] using pow_le_pow_left' hcompl N
        · rw [show Prod.mk x ⁻¹' E g=∅ by
            ext Y
            change (x∈A ∧ valid g x ∧ ∀ n,Y n∉Hit x g) ↔ False
            exact ⟨fun h=>hx ⟨h.1,h.2.1⟩,False.elim⟩,measure_empty]
          exact zero_le _
      _=_ := by rw [lintegral_const,measure_univ,mul_one]
  let F : Set ((Fin m→ℝ)×Ω) :=
    {w | w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))}
  have hSub : F⊆(Aᶜ×ˢ Set.univ)∪((Set.univ×ˢ B)∪⋃ g : G,E g) := by
    intro w hw
    rcases w with ⟨x,Y⟩
    by_cases hx : x∈A
    · refine Or.inr ?_
      by_cases hy : ∀ n i,0<Y n i
      · refine Or.inr ?_
        apply Classical.byContradiction
        intro hnot
        have hX := hgood x hx
        have hW (g : G) (hg : valid g x) : ∃ n,
            q/8<∑ i,centeredGrid x g i*Y n i ∧ ∑ i,Y n i≤4*(m:ℝ)/q := by
          have hh : ∃ n,Y n∈Hit x g := by
            apply Classical.byContradiction
            intro h
            push_neg at h
            exact hnot (Set.mem_iUnion.mpr ⟨g,⟨hx,hg,h⟩⟩)
          obtain ⟨n,hn⟩ := hh
          exact ⟨n,hn.2⟩
        exact hw (finite_grid_witness_capture hm hN hK x (fun i=>(hX.1 i).le) hX.2.1 Y hy q hq hKq hW)
      · exact Or.inl ⟨Set.mem_univ _,hy⟩
    · exact Or.inl ⟨hx,Set.mem_univ _⟩
  calc
    _≤(ν.prod μ) ((Aᶜ×ˢ Set.univ)∪((Set.univ×ˢ B)∪⋃ g : G,E g)) := measure_mono hSub
    _≤(ν.prod μ) (Aᶜ×ˢ Set.univ)+(ν.prod μ) ((Set.univ×ˢ B)∪⋃ g : G,E g) := measure_union_le _ _
    _≤ν Aᶜ+((ν.prod μ) (Set.univ×ˢ B)+(ν.prod μ) (⋃ g : G,E g)) := by
      rw [Measure.prod_prod,measure_univ,mul_one]
      exact add_le_add_right (measure_union_le _ _) _
    _≤ν Aᶜ+∑ g : G,(1-ENNReal.ofReal (q/2))^N := by
      rw [Measure.prod_prod,measure_univ,one_mul,hB,zero_add]
      exact add_le_add_right ((measure_iUnion_fintype_le _ E).trans (Finset.sum_le_sum fun g _=>hE g)) _
    _=_ := by simp [G,Finset.sum_const,Fintype.card_fun,nsmul_eq_mul]

/-- Joint capture without the auxiliary grid parameter. -/
theorem joint_normalized_exp_hull_miss_exp_bound {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (ν : Measure (Fin m→ℝ)) [IsProbabilityMeasure ν]
    (A : Set (Fin m→ℝ)) (hA : MeasurableSet A)
    (q : ℝ) (hq : 0<q) (hq1 : q≤1)
    (hgood : ∀ x∈A,(∀ i,0<x i) ∧ (∑ i,x i=1) ∧ ENNReal.ofReal q≤exponentialSimplexDepth x) :
    (ν.prod (unitExpSample m N))
      {w : (Fin m→ℝ)×(Fin N→Fin m→ℝ) |
        w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))} ≤
      ν Aᶜ+ENNReal.ofReal (Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N:ℝ)*q/2)) := by
  have hmR : 1≤(m:ℝ) := by exact_mod_cast hm
  let L : ℝ := (m:ℝ)/q^2
  have hL : 1≤L := by
    unfold L
    apply (le_div_iff₀ (sq_pos_of_pos hq)).mpr
    nlinarith
  let K := ⌈64*L⌉₊
  have hK0 : 64*L≤(K:ℝ) := Nat.le_ceil _
  have hK' : (K:ℝ)<64*L+1 := Nat.ceil_lt_add_one (by positivity : 0≤64*L)
  have hK : 4≤K := by exact_mod_cast (show (4:ℝ)≤K by linarith)
  have hKR : 0<(K:ℝ) := by linarith
  have hKq : 2/(K:ℝ)*(4*(m:ℝ)/q)≤q/8 := by
    rw [show 2/(K:ℝ)*(4*(m:ℝ)/q)=(8*(m:ℝ)/q)/(K:ℝ) by ring]
    apply (div_le_iff₀ hKR).mpr
    have hh := mul_le_mul_of_nonneg_left hK0 (by positivity : 0≤q/8)
    have he : (q/8)*(64*L)=8*(m:ℝ)/q := by
      unfold L
      field_simp [hq.ne']
      ring
    rw [he] at hh
    linarith
  have h := joint_normalized_exp_hull_miss_bound hm hN hK ν A hA q hq hKq hgood
  have hGrid : (2*K+1:ℝ≥0∞)≤ENNReal.ofReal (131*L) := by
    have he : (2*K+1:ℝ≥0∞)=ENNReal.ofReal (2*(K:ℝ)+1) := by exact_mod_cast (ENNReal.ofReal_natCast (2*K+1)).symm
    rw [he]
    exact ENNReal.ofReal_le_ofReal (by linarith)
  have hExp : 1-ENNReal.ofReal (q/2)≤ENNReal.ofReal (Real.exp (-q/2)) := by
    rw [←ENNReal.ofReal_one,←ENNReal.ofReal_sub 1 (by positivity : 0≤q/2)]
    exact ENNReal.ofReal_le_ofReal (by linarith [Real.add_one_le_exp (-q/2)])
  refine h.trans (add_le_add_right ?_ _)
  calc
    _≤(ENNReal.ofReal (131*L))^m*(ENNReal.ofReal (Real.exp (-q/2)))^N :=
      mul_le_mul' (pow_le_pow_left' hGrid _) (pow_le_pow_left' hExp _)
    _ = ENNReal.ofReal ((131*L)^m*(Real.exp (-q/2))^N) := by
      rw [←ENNReal.ofReal_pow (by positivity),←ENNReal.ofReal_pow (Real.exp_nonneg _),
        ←ENNReal.ofReal_mul (by positivity)]
    _ = _ := by
      congr 1
      have hLpos : 0<131*L := by positivity
      calc
        _ = (Real.exp (Real.log (131*L)))^m*(Real.exp (-q/2))^N := by rw [Real.exp_log hLpos]
        _ = Real.exp ((m:ℝ)*Real.log (131*L)+(N:ℝ)*(-q/2)) := by rw [Real.exp_add,Real.exp_nat_mul,Real.exp_nat_mul]
        _ = _ := by unfold L; congr 1; ring


#print axioms FPT.joint_normalized_exp_hull_miss_bound
end FPT
