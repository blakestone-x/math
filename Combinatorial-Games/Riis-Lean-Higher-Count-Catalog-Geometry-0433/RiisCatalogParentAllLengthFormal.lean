import RiisCatalogParentBoundsFormal
import RiisCatalogExtensionBoundFormal
import RiisAllLengthParentBoundFormal
open Finset
noncomputable section
namespace RiisCatalogParentAllLength
open RiisP16FiniteGates RiisP16Tail RiisAllLengthParentBound
set_option maxHeartbeats 2000000
section Immediate
open RiisCatalogParentBounds
theorem gapAt_sound_all (r : Row) (z o Z O : Nat) (H : gapAt r z o=true) (hS : 0≤r.S)
    (hz : z≤Z) (ho : o≤O) (hz1:1≤Z) (ho4:4≤O) :
    2*((Z+O:Nat):Real)*u Z O*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
  have HB:=(parent_bound_all z o Z O hz ho hz1 ho4)
  change ((Z+O:Nat):Real)*u Z O≤(N0 z o:Real)*u (Z0 z o) (O0 o) at HB
  have E:=of_decide_eq_true H
  have Hreal : 2*(N0 z o:Real)*15^Z0 z o*(r.S:Real) < |(r.mb:Real)-(r.ma:Real)| *16^N0 z o := by exact_mod_cast E
  have Hstrict : 2*(N0 z o:Real)*u (Z0 z o) (O0 o)*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
    rw [u_num,←show N0 z o=Z0 z o+O0 o by rfl]
    apply lt_of_mul_lt_mul_right _ (show 0≤(16:Real)^N0 z o by positivity)
    convert Hreal using 1 <;> field_simp <;> ring
  have Hbound:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left HB (show (0:Real)≤2 by norm_num)) (show (0:Real)≤(r.S:Real) by exact_mod_cast hS)
  nlinarith only [Hbound,Hstrict]

theorem covered_parent_all (r : Row) (hr:r∈catalog) (C : Comp) (Z O : Nat)
    (hC2:2≤C.2) (hCz:lowZ r C.2≤C.1)
    (hz:C.1≤Z) (ho:C.2≤O) (hz1:1≤Z) (ho4:4≤O)
    (Hnear: |(r.mb:Real)-(r.ma:Real)|≤2*((Z+O:Nat):Real)*u Z O*(r.S:Real)) :
    C∈r.parents := by
  have HC:=List.all_eq_true.mp allParentChecks r hr
  simp only [checkRow,Bool.and_eq_true,decide_eq_true_eq] at HC
  by_cases H5:5≤C.2
  · have Hgate:=List.all_eq_true.mp HC.2 5 (by simp)
    simp only [checkAt,Bool.and_eq_true] at Hgate
    have Ez:lowZ r C.2=lowZ r 5:=by simp [lowZ,show C.2≠2 by omega]
    have Hbound:endZ r 5≤Z:=by rw [HC.1.2,←Ez];omega
    have E:=gapAt_sound_all r (endZ r 5) 5 Z O Hgate.2 HC.1.1 Hbound (H5.trans ho) hz1 ho4
    exact False.elim (not_lt_of_ge Hnear E)
  · have Hcount:C.2∈[2,3,4,5]:=by have K:=C.2;interval_cases C.2 <;> simp_all
    have Hgate:=List.all_eq_true.mp HC.2 C.2 Hcount
    simp only [checkAt,Bool.and_eq_true] at Hgate
    have Hlt:C.1<endZ r C.2:=by
      by_contra! HC'
      have E:=gapAt_sound_all r (endZ r C.2) C.2 Z O Hgate.2 HC.1.1 (HC'.trans hz) ho hz1 ho4
      exact not_lt_of_ge Hnear E
    let k:=C.1-lowZ r C.2
    have hk:k<endZ r C.2-lowZ r C.2:=by unfold k;omega
    have EE:=List.all_eq_true.mp Hgate.1 k (List.mem_range.mpr hk)
    have E:(lowZ r C.2+k,C.2)=C:=by cases C with | mk z o=>dsimp [k] at *;congr 1;omega
    rw [E] at EE
    exact List.contains_iff_mem.mp EE

end Immediate
section Extension
open RiisCatalogExtensionBound
theorem catalog_ext_numeric_all (r : Row) (hr : r∈catalog) (C : Comp) (hC : C∈r.parents)
    (Z O : Nat) (hz : 2*C.1-maxRemainder r≤Z) (ho : 2*C.2≤O)
    (hz1:1≤Z) (ho4:4≤O) :
    2*((Z+O:Nat):Real)*u Z O*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
  have H:=List.all_eq_true.mp all_extChecks r hr
  have E:=of_decide_eq_true H
  have hS : (0:Real)≤r.S:=by exact_mod_cast E.1
  have HZ:=minZ_le r.parents C hC
  have HO:=minO_le r.parents C hC
  have HloZ:lowerZ r≤Z:=by unfold lowerZ;omega
  have HloO:lowerO r≤O:=by unfold lowerO;omega
  have HB:=(parent_bound_all (lowerZ r) (lowerO r) Z O HloZ HloO hz1 ho4)
  change ((Z+O:Nat):Real)*u Z O≤(n0 r:Real)*u (z0 r) (o0 r) at HB
  have Hreal : 2*(n0 r:Real)*15^z0 r*(r.S:Real) < |(r.mb:Real)-(r.ma:Real)| *16^n0 r := by exact_mod_cast E.2
  have Hstrict : 2*(n0 r:Real)*u (z0 r) (o0 r)*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
    rw [u_num,←show n0 r=z0 r+o0 r by rfl]
    apply (lt_of_mul_lt_mul_right _ (show 0≤(16:Real)^n0 r by positivity))
    convert Hreal using 1 <;> field_simp <;> ring
  have Hbound:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left HB (show (0:Real)≤2 by norm_num)) hS
  nlinarith only [Hbound,Hstrict]

end Extension
end RiisCatalogParentAllLength
#print axioms RiisCatalogParentAllLength.covered_parent_all
#print axioms RiisCatalogParentAllLength.catalog_ext_numeric_all

