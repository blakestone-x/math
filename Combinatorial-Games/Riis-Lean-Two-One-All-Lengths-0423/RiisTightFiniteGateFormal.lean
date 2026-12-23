import Mathlib
import RiisFiniteResidualFormal
import RiisFiniteIntegerRankFormal
open Finset
noncomputable section
namespace RiisTightFiniteGate
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisKernelIdentity RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisFiniteResidual
set_option maxHeartbeats 2000000

def retDiff (n o : Nat) (A B : Shape) (d : Nat) : Int :=
  scaledRet n n o B d-scaledRet n n o A d
def prefixInt (n o : Nat) (A B : Shape) (k : Nat) : Int :=
  ((List.range k).map (retDiff n o A B)).sum
def massInt (n o : Nat) (A B : Shape) : Int :=
  ((List.range n).map (fun d=>|retDiff n o A B d|)).sum

theorem scaled_delta (a b : Bits) (n o : Nat) (A B : Shape) (d : Nat)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) (hd : d<n) :
    (D n o:Real)*delta (lawOf hp hq a n) (lawOf hp hq b n) d=(retDiff n o A B d:Real) := by
  have H1:=scaledRet_correct a n n o A d hd.le le_rfl HA
  have H2:=scaledRet_correct b n n o B d hd.le le_rfl HB
  have HA1:=full_prob_scaled a n n o le_rfl HA.1
  have HB1:=full_prob_scaled b n n o le_rfl HB.1
  have hu : 0<(lawOf hp hq a n).prob:=RiisRenewalMean.coin_pos hp hq a n
  have hv : 0<(lawOf hp hq b n).prob:=RiisRenewalMean.coin_pos hp hq b n
  have HDA : (D n o:Real)=(scale n:Real)*(lawOf hp hq a n).prob := by rw [HA1];simp [D,scaledU]
  have HDB : (D n o:Real)=(scale n:Real)*(lawOf hp hq b n).prob := by rw [HB1];simp [D,scaledU]
  unfold delta retDiff h
  push_cast
  rw [mul_sub]
  -- individual factors rather than canceling the full expression globally.
  have HAA : (D n o:Real)*(ret p a n d/(lawOf hp hq a n).prob)=(scale n:Real)*ret p a n d := by rw [HDA];field_simp [hu.ne'];ring
  have HBB : (D n o:Real)*(ret p b n d/(lawOf hp hq b n).prob)=(scale n:Real)*ret p b n d := by rw [HDB];field_simp [hv.ne'];ring
  change (D n o:Real)*(ret p b n d/(lawOf hp hq b n).prob)-(D n o:Real)*(ret p a n d/(lawOf hp hq a n).prob)=_
  rw [HAA,HBB,H1,H2]

theorem prefix_scaled (a b : Bits) (n o k : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) (hk : k≤n) :
    (D n o:Real)*prefixMass (delta (lawOf hp hq a n) (lawOf hp hq b n)) k=(prefixInt n o A B k:Real) := by
  induction k with
  | zero => simp [prefixMass,prefixInt]
  | succ k ih =>
    unfold prefixMass at *
    rw [sum_range_succ,mul_add,ih (by omega),scaled_delta a b n o A B k HA HB (by omega)]
    unfold prefixInt
    rw [List.range_succ,List.map_append,List.sum_append]
    simp

theorem mass_scaled (a b : Bits) (n o : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) :
    (D n o:Real)*S (lawOf hp hq a n) (lawOf hp hq b n)=(massInt n o A B:Real) := by
  have hD : 0<(D n o:Real) := by unfold D;positivity
  have help (k : Nat) (hk : k≤n) :
      (D n o:Real)*∑ d∈range k,|delta (lawOf hp hq a n) (lawOf hp hq b n) d|=
      (((List.range k).map (fun d=>|retDiff n o A B d|)).sum:Int) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [sum_range_succ,mul_add,ih (by omega)]
      have H := scaled_delta a b n o A B k HA HB (by omega)
      have K : (D n o:Real)*|delta (lawOf hp hq a n) (lawOf hp hq b n) k|=|(retDiff n o A B k:Real)| := by
        rw [←H,abs_mul,abs_of_nonneg hD.le]
      rw [K]
      rw [List.range_succ,List.map_append,List.sum_append]
      simp
  exact help n le_rfl

def prefixCheck (n o : Nat) (A B : Shape) : Bool :=
  decide (0<prefixInt n o A B n) && (List.range (n+1)).all (fun k=>decide (0≤prefixInt n o A B k))

theorem prefix_actual (a b : Bits) (n o : Nat) (A B : Shape)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B) (H : prefixCheck n o A B=true) :
    1/2 < W p n n a b := by
  simp only [prefixCheck,Bool.and_eq_true,decide_eq_true_eq] at H
  have hD : 0<(D n o:Real) := by unfold D;positivity
  have HP:=prefix_scaled a b n o n A B HA HB le_rfl
  have hn : (0:Real)<prefixInt n o A B n := by exact_mod_cast H.1
  rw [←HP] at hn
  have Hpositive:=pos_of_mul_pos_right hn hD.le
  unfold prefixMass at Hpositive
  rw [sum_delta] at Hpositive
  apply p16_positive_prefix_actual a b n (by have:=HA.1;have:=HA.2.1;omega) (HA.1.trans HB.1.symm) (sub_pos.mp Hpositive)
  intro k hk
  have Hk := List.all_eq_true.mp H.2 k (List.mem_range.mpr (by omega))
  have Hk' : (0:Real)≤prefixInt n o A B k := by exact_mod_cast (of_decide_eq_true Hk)
  rw [←prefix_scaled a b n o k A B HA HB hk] at Hk'
  exact nonneg_of_mul_nonneg_right Hk' hD

end RiisTightFiniteGate
#print axioms RiisTightFiniteGate.prefix_actual
#print axioms RiisTightFiniteGate.mass_scaled

