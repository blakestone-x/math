import FixedCutTail
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open Finset
open scoped NNReal BigOperators
variable {Ω V : Type*} [MeasurableSpace Ω] [Fintype V] [LinearOrder V]

theorem complement_involution (A : Finset V) : complement (complement A)=A := by
  ext a
  simp [complement]

theorem failed_large_cut (w : V→V→ℝ) (hsym : ∀ a b,w a b=w b a)
    (r : ℕ) (g : ℝ) (hn : ¬LargeCuts w r g) :
    ∃ A : Finset V, r≤A.card ∧ 2*A.card≤Fintype.card V ∧ cut w A (complement A)<g/4*(A.card:ℝ) := by
  unfold LargeCuts at hn
  push Not at hn
  obtain ⟨A,hA,hB,hcut⟩ := hn
  have hcard := card_complement A
  by_cases h : A.card≤(complement A).card
  · rw [min_eq_left (show (A.card:ℝ)≤(complement A).card by exact_mod_cast h)] at hcut
    exact ⟨A,hA,by omega,hcut⟩
  · have h' : (complement A).card≤A.card := by omega
    rw [min_eq_right (show ((complement A).card:ℝ)≤A.card by exact_mod_cast h')] at hcut
    refine ⟨complement A,hB,by omega,?_⟩
    rw [complement_involution,cut_swap w hsym]
    exact hcut

theorem subset_cut_series {V : Type*} [Fintype V] [DecidableEq V]
    (r : ℕ) (T : ℝ) (hr : 0<r) (hrn : 4*r≤Fintype.card V)
    (hT : 32*Real.log (Real.exp 1*(Fintype.card V:ℝ)/r)≤T) :
    (∑ A : Finset V, if r≤A.card then Real.exp (-T*A.card/16) else 0) ≤
      2*Real.exp (-T*r/32) := by
  classical
  rw [← Finset.powerset_univ,Finset.sum_powerset_apply_card (fun a : ℕ=>if r≤a then Real.exp (-T*a/16) else 0)]
  simp only [Finset.card_univ,nsmul_eq_mul,mul_ite,mul_zero]
  rw [← Finset.sum_filter]
  have he : (Finset.range (Fintype.card V+1)).filter (fun a=>r≤a)=Finset.Ico r (Fintype.card V+1) := by
    ext a
    simp [and_comm]
  rw [he]
  exact large_cut_series_bound (Fintype.card V) r hr hrn T hT

theorem large_cut_failure_probability (μ : Measure Ω) (N : Edge V→Ω→ℕ) (rate : Edge V→ℝ≥0)
    (t : ℝ≥0) (ht : 0<t) (hind : iIndepFun N μ)
    (hN : ∀ e,AEMeasurable (N e) μ) (hlaw : ∀ e,μ.map (N e)=poissonMeasure (t*rate e))
    (g : ℝ) (hg : 0<g) (r : ℕ) (hr : 0<r) (hrn : 4*r≤Fintype.card V)
    (hobs : 32*Real.log (Real.exp 1*(Fintype.card V:ℝ)/r)≤(t:ℝ)*g)
    (hgap : GapAtLeast (trueWeight rate) Finset.univ g) :
    μ.real {ω | ¬LargeCuts (observedWeight N t ω) r g}≤
      2*Real.exp (-(t:ℝ)*g*r/32) := by
  classical
  haveI := hind.isProbabilityMeasure
  let H (A : Finset V) := if r≤A.card ∧ 2*A.card≤Fintype.card V
    then {ω | cut (observedWeight N t ω) A (complement A)<g/4*(A.card:ℝ)} else ∅
  have hsubset : {ω | ¬LargeCuts (observedWeight N t ω) r g}⊆⋃ A,H A := by
    intro ω hω
    obtain ⟨A,hA,hsize,hcut⟩ := failed_large_cut (observedWeight N t ω) (edgeLift_symm _) r g hω
    exact Set.mem_iUnion.mpr ⟨A,by simp [H,hA,hsize,hcut]⟩
  have he := gap_expansion (trueWeight rate) (edgeLift_symm _) Finset.univ g hg.le hgap
  have hterm (A : Finset V) :
      μ.real (H A) ≤ (if r≤A.card then Real.exp (-(t:ℝ)*g*A.card/16) else 0) := by
    by_cases hA : r≤A.card ∧ 2*A.card≤Fintype.card V
    · have hcut := he A (Finset.subset_univ _) (hr.trans_le hA.1) (by simpa using hA.2)
      rw [← complement] at hcut
      simpa [H,hA,hA.1] using fixed_cut_lower_tail μ N rate t ht hind hN hlaw g hg.le A hcut
    · by_cases h : r≤A.card
      · have hs : ¬2*A.card≤Fintype.card V := fun hs=>hA ⟨h,hs⟩
        simp [H,h,hs]
        exact (Real.exp_pos _).le
      · simp [H,h]
  calc
    _ ≤ μ.real (⋃ A,H A) := measureReal_mono hsubset
    _ ≤ ∑ A,μ.real (H A) := measureReal_iUnion_fintype_le H
    _ ≤ ∑ A : Finset V,if r≤A.card then Real.exp (-(t:ℝ)*g*A.card/16) else 0 :=
      Finset.sum_le_sum (fun A _=>hterm A)
    _ ≤ _ := by
      simpa [neg_mul] using subset_cut_series r ((t:ℝ)*g) hr hrn hobs

end AldousLi

#print axioms AldousLi.complement_involution
#print axioms AldousLi.failed_large_cut
#print axioms AldousLi.subset_cut_series
#print axioms AldousLi.large_cut_failure_probability
