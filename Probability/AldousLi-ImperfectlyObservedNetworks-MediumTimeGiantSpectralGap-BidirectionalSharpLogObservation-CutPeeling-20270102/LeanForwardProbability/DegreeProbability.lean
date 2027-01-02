import TrimThreshold
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open Finset
open scoped NNReal BigOperators
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

theorem degree_multiplier_exp (S : Finset V) (e : Edge V) :
    Real.exp (edgeMultiplicity S Finset.univ e/2)-1≤
      (Real.exp 1-1)*edgeMultiplicity S Finset.univ e/2 := by
  unfold edgeMultiplicity
  by_cases ha:e.val.1∈S <;> by_cases hb:e.val.2∈S <;> simp [ha,hb]
  all_goals
    have hh : Real.exp (1/2:ℝ)^2=Real.exp 1 := by rw [pow_two,← Real.exp_add]; norm_num
    nlinarith [sq_nonneg (Real.exp (1/2:ℝ)-1)]

omit [MeasurableSpace Ω] in
theorem degree_weighted_count (N : Edge V→Ω→ℕ) (t : ℝ≥0) (ht : 0<t) (ω : Ω) (S : Finset V) :
    (t:ℝ)*(∑ a∈S,degree (observedWeight N t ω) Finset.univ a)=
      ∑ e : Edge V, edgeMultiplicity S Finset.univ e*(N e ω:ℝ) :=
  observed_cut_count N t ω S Finset.univ ht

theorem degree_true_count (rate : Edge V→ℝ≥0) (S : Finset V) :
    ∑ e : Edge V, edgeMultiplicity S Finset.univ e*(rate e:ℝ)=
      ∑ a∈S,degree (trueWeight rate) Finset.univ a :=
  (cut_edgeLift (fun e=>(rate e:ℝ)) S Finset.univ).symm

