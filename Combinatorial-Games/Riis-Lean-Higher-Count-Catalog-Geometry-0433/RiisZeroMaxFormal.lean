import Mathlib
import RiisP16CatalogFormal
open Finset Classical
namespace RiisZeroMax
open RiisP16FiniteGates
def zeroMax : List Comp→Nat
  | []=>0
  | C::T=>max (if C.2=0 then C.1 else 0) (zeroMax T)

theorem zeroMax_bound (L : List Comp) (C : Comp) (H : C∈L) (Hz : C.2=0) : C.1≤zeroMax L := by
  induction L with
  | nil=>simp at H
  | cons A T ih=>
    rcases List.mem_cons.mp H with rfl|H
    · simp [zeroMax,Hz]
    · exact (ih H).trans (le_max_right _ _)


end RiisZeroMax
#print axioms RiisZeroMax.zeroMax_bound

