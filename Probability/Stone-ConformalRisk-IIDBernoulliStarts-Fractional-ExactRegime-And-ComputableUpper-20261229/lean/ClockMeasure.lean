import ActualAttainment
import GeneralUpper
import Mathlib.MeasureTheory.Measure.Prod
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I Ω:Type*} [Fintype I] [DecidableEq I] [MeasurableSpace Ω]

theorem no_tie_prod (ν:Measure ℝ) [IsProbabilityMeasure ν] [NoAtoms ν]:
    ∀ᵐ q:ℝ×ℝ ∂ν.prod ν,q.1≠q.2:=by
  rw [ae_iff]
  have hm:MeasurableSet {q:ℝ×ℝ|q.1=q.2}:=measurableSet_eq_fun measurable_fst measurable_snd
  change (ν.prod ν) {q:ℝ×ℝ|¬q.1≠q.2}=0
  simp only [not_ne_iff]
  rw [Measure.prod_apply hm]
  have he (x:ℝ): (Prod.mk x ⁻¹' {q:ℝ×ℝ|q.1=q.2})={x}:=by ext y; simp [eq_comm]
  simp [he]

theorem atomless_pair_no_tie (μ:Measure Ω) (ν:Measure ℝ) [IsProbabilityMeasure ν] [NoAtoms ν]
    (a:Ω→I→ℝ) (hpair:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(a ω i,a ω j)) μ (ν.prod ν)):
    ∀ᵐ ω∂μ,Function.Injective (a ω):=by
  have htail (i j:I):∀ᵐ ω∂μ,i≠j→a ω i≠a ω j:=by
    by_cases hij:i=j
    · exact Filter.Eventually.of_forall (fun ω h=>False.elim (h hij))
    · have hh:∀ᵐ ω∂μ,(fun q:ℝ×ℝ=>q.1≠q.2) (a ω i,a ω j):=
        (hpair i j hij).quasiMeasurePreserving.ae (no_tie_prod ν)
      filter_upwards [hh] with ω h _
      exact h
  have hAll:∀ᵐ ω∂μ,∀ i j:I,i≠j→a ω i≠a ω j:=ae_all_iff.2 (fun i=>ae_all_iff.2 (htail i))
  filter_upwards [hAll] with ω h i j he
  by_contra hn
  exact h i j hn he

theorem exact_clock_law_attainment (μ:Measure Ω) [IsProbabilityMeasure μ]
    (νA νB:Measure ℝ) [IsProbabilityMeasure νA] [NoAtoms νA]
    [IsProbabilityMeasure νB] [NoAtoms νB]
    (p d:ℝ) (a b:Ω→I→ℝ) (hd:0<d) (hd1:d<1) (hN:3≤Fintype.card I)
    (ha:∀ ω i,0<a ω i) (hab:∀ ω i,a ω i<b ω i) (hb:∀ ω i,b ω i<1)
    (hsep:∀ᵐ ω∂μ,∀ i j,a ω i<b ω j)
    (hpairA:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(a ω i,a ω j)) μ (νA.prod νA))
    (hpairB:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(b ω i,b ω j)) μ (νB.prod νB)):
    (∫ ω,expected (I:=I) (bernoulli p) (fun f:I→Bool=>holdout
      (mask (sampleTwo d (a ω) (b ω) hd hd1 (ha ω) (hab ω) (hb ω)) (activeSet f)) univ d) ∂μ)=
      lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=by
  have hA:=atomless_pair_no_tie μ νA a hpairA
  have hB:=atomless_pair_no_tie μ νB b hpairB
  have he:(fun ω=>expected (I:=I) (bernoulli p) (fun f:I→Bool=>holdout
      (mask (sampleTwo d (a ω) (b ω) hd hd1 (ha ω) (hab ω) (hb ω)) (activeSet f)) univ d))
      =ᵐ[μ](fun _=>lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d):=by
    filter_upwards [hA,hB,hsep] with ω hAi hBi hsepi
    exact exact_two_layer_flag_expectation d p (a ω) (b ω) hd hd1 (ha ω) (hab ω) (hb ω) hsepi hAi hBi hN
  rw [integral_congr_ae he,integral_const]
  simp

end Conformal

#print axioms Conformal.no_tie_prod
#print axioms Conformal.atomless_pair_no_tie
#print axioms Conformal.exact_clock_law_attainment
