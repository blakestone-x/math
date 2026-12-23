import Mathlib
import RiisAllBiasFixedCountSharpnessFormal
noncomputable section
open Finset Classical Filter
open scoped BigOperators Topology
namespace RiisAllBiasFixedCount
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisRenewalMean RiisKernelIdentity
open RiisP16Normalization (posSet zeroSet posSet_properties zeroSet_properties)
set_option maxHeartbeats 3000000

def singletonGain (p : Real) (b : Nat) : Real := (1-p)^b-(1-p)^(2*b)

theorem max_gain_exists (p : Real) (hp : 0<p) (hq : p<1) : ∃ b : Nat, 0<b ∧ ∀ c, singletonGain p c≤singletonGain p b := by
  let q:=1-p
  have Hq0:0<q:=by dsimp [q];linarith
  have Hq1:q<1:=by dsimp [q];linarith
  have Hpositive:0<singletonGain p 1:=by
    unfold singletonGain
    change 0<q^1-q^(2*1)
    norm_num only [pow_one,mul_one]
    nlinarith [mul_pos Hq0 (sub_pos.mpr Hq1)]
  have HL : Tendsto (fun n:Nat=>q^n) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one Hq0.le Hq1
  have HE : ∀ᶠ n:Nat in atTop,q^n<singletonGain p 1 := HL.eventually (Iio_mem_nhds Hpositive)
  obtain ⟨N,HN⟩:=eventually_atTop.1 HE
  let L:=(range (N+2)).image (singletonGain p)
  have H1:singletonGain p 1∈L:=mem_image.mpr ⟨1,mem_range.mpr (by omega),rfl⟩
  have Hnon:L.Nonempty:=⟨_,H1⟩
  obtain ⟨b,hb,HB⟩:=mem_image.mp (max'_mem L Hnon)
  have Hbest:singletonGain p 1≤singletonGain p b:=by rw [HB];exact le_max' L _ H1
  have Hb : 0<b := by
    by_contra! hh
    have E : b=0 := by omega
    rw [E] at Hbest
    have H0 : singletonGain p 0=0:=by simp [singletonGain]
    rw [H0] at Hbest
    exact (not_le_of_gt Hpositive) Hbest
  refine ⟨b,Hb,?_⟩
  intro c
  by_cases H:c<N+2
  · rw [HB]
    exact le_max' L _ (mem_image.mpr ⟨c,mem_range.mpr H,rfl⟩)
  · have HC:=HN c (by omega)
    unfold singletonGain at *
    change q^c<q^1-q^(2*1) at HC
    have E:0≤q^(2*c):=pow_nonneg Hq0.le _
    change q^c-q^(2*c)≤q^b-q^(2*b)
    change q^1-q^(2*1)≤q^b-q^(2*b) at Hbest
    linarith

theorem all_false_of_zero_ones (w : Bits) (n : Nat) (H : ones w n=0) : ∀ i<n,w i=false := by
  intro i hi
  cases E:w i with
  | false=>rfl
  | true=>
    have Hpos : (oneSet w n).Nonempty:=⟨i,mem_filter.mpr ⟨mem_range.mpr hi,E⟩⟩
    have Hcard:=card_pos.mpr Hpos
    rw [←ones_card,H] at Hcard
    omega

theorem singleton_centered_shape (w : Bits) (n b : Nat) (ho : ones w n=1)
    (hb : ones w b=0) (Hborder : border w n b) (Hlen : n=2*b+1) :
    ∀ i<n,w i=centered b i := by
  have Hleft:=all_false_of_zero_ones w b hb
  have Hright (i:Nat) (hi : b < i) (hin : i < n) : w i=false := by
    have E:=Hborder.2 (i-(b+1)) (by omega)
    rw [show n-b+(i-(b+1))=i by omega,Hleft (i-(b+1)) (by omega)] at E
    exact E
  have Hcenter:w b=true:=by
    cases E:w b with
    | true=>rfl
    | false=>
      have Hnull : oneSet w n=∅:=by
        apply eq_empty_iff_forall_not_mem.mpr
        intro i hi
        obtain ⟨Hi,Hw⟩:=mem_filter.mp hi
        have hin:=mem_range.mp Hi
        rcases lt_trichotomy i b with h|h|h
        · rw [Hleft i h] at Hw;contradiction
        · subst i;rw [E] at Hw;contradiction
        · rw [Hright i h hin] at Hw;contradiction
      rw [ones_card,Hnull,card_empty] at ho
      omega
  intro i hi
  rcases lt_trichotomy i b with h|h|h
  · simp [centered,ne_of_lt h,Hleft i h]
  · subst i;simp [centered,Hcenter]
  · simp [centered,ne_of_gt h,Hright i h hi]

/-- Any word attaining the global singleton optimum is centered, and its
    radius maximizes the explicit scalar sequence. -/
theorem singleton_global_equality_shape (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho:ones w n=1) (Hmax : ∀ c,1+singletonGain p c≤coin p w n*mean (lawOf hp hq w n)) :
    ∃ b,0<b ∧ n=2*b+1 ∧ (∀ i<n,w i=centered b i) ∧ ∀ c,singletonGain p c≤singletonGain p b := by
  obtain ⟨b,hb,hb0,HB,Hborder⟩:=zero_cap w n
  have Hdisj:=zero_cap_disjoint w n b (by omega) hb0 hb Hborder
  have H1:=zero_sum_cap p hp hq w n b hb HB (by omega)
  have Hnil : posSet w n=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro d hd
    have E:=posSet_properties w n d hd
    have Hbb : border w n (n-d):=⟨by omega,by rw [show n-(n-d)=d by omega];exact E.2.2.1⟩
    have T:=proper_border_positive_strict w (show n-d<n by omega) Hbb E.2.2.2
    omega
  have Hnorm:=split_normalized p hp hq w n (by have:=ones_le w n;omega)
  rw [Hnil,sum_empty,add_zero] at Hnorm
  rw [ho,Nat.sub_self,pow_zero,one_mul] at H1
  have Hq0 : 0<1-p:=by linarith
  have Hq1 : 1-p<1:=by linarith
  have hbpos:0<b:=by
    by_contra! H
    have E:b=0:=by omega
    rw [E,pow_zero,sub_self,mul_zero] at H1
    have HE:=Hmax 1
    unfold singletonGain at HE
    norm_num only [pow_one,mul_one] at HE
    nlinarith [mul_pos Hq0 (sub_pos.mpr Hq1)]
  have Hlen:n=2*b+1:=by
    by_contra! H
    have EH:0<n-1-2*b:=by omega
    have HP:(1-p)^(n-1-b)<(1-p)^b:=by
      rw [show n-1-b=b+(n-1-2*b) by omega,pow_add]
      exact mul_lt_of_lt_one_right (pow_pos Hq0 _) (pow_lt_one₀ Hq0.le Hq1 (by omega))
    have HT:=mul_lt_mul_of_pos_right HP (sub_pos.mpr (pow_lt_one₀ Hq0.le Hq1 (by omega : b≠0)))
    have HE:=Hmax b
    unfold singletonGain at HE
    rw [show 2*b=b+b by omega,pow_add] at HE
    linarith
  refine ⟨b,hbpos,Hlen,singleton_centered_shape w n b ho hb0 (Hborder hbpos) Hlen,?_⟩
  intro c
  have HE:=Hmax c
  rw [show n-1-b=b by omega] at H1
  unfold singletonGain at HE ⊢
  rw [show 2*b=b+b by omega,pow_add]
  linarith

/-- There is an actual normalized expectation maximizer over all words with
    one distinguished symbol, attained by a centered word, for every bias. -/
theorem actual_singleton_maximum (p : Real) (hp : 0<p) (hq : p<1) : ∃ b,0<b ∧
    (∀ c,singletonGain p c≤singletonGain p b) ∧
    coin p (centered b) (2*b+1)*(∑' t:Nat,(t:Real)*full (lawOf hp hq (centered b) (2*b+1)) t)=1+singletonGain p b ∧
    ∀ w n,ones w n=1→coin p w n*(∑' t:Nat,(t:Real)*full (lawOf hp hq w n) t)≤1+singletonGain p b := by
  obtain ⟨b,hb,H⟩:=max_gain_exists p hp hq
  refine ⟨b,hb,H,?_,?_⟩
  · rw [mean_expectation _ (RiisRenewalMean.coin_pos hp hq _ _),centered_normalized_exact]
    unfold singletonGain
    ring
  · intro w n ho
    rw [mean_expectation _ (RiisRenewalMean.coin_pos hp hq _ _)]
    obtain ⟨c,_,HC⟩:=normalized_singleton_bound p hp hq w n ho
    have HE:=H c
    unfold singletonGain at HE ⊢
    linarith

end RiisAllBiasFixedCount
#print axioms RiisAllBiasFixedCount.max_gain_exists
#print axioms RiisAllBiasFixedCount.singleton_global_equality_shape
#print axioms RiisAllBiasFixedCount.actual_singleton_maximum
