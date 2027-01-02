import CutUnionArithmetic
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open Finset
open scoped NNReal BigOperators
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

theorem fixed_cut_lower_tail (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ) (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (g : ℝ) (hg : 0≤g) (A : Finset V)
    (hcut : g/2*(A.card:ℝ)≤cut (trueWeight rate) A (complement A)) :
    μ.real {ω | cut (observedWeight N t ω) A (complement A)<g/4*(A.card:ℝ)} ≤
      Real.exp (-(t:ℝ)*g*A.card/16) := by
  classical
  haveI := hind.isProbabilityMeasure
  let B := complement A
  have hd : Disjoint A B := Finset.disjoint_sdiff
  let z := -Real.log 2*((t:ℝ)*g*A.card/4)
  let a (e : Edge V) := -Real.log 2*edgeMultiplicity A B e
  have hlog : 0<Real.log 2 := Real.log_pos (by norm_num)
  have hsubset : {ω | cut (observedWeight N t ω) A B<g/4*(A.card:ℝ)} ⊆
      {ω | z≤∑ e : Edge V,a e*(N e ω:ℝ)} := by
    intro ω hω
    have hh := mul_le_mul_of_nonneg_left (le_of_lt hω) (NNReal.coe_nonneg t)
    rw [observed_cut_count N t ω A B ht] at hh
    change z≤_
    dsimp [z,a]
    simp_rw [mul_assoc,← Finset.mul_sum]
    have h' := mul_le_mul_of_nonpos_left hh (by linarith : -Real.log 2≤0)
    linarith
  have hμ := measureReal_mono (μ:=μ) hsubset
  have hM := independent_poisson_markov μ N (fun e=>t*rate e) hind hN hlaw a z
  have hExp : (∑ e : Edge V,((t*rate e:ℝ≥0):ℝ)*(Real.exp (a e)-1)) =
      -(t:ℝ)*cut (trueWeight rate) A B/2 := by
    unfold trueWeight
    rw [cut_edgeLift,Finset.mul_sum,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro e _
    rcases edgeMultiplicity_cross hd e with hh|hh
    · simp [a,hh]
    · simp [a,hh,Real.exp_neg,Real.exp_log (by norm_num : (0:ℝ)<2)]
      ring
  rw [hExp] at hM
  have hM' : μ.real {ω | z≤∑ e : Edge V,a e*(N e ω:ℝ)} ≤ Real.exp (-(t:ℝ)*cut (trueWeight rate) A B/2)/Real.exp z :=
    (le_div_iff₀ (Real.exp_pos z)).mpr (by rw [mul_comm]; exact hM)
  rw [← Real.exp_sub] at hM'
  have hlog' : Real.log 2≤3/4 := by linarith [Real.log_two_lt_d9]
  have hbound : -(t:ℝ)*cut (trueWeight rate) A B/2-z≤-(t:ℝ)*g*A.card/16 := by
    dsimp [z,B] at *
    have htemp := mul_le_mul_of_nonneg_left hcut (NNReal.coe_nonneg t)
    nlinarith [mul_le_mul_of_nonneg_right hlog' (show 0≤(t:ℝ)*g*A.card by positivity)]
  exact hμ.trans (hM'.trans (Real.exp_le_exp.mpr hbound))

end AldousLi

#print axioms AldousLi.fixed_cut_lower_tail
