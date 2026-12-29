import ActualUpper
import Attainment
namespace Conformal
open Set Finset
open scoped BigOperators
variable {I:Type*} [Fintype I] [DecidableEq I]

def baseCap (d:ℝ) (K:ℕ):ℝ:=if K=0 then 0 else if K=1 then 1 else if K=2 then 1+d else 2*d

omit [Fintype I] in theorem two_layer_all_counts (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (hs:∀ i j,a i<b j) (hA:Function.Injective a) (hB:Function.Injective b) (s:Finset I):
    holdout (sampleTwo d a b hd hd1 ha hab hb) s d=baseCap d s.card:=by
  by_cases h0:s.card=0
  · rw [card_eq_zero.mp h0]
    simp [holdout,baseCap]
  · by_cases h1:s.card=1
    · obtain ⟨i,he⟩:=card_eq_one.mp h1
      rw [h1,he]
      norm_num [baseCap]
      exact active_single_holdout _ d hd.le i (two_before_first d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) 0 (ha i))
    · by_cases h2:s.card=2
      · obtain ⟨i,j,hij,he⟩:=card_eq_two.mp h2
        rw [h2,he]
        norm_num [baseCap]
        exact two_layer_pair d a b hd hd1 ha hab hb i j hij (fun h=>hij (hA h)) (hs i j) (hs j i)
      · have hK:3≤s.card:=by omega
        rw [baseCap,if_neg h0,if_neg h1,if_neg h2]
        exact two_layer_many d a b hd hd1 ha hab hb s hK (fun i _ j _=>hs i j) hB.injOn

theorem base_count_sum (N:ℕ) (hN:3≤N) (p d:ℝ):
    (∑ K∈range (N+1),binWeight N p K*baseCap d K)=lowValue N (binWeight N p) d:=by
  let f (K:ℕ):ℝ:=binWeight N p K*baseCap d K
  change (∑ K∈range (N+1),f K)=_
  rw [←Finset.sum_range_add_sum_Ico f (m:=3) (by omega)]
  have he:Finset.Ico 3 (N+1)=Finset.Icc 3 N:=by ext K; simp
  rw [he]
  have hsmall:(∑ K∈range 3,f K)=binWeight N p 1+binWeight N p 2*(1+d):=by
    rw [show 3=2+1 by decide,Finset.sum_range_succ,show 2=1+1 by decide,Finset.sum_range_succ]
    simp [f,baseCap]
  have hlarge:(∑ K∈Finset.Icc 3 N,f K)=2*d*(∑ K∈Finset.Icc 3 N,binWeight N p K):=by
    rw [mul_sum]
    apply sum_congr rfl
    intro K hK
    have hk:3≤K:=(Finset.mem_Icc.mp hK).1
    unfold f baseCap
    rw [if_neg (by omega : K≠0),if_neg (by omega : K≠1),if_neg (by omega : K≠2)]
    ring
  rw [hsmall,hlarge]
  unfold lowValue
  ring

-- Conditional on any realized set of distinct, separated clocks, the
-- Bernoulli-start expectation is exactly the claimed sharp value.
theorem exact_two_layer_flag_expectation (d p:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (hs:∀ i j,a i<b j) (hA:Function.Injective a) (hB:Function.Injective b)
    (hN:3≤Fintype.card I):
    expected (I:=I) (bernoulli p) (fun f:I→Bool=>holdout
      (mask (sampleTwo d a b hd hd1 ha hab hb) (activeSet f)) univ d)=
      lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=by
  simp_rw [mask_holdout,two_layer_all_counts d a b hd hd1 ha hab hb hs hA hB]
  rw [count_expectation,base_count_sum _ hN]

end Conformal

#print axioms Conformal.two_layer_all_counts
#print axioms Conformal.base_count_sum
#print axioms Conformal.exact_two_layer_flag_expectation
