import Mathlib
import RiisZeroMaxFormal
import RiisP16TailFormal
open Finset
noncomputable section
namespace RiisCatalogParentBounds
open RiisP16FiniteGates RiisZeroMax RiisP16Tail
set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

def aZ (r : Row) : Nat := (r.A.headD (0,0)).1
def bZ (r : Row) : Nat := (r.B.headD (0,0)).1
def lowZ (r : Row) (o : Nat) : Nat :=
  if o=2 then max (2*aZ r-zeroMax r.A) (2*bZ r-zeroMax r.B) else 2*max (aZ r) (bZ r)
def endParentZ (o : Nat) : List Comp→Nat
  | []=>0
  | C::T=>max (if C.2=o then C.1+1 else 0) (endParentZ o T)
def endZ (r : Row) (o : Nat) : Nat := max (lowZ r o) (endParentZ o r.parents)
def O0 (o : Nat) : Nat := max o 4
def Z0 (z o : Nat) : Nat := max (max z 1) (16-O0 o)
def N0 (z o : Nat) : Nat := Z0 z o+O0 o

def gapAt (r : Row) (z o : Nat) : Bool :=
  decide (2*(N0 z o:Int)*15^(Z0 z o)*r.S < |r.mb-r.ma| *16^(N0 z o))

def checkAt (r : Row) (o : Nat) : Bool :=
  (List.range (endZ r o-lowZ r o)).all (fun k=>r.parents.contains (lowZ r o+k,o)) &&
  gapAt r (endZ r o) o

def checkRow (r : Row) : Bool :=
  decide (0≤r.S ∧ endZ r 5=lowZ r 5) && [2,3,4,5].all (checkAt r)

theorem allParentChecks : catalog.all checkRow=true := by decide +kernel

theorem u_num (z o : Nat) : u z o=(15:Real)^z/16^(z+o) := by
  unfold u
  rw [div_pow,div_pow,one_pow,pow_add]
  field_simp
  ring

theorem gapAt_sound (r : Row) (z o Z O : Nat) (H : gapAt r z o=true) (hS : 0≤r.S)
    (hz : z≤Z) (ho : o≤O) (hz1:1≤Z) (ho4:4≤O) (hn16:16≤Z+O) :
    2*((Z+O:Nat):Real)*u Z O*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
  have HB:=(parent_bound z o Z O hz ho hz1 ho4 hn16).2
  change ((Z+O:Nat):Real)*u Z O≤(N0 z o:Real)*u (Z0 z o) (O0 o) at HB
  have E:=of_decide_eq_true H
  have Hreal : 2*(N0 z o:Real)*15^Z0 z o*(r.S:Real) < |(r.mb:Real)-(r.ma:Real)| *16^N0 z o := by exact_mod_cast E
  have Hstrict : 2*(N0 z o:Real)*u (Z0 z o) (O0 o)*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
    rw [u_num,←show N0 z o=Z0 z o+O0 o by rfl]
    apply lt_of_mul_lt_mul_right _ (show 0≤(16:Real)^N0 z o by positivity)
    convert Hreal using 1 <;> field_simp <;> ring
  have Hbound:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left HB (show (0:Real)≤2 by norm_num)) (show (0:Real)≤(r.S:Real) by exact_mod_cast hS)
  nlinarith only [Hbound,Hstrict]

theorem covered_parent (r : Row) (hr:r∈catalog) (C : Comp) (Z O : Nat)
    (hC2:2≤C.2) (hCz:lowZ r C.2≤C.1)
    (hz:C.1≤Z) (ho:C.2≤O) (hz1:1≤Z) (ho4:4≤O) (hn16:16≤Z+O)
    (Hnear: |(r.mb:Real)-(r.ma:Real)|≤2*((Z+O:Nat):Real)*u Z O*(r.S:Real)) :
    C∈r.parents := by
  have HC:=List.all_eq_true.mp allParentChecks r hr
  simp only [checkRow,Bool.and_eq_true,decide_eq_true_eq] at HC
  by_cases H5:5≤C.2
  · have Hgate:=List.all_eq_true.mp HC.2 5 (by simp)
    simp only [checkAt,Bool.and_eq_true] at Hgate
    have Ez:lowZ r C.2=lowZ r 5:=by simp [lowZ,show C.2≠2 by omega]
    have Hbound:endZ r 5≤Z:=by rw [HC.1.2,←Ez];omega
    have E:=gapAt_sound r (endZ r 5) 5 Z O Hgate.2 HC.1.1 Hbound (H5.trans ho) hz1 ho4 hn16
    exact False.elim (not_lt_of_ge Hnear E)
  · have Hcount:C.2∈[2,3,4,5]:=by have K:=C.2;interval_cases C.2 <;> simp_all
    have Hgate:=List.all_eq_true.mp HC.2 C.2 Hcount
    simp only [checkAt,Bool.and_eq_true] at Hgate
    have Hlt:C.1<endZ r C.2:=by
      by_contra! HC'
      have E:=gapAt_sound r (endZ r C.2) C.2 Z O Hgate.2 HC.1.1 (HC'.trans hz) ho hz1 ho4 hn16
      exact not_lt_of_ge Hnear E
    let k:=C.1-lowZ r C.2
    have hk:k<endZ r C.2-lowZ r C.2:=by unfold k;omega
    have EE:=List.all_eq_true.mp Hgate.1 k (List.mem_range.mpr hk)
    have E:(lowZ r C.2+k,C.2)=C:=by cases C with | mk z o=>dsimp [k] at *;congr 1;omega
    rw [E] at EE
    exact List.contains_iff_mem.mp EE

end RiisCatalogParentBounds
#print axioms RiisCatalogParentBounds.allParentChecks
#print axioms RiisCatalogParentBounds.covered_parent

