import Mathlib
import RiisKernelIdentityFormal
import RiisRenewalMeanFormal
import RiisRenewalRaceLowerFormal
/-! Exact total-variation estimate for source kernel increment error. -/
noncomputable section
open Finset Filter
open scoped BigOperators
namespace RiisKernelError
open RiisUnequal RiisKernelIdentity RiisRenewalMean

def error {n : Nat} (A : Law n) (i : Nat) : Real := A.mass i-tail (full A) i/mean A

def deficit {n : Nat} (A : Law n) : Real := weightedDeficit A/mean A

theorem delayed_shift (f : Nat→Real) (d i : Nat) : delayed f d (i+d)=f i := by
  simp [delayed,show d ≤ i+d by omega]

theorem delayed_summable {f : Nat→Real} (hf : Summable f) (d : Nat) :
    Summable (delayed f d) := by
  rw [← summable_nat_add_iff d]
  simpa [delayed_shift] using hf

theorem delayed_difference_summable {n : Nat} (A : Law n) (d : Nat) :
    Summable (fun i=> |A.mass i-delayed A.mass d i|) :=
  (A.normalized.summable.sub (delayed_summable A.normalized.summable d)).abs

theorem delayed_difference_norm {n : Nat} (A : Law n) (hmono : Antitone A.mass) (d : Nat) :
    (∑' i,|A.mass i-delayed A.mass d i|) = 2*∑ i∈range d,A.mass i := by
  rw [← (delayed_difference_summable A d).sum_add_tsum_nat_add d]
  have Hfirst : (∑ i∈range d,|A.mass i-delayed A.mass d i|)=∑ i∈range d,A.mass i := by
    apply sum_congr rfl
    intro i hi
    rw [delayed,if_neg (not_le.mpr (mem_range.mp hi)),sub_zero,abs_of_nonneg (A.mass_nonneg _)]
  have Htail (i : Nat) : |A.mass (i+d)-delayed A.mass d (i+d)|=A.mass i-A.mass (i+d) := by
    rw [delayed_shift,abs_of_nonpos (sub_nonpos.mpr (hmono (by omega)))]
    ring
  rw [Hfirst]
  simp_rw [Htail]
  rw [RiisRenewalRaceLower.lag_sum_diff]
  ring

theorem delayed_difference_bound {n : Nat} (A : Law n) (hmono : Antitone A.mass) (d : Nat) :
    (∑' i,|A.mass i-delayed A.mass d i|)≤ 2*(d:Real)*A.prob := by
  rw [delayed_difference_norm A hmono]
  have H : (∑ i∈range d,A.mass i)≤(d:Real)*A.prob := by
    calc
      _ ≤ ∑ i∈range d,A.prob := by
        apply sum_le_sum
        intro i hi
        rw [← A.initial]
        exact hmono (Nat.zero_le i)
      _ = _ := by simp [nsmul_eq_mul]
  linarith

theorem full_delay {n : Nat} (A : Law n) (i d : Nat) (hd : d ≤ n) :
    full A (i+(n-d))=delayed A.mass d i := by
  by_cases H : d ≤ i
  · rw [show i+(n-d)=n+(i-d) by omega,full_shift,delayed,if_pos H]
  · rw [full_zero A _ (by omega : i+(n-d)< n),delayed,if_neg H]

theorem error_formula {n : Nat} (A : Law n) (hp : 0 < A.prob) (hm : 0 < mean A) (i : Nat) :
    mean A*error A i=∑ d∈range n,h A d*(A.mass i-delayed A.mass d i) := by
  unfold error
  rw [mul_sub]
  have H : mean A*(tail (full A) i/mean A)=tail (full A) i := by field_simp
  rw [H,tail_formula A hp]
  unfold mean
  rw [sum_mul,← sum_sub_distrib]
  apply sum_congr rfl
  intro d hd
  rw [full_delay A i d (by have := mem_range.mp hd; omega),mul_sub]

theorem error_summable {n : Nat} (A : Law n) (hp : 0 < A.prob) :
    Summable (error A) := by
  unfold error
  exact A.normalized.summable.sub ((tail_summable A hp).div_const (mean A))

theorem error_abs_summable {n : Nat} (A : Law n) (hp : 0 < A.prob) :
    Summable (fun i=> |error A i|) := (error_summable A hp).abs

theorem error_abs_sum_bound {n : Nat} (A : Law n) (hp : 0 < A.prob) (hm : 0 < mean A)
    (hmono : Antitone A.mass) (hh : ∀ d∈range n,0 ≤ h A d) :
    (∑' i,|error A i|)≤ 2*A.prob*deficit A := by
  have Hpoint (i : Nat) : mean A*|error A i| ≤
      ∑ d∈range n,h A d*|A.mass i-delayed A.mass d i| := by
    rw [← abs_of_pos hm,← abs_mul,error_formula A hp hm]
    refine (abs_sum_le_sum_abs _ _).trans_eq ?_
    apply sum_congr rfl
    intro d hd
    rw [abs_mul,abs_of_nonneg (hh d hd)]
  have HS : Summable (fun i=>∑ d∈range n,h A d*|A.mass i-delayed A.mass d i|) := by
    have H (k : Nat) : Summable (fun i=>∑ d∈range k,h A d*|A.mass i-delayed A.mass d i|) := by
      induction k with
      | zero => simpa using (summable_zero : Summable (fun _ : Nat=>(0:Real)))
      | succ k ih =>
        simp_rw [sum_range_succ]
        exact ih.add ((delayed_difference_summable A k).mul_left (h A k))
    exact H n
  have HL := ((error_abs_summable A hp).mul_left (mean A)).tsum_le_tsum Hpoint HS
  rw [tsum_mul_left,Summable.tsum_finsetSum (fun d _=>(delayed_difference_summable A d).mul_left (h A d))] at HL
  simp_rw [tsum_mul_left] at HL
  have HB : (∑ d∈range n,h A d*(∑' i,|A.mass i-delayed A.mass d i|))≤
      2*A.prob*weightedDeficit A := by
    calc
      _ ≤ ∑ d∈range n,h A d*(2*(d:Real)*A.prob) := by
        apply sum_le_sum
        intro d hd
        exact mul_le_mul_of_nonneg_left (delayed_difference_bound A hmono d) (hh d hd)
      _ = _ := by unfold weightedDeficit; rw [mul_sum]; apply sum_congr rfl; intro d hd; ring
  have HH := HL.trans HB
  unfold deficit
  rw [show 2*A.prob*(weightedDeficit A/mean A)=2*A.prob*weightedDeficit A/mean A by ring]
  apply (le_div_iff₀ hm).2
  linarith

theorem deficit_nonneg {n : Nat} (A : Law n) (hm : 0 < mean A) (hh : ∀ d∈range n,0 ≤ h A d) :
    0 ≤ deficit A := by
  unfold deficit weightedDeficit
  exact div_nonneg (sum_nonneg (fun d hd=> mul_nonneg (by positivity) (hh d hd))) hm.le

theorem deficit_le_memory {n : Nat} (A : Law n) (hm : 0 < mean A) (hh : ∀ d∈range n,0 ≤ h A d) :
    deficit A ≤ n := by
  unfold deficit weightedDeficit
  apply (div_le_iff₀ hm).2
  unfold mean
  rw [mul_sum]
  apply sum_le_sum
  intro d hd
  have H : (d:Real)≤ n := by exact_mod_cast (mem_range.mp hd).le
  exact mul_le_mul_of_nonneg_right H (hh d hd)

end RiisKernelError
#print axioms RiisKernelError.error_abs_sum_bound
#print axioms RiisKernelError.deficit_le_memory

