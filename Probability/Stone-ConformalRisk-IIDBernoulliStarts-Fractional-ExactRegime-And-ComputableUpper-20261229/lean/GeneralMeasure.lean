import ActualUpper
import Mathlib.MeasureTheory.Integral.Bochner.Basic
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I Ω:Type*} [DecidableEq I] [MeasurableSpace Ω]

theorem integral_pair_deficits (μ:Measure Ω) (L:Ω→I→LossPath) (s:Finset I) (d δ:ℝ)
    (hI:∀ T∈s.powersetCard 2,Integrable (fun ω=>deficit (L ω) T d) μ)
    (hE:∀ T∈s.powersetCard 2,∫ ω,deficit (L ω) T d ∂μ=δ):
    (∫ ω,pairDeficits (L ω) s d ∂μ)=((s.card.choose 2:ℕ):ℝ)*δ:=by
  unfold pairDeficits
  rw [integral_finset_sum _ hI,Finset.sum_congr rfl hE,Finset.sum_const,card_powersetCard,nsmul_eq_mul]

theorem general_expected_subset_deficit (μ:Measure Ω) [IsProbabilityMeasure μ]
    (L:Ω→I→LossPath) (s:Finset I) (d δ:ℝ) (hd:0<d) (hd1:d<1) (hK:3≤s.card)
    (hD:Integrable (fun ω=>deficit (L ω) s d) μ)
    (hI:∀ T∈s.powersetCard 2,Integrable (fun ω=>deficit (L ω) T d) μ)
    (hE:∀ T∈s.powersetCard 2,∫ ω,deficit (L ω) T d ∂μ=δ):
    (∫ ω,deficit (L ω) s d ∂μ)/(1-d)+((s.card.choose 2:ℕ):ℝ)*δ/(((s.card:ℝ)-2)*d)≥1:=by
  have hp:Integrable (fun ω=>pairDeficits (L ω) s d) μ:=by
    unfold pairDeficits
    exact integrable_finset_sum _ hI
  have hInt:Integrable (fun ω=>deficit (L ω) s d/(1-d)+pairDeficits (L ω) s d/(((s.card:ℝ)-2)*d)) μ:=
    (hD.div_const _).add (hp.div_const _)
  have hle:=integral_mono_ae (integrable_const (1:ℝ)) hInt
    (Filter.Eventually.of_forall (fun ω=>deterministic_subset_deficit (L ω) s d hd hd1 hK))
  rw [integral_const,integral_add (hD.div_const _) (hp.div_const _),integral_div,integral_div,
    integral_pair_deficits μ L s d δ hI hE] at hle
  simpa using hle

end Conformal

#print axioms Conformal.integral_pair_deficits
#print axioms Conformal.general_expected_subset_deficit
