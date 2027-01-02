import UnorderedEdges
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open scoped NNReal BigOperators
open Finset
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

def observedWeight (N : Edge V→Ω→ℕ) (t : ℝ≥0) (ω : Ω) : V→V→ℝ :=
  edgeLift (fun e=>(N e ω:ℝ)/(t:ℝ))

def trueWeight (rate : Edge V→ℝ≥0) : V→V→ℝ :=
  edgeLift (fun e=>(rate e:ℝ))

omit [MeasurableSpace Ω] in
theorem observed_cut_count (N : Edge V→Ω→ℕ) (t : ℝ≥0) (ω : Ω)
    (A B : Finset V) (ht : 0<t) :
    (t:ℝ)*cut (observedWeight N t ω) A B =
      ∑ e : Edge V, edgeMultiplicity A B e*(N e ω:ℝ) := by
  unfold observedWeight
  rw [cut_edgeLift,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  have ht' : (t:ℝ)≠0 := by exact_mod_cast ht.ne'
  field_simp

theorem reverse_probability (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ)
    (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (s R : ℕ) (g : ℝ) (hg : 0≤g) (hRpos : 0<R)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (hn : ¬∃ W : Finset V,Fintype.card V-R+1≤W.card ∧ Expands (trueWeight rate) W (g/32)) :
    μ.real {ω | ∃ U : Finset V,Fintype.card V≤U.card+s ∧ GapAtLeast (observedWeight N t ω) U g} ≤
      Real.exp (-(t:ℝ)*g*R/16) := by
  classical
  haveI := hind.isProbabilityMeasure
  obtain ⟨A,ha,hcut,hfixed⟩ := reverse_deterministic_certificate (trueWeight rate)
    (edgeLift_nonneg _ (fun e=>NNReal.coe_nonneg _)) s R g hg hRpos hs hR hn
  let B := complement A
  have hd : Disjoint A B := Finset.disjoint_sdiff
  let z := (t:ℝ)*g*(A.card:ℝ)/8
  let a (e : Edge V) := Real.log 4*edgeMultiplicity A B e
  have hlog : 0<Real.log 4 := Real.log_pos (by norm_num)
  have hsubset : {ω | ∃ U : Finset V,Fintype.card V≤U.card+s ∧ GapAtLeast (observedWeight N t ω) U g} ⊆
      {ω | Real.log 4*z≤∑ e : Edge V,a e*(N e ω:ℝ)} := by
    intro ω hω
    have hw := hfixed (observedWeight N t ω)
      (edgeLift_nonneg _ (fun e=>by positivity)) (edgeLift_symm _) hω
    have hh := mul_le_mul_of_nonneg_left hw (NNReal.coe_nonneg t)
    change (t:ℝ)*(g*(A.card:ℝ)/8) ≤ (t:ℝ)*cut (observedWeight N t ω) A B at hh
    rw [observed_cut_count N t ω A B ht] at hh
    change Real.log 4*z≤_
    dsimp [a]
    simp_rw [mul_assoc,← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ hlog.le
    dsimp [z]
    convert hh using 1; ring
  have hμ := measureReal_mono (μ:=μ) hsubset
  have hM := independent_poisson_markov μ N (fun e=>t*rate e) hind hN hlaw a (Real.log 4*z)
  have hExp : (∑ e : Edge V,((t*rate e:ℝ≥0):ℝ)*(Real.exp (a e)-1)) =
      3*(t:ℝ)*cut (trueWeight rate) A B := by
    unfold trueWeight
    rw [cut_edgeLift,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro e _
    rcases edgeMultiplicity_cross hd e with he|he
    · simp [a,he]
    · simp [a,he,Real.exp_log (by norm_num : (0:ℝ)<4)]
      ring
  rw [hExp] at hM
  have hM' : μ.real {ω | Real.log 4*z≤∑ e : Edge V,a e*(N e ω:ℝ)} ≤ Real.exp (3*(t:ℝ)*cut (trueWeight rate) A B)/Real.exp (Real.log 4*z) :=
    (le_div_iff₀ (Real.exp_pos (Real.log 4*z))).mpr (by rw [mul_comm]; exact hM)
  rw [← Real.exp_sub] at hM'
  have hlog' : (5:ℝ)/4≤Real.log 4 := by
    rw [show (4:ℝ)=2*2 by norm_num,Real.log_mul (by norm_num) (by norm_num)]
    linarith [Real.log_two_gt_d9]
  have hz : 0≤z := by dsimp [z]; positivity
  have hmean : (t:ℝ)*cut (trueWeight rate) A B≤z/4 := by
    dsimp [z]
    nlinarith [mul_le_mul_of_nonneg_left hcut (NNReal.coe_nonneg t)]
  have hbound : 3*(t:ℝ)*cut (trueWeight rate) A B-Real.log 4*z≤ -z/2 := by
    nlinarith [mul_le_mul_of_nonneg_right hlog' hz]
  have hzR : (t:ℝ)*g*(R:ℝ)/8≤z := by
    dsimp [z]
    nlinarith [mul_le_mul_of_nonneg_left (show (R:ℝ)≤A.card by exact_mod_cast ha) (show 0≤(t:ℝ)*g by positivity)]
  exact hμ.trans (hM'.trans (Real.exp_le_exp.mpr (by linarith)))

end AldousLi

#print axioms AldousLi.observedWeight
#print axioms AldousLi.trueWeight
#print axioms AldousLi.observed_cut_count
#print axioms AldousLi.reverse_probability
