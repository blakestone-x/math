import Mathlib
import RiisAllBiasFixedCountMaxFormal
noncomputable section
open Finset Classical Filter
open scoped BigOperators Topology
namespace RiisAllBiasFixedCount
open RiisUnequal RiisProfile RiisRenewalMean RiisKernelIdentity
set_option maxHeartbeats 3000000

/-- Direct sharpened mean cap in the p=1/16 equal-length Q2 model.
This is only a waiting-mean theorem, not a race-order or Q2 theorem. -/
theorem p16_high_count_mean_cap (w : Bits) (n : Nat) (ho:2≤ones w n) :
    coin RiisP16Normalization.p w n*mean (lawOf RiisP16Normalization.hp RiisP16Normalization.hq w n)≤(16:Real)/15 := by
  have H:=normalized_fixed_count_upper RiisP16Normalization.p RiisP16Normalization.hp RiisP16Normalization.hq w n ho
  apply H.trans
  have E:=RiisP16Normalization.geo_le RiisP16Normalization.p RiisP16Normalization.hp.le RiisP16Normalization.hq (ones w n)
  norm_num [RiisP16Normalization.p] at E ⊢
  exact E

theorem singleton_universal_cap (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat) (ho:ones w n=1) :
    coin p w n*mean (lawOf hp hq w n)≤(5:Real)/4 := by
  obtain ⟨b,_,H⟩:=normalized_singleton_bound p hp hq w n ho
  rw [show 2*b=b+b by omega,pow_add] at H
  nlinarith [sq_nonneg ((1-p)^b-1/2)]

def actualNormalized (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat) : Real :=
    coin p w n*(∑' t:Nat,(t:Real)*full (lawOf hp hq w n) t)

theorem actualNormalized_eq_mean (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat) :
    actualNormalized p hp hq w n=coin p w n*mean (lawOf hp hq w n) := by
  unfold actualNormalized
  rw [mean_expectation _ (RiisRenewalMean.coin_pos hp hq w n)]

theorem pure_words_limit (p : Real) (hp : 0<p) (hq : p<1) :
    Tendsto (fun n:Nat=>actualNormalized p hp hq (fun _=>true) n) atTop (𝓝 (1/(1-p))) := by
  have E (n : Nat) : actualNormalized p hp hq (fun _=>true) n=(1-p^n)/(1-p) := by
    rw [actualNormalized_eq_mean,normalized_pure_power p hp hq _ _ (ones_prefix_all_true _ _ (by simp))]
    apply (eq_div_iff (sub_ne_zero.mpr hq.ne')).2
    have H:=geom_sum_mul_neg p n
    linarith
  simp_rw [E]
  have H:=tendsto_pow_atTop_nhds_zero_of_lt_one hp.le hq
  have Hc : Tendsto (fun _ : Nat=>(1:Real)) atTop (𝓝 1) := tendsto_const_nhds
  simpa using (Hc.sub H).div_const (1-p)

/-- The exact supremum of actual normalized first-hit means over all binary
    words containing at least one distinguished symbol, for every bias. -/
theorem actual_positive_supremum (p : Real) (hp : 0<p) (hq : p<1) : ∃ b,0<b ∧
    (∀ c,singletonGain p c≤singletonGain p b) ∧
    IsLUB {x:Real | ∃ w n,0<ones w n ∧ x=actualNormalized p hp hq w n}
      (max (1/(1-p)) (1+singletonGain p b)) := by
  obtain ⟨b,hb,HB,Hatt,Hsingle⟩:=actual_singleton_maximum p hp hq
  refine ⟨b,hb,HB,?_,?_⟩
  · intro x hx
    obtain ⟨w,n,ho,rfl⟩:=hx
    by_cases H:ones w n=1
    · exact (Hsingle w n H).trans (le_max_right _ _)
    · have E:=actual_expectation_fixed_count_upper p hp hq w n (by omega)
      change actualNormalized p hp hq w n≤_ at E
      exact E.trans ((RiisP16Normalization.geo_le p hp.le hq (ones w n)).trans (le_max_left _ _))
  · intro y hy
    apply max_le
    · by_contra! H
      have HL:=pure_words_limit p hp hq
      have HE:∀ᶠ n:Nat in atTop,y<actualNormalized p hp hq (fun _=>true) n:=HL.eventually (Ioi_mem_nhds H)
      obtain ⟨N,HN⟩:=eventually_atTop.1 HE
      have Hpos:0<ones (fun _=>true) (N+1):=by rw [ones_prefix_all_true _ _ (by simp)];omega
      have HM:actualNormalized p hp hq (fun _=>true) (N+1)∈{x:Real | ∃ w n,0<ones w n ∧ x=actualNormalized p hp hq w n}:=⟨_,_,Hpos,rfl⟩
      exact (not_lt_of_ge (hy HM)) (HN _ (by omega))
    · have Hc:ones (centered b) (2*b+1)=1:=by simp [centered_ones,show b<2*b+1 by omega]
      have HM:1+singletonGain p b∈{x:Real | ∃ w n,0<ones w n ∧ x=actualNormalized p hp hq w n}:=⟨_,_,by omega,Hatt.symm⟩
      exact hy HM

end RiisAllBiasFixedCount
#print axioms RiisAllBiasFixedCount.p16_high_count_mean_cap
#print axioms RiisAllBiasFixedCount.actual_positive_supremum
