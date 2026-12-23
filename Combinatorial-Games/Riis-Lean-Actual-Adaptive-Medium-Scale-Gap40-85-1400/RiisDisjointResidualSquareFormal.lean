import RiisProperResidualWeightFormal
import RiisActualTailObstructionFormal
import RiisResidualDominanceFormal
open Finset Classical
noncomputable section
namespace RiisFiniteRootPrefix
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderGeometry RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisImmediateParent RiisListedResidualActual RiisResidualStripping
open RiisLowCountMeans RiisRootParentBounds RiisResidualDominance
set_option maxHeartbeats 3000000

theorem weight_double_comp (U:Comp):
    weight (2*U.1,2*U.2)=(weight U)^2 := by
  unfold weight
  simp only [Prod.fst,Prod.snd]
  rw [Nat.mul_comm 2 U.2,Nat.mul_comm 2 U.1,pow_mul,pow_mul]
  ring

/-- If the largest proper border is disjoint in a word containing a one,
    its entire residual reciprocal-weight sum has square at most sixteen
    times the reciprocal weight of the full word. -/
theorem disjoint_positive_parent_residual_square (w:Bits) (n:Nat) (C U:Comp) (T:List Comp)
    (HC:entries w n=C::U::T) (hC:0<C.2) (Hdis:2*len U≤n) :
    (listMean (U::T))^2≤16*weight C := by
  have Hcounts:2*U.1≤C.1∧2*U.2≤C.2:=(parent_counts w n C U T HC).2.1 Hdis
  have hU:0<len U:=(largest_proper w n C U T HC).1
  have hR:=listMean_nonneg (U::T)
  have hW:0<weight U:=by unfold weight beta;positivity
  have hCW:0<weight C:=by unfold weight beta;positivity
  by_cases ho:0<U.2
  · have H:=residual_positive_mean_le5_4_head w n [C] U T (by simpa using HC) ho
    have D:=weight_mono_comp (2*U.1,2*U.2) C Hcounts.1 Hcounts.2
    rw [weight_double_comp] at D
    have S:=pow_le_pow_left₀ hR H 2
    calc
      (listMean (U::T))^2 ≤ ((5/4:Real)*weight U)^2:=S
      _ = (25/16:Real)*(weight U)^2:=by ring
      _ ≤ (25/16:Real)*weight C:=mul_le_mul_of_nonneg_left D (by norm_num)
      _ ≤ 16*weight C:=mul_le_mul_of_nonneg_right (by norm_num) hCW.le
  · have hz:U.2=0:=by omega
    have H:=RiisActualTailObstruction.residual_mean_le16_head w n [C] U T (by simpa using HC)
    have D:=weight_mono_comp (2*U.1,1) C Hcounts.1 (by omega)
    have Q:weight (2*U.1,1)=16*(weight U)^2:=by
      unfold weight
      simp only [Prod.fst,Prod.snd,hz,pow_zero,one_mul,pow_one]
      rw [Nat.mul_comm 2 U.1,pow_mul]
    rw [Q] at D
    have S:=pow_le_pow_left₀ hR H 2
    calc
      (listMean (U::T))^2 ≤ (16*weight U)^2:=S
      _ = 16*(16*(weight U)^2):=by ring
      _ ≤ 16*weight C:=mul_le_mul_of_nonneg_left D (by norm_num)

/-- The same result directly controls the difference of natural logarithms
    of the full mean and its leading reciprocal weight, without a square
    root or any numerical approximations. -/
theorem disjoint_positive_parent_log_square (w:Bits) (n:Nat) (C U:Comp) (T:List Comp)
    (HC:entries w n=C::U::T) (hC:0<C.2) (Hdis:2*len U≤n) :
    |Real.log (listMean (entries w n))-Real.log (weight C)|^2*weight C≤16 := by
  let R:=listMean (U::T)
  let H:=weight C
  let M:=listMean (entries w n)
  have hR:0≤R:=listMean_nonneg _
  have hH:0<H:=by unfold H weight beta;positivity
  have HM:M=H+R:=by rw [show M=listMean (entries w n) by rfl,HC];rfl
  have hM:0<M:=by linarith
  have Hsq:R^2≤16*H:=disjoint_positive_parent_residual_square w n C U T HC hC Hdis
  have Hlog:=Real.log_le_log hH (show H≤M by linarith)
  have Hd:|Real.log M-Real.log H|≤R/H:=by
    rw [abs_of_nonneg (by linarith only [Hlog])]
    have E:=Real.log_le_sub_one_of_pos (div_pos hM hH)
    rw [Real.log_div hM.ne' hH.ne'] at E
    have Q:M/H-1=R/H:=by rw [HM,add_div];field_simp
    linarith only [E,Q]
  have Hpow:=pow_le_pow_left₀ (abs_nonneg (Real.log M-Real.log H)) Hd 2
  rw [div_pow] at Hpow
  have F:|Real.log M-Real.log H|^2*H^2≤R^2:=(le_div_iff₀ (pow_pos hH 2)).mp Hpow
  have G:(|Real.log M-Real.log H|^2*H)*H≤16*H:=by nlinarith only [F,Hsq]
  exact (mul_le_mul_iff_of_pos_right hH).mp G
end RiisFiniteRootPrefix
#print axioms RiisFiniteRootPrefix.disjoint_positive_parent_residual_square
#print axioms RiisFiniteRootPrefix.disjoint_positive_parent_log_square
