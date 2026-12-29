import Count
namespace Conformal
open Finset
open scoped BigOperators
variable {I A:Type*} [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]

noncomputable def expectedHoldout (μ:A→ℝ) (P:A→LossPath) (s:Finset I) (d:ℝ):ℝ:=
  expected μ (fun x:I→A=>holdout (P∘x) s d)
noncomputable def totalIID (μ:A→ℝ) (P:A→LossPath) (p d:ℝ):ℝ:=
  expected (I:=I) (bernoulli p) (fun f:I→Bool=>
    expected μ (fun x:I→A=>holdout (mask (P∘x) (activeSet f)) univ d))

omit [DecidableEq A] in theorem expected_holdout_deficit (μ:A→ℝ) (hμ:∑ a,μ a=1) (P:A→LossPath) (s:Finset I) (d:ℝ):
    expectedHoldout μ P s d=1+d-Δ μ P s d:=by
  unfold expectedHoldout Δ expected deficit
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  rw [←Finset.sum_mul,normalized_weight μ hμ,one_mul]
  ring

theorem pairDelta_nonneg (P Q:LossPath) (d:ℝ) (hd:0≤d):0≤pairDelta P Q d:=by
  let L (i:Bool):LossPath:=if i then Q else P
  have h:=deficit_nonneg L ({false,true}:Finset Bool) d hd
  rw [pair_deficit_eq L false true (by decide)] at h
  exact h

omit [DecidableEq A] in theorem Δpair_nonneg (μ:A→ℝ) (hn:∀ a,0≤μ a) (P:A→LossPath) (d:ℝ) (hd:0≤d):0≤Δpair μ P d:=by
  unfold Δpair pairExpected
  apply sum_nonneg
  intro a ha
  apply sum_nonneg
  intro b hb
  exact mul_nonneg (mul_nonneg (hn a) (hn b)) (pairDelta_nonneg (P a) (P b) d hd)

noncomputable def countCap (δ d:ℝ) (K:ℕ):ℝ:=
  if K=0 then 0 else if K=1 then 1 else if K=2 then 1+d-δ
  else 2*d+((1-d)/d)*((K.choose 2:ℝ)/(K-2:ℝ))*δ

