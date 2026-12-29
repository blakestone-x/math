import GeneralIID
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I Ω A:Type*} [Fintype I] [DecidableEq I] [MeasurableSpace Ω] [MeasurableSpace A]

omit [Fintype I] in theorem general_pair_expected (μ:Measure Ω) (ν:Measure A) (Z:Ω→I→A) (P:A→LossPath)
    (i j:I) (hij:i≠j) (d:ℝ)
    (hpair:MeasurePreserving (fun ω=>(Z ω i,Z ω j)) μ (ν.prod ν))
    (hker:Integrable (fun q:A×A=>pairDelta (P q.1) (P q.2) d) (ν.prod ν)):
    (∫ ω,deficit (P∘Z ω) {i,j} d ∂μ)=∫ q:A×A,pairDelta (P q.1) (P q.2) d ∂(ν.prod ν):=by
  have hf:(fun ω=>deficit (P∘Z ω) {i,j} d)=
    (fun q:A×A=>pairDelta (P q.1) (P q.2) d)∘(fun ω=>(Z ω i,Z ω j)):=by
    funext ω
    rw [pair_deficit_eq _ i j hij]
    rfl
  have hm:AEStronglyMeasurable (fun q:A×A=>pairDelta (P q.1) (P q.2) d)
    (Measure.map (fun ω=>(Z ω i,Z ω j)) μ):=by rw [hpair.map_eq]; exact hker.aestronglyMeasurable
  have he:=integral_map hpair.measurable.aemeasurable hm
  rw [hpair.map_eq] at he
  rw [hf]
  exact he.symm

omit [Fintype I] in theorem general_holdout_deficit (μ:Measure Ω) [IsProbabilityMeasure μ] (L:Ω→I→LossPath)
    (s:Finset I) (d:ℝ) (hD:Integrable (fun ω=>deficit (L ω) s d) μ):
    (∫ ω,holdout (L ω) s d ∂μ)=1+d-(∫ ω,deficit (L ω) s d ∂μ):=by
  have he:(fun ω=>holdout (L ω) s d)=(fun ω=>1+d-deficit (L ω) s d):=by funext ω; unfold deficit; ring
  rw [he,integral_sub (integrable_const _) hD,integral_const]
  simp

noncomputable def generalTotal (μ:Measure Ω) (Z:Ω→I→A) (P:A→LossPath) (p d:ℝ):ℝ:=
  expected (I:=I) (bernoulli p) (fun f:I→Bool=>∫ ω,holdout (mask (P∘Z ω) (activeSet f)) univ d ∂μ)