theorem fixed_degree_tail (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ) (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (D L b : ℝ) (hd : ∀ a,degree (trueWeight rate) Finset.univ a≤D) (S : Finset V) :
    μ.real {ω | b < (∑ a∈S,degree (observedWeight N t ω) Finset.univ a)-L*S.card} ≤
      Real.exp (-(t:ℝ)*b/2)* (Real.exp (-(t:ℝ)*L/2+(Real.exp 1-1)*(t:ℝ)*D/2))^S.card := by
  classical
  haveI := hind.isProbabilityMeasure
  let a (e : Edge V) := edgeMultiplicity S Finset.univ e/2
  let z := (t:ℝ)*(b+L*S.card)/2
  have hsubset : {ω | b < (∑ a∈S,degree (observedWeight N t ω) Finset.univ a)-L*S.card} ⊆
      {ω | z≤∑ e : Edge V,a e*(N e ω:ℝ)} := by
    intro ω hω
    change b < (∑ a∈S,degree (observedWeight N t ω) Finset.univ a)-L*S.card at hω
    have hh := degree_weighted_count N t ht ω S
    have h' : (t:ℝ)*(b+L*S.card)≤(t:ℝ)*(∑ a∈S,degree (observedWeight N t ω) Finset.univ a) :=
      mul_le_mul_of_nonneg_left (by linarith) t.coe_nonneg
    rw [hh] at h'
    dsimp [z,a]
    simp_rw [div_mul_eq_mul_div,← Finset.sum_div]
    linarith
  have hμ := measureReal_mono (μ:=μ) hsubset
  have hM := independent_poisson_markov μ N (fun e=>t*rate e) hind hN hlaw a z
  have hExp : (∑ e : Edge V,((t*rate e:ℝ≥0):ℝ)*(Real.exp (a e)-1)) ≤
      (Real.exp 1-1)*(t:ℝ)*D*S.card/2 := by
    calc
      _ ≤ ∑ e : Edge V, ((t*rate e:ℝ≥0):ℝ)*((Real.exp 1-1)*edgeMultiplicity S Finset.univ e/2) :=
        Finset.sum_le_sum (fun e _=>mul_le_mul_of_nonneg_left (degree_multiplier_exp S e) (by positivity))
      _ = (Real.exp 1-1)*(t:ℝ)/2*(∑ e : Edge V, edgeMultiplicity S Finset.univ e*(rate e:ℝ)) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro e _
        push_cast
        ring
      _ ≤ _ := by
        rw [degree_true_count]
        have hh : (∑ a∈S,degree (trueWeight rate) Finset.univ a)≤D*S.card := by
          calc
            _ ≤ ∑ _a∈S,D := Finset.sum_le_sum (fun a _=>hd a)
            _ = _ := by simp [mul_comm]
        have hp : 0≤(Real.exp 1-1)*(t:ℝ)/2 := by
          have he : 1≤Real.exp 1 := by linarith [Real.exp_one_gt_two]
          exact div_nonneg (mul_nonneg (sub_nonneg.mpr he) t.coe_nonneg) (by norm_num)
        linarith [mul_le_mul_of_nonneg_left hh hp]
  have hM' := hM.trans (Real.exp_le_exp.mpr hExp)
  have hh : μ.real {ω | z≤∑ e : Edge V,a e*(N e ω:ℝ)} ≤ Real.exp ((Real.exp 1-1)*(t:ℝ)*D*S.card/2)/Real.exp z :=
    (le_div_iff₀ (Real.exp_pos z)).mpr (by rw [mul_comm]; exact hM')
  rw [← Real.exp_sub] at hh
  have heq : Real.exp ((Real.exp 1-1)*(t:ℝ)*D*S.card/2-z)=
      Real.exp (-(t:ℝ)*b/2)* (Real.exp (-(t:ℝ)*L/2+(Real.exp 1-1)*(t:ℝ)*D/2))^S.card := by
    rw [← Real.exp_nat_mul,← Real.exp_add]
    dsimp [z]
    congr 1
    ring
  exact hμ.trans (hh.trans_eq heq)

omit [LinearOrder V] in
theorem excess_witness (w : V→V→ℝ) (L : ℝ) :
    ∃ S : Finset V,excess w L=(∑ a∈S,degree w Finset.univ a)-L*S.card := by
  classical
  let S := Finset.univ.filter (fun a=>L<degree w Finset.univ a)
  refine ⟨S,?_⟩
  unfold excess
  have h (a : V) : max (degree w Finset.univ a-L) 0 =
      if L<degree w Finset.univ a then degree w Finset.univ a-L else 0 := by
    split
    · exact max_eq_left (sub_nonneg.mpr (le_of_lt ‹L<degree w Finset.univ a›))
    · exact max_eq_right (sub_nonpos.mpr (le_of_not_gt ‹¬L<degree w Finset.univ a›))
  rw [Finset.sum_congr rfl (fun a _=>h a),← Finset.sum_filter]
  change (∑ a∈S,(degree w Finset.univ a-L))=_
  rw [Finset.sum_sub_distrib]
  simp [mul_comm]

omit [LinearOrder V] in
theorem total_subset_weights (q : ℝ) :
    (∑ S : Finset V,q^S.card)=(1+q)^Fintype.card V := by
  classical
  rw [← Finset.powerset_univ,Finset.sum_powerset_apply_card]
  simp only [Finset.card_univ,nsmul_eq_mul]
  rw [add_comm 1 q,add_pow]
  simp [mul_comm]

theorem excess_tail (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ) (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (D g : ℝ) (hg : 0<g) (hd : ∀ a,degree (trueWeight rate) Finset.univ a≤D)
    (r : ℕ) (hr : 0<r) (hn : 0<Fintype.card V) :
    μ.real {ω | g*(r:ℝ)/64 < excess (observedWeight N t ω) (trimThreshold (Fintype.card V) r t g D)} ≤
      Real.exp (-(t:ℝ)*g*r/256) := by
  classical
  haveI := hind.isProbabilityMeasure
  let L := trimThreshold (Fintype.card V) r t g D
  let b := g*(r:ℝ)/64
  let q := Real.exp (-(t:ℝ)*L/2+(Real.exp 1-1)*(t:ℝ)*D/2)
  let H (S : Finset V) := {ω | b < (∑ a∈S,degree (observedWeight N t ω) Finset.univ a)-L*S.card}
  have hsubset : {ω | b<excess (observedWeight N t ω) L}⊆⋃ S,H S := by
    intro ω hω
    obtain ⟨S,hS⟩ := excess_witness (observedWeight N t ω) L
    apply Set.mem_iUnion.mpr
    refine ⟨S,?_⟩
    change b < (∑ a∈S,degree (observedWeight N t ω) Finset.univ a)-L*S.card
    rwa [← hS]
  change μ.real {ω | b<excess (observedWeight N t ω) L}≤_
  calc
    _ ≤ μ.real (⋃ S,H S) := measureReal_mono hsubset
    _ ≤ ∑ S,μ.real (H S) := measureReal_iUnion_fintype_le H
    _ ≤ ∑ S : Finset V,Real.exp (-(t:ℝ)*b/2)*q^S.card :=
      Finset.sum_le_sum (fun S _=>fixed_degree_tail μ N rate t ht hind hN hlaw D L b hd S)
    _ = Real.exp (-(t:ℝ)*b/2)*(1+q)^Fintype.card V := by rw [← Finset.mul_sum,total_subset_weights]
    _ ≤ Real.exp (-(t:ℝ)*b/2)*Real.exp ((Fintype.card V:ℝ)*q) := by
      apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
      rw [Real.exp_nat_mul]
      exact pow_le_pow_left₀ (by positivity) (by simpa [add_comm] using Real.add_one_le_exp q) _
    _ ≤ Real.exp (-(t:ℝ)*b/2)*Real.exp ((t:ℝ)*g*r/256) := by
      apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) (Real.exp_pos _).le
      simpa only [q,L,neg_mul] using threshold_exponential (Fintype.card V:ℝ) (r:ℝ) (t:ℝ) g D (by exact_mod_cast hn) (by exact_mod_cast hr) (by exact_mod_cast ht) hg
    _ = _ := by rw [← Real.exp_add]; dsimp [b]; congr 1; ring

end AldousLi

#print axioms AldousLi.degree_multiplier_exp
#print axioms AldousLi.degree_weighted_count
#print axioms AldousLi.degree_true_count
#print axioms AldousLi.fixed_degree_tail
#print axioms AldousLi.excess_witness
#print axioms AldousLi.total_subset_weights
#print axioms AldousLi.excess_tail
