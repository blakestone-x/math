import Mathlib
import RiisZeroMaxFormal
import RiisP16CatalogFormal
import RiisP16TailFormal
open Finset
noncomputable section
namespace RiisCatalogExtensionBound
open RiisP16FiniteGates RiisZeroMax
open RiisP16Tail
set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

def minZ : List Comp→Nat
  | []=>102
  | C::T=>min C.1 (minZ T)
def minO : List Comp→Nat
  | []=>4
  | C::T=>min C.2 (minO T)

theorem minZ_le (P : List Comp) (C : Comp) (H : C∈P) : minZ P≤C.1 := by
  induction P with
  | nil=>simp at H
  | cons A T ih=>
    rcases List.mem_cons.mp H with rfl|H
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (ih H)
theorem minO_le (P : List Comp) (C : Comp) (H : C∈P) : minO P≤C.2 := by
  induction P with
  | nil=>simp at H
  | cons A T ih=>
    rcases List.mem_cons.mp H with rfl|H
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (ih H)

def maxRemainder (r : Row) : Nat := min (zeroMax r.A) (zeroMax r.B)
def lowerZ (r : Row) : Nat := 2*minZ r.parents-maxRemainder r
def lowerO (r : Row) : Nat := 2*minO r.parents
def o0 (r : Row) : Nat := max (lowerO r) 4
def z0 (r : Row) : Nat := max (max (lowerZ r) 1) (16-o0 r)
def n0 (r : Row) : Nat := z0 r+o0 r

def extCheck (r : Row) : Bool :=
  decide (0≤r.S ∧ 2*(n0 r:Int)*15^(z0 r)*r.S < |r.mb-r.ma| *16^(n0 r))

theorem all_extChecks : catalog.all extCheck=true := by decide +kernel

theorem u_num (z o : Nat) : u z o=(15:Real)^z/16^(z+o) := by
  unfold u
  rw [div_pow,div_pow,one_pow,pow_add]
  field_simp
  ring

theorem catalog_ext_numeric (r : Row) (hr : r∈catalog) (C : Comp) (hC : C∈r.parents)
    (Z O : Nat) (hz : 2*C.1-maxRemainder r≤Z) (ho : 2*C.2≤O)
    (hz1:1≤Z) (ho4:4≤O) (hn16:16≤Z+O) :
    2*((Z+O:Nat):Real)*u Z O*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
  have H:=List.all_eq_true.mp all_extChecks r hr
  have E:=of_decide_eq_true H
  have hS : (0:Real)≤r.S:=by exact_mod_cast E.1
  have HZ:=minZ_le r.parents C hC
  have HO:=minO_le r.parents C hC
  have HloZ:lowerZ r≤Z:=by unfold lowerZ;omega
  have HloO:lowerO r≤O:=by unfold lowerO;omega
  have HB:=(parent_bound (lowerZ r) (lowerO r) Z O HloZ HloO hz1 ho4 hn16).2
  change ((Z+O:Nat):Real)*u Z O≤(n0 r:Real)*u (z0 r) (o0 r) at HB
  have Hreal : 2*(n0 r:Real)*15^z0 r*(r.S:Real) < |(r.mb:Real)-(r.ma:Real)| *16^n0 r := by exact_mod_cast E.2
  have Hstrict : 2*(n0 r:Real)*u (z0 r) (o0 r)*(r.S:Real)< |(r.mb:Real)-(r.ma:Real)| := by
    rw [u_num,←show n0 r=z0 r+o0 r by rfl]
    apply (lt_of_mul_lt_mul_right _ (show 0≤(16:Real)^n0 r by positivity))
    convert Hreal using 1 <;> field_simp <;> ring
  have Hbound:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left HB (show (0:Real)≤2 by norm_num)) hS
  nlinarith only [Hbound,Hstrict]

end RiisCatalogExtensionBound
#print axioms RiisCatalogExtensionBound.all_extChecks
#print axioms RiisCatalogExtensionBound.catalog_ext_numeric