omit [Fintype I] in theorem general_conditional_count_upper (μ:Measure Ω) [IsProbabilityMeasure μ] (ν:Measure A)
    (Z:Ω→I→A) (P:A→LossPath) (hstart:∀ a,(P a).loss 0=1)
    (hpair:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(Z ω i,Z ω j)) μ (ν.prod ν))
    (d:ℝ) (hd:0<d) (hd1:d<1)
    (hker:Integrable (fun q:A×A=>pairDelta (P q.1) (P q.2) d) (ν.prod ν))
    (hD:∀ s:Finset I,Integrable (fun ω=>deficit (P∘Z ω) s d) μ)
    (s:Finset I):
    (∫ ω,holdout (P∘Z ω) s d ∂μ)≤
      countCap (∫ q:A×A,pairDelta (P q.1) (P q.2) d ∂(ν.prod ν)) d s.card:=by
  let δ:=∫ q:A×A,pairDelta (P q.1) (P q.2) d ∂(ν.prod ν)
  by_cases h0:s.card=0
  · rw [card_eq_zero.mp h0]
    simp [holdout,countCap]
  · by_cases h1:s.card=1
    · obtain ⟨i,he⟩:=card_eq_one.mp h1
      rw [h1,he]
      norm_num [countCap]
      have hfun:(fun ω=>holdout (P∘Z ω) {i} d)=(fun _=>1):=by
        funext ω
        exact active_single_holdout (P∘Z ω) d hd.le i (hstart (Z ω i))
      rw [hfun,integral_const]
      simp
    · by_cases h2:s.card=2
      · obtain ⟨i,j,hij,he⟩:=card_eq_two.mp h2
        rw [h2,he]
        norm_num [countCap]
        rw [general_holdout_deficit μ (fun ω=>P∘Z ω) _ d (hD _),
          general_pair_expected μ ν Z P i j hij d (hpair i j hij) hker]
      · have hK:3≤s.card:=by omega
        have hPos:0<1-d:=by linarith
        have hK':0<(s.card:ℝ)-2:=by exact sub_pos.mpr (by exact_mod_cast (show 2<s.card by omega))
        have hh:=general_iid_subset_deficit μ ν Z P s d hd hd1 hK hpair hker (hD s)
        change (∫ ω,deficit (P∘Z ω) s d ∂μ)/(1-d)+(s.card.choose 2:ℝ)*δ/(((s.card:ℝ)-2)*d)≥1 at hh
        have hh':1-(s.card.choose 2:ℝ)*δ/(((s.card:ℝ)-2)*d)≤(∫ ω,deficit (P∘Z ω) s d ∂μ)/(1-d):=by linarith
        have hh1:=(le_div_iff₀ hPos).1 hh'
        have he:(1-(s.card.choose 2:ℝ)*δ/(((s.card:ℝ)-2)*d))*(1-d)=
            (1-d)-((1-d)/d)*((s.card.choose 2:ℝ)/((s.card:ℝ)-2))*δ:=by
          field_simp [hd.ne',hK'.ne']
        rw [he] at hh1
        rw [general_holdout_deficit μ (fun ω=>P∘Z ω) s d (hD s),countCap,if_neg h0,if_neg h1,if_neg h2]
        change 1+d-(∫ ω,deficit (P∘Z ω) s d ∂μ)≤2*d+((1-d)/d)*((s.card.choose 2:ℝ)/((s.card:ℝ)-2))*δ
        linarith

theorem general_iid_low_upper (μ:Measure Ω) [IsProbabilityMeasure μ] (ν:Measure A)
    (Z:Ω→I→A) (P:A→LossPath) (hstart:∀ a,(P a).loss 0=1)
    (hpair:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(Z ω i,Z ω j)) μ (ν.prod ν))
    (p d:ℝ) (hp:0≤p) (hp1:p≤1) (hd:0<d) (hd1:d<1) (hN:3≤Fintype.card I)
    (hker:Integrable (fun q:A×A=>pairDelta (P q.1) (P q.2) d) (ν.prod ν))
    (hD:∀ s:Finset I,Integrable (fun ω=>deficit (P∘Z ω) s d) μ)
    (hcond:binWeight (Fintype.card I) p 2≥(1-d)/d*
      (∑ K∈Finset.Icc 3 (Fintype.card I),binWeight (Fintype.card I) p K*(K.choose 2:ℝ)/(K-2:ℝ))):
    generalTotal μ Z P p d≤lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=by
  unfold generalTotal
  let δ:=∫ q:A×A,pairDelta (P q.1) (P q.2) d ∂(ν.prod ν)
  have hdδ:0≤δ:=integral_nonneg (fun q=>pairDelta_nonneg (P q.1) (P q.2) d hd.le)
  have hB:∀ b:Bool,0≤bernoulli p b:=by intro b; cases b <;> simp [bernoulli,hp,hp1]
  have h:=expected_mono (bernoulli p) hB
    (fun f:I→Bool=>∫ ω,holdout (mask (P∘Z ω) (activeSet f)) univ d ∂μ)
    (fun f:I→Bool=>countCap δ d (activeSet f).card)
    (fun f=>by simp_rw [mask_holdout]; exact general_conditional_count_upper μ ν Z P hstart hpair d hd hd1 hker hD (activeSet f))
  rw [count_expectation] at h
  exact h.trans (count_cap_sum_upper _ hN p d δ hd hd1 hdδ hcond)

end Conformal

#print axioms Conformal.general_pair_expected
#print axioms Conformal.general_holdout_deficit
#print axioms Conformal.general_conditional_count_upper
#print axioms Conformal.general_iid_low_upper