theorem conditional_count_upper (μ:A→ℝ) (hμ:∑ a,μ a=1) (hn:∀ a,0≤μ a)
    (P:A→LossPath) (hstart:∀ a,(P a).loss 0=1)
    (s:Finset I) (d:ℝ) (hd:0<d) (hd1:d<1):
    expectedHoldout μ P s d≤countCap (Δpair μ P d) d s.card:=by
  by_cases h0:s.card=0
  · have he:=Finset.card_eq_zero.mp h0
    rw [he]
    simp [expectedHoldout,holdout,expected,countCap]
  · by_cases h1:s.card=1
    · obtain ⟨i,he⟩:=Finset.card_eq_one.mp h1
      rw [h1]
      norm_num [countCap]
      have hfun:(fun x:I→A=>holdout (P∘x) s d)=(fun _=>1):=by
        funext x
        rw [he,active_single_holdout (P∘x) d hd.le i (hstart (x i))]
      unfold expectedHoldout
      rw [hfun,expected_const μ hμ]
    · by_cases h2:s.card=2
      · obtain ⟨i,j,hij,he⟩:=Finset.card_eq_two.mp h2
        rw [h2]
        norm_num [countCap]
        rw [expected_holdout_deficit μ hμ,he,iid_pair_deficit μ hμ P i j hij]
      · have hK:3≤s.card:=by omega
        have hK':0<(s.card:ℝ)-2:=by exact sub_pos.mpr (by exact_mod_cast (show 2<s.card by omega))
        have hpos:0<1-d:=by linarith
        have hh:=iid_expected_subset_deficit μ hμ hn P s d hd hd1 hK
        have hh':(1-(s.card.choose 2:ℝ)*Δpair μ P d/(((s.card:ℝ)-2)*d))≤Δ μ P s d/(1-d):=by linarith
        have hh1:=(le_div_iff₀ hpos).1 hh'
        rw [expected_holdout_deficit μ hμ,countCap,if_neg h0,if_neg h1,if_neg h2]
        have he:(1-(s.card.choose 2:ℝ)*Δpair μ P d/(((s.card:ℝ)-2)*d))*(1-d)=
          (1-d)-((1-d)/d)*((s.card.choose 2:ℝ)/((s.card:ℝ)-2))*Δpair μ P d:=by
          field_simp [hd.ne',hK'.ne']
        rw [he] at hh1
        linarith

theorem count_expectation (p:ℝ) (f:ℕ→ℝ):
    expected (I:=I) (bernoulli p) (fun x:I→Bool=>f (activeSet x).card)=
      ∑ K∈range (Fintype.card I+1),binWeight (Fintype.card I) p K*f K:=by
  classical
  unfold expected
  have hm:∀ x∈(univ:Finset (I→Bool)),(activeSet x).card∈range (Fintype.card I+1):=by
    intro x hx
    exact mem_range.mpr (Nat.lt_succ_of_le (card_le_univ _))
  rw [←Finset.sum_fiberwise_of_maps_to hm (fun x=>weight (bernoulli p) x*f (activeSet x).card)]
  apply sum_congr rfl
  intro K hK
  have he:(∑ x∈univ.filter (fun x:I→Bool=>(activeSet x).card=K),
      weight (bernoulli p) x*f (activeSet x).card)=
      (∑ x∈univ.filter (fun x:I→Bool=>(activeSet x).card=K),weight (bernoulli p) x)*f K:=by
    rw [sum_mul]
    apply sum_congr rfl
    intro x hx
    rw [(mem_filter.mp hx).2]
  rw [he,binomial_active_count]

theorem count_cap_sum_upper (N:ℕ) (hN:3≤N) (p d δ:ℝ) (_hd:0<d) (_hd1:d<1) (hδ:0≤δ)
    (hcond:binWeight N p 2≥(1-d)/d*(∑ K∈Finset.Icc 3 N,binWeight N p K*(K.choose 2:ℝ)/(K-2:ℝ))):
    (∑ K∈range (N+1),binWeight N p K*countCap δ d K)≤lowValue N (binWeight N p) d:=by
  let f (K:ℕ):ℝ:=binWeight N p K*countCap δ d K
  change (∑ K∈range (N+1),f K)≤_
  rw [←Finset.sum_range_add_sum_Ico f (m:=3) (by omega)]
  have he:Finset.Ico 3 (N+1)=Finset.Icc 3 N:=by ext K; simp
  rw [he]
  have hsmall:(∑ K∈range 3,f K)=binWeight N p 1+binWeight N p 2*(1+d-δ):=by
    rw [show 3=2+1 by decide,Finset.sum_range_succ,show 2=1+1 by decide,Finset.sum_range_succ]
    simp [f,countCap]
  rw [hsmall]
  have hlarge:(∑ K∈Finset.Icc 3 N,f K)=2*d*(∑ K∈Finset.Icc 3 N,binWeight N p K)+
      δ*((1-d)/d*(∑ K∈Finset.Icc 3 N,binWeight N p K*(K.choose 2:ℝ)/(K-2:ℝ))):=by
    rw [mul_sum,mul_sum,mul_sum,←sum_add_distrib]
    apply sum_congr rfl
    intro K hK
    have hk:3≤K:=(Finset.mem_Icc.mp hK).1
    have hk0:K≠0:=by omega
    have hk1:K≠1:=by omega
    have hk2:K≠2:=by omega
    unfold f countCap
    simp only [if_neg hk0,if_neg hk1,if_neg hk2]
    ring
  rw [hlarge]
  unfold lowValue
  have hh:=mul_le_mul_of_nonneg_left hcond hδ
  nlinarith

theorem actual_iid_low_upper (μ:A→ℝ) (hμ:∑ a,μ a=1) (hn:∀ a,0≤μ a)
    (P:A→LossPath) (hstart:∀ a,(P a).loss 0=1) (p d:ℝ)
    (hp:0≤p) (hp1:p≤1) (hd:0<d) (hd1:d<1) (hN:3≤Fintype.card I)
    (hcond:binWeight (Fintype.card I) p 2≥(1-d)/d*
      (∑ K∈Finset.Icc 3 (Fintype.card I),binWeight (Fintype.card I) p K*(K.choose 2:ℝ)/(K-2:ℝ))):
    totalIID (I:=I) μ P p d≤lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=by
  unfold totalIID
  have hB:∀ b:Bool,0≤bernoulli p b:=by intro b; cases b <;> simp [bernoulli,hp,hp1]
  have h:=expected_mono (bernoulli p) hB
    (fun f:I→Bool=>expected μ (fun x:I→A=>holdout (mask (P∘x) (activeSet f)) univ d))
    (fun f:I→Bool=>countCap (Δpair μ P d) d (activeSet f).card)
    (fun f=>by simp_rw [mask_holdout]; exact conditional_count_upper μ hμ hn P hstart (activeSet f) d hd hd1)
  rw [count_expectation] at h
  exact h.trans (count_cap_sum_upper _ hN p d _ hd hd1 (Δpair_nonneg μ hn P d hd.le) hcond)

end Conformal

#print axioms Conformal.expected_holdout_deficit
#print axioms Conformal.pairDelta_nonneg
#print axioms Conformal.Δpair_nonneg
#print axioms Conformal.conditional_count_upper
#print axioms Conformal.count_expectation
#print axioms Conformal.count_cap_sum_upper
#print axioms Conformal.actual_iid_low_upper
