import Mathlib
import RiisUnequalFormal
/-! First-hit monotonicity for actual finite Bernoulli words, and convolution
    Lipschitz bound used by Riis's source opponent-kernel increment estimate. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisRenewalMonotonic
open RiisUnequal

theorem pr_mono {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (m : Nat) (a b : Event)
    (h : ∀ s, a s→b s) : pr p m a ≤ pr p m b := by
  induction m generalizing a b with
  | zero =>
    unfold pr
    split_ifs with ha hb
    · exact le_rfl
    · exact False.elim (hb (h _ ha))
    · norm_num
    · norm_num
  | succ m ih =>
    rw [pr,pr]
    exact add_le_add (mul_le_mul_of_nonneg_left (ih _ _ (fun s => h (RiisUnequal.cons false s))) (sub_nonneg.mpr hq))
      (mul_le_mul_of_nonneg_left (ih _ _ (fun s => h (RiisUnequal.cons true s))) hp)

theorem firstHit_cons_shift (w : Bits) (n i : Nat) (b : Bool) (s : Bits) :
    firstHit w n (i+1) (RiisUnequal.cons b s) → firstHit w n i s := by
  rintro ⟨hi,hbefore⟩
  constructor
  · intro j hj
    have H := hi j hj
    simpa [Nat.add_assoc,Nat.add_comm 1 j,Nat.add_left_comm,RiisUnequal.cons] using H
  · intro j hj hjhit
    apply hbefore (j+1) (by omega)
    intro k hk
    have H := hjhit k hk
    simpa [Nat.add_assoc,Nat.add_comm 1 k,Nat.add_left_comm,RiisUnequal.cons] using H

theorem mass_antitone_step {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (w : Bits) (n i : Nat) :
    mass p w n (i+1)≤ mass p w n i := by
  unfold mass
  rw [show i+1+n=i+n+1 by omega,pr]
  have H0 := pr_mono hp hq (i+n) (fun s=> firstHit w n (i+1) (RiisUnequal.cons false s))
      (firstHit w n i) (firstHit_cons_shift w n i false)
  have H1 := pr_mono hp hq (i+n) (fun s=> firstHit w n (i+1) (RiisUnequal.cons true s))
      (firstHit w n i) (firstHit_cons_shift w n i true)
  linarith [mul_le_mul_of_nonneg_left H0 (sub_nonneg.mpr hq),mul_le_mul_of_nonneg_left H1 hp]

theorem mass_antitone {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (w : Bits) (n : Nat) :
    Antitone (mass p w n) := antitone_nat_of_succ_le (mass_antitone_step hp hq w n)

theorem mass_le_coin {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (w : Bits) (n i : Nat) :
    mass p w n i ≤ coin p w n := by
  rw [← mass_first]
  exact mass_antitone hp hq w n (Nat.zero_le i)

def conv (f g : Nat→Real) (t : Nat) : Real := ∑ i∈range (t+1), f i*g (t-i)

theorem conv_diff (f g : Nat→Real) (t : Nat) :
    conv f g (t+1)-conv f g t =
      f 0*g (t+1) - ∑ i∈range (t+1), (f i-f (i+1))*g (t-i) := by
  unfold conv
  rw [sum_range_succ',show t+1-0=t+1 by omega]
  have H (i : Nat) : t+1-(i+1)=t-i := by omega
  simp_rw [H,sub_mul,sum_sub_distrib]
  ring

theorem decreasing_sum_diff (f : Nat→Real) (t : Nat) :
    ∑ i∈range (t+1), (f i-f (i+1))=f 0-f (t+1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [show t+1+1=t+1+1 by rfl,sum_range_succ,ih]
    ring

theorem conv_lipschitz (f g : Nat→Real) (hf0 : ∀ i, 0 ≤ f i) (hg0 : ∀ i, 0 ≤ g i)
    (hf : Antitone f) (hg : Antitone g) (t : Nat) :
    |conv f g (t+1)-conv f g t| ≤ f 0*g 0 := by
  rw [conv_diff]
  have h0 : 0 ≤ f 0*g (t+1) := mul_nonneg (hf0 0) (hg0 _)
  have h1 : f 0*g (t+1)≤ f 0*g 0 := mul_le_mul_of_nonneg_left (hg (Nat.zero_le _)) (hf0 0)
  have hS0 : 0 ≤∑ i∈range (t+1),(f i-f (i+1))*g (t-i) := by
    apply sum_nonneg
    intro i hi
    exact mul_nonneg (sub_nonneg.mpr (hf (by omega))) (hg0 _)
  have hS1 : (∑ i∈range (t+1),(f i-f (i+1))*g (t-i))≤ f 0*g 0 := by
    calc
      _ ≤ ∑ i∈range (t+1),(f i-f (i+1))*g 0 := by
        apply sum_le_sum
        intro i hi
        exact mul_le_mul_of_nonneg_left (hg (Nat.zero_le _)) (sub_nonneg.mpr (hf (by omega)))
      _ = (f 0-f (t+1))*g 0 := by rw [← sum_mul,decreasing_sum_diff]
      _ ≤ _ := mul_le_mul_of_nonneg_right (sub_le_self _ (hf0 _)) (hg0 _)
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem actual_conv_lipschitz {p : Real} (hp : 0 < p) (hq : p < 1)
    (a b : Bits) (m n t : Nat) :
    |conv (mass p a m) (mass p b n) (t+1)-conv (mass p a m) (mass p b n) t| ≤
      coin p a m*coin p b n := by
  rw [← mass_first,← mass_first]
  exact conv_lipschitz _ _ (lawOf hp hq a m).mass_nonneg (lawOf hp hq b n).mass_nonneg
    (mass_antitone hp.le hq.le a m) (mass_antitone hp.le hq.le b n) t

end RiisRenewalMonotonic
#print axioms RiisRenewalMonotonic.mass_antitone
#print axioms RiisRenewalMonotonic.actual_conv_lipschitz

