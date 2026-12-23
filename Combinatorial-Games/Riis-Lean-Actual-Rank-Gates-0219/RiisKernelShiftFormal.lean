import Mathlib
import RiisKernelReindexFormal
import RiisKernelErrorFormal
/-! Reindexed exact shift identities for the source opponent-kernel increment.
    This avoids manipulating truncated natural subtractions informally. -/
noncomputable section
open Finset Filter
open scoped BigOperators
set_option maxHeartbeats 2000000
namespace RiisKernelShift
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisRenewalMean RiisKernelError

theorem weighted_summable (f g : Nat→Real) (hf : Summable f) (hg : ∀ i,|g i| ≤ 1) :
    Summable (fun i=> f i*g i) := by
  apply Summable.of_norm_bounded (fun i=> |f i|) hf.abs
  intro i
  rw [Real.norm_eq_abs,abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (hg i)

theorem weighted_difference_bound (f g : Nat→Real) (hf : Summable f) (c : Real)
    (hc : 0 ≤ c) (hg : ∀ i,|g i| ≤ c) :
    |∑' i,f i*g i| ≤ c*∑' i,|f i| := by
  have HS : Summable (fun i=> f i*g i) := by
    apply Summable.of_norm_bounded (fun i=> |f i| *c) (hf.abs.mul_right c)
    intro i
    rw [Real.norm_eq_abs,abs_mul]
    exact mul_le_mul_of_nonneg_left (hg i) (abs_nonneg _)
  calc
    _ ≤ ∑' i,|f i*g i| := by
      have Hnorm : Summable (fun i => ‖f i*g i‖) := by simpa [Real.norm_eq_abs,abs_mul] using HS.abs
      have H := norm_tsum_le_tsum_norm Hnorm
      simp only [Real.norm_eq_abs] at H
      exact H
    _ ≤ ∑' i,|f i| *c := HS.abs.tsum_le_tsum (fun i=> by rw [abs_mul];exact mul_le_mul_of_nonneg_left (hg i) (abs_nonneg _)) (hf.abs.mul_right c)
    _ = _ := by rw [tsum_mul_right,mul_comm]

def Q {m n : Nat} (A : Law m) (B : Law n) (f : Nat→Real) (c : Nat) : Real :=
  ∑' i,f i*pi A B (i+c)

theorem Q_summable {m n : Nat} (A : Law m) (B : Law n) (f : Nat→Real) (hf : Summable f) (c : Nat) :
    Summable (fun i=> f i*pi A B (i+c)) :=
  weighted_summable f _ hf (fun i=> by rw [abs_of_nonneg (pi_nonneg A B _)];exact pi_le_one A B _)

theorem Q_add {m n : Nat} (A : Law m) (B : Law n) (f g : Nat→Real)
    (hf : Summable f) (hg : Summable g) (c : Nat) :
    Q A B (fun i=> f i+g i) c=Q A B f c+Q A B g c := by
  unfold Q
  simp_rw [add_mul]
  exact Summable.tsum_add (Q_summable A B f hf c) (Q_summable A B g hg c)

theorem Q_sub {m n : Nat} (A : Law m) (B : Law n) (f g : Nat→Real)
    (hf : Summable f) (hg : Summable g) (c : Nat) :
    Q A B (fun i=> f i-g i) c=Q A B f c-Q A B g c := by
  unfold Q
  simp_rw [sub_mul]
  exact Summable.tsum_sub (Q_summable A B f hf c) (Q_summable A B g hg c)

theorem Q_mul {m n : Nat} (A : Law m) (B : Law n) (f : Nat→Real) (a : Real) (c : Nat) :
    Q A B (fun i=> a*f i) c=a*Q A B f c := by
  unfold Q
  simp_rw [mul_assoc,tsum_mul_left]

theorem Q_delay {m n : Nat} (A : Law m) (B : Law n) (f : Nat→Real) (hf : Summable f) (c d : Nat) :
    Q A B (delayed f d) c=Q A B f (c+d) := by
  unfold Q
  rw [← (Q_summable A B (delayed f d) (delayed_summable hf d) c).sum_add_tsum_nat_add d,
    sum_eq_zero (fun i hi=> by rw [delayed,if_neg (not_le.mpr (mem_range.mp hi)),zero_mul]),zero_add]
  apply tsum_congr
  intro i
  rw [delayed_shift,show i+d+c=i+(c+d) by omega]

theorem Q_shift {m n : Nat} (A : Law m) (B : Law n) (f : Nat→Real) (hf : Summable f)
    (c d : Nat) (hd : d ≤ c) (hc : c ≤ m+n) :
    Q A B (fun i=> f (i+d)) c=Q A B f (c-d) := by
  unfold Q
  rw [← (Q_summable A B f hf (c-d)).sum_add_tsum_nat_add d,
    sum_eq_zero (fun i hi=> by rw [pi_zero A B (i+(c-d)) (by have := mem_range.mp hi; omega),mul_zero]),zero_add]
  apply tsum_congr
  intro i
  rw [show i+d+(c-d)=i+c by omega]

theorem pi_distance {m n : Nat} (A : Law m) (B : Law n)
    (hA : Antitone A.mass) (hB : Antitone B.mass) (t k : Nat) :
    |pi A B (t+k)-pi A B t| ≤(k:Real)*A.prob*B.prob := by
  induction k with
  | zero => simp
  | succ k ih =>
    have HE : pi A B (t+(k+1))-pi A B t=
      (pi A B (t+k+1)-pi A B (t+k))+(pi A B (t+k)-pi A B t) := by rw [Nat.add_assoc]; ring
    rw [HE]
    exact (abs_add _ _).trans (by push_cast;linarith [pi_lipschitz A B hA hB (t+k),ih])

theorem Q_shift_bound {m n : Nat} (A : Law m) (B : Law n)
    (hA : Antitone A.mass) (hB : Antitone B.mass)
    (f : Nat→Real) (hf : Summable f) (c k : Nat) :
    |Q A B f (c+k)-Q A B f c| ≤((k:Real)*A.prob*B.prob)*(∑' i,|f i|) := by
  unfold Q
  rw [← (Q_summable A B f hf (c+k)).tsum_sub (Q_summable A B f hf c)]
  simp_rw [← mul_sub]
  have H0 : 0 ≤ (k:Real)*A.prob*B.prob := by
    rw [← A.initial,← B.initial]
    exact mul_nonneg (mul_nonneg (Nat.cast_nonneg k) (A.mass_nonneg 0)) (B.mass_nonneg 0)
  exact weighted_difference_bound f _ hf _ H0 (fun i=> by
    rw [show i+(c+k)=i+c+k by omega];exact pi_distance A B hA hB (i+c) k)

theorem G_summable {n : Nat} (A B : Law n) (b : Nat) :
    Summable (fun t=> pi A B t*(full A (t-b)+full A (t-b+1))) := by
  simp_rw [mul_add]
  exact (pi_weighted_summable A B _ (fun t=> by
      rw [abs_of_nonneg (full_nonneg A _)];exact full_le_one A _)).add
    (pi_weighted_summable A B _ (fun t=> by
      rw [abs_of_nonneg (full_nonneg A _)];exact full_le_one A _))

theorem G_reindex {n : Nat} (A B : Law n) (b c : Nat) (hc : c ≤ n+n)
    (hb : b+n ≤ c) :
    G A B b=Q A B (fun i=> A.mass (i+(c-b-n))+A.mass (i+(c-b-n)+1)) c := by
  unfold G Q
  rw [← (G_summable A B b).sum_add_tsum_nat_add c,
    sum_eq_zero (fun i hi=> by rw [pi_zero A B i (by have := mem_range.mp hi; omega),zero_mul]),zero_add]
  apply tsum_congr
  intro i
  rw [show i+c-b=n+(i+(c-b-n)) by omega,full_shift,
    show n+(i+(c-b-n))+1=n+(i+(c-b-n)+1) by omega,full_shift,mul_comm]

theorem G_parts {n : Nat} (A B : Law n) (b : Nat) (hb0 : 0 < b) (hb : b ≤ n) :
    G A B b=Q A B A.mass (b+n)+Q A B A.mass (b+n-1) := by
  rw [G_reindex A B b (b+n) (by omega) (by omega)]
  simp only [show b+n-b-n=0 by omega,Nat.add_zero]
  rw [Q_add A B _ _ A.normalized.summable ((summable_nat_add_iff 1).2 A.normalized.summable),
    Q_shift A B A.mass A.normalized.summable _ 1 (by omega) (by omega)]

theorem G_diff {n : Nat} (A B : Law n) (b : Nat) (hb0 : 0 < b) (hb : b ≤ n) :
    G A B b-G A B (b-1)=Q A B (fun i=> A.mass i-A.mass (i+2)) (b+n) := by
  rw [G_reindex A B b (b+n) (by omega) (by omega),
      G_reindex A B (b-1) (b+n) (by omega) (by omega)]
  simp only [show b+n-b-n=0 by omega,show b+n-(b-1)-n=1 by omega,Nat.add_zero]
  have Hf1 := (summable_nat_add_iff 1).2 A.normalized.summable
  have Hf2 := (summable_nat_add_iff 2).2 A.normalized.summable
  rw [← Q_sub A B _ _ (A.normalized.summable.add Hf1) (Hf1.add Hf2)]
  congr
  funext i
  rw [show i+1+1=i+2 by omega]
  ring

end RiisKernelShift
#print axioms RiisKernelShift.G_parts
#print axioms RiisKernelShift.G_diff
#print axioms RiisKernelShift.Q_shift_bound

