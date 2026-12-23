import Mathlib
import RiisKernelReindexFormal
import RiisKernelErrorFormal
import RiisKernelShiftFormal
/-! Exact source opponent-kernel increment inequality. The entire
    quantitative bound is derived from previously checked renewal
    identities and variation estimates, not assumed. -/
noncomputable section
open Finset Filter
open scoped BigOperators
set_option maxHeartbeats 2000000
namespace RiisSourceIncrement
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisRenewalMean RiisKernelError RiisKernelShift

theorem tail_two_step (f : Nat→Real) (i : Nat) :
    tail f i-tail f (i+2)=f (i+1)+f (i+2) := by
  have H : cdf f (i+2)=cdf f i+f (i+1)+f (i+2) := by
    unfold cdf
    rw [show i+2+1=i+1+1+1 by omega,sum_range_succ,sum_range_succ]
  unfold tail
  rw [H]
  ring

theorem error_two_step {n : Nat} (A : Law n) (hm : 0 < mean A) (i : Nat) :
    mean A*(A.mass i-A.mass (i+2)) =
      full A (i+1)+full A (i+2)+mean A*(error A i-error A (i+2)) := by
  have H := tail_two_step (full A) i
  have Hr (j : Nat) : mean A*error A j=mean A*A.mass j-tail (full A) j := by
    unfold error
    rw [mul_sub]
    congr 1
    field_simp
  simp only [mul_sub,Hr]
  linarith

theorem Q_full_first {n : Nat} (A B : Law n) (hn : 0 < n) (c : Nat) :
    Q A B (fun i=> full A (i+1)) c=Q A B A.mass (c+(n-1)) := by
  have H (i : Nat) : full A (i+1)=delayed A.mass (n-1) i := by
    rw [← full_delay A i (n-1) (by omega),show n-(n-1)=1 by omega]
  simp_rw [H]
  exact Q_delay A B A.mass A.normalized.summable c (n-1)

theorem Q_full_second {n : Nat} (A B : Law n) (hn : 0 < n) (c : Nat)
    (hc0 : 0 < c) (hc : c ≤ n+n) :
    Q A B (fun i=> full A (i+2)) c=Q A B A.mass ((c-1)+(n-1)) := by
  by_cases Hn : 2 ≤ n
  · have H (i : Nat) : full A (i+2)=delayed A.mass (n-2) i := by
      rw [← full_delay A i (n-2) (by omega),show n-(n-2)=2 by omega]
    simp_rw [H]
    rw [Q_delay A B A.mass A.normalized.summable c (n-2),show c+(n-2)=c-1+(n-1) by omega]
  · have he : n=1 := by omega
    have H (i : Nat) : full A (i+2)=A.mass (i+1) := by rw [show i+2=n+(i+1) by omega,full_shift]
    simp_rw [H]
    rw [Q_shift A B A.mass A.normalized.summable c 1 (by omega) hc,show n-1=0 by omega,Nat.add_zero]

theorem mean_G_diff {n : Nat} (A B : Law n) (hp : 0 < A.prob) (hm : 0 < mean A)
    (b : Nat) (hb0 : 0 < b) (hb : b ≤ n) :
    let c := b+n
    mean A*(G A B b-G A B (b-1)) =
      Q A B A.mass (c+(n-1))+Q A B A.mass ((c-1)+(n-1))+
        mean A*(Q A B (error A) c-Q A B (error A) (c-2)) := by
  dsimp only
  rw [G_diff A B b hb0 hb,← Q_mul]
  simp_rw [error_two_step A hm]
  have HS1 := shifted_full_summable A 1
  have HS2 := shifted_full_summable A 2
  have HSe := error_summable A hp
  have HSe2 := (summable_nat_add_iff 2).2 HSe
  rw [Q_add A B _ _ (HS1.add HS2) ((HSe.sub HSe2).mul_left _),
    Q_add A B _ _ HS1 HS2,Q_mul,Q_sub A B _ _ HSe HSe2,
    Q_full_first A B (by omega),Q_full_second A B (by omega) _ (by omega) (by omega),
    Q_shift A B (error A) HSe (b+n) 2 (by omega) (by omega)]

