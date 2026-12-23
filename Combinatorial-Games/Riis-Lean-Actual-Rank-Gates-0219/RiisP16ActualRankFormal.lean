import Mathlib
import RiisActualUniformKernelFormal
import RiisP16TailFormal
import RiisP16PruningFormal

/-! Actual equal-length Bernoulli rank comparison: connect the already
    fully checked source kernel estimates to the exact p16 pruning
    criteria. All probabilities and border statistics refer to genuine
    finite bit words, not arbitrary supplied arrays. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisActualRank
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisRenewalMean RiisActualUniformKernel RiisBorderCounts RiisProfile
set_option maxHeartbeats 2000000

def moment {n : Nat} (A : Law n) : Real := ∑ d∈range n,((n-d:Nat):Real)*h A d
def K {n : Nat} (A : Law n) : Real := moment A/mean A
def rank {n : Nat} (A : Law n) : Real := mean A+K A
def delta {n : Nat} (A B : Law n) (d : Nat) : Real := h B d-h A d
def S {n : Nat} (A B : Law n) : Real := ∑ d∈range n,|delta A B d|
def g {n : Nat} (A B : Law n) (j : Nat) : Real := G A B j/G A B 0
def F {n : Nat} (A B : Law n) : Real := score A B n n/G A B 0

theorem sum_delta {n : Nat} (A B : Law n) :
    ∑ d∈range n,delta A B d=mean B-mean A := by simp [delta,mean,sum_sub_distrib]

theorem sum_moment_delta {n : Nat} (A B : Law n) :
    ∑ d∈range n,((n-d:Nat):Real)*delta A B d=moment B-moment A := by
  simp [delta,moment,mul_sub,sum_sub_distrib]

theorem S_nonneg {n : Nat} (A B : Law n) : 0 ≤ S A B :=
  sum_nonneg (fun _ _=> abs_nonneg _)

theorem F_formula {n : Nat} (A B : Law n) (hn : 0 < n) (hA : 0 < A.prob) (hB : 0 < B.prob) :
    F A B=∑ d∈range n,delta A B d*g A B (n-d) := by
  unfold F g delta
  rw [source_score_identity A B hn hA hB,Finset.sum_div]
  apply sum_congr rfl
  intro d hd
  ring

theorem K_bounds {n : Nat} (A : Law n) (hm : 0 < mean A) (hh : ∀ d∈range n,0 ≤ h A d) :
    0 ≤ K A ∧ K A ≤ n := by
  unfold K
  constructor
  · exact div_nonneg (sum_nonneg (fun d hd=> mul_nonneg (by positivity) (hh d hd))) hm.le
  · apply (div_le_iff₀ hm).2
    unfold moment mean
    rw [mul_sum]
    apply sum_le_sum
    intro d hd
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.sub_le n d) (hh d hd)

theorem mean_mul_K {n : Nat} (A : Law n) (hm : 0 < mean A) : mean A*K A=moment A := by
  unfold K
  field_simp

