import Mathlib
import RiisImmediateParentFormal
import RiisZeroMaxFormal
open Finset Classical
noncomputable section
namespace RiisOneTopParent
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisBorderPeriods RiisImmediateParent RiisZeroMax
set_option maxHeartbeats 2500000

theorem one_top_parent_lower (w : Bits) (N : Nat) (C U : Comp) (T : List Comp)
    (H : entries w N=C::U::T) (HU:U.2=1) :
    2≤C.2 ∧ (if C.2=2 then 2*U.1-zeroMax (U::T)≤C.1 else 2*U.1≤C.1) := by
  have hC:=head_len w N C (U::T) H
  have HP:=largest_proper w N C U T H
  have cC:=comp_counts w N C (by rw [H];simp)
  rw [hC] at cC
  have cU:=comp_counts w N U (by rw [H];simp)
  have Hcnt:=proper_border_positive_strict w HP.2.1 HP.2.2.1 (by omega)
  have HC2:2≤C.2:=by omega
  refine ⟨HC2,?_⟩
  have Hpa:=parent_counts w N C U T H
  by_cases Hdis:2*len U≤N
  · have E:=Hpa.2.1 Hdis
    split_ifs <;> omega
  · let d:=N-len U
    have hd:=proper_least_period w N C U T H
    have HPc:=Hpa.2.2 (by omega)
    change ones w d=C.2-U.2 ∧ d-ones w d=C.1-U.1 ∧ _ at HPc
    change leastPeriod w N d at hd
    have Hk:2≤N/d:=(Nat.le_div_iff_mul_le hd.1).2 (by unfold d;omega)
    have Hfull:=period_full_count w N d hd.2.1
    have Hmul : 2*ones w d≤(N/d)*ones w d:=Nat.mul_le_mul_right _ Hk
    have HC_eq:C.2=2:=by omega
    have Hd1:ones w d=1:=by omega
    have Hquot : N/d=2 := by rw [Hd1,mul_one] at Hfull;omega
    let r:=N%d
    have Hlen:2*d+r=N:=by have E:=Nat.div_add_mod N d;rw [Hquot] at E;unfold r;omega
    have hr:0<r:=by unfold d at Hlen;omega
    have hrN:r<N:=by have Hpos:=hd.1;omega
    have Hr0:ones w r=0:=by unfold r;rw [Hquot,Hd1,mul_one] at Hfull;omega
    have Hrborder:=remainder_border w N d hd.2.1
    have HR:=entries_mem_of_border w N r Hrborder hr
    rw [Hr0,Nat.sub_zero,H,List.mem_cons] at HR
    have HR':(r,0)∈U::T:=by
      rcases HR with K|K
      · have E:=congrArg len K
        rw [hC] at E;change r+0=N at E
        omega
      · exact K
    have hR:=zeroMax_bound (U::T) (r,0) HR' rfl
    have Hz: C.1=2*U.1-r:=by
      have HN:=ones_le w N
      have HuN:=ones_le w (len U)
      unfold d at Hlen
      omega
    rw [if_pos HC_eq,Hz]
    omega

end RiisOneTopParent
#print axioms RiisOneTopParent.one_top_parent_lower

