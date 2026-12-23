import Mathlib
import RiisP16ActualRankFormal
import RiisKernelShiftFormal
open Finset Classical
noncomputable section
namespace RiisUniversalPositiveKernel
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisKernelShift RiisRenewalMonotonic RiisRenewalMean RiisActualRank RiisActualUniformKernel
open RiisP16Normalization
set_option maxHeartbeats 2000000

theorem firstHit_prepend_opposite (w : Bits) (n i : Nat) (hn : 0<n) (b : Bool) (hb : b≠w 0) (s : Bits)
    (H : firstHit w n i s) : firstHit w n (i+1) (RiisUnequal.cons b s) := by
  refine ⟨?_,?_⟩
  · intro j hj
    have E:=H.1 j hj
    simpa [Nat.add_assoc,Nat.add_comm 1 j,Nat.add_left_comm,RiisUnequal.cons] using E
  · intro k hk Hk
    cases k with
    | zero =>
      apply hb
      simpa [RiisUnequal.cons] using Hk 0 hn
    | succ k =>
      apply H.2 k (by omega)
      intro j hj
      have E:=Hk j hj
      simpa [Nat.add_assoc,Nat.add_comm 1 j,Nat.add_left_comm,RiisUnequal.cons] using E

theorem mass_positive {p : Real} (hp : 0<p) (hq : p<1) (w : Bits) (n i : Nat) (hn : 0<n) :
    0 < mass p w n i := by
  induction i with
  | zero => rw [mass_first];exact RiisRenewalMean.coin_pos hp hq w n
  | succ i ih =>
    unfold mass at ih ⊢
    rw [show i+1+n=i+n+1 by omega,pr]
    have H0 := (pr_bound hp.le hq.le (i+n) (fun s=>firstHit w n (i+1) (RiisUnequal.cons false s))).1
    have H1 := (pr_bound hp.le hq.le (i+n) (fun s=>firstHit w n (i+1) (RiisUnequal.cons true s))).1
    cases hw:w 0 with
    | false =>
      have E:=pr_mono hp.le hq.le (i+n) (firstHit w n i)
        (fun s=>firstHit w n (i+1) (RiisUnequal.cons true s))
        (fun s H=>firstHit_prepend_opposite w n i hn true (by rw [hw];decide) s H)
      have E':=mul_pos hp (ih.trans_le E)
      exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr hq.le) H0) E'
    | true =>
      have E:=pr_mono hp.le hq.le (i+n) (firstHit w n i)
        (fun s=>firstHit w n (i+1) (RiisUnequal.cons false s))
        (fun s H=>firstHit_prepend_opposite w n i hn false (by rw [hw];decide) s H)
      have E':=mul_pos (sub_pos.mpr hq) (ih.trans_le E)
      exact add_pos_of_pos_of_nonneg E' (mul_nonneg hp.le H1)

theorem G_positive {p : Real} (hp : 0<p) (hq : p<1) (a b : Bits) (n j : Nat) (hn : 0<n) (hj : j≤n) :
    0<G (lawOf hp hq a n) (lawOf hp hq b n) j := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have Hpi : 0<pi A B (n+n) := by
    rw [←Nat.add_zero (n+n),pi_lag]
    simp only [RiisRenewalMonotonic.conv,zero_add,range_one,sum_singleton,tsub_zero]
    exact mul_pos (mass_positive hp hq a n 0 hn) (mass_positive hp hq b n 0 hn)
  have Hf : 0<full A (n+n-j) := by
    rw [show n+n-j=n+(n-j) by omega,full_shift]
    exact mass_positive hp hq a n (n-j) hn
  let f:=fun t=>pi A B t*(full A (t-j)+full A (t-j+1))
  have Hfpos : 0<f (n+n) := mul_pos Hpi (add_pos_of_pos_of_nonneg Hf (full_nonneg A _))
  have Hfn : ∀ t,0≤f t := fun t=>mul_nonneg (pi_nonneg A B t) (add_nonneg (full_nonneg A _) (full_nonneg A _))
  have HS : Summable f:=G_summable A B j
  exact Hfpos.trans_le (HS.le_tsum (n+n) (fun t _=>Hfn t))

theorem positive_prefix_any (a b : Bits) (n : Nat) (hn : 0<n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    mean A < mean B → (∀ i,i≤n→0≤prefixMass (delta A B) i) → 1/2 < W p n n a b := by
  dsimp only
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  intro Hm Hpre
  have hu : 0<A.prob:=RiisRenewalMean.coin_pos hp hq a n
  have hv : 0<B.prob:=RiisRenewalMean.coin_pos hp hq b n
  have Hg:=G_positive hp hq a b n 0 hn (by omega)
  have Hmono : Antitone A.mass:=mass_antitone hp.le hq.le a n
  have HV : 0<prefixMass (delta A B) n := by unfold prefixMass;rw [sum_delta];exact sub_pos.mpr Hm
  have Hsum:=positive_prefix_weighted (delta A B) (fun d=>G A B (n-d)) n HV Hpre
    (by simpa using Hg) (fun i hi=>G_mono_bounded A B Hmono _ _ (by omega) (by omega))
  have Hscore:=source_score_identity A B hn hu hv
  change 0<∑ d∈range n,(h B d-h A d)*G A B (n-d) at Hsum
  rw [←Hscore] at Hsum
  have E:=score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at E
  linarith

end RiisUniversalPositiveKernel
#print axioms RiisUniversalPositiveKernel.mass_positive
#print axioms RiisUniversalPositiveKernel.G_positive
#print axioms RiisUniversalPositiveKernel.positive_prefix_any