theorem deltaK_bound {n : Nat} (A B : Law n) {u : Real}
    (hA : 0 < mean A) (hB : 0 < mean B) (hInv : 1/mean A ≤ u)
    (hhB : ∀ d∈range n,0 ≤ h B d) :
    |K B-K A| ≤(n:Real)*u*S A B := by
  have HB := K_bounds B hB hhB
  have HE : mean A*(K B-K A)=
      ∑ d∈range n,(((n-d:Nat):Real)-K B)*delta A B d := by
    have Hpoint (d : Nat) : (((n-d:Nat):Real)-K B)*delta A B d=
      ((n-d:Nat):Real)*delta A B d-K B*delta A B d := by ring
    simp_rw [Hpoint,Finset.sum_sub_distrib,← Finset.mul_sum]
    rw [sum_moment_delta,sum_delta,← mean_mul_K A hA,← mean_mul_K B hB]
    ring
  have HH : mean A*|K B-K A| ≤(n:Real)*S A B := by
    rw [← abs_of_pos hA,← abs_mul,HE]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    unfold S
    rw [mul_sum]
    apply sum_le_sum
    intro d hd
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
    have Hn : ((n-d:Nat):Real)≤ n := by exact_mod_cast Nat.sub_le n d
    have H0 : (0:Real)≤((n-d:Nat):Real) := by positivity
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  have H : |K B-K A| ≤((n:Real)*S A B)/mean A :=
    (le_div_iff₀ hA).2 (by linarith)
  exact H.trans (by
    have H' := mul_le_mul_of_nonneg_left hInv (show 0 ≤(n:Real)*S A B by exact mul_nonneg (by positivity) (S_nonneg A B))
    convert H' using 1 <;> ring)

theorem constant_error {n : Nat} (A B : Law n) {u : Real} (hn : 0 < n)
    (hA : 0 < A.prob) (hB : 0 < B.prob)
    (H : ∀ j, j ≤ n→|g A B j-1| ≤ 2*(n:Real)*u) :
    |F A B-(mean B-mean A)| ≤ 2*(n:Real)*u*S A B := by
  rw [F_formula A B hn hA hB,← sum_delta A B,← sum_sub_distrib]
  have HH (d : Nat) : delta A B d*g A B (n-d)-delta A B d=
      delta A B d*(g A B (n-d)-1) := by ring
  simp_rw [HH]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  unfold S
  rw [mul_sum]
  apply sum_le_sum
  intro d hd
  rw [abs_mul,mul_comm (|delta A B d|)]
  exact mul_le_mul_of_nonneg_right (H (n-d) (Nat.sub_le _ _)) (abs_nonneg _)

theorem affine_error {n : Nat} (A B : Law n) {u : Real} (hn : 0 < n)
    (hA : 0 < A.prob) (hB : 0 < B.prob)
    (H : ∀ j, j ≤ n→|g A B j-(1+(j:Real)/mean A)| ≤ 24*(n:Real)^2*u^2) :
    |F A B-((mean B-mean A)+(moment B-moment A)/mean A)| ≤ 24*(n:Real)^2*u^2*S A B := by
  have HE : (mean B-mean A)+(moment B-moment A)/mean A=
      ∑ d∈range n,delta A B d*(1+((n-d:Nat):Real)/mean A) := by
    rw [← sum_delta,← sum_moment_delta,sum_div,← sum_add_distrib]
    apply sum_congr rfl
    intro d hd
    ring
  rw [F_formula A B hn hA hB,HE,← sum_sub_distrib]
  have HH (d : Nat) : delta A B d*g A B (n-d)-delta A B d*(1+((n-d:Nat):Real)/mean A)=
      delta A B d*(g A B (n-d)-(1+((n-d:Nat):Real)/mean A)) := by ring
  simp_rw [HH]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  unfold S
  rw [mul_sum]
  apply sum_le_sum
  intro d hd
  rw [abs_mul,mul_comm (|delta A B d|)]
  exact mul_le_mul_of_nonneg_right (H (n-d) (Nat.sub_le _ _)) (abs_nonneg _)

namespace P16
open RiisP16Normalization

theorem coin_u (w : Bits) (n : Nat) : coin p w n=RiisP16Tail.u (n-ones w n) (ones w n) := by
  rw [coin_formula]
  rfl

theorem probability_bounds (w : Bits) (n : Nat) (ho : 2 ≤ ones w n) :
    coin p w n ≤ 1/256 ∧ (n:Real)*coin p w n ≤ 1/32 := by
  let o := ones w n
  let z := n-o
  have ho' : 2 ≤ o := ho
  have Hn : z+o=n := Nat.sub_add_cancel (ones_le w n)
  have hn : 2 ≤ n := by omega
  rw [coin_u]
  change RiisP16Tail.u z o ≤ 1/256 ∧ (n:Real)*RiisP16Tail.u z o ≤ 1/32
  constructor
  · exact (RiisP16Tail.u_monotone 0 2 z o (by omega) ho').trans (by norm_num [RiisP16Tail.u])
  · by_cases hn15 : 15 ≤ n
    · have H := RiisP16Tail.nu_monotone 13 2 z o (by omega) (by omega) ho'
      rw [Hn] at H
      exact H.trans (by norm_num [RiisP16Tail.u])
    · have H := RiisP16Tail.u_monotone (n-2) 2 z o (by omega) ho'
      refine (mul_le_mul_of_nonneg_left H (by positivity : 0 ≤(n:Real))).trans ?_
      interval_cases n <;> norm_num [RiisP16Tail.u]

theorem actual_uniform (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    0 < G A B 0 ∧ (∀ j, j ≤ n → |g A B j-1| ≤ 2*(n:Real)*A.prob) ∧
    (∀ j, j ≤ n → |g A B j-(1+(j:Real)/mean A)| ≤ 24*(n:Real)^2*A.prob^2) := by
  have hn : 0 < n := by have := ones_le a n;omega
  have hu := probability_bounds a n ho
  have hcoin : coin p a n=coin p b n := by rw [coin_formula,coin_formula,he]
  have H := RiisActualUniformKernel.actual_uniform_kernel hp hq a b n hn hcoin hu.1 hu.2
    (p16_normalized_mean_bound a n ho) (p16_normalized_mean_bound b n (he ▸ ho))
  exact H

theorem p16_affine_gate_actual (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    25*(n:Real)^2*A.prob^2*S A B < |rank B-rank A| →
      ((1/2 < W p n n a b ↔ rank A < rank B) ∧ (W p n n a b < 1/2 ↔ rank B < rank A)) := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  let u := A.prob
  change 25*(n:Real)^2*u^2*S A B < |rank B-rank A| → _
  intro hgate
  have hn : 0 < n := by have := ones_le a n;omega
  have hu : 0 < u := RiisRenewalMean.coin_pos hp hq a n
  have hv : 0 < B.prob := RiisRenewalMean.coin_pos hp hq b n
  have hA : 0 < mean A := (one_div_pos.mpr hu).trans_le (actual_mean_ge_inv hp hq a n hn)
  have hB : 0 < mean B := (one_div_pos.mpr hv).trans_le (actual_mean_ge_inv hp hq b n hn)
  have hinv : 1/mean A ≤ u := by
    apply (div_le_iff₀ hA).2
    rw [mul_comm]
    exact (div_le_iff₀ hu).1 (actual_mean_ge_inv hp hq a n hn)
  have H := actual_uniform a b n ho he
  have hh : ∀ d∈range n,0 ≤ h B d := fun d _=> actual_h_nonneg hp hq b n d
  have HK := K_bounds B hB hh
  have HKdelta := deltaK_bound A B hA hB hinv hh
  have HA := affine_error A B hn hu hv H.2.2
  have HmomA := mean_mul_K A hA
  have HmomB := mean_mul_K B hB
  rw [← HmomA,← HmomB] at HA
  have Hgap : RiisP16Pruning.rankGap (mean A) (mean B) (K A) (K B)=rank B-rank A := by
    unfold RiisP16Pruning.rankGap rank;ring
  have Hgate := RiisP16Pruning.affine_gate (mean A) (mean B) (K A) (K B)
    (F A B) n u (S A B) hA hinv HK.1 HK.2 (by positivity) hu.le (S_nonneg A B) HKdelta HA
    (by rw [Hgap];exact hgate)
  rw [Hgap] at Hgate
  have hG := H.1
  have Hscore := score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at Hscore
  have HFpos : 0 < F A B ↔ 1/2 < W p n n a b := by
    unfold F
    rw [Hscore,div_pos_iff_of_pos_right hG]
    constructor <;> intro H <;> linarith
  have HFneg : F A B < 0 ↔ W p n n a b < 1/2 := by
    unfold F
    rw [Hscore,div_lt_iff₀ hG,zero_mul]
    constructor <;> intro H <;> linarith
  exact ⟨HFpos.symm.trans (Hgate.1.trans sub_pos),HFneg.symm.trans (Hgate.2.trans sub_neg)⟩

end P16
end RiisActualRank
#print axioms RiisActualRank.P16.actual_uniform
#print axioms RiisActualRank.P16.p16_affine_gate_actual


namespace RiisActualRank
open RiisUnequal RiisRenewalMean RiisKernelIdentity RiisKernelReindex RiisActualUniformKernel
open RiisP16Normalization RiisProfile

theorem p16_constant_gate_actual (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    2*(n:Real)*A.prob*S A B < |mean B-mean A| →
      ((1/2 < W p n n a b ↔ mean A < mean B) ∧ (W p n n a b < 1/2 ↔ mean B < mean A)) := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  let u := A.prob
  change 2*(n:Real)*u*S A B < |mean B-mean A| → _
  intro hgate
  have hn : 0 < n := by have := ones_le a n;omega
  have hu : 0 < u := RiisRenewalMean.coin_pos hp hq a n
  have hv : 0 < B.prob := RiisRenewalMean.coin_pos hp hq b n
  have H := P16.actual_uniform a b n ho he
  have E := constant_error A B hn hu hv H.2.1
  have HS := RiisP16Pruning.sign_error E hgate
  have hG := H.1
  have Hscore := score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at Hscore
  have HFpos : 0 < F A B ↔ 1/2 < W p n n a b := by
    unfold F
    rw [Hscore,div_pos_iff_of_pos_right hG]
    constructor <;> intro H <;> linarith
  have HFneg : F A B < 0 ↔ W p n n a b < 1/2 := by
    unfold F
    rw [Hscore,div_lt_iff₀ hG,zero_mul]
    constructor <;> intro H <;> linarith
  exact ⟨HFpos.symm.trans (HS.1.trans sub_pos),HFneg.symm.trans (HS.2.trans sub_neg)⟩

def prefixMass (a : Nat→Real) (n : Nat) : Real := ∑ i∈range n,a i

/-- Finite Abel summation, including the last endpoint w(n). -/
theorem abel_prefix (a w : Nat→Real) (n : Nat) :
    (∑ i∈range n,a i*w i)=prefixMass a n*w n+
      ∑ i∈range n,prefixMass a (i+1)*(w i-w (i+1)) := by
  induction n with
  | zero => simp [prefixMass]
  | succ n ih =>
    rw [sum_range_succ,ih,sum_range_succ]
    have H : prefixMass a (n+1)=prefixMass a n+a n := by simp [prefixMass,sum_range_succ]
    rw [H]
    ring

theorem positive_prefix_weighted (a w : Nat→Real) (n : Nat)
    (hV : 0 < prefixMass a n) (hpre : ∀ i, i ≤ n → 0 ≤ prefixMass a i)
    (hwn : 0 < w n) (hmono : ∀ i, i < n→w (i+1)≤ w i) :
    0 <∑ i∈range n,a i*w i := by
  rw [abel_prefix]
  exact add_pos_of_pos_of_nonneg (mul_pos hV hwn) (sum_nonneg (fun i hi=>
    mul_nonneg (hpre (i+1) (by have := mem_range.mp hi; omega)) (sub_nonneg.mpr (hmono i (mem_range.mp hi)))))

theorem p16_positive_prefix_actual (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    mean A < mean B → (∀ i, i ≤ n→0 ≤ prefixMass (delta A B) i) →
    1/2 < W p n n a b := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  intro hv hpre
  have hn : 0 < n := by have := ones_le a n;omega
  have hu : 0 < A.prob := RiisRenewalMean.coin_pos hp hq a n
  have hvp : 0 < B.prob := RiisRenewalMean.coin_pos hp hq b n
  have H := P16.actual_uniform a b n ho he
  have hmono : Antitone A.mass := RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  have HV : 0 < prefixMass (delta A B) n := by unfold prefixMass;rw [sum_delta];exact sub_pos.mpr hv
  have Hsum := positive_prefix_weighted (delta A B) (fun d=> G A B (n-d)) n HV hpre
    (by simpa using H.1) (fun i hi=> G_mono_bounded A B hmono _ _ (by omega) (by omega))
  have Hscore := source_score_identity A B hn hu hvp
  change 0 < ∑ d∈range n,(h B d-h A d)*G A B (n-d) at Hsum
  rw [← Hscore] at Hsum
  have HH := score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at HH
  linarith

end RiisActualRank
#print axioms RiisActualRank.p16_constant_gate_actual
#print axioms RiisActualRank.p16_positive_prefix_actual

