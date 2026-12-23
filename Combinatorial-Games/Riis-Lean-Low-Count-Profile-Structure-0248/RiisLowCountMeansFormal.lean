import Mathlib
import RiisLowCountShapeFormal
import RiisP16ActualMeanFormal
open Finset Classical
open scoped BigOperators
namespace RiisLowCountMeans
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation RiisP16ActualMean
open RiisP16Normalization RiisRenewalMean RiisDescriptorCoverage RiisLowCountShape RiisP16MeanInjectivity

noncomputable def beta : Real := 16/15

theorem border_val (w : Bits) (n j : Nat) (H : j∈profile w n) :
    RiisP16ActualMean.val w n j=(16:Real)^(ones w j)*beta^(j-ones w j) := by
  have H' := (mem_profile _ _ _).mp H
  rw [RiisP16ActualMean.val,datum_some _ _ _ H'.1 H'.2]
  unfold beta
  change (16:Real)^j/15^(j-ones w j)=16^(ones w j)*(16/15)^(j-ones w j)
  rw [div_pow,show (16:Real)^j=16^(ones w j)*16^(j-ones w j) by rw [←pow_add,Nat.add_sub_of_le (ones_le w j)]]
  ring

theorem mean_as_profile (w : Bits) (n : Nat) :
    mean (lawOf hp hq w n)=∑ j∈profile w n,RiisP16ActualMean.val w n j := by
  rw [actual_mean_eq w n n le_rfl]
  unfold borderMeanN profile
  rw [Rat.cast_sum,sum_filter]
  apply sum_congr rfl
  intro j hj
  unfold RiisP16ActualMean.val datum
  by_cases H : 0 < j ∧ border w n j
  · rw [if_pos H,if_pos H]
    push_cast
    ring
  · rw [if_neg H,if_neg H]
    simp

theorem pure_mass (w : Bits) (n t : Nat) (H : ∀ j,j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t) :
    ∑ j∈pureZeroBorderLengths w n,RiisP16ActualMean.val w n j=16*(beta^t-1) := by
  have HE : pureZeroBorderLengths w n=(range (t+1)).erase 0 := by
    ext j
    rw [H,mem_erase,mem_range]
    omega
  have HV : (∑ j∈pureZeroBorderLengths w n,RiisP16ActualMean.val w n j)=
      ∑ j∈pureZeroBorderLengths w n,beta^j := by
    apply sum_congr rfl
    intro j hj
    have Hj:=mem_filter.mp hj
    rw [border_val w n j Hj.1,Hj.2,pow_zero,one_mul,Nat.sub_zero]
  rw [HV,HE]
  have Hsum := sum_erase_add (range (t+1)) (fun j=>beta^j) (mem_range.mpr (by omega) : 0∈range (t+1))
  simp only [pow_zero] at Hsum
  -- geometric progression identity at beta=16/15
  have Hr : (∑ j∈range (t+1),beta^j)=16*beta^t-15 := by
    have HG:=geom_sum_mul beta (t+1)
    rw [pow_succ] at HG
    unfold beta at *
    linarith
  linarith

end RiisLowCountMeans
#print axioms RiisLowCountMeans.mean_as_profile
#print axioms RiisLowCountMeans.pure_mass