theorem source_increment_bound {n : Nat} (A B : Law n) (hp : 0 < A.prob) (hq : 0 < B.prob)
    (hm : 0 < mean A) (hA : Antitone A.mass) (hB : Antitone B.mass)
    (hh : ∀ d∈range n,0 ≤ h A d) (b : Nat) (hb0 : 0 < b) (hb : b ≤ n) :
    |mean A*(G A B b-G A B (b-1))-G A B b| ≤
      (2*((n-1:Nat):Real)+4*(A.prob*mean A)*deficit A)*A.prob*B.prob := by
  let c := b+n
  have Hdiff := mean_G_diff A B hp hm b hb0 hb
  change mean A*(G A B b-G A B (b-1))=
    Q A B A.mass (c+(n-1))+Q A B A.mass ((c-1)+(n-1))+
      mean A*(Q A B (error A) c-Q A B (error A) (c-2)) at Hdiff
  rw [Hdiff,G_parts A B b hb0 hb]
  change |Q A B A.mass (c+(n-1))+Q A B A.mass ((c-1)+(n-1))+
    mean A*(Q A B (error A) c-Q A B (error A) (c-2))-
    (Q A B A.mass c+Q A B A.mass (c-1))| ≤_
  have HE : Q A B A.mass (c+(n-1))+Q A B A.mass ((c-1)+(n-1))+
      mean A*(Q A B (error A) c-Q A B (error A) (c-2))-
      (Q A B A.mass c+Q A B A.mass (c-1)) =
    (Q A B A.mass (c+(n-1))-Q A B A.mass c)+
    (Q A B A.mass ((c-1)+(n-1))-Q A B A.mass (c-1))+
    mean A*(Q A B (error A) c-Q A B (error A) (c-2)) := by ring
  rw [HE]
  have Hmass : (∑' i,|A.mass i|)=1 := by simp_rw [abs_of_nonneg (A.mass_nonneg _)];exact A.normalized.tsum_eq
  have H1 := Q_shift_bound A B hA hB A.mass A.normalized.summable c (n-1)
  rw [Hmass,mul_one] at H1
  have H2 := Q_shift_bound A B hA hB A.mass A.normalized.summable (c-1) (n-1)
  rw [Hmass,mul_one] at H2
  have H3 := Q_shift_bound A B hA hB (error A) (error_summable A hp) (c-2) 2
  rw [show c-2+2=c by dsimp [c];omega] at H3
  have H4 := mul_le_mul_of_nonneg_left (error_abs_sum_bound A hp hm hA hh)
    (show 0 ≤(2:Real)*A.prob*B.prob by positivity)
  have H5 : mean A*|Q A B (error A) c-Q A B (error A) (c-2)| ≤
      4*(A.prob*mean A)*deficit A*A.prob*B.prob := by
    have HH := mul_le_mul_of_nonneg_left (H3.trans H4) hm.le
    convert HH using 1 <;> ring
  have H6 := (abs_add (Q A B A.mass (c+(n-1))-Q A B A.mass c)
      (Q A B A.mass ((c-1)+(n-1))-Q A B A.mass (c-1))).trans (add_le_add H1 H2)
  refine (abs_add _ _).trans ?_
  rw [abs_mul,abs_of_pos hm]
  linarith

theorem actual_source_increment_bound {p : Real} (hp : 0 < p) (hq : p < 1)
    (a b : Bits) (n k : Nat) (hk0 : 0 < k) (hk : k ≤ n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    |mean A*(G A B k-G A B (k-1))-G A B k| ≤
      (2*((n-1:Nat):Real)+4*(A.prob*mean A)*deficit A)*A.prob*B.prob := by
  dsimp only
  apply source_increment_bound
  · exact coin_pos hp hq a n
  · exact coin_pos hp hq b n
  · exact (one_div_pos.mpr (coin_pos hp hq a n)).trans_le (actual_mean_ge_inv hp hq a n (by omega))
  · exact RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  · exact RiisRenewalMonotonic.mass_antitone hp.le hq.le b n
  · intro d hd;exact actual_h_nonneg hp hq a n d
  · exact hk0
  · exact hk

end RiisSourceIncrement
#print axioms RiisSourceIncrement.actual_source_increment_bound

