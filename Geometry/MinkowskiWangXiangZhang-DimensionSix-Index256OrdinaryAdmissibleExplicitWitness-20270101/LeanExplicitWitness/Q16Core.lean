import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
namespace MinkowskiQ16
open Finset
abbrev IVec:=Fin 6→ℤ
abbrev RVec:=Fin 6→ℝ
abbrev Pair:=ZMod 16×ZMod 16
def a:IVec:=![1,0,4,2,8,1]
def b:IVec:=![0,1,2,4,1,8]
def residue (r s:ZMod 16):Fin 6→ZMod 16:=
  ![r,s,4*r+2*s,2*r+4*s,8*r+s,r+8*s]
def lee (r:ZMod 16):ℕ:=min r.val (-r).val
def weight (r s:ZMod 16):ℕ:=∑ k,lee (residue r s k)
theorem lee_le_eight (r:ZMod 16):lee r≤8:=by decide +revert
theorem weight_le_48 (r s:ZMod 16):weight r s≤48:=by
  unfold weight
  calc
    (∑ k:Fin 6,lee (residue r s k)) ≤ ∑ _k:Fin 6,(8:ℕ) := Finset.sum_le_sum (fun k _=>lee_le_eight _)
    _ = 48 := by decide
theorem weight_zero:weight 0 0=0:=by decide
set_option maxHeartbeats 0 in
theorem weight_lower (r s:ZMod 16) (h:r≠0∨s≠0):16≤weight r s:=by
  decide +revert
theorem weight_attained:weight 1 0=16:=by decide
def histogram (n:ℕ):ℕ:=((univ:Finset Pair).filter fun p=>weight p.1 p.2=n).card
set_option maxHeartbeats 0 in
theorem exact_histogram:
    (List.range 49).map histogram=
    (List.range 49).map (fun n=>if n=0 then 1 else if n=16 then 54 else if n=20 then 24
      else if n=24 then 84 else if n=28 then 64 else if n=32 then 17 else if n=36 then 8 else if n=40 then 4 else 0):=by decide
theorem lee_le_abs (z:ℤ):lee (z:ZMod 16)≤z.natAbs:=by
  have h1:=ZMod.val_intCast (n:=16) z
  have h2:=ZMod.val_intCast (n:=16) (-z)
  rw [Int.cast_neg] at h2
  unfold lee
  by_cases h:0≤z
  · apply le_trans (min_le_left _ _)
    omega
  · apply le_trans (min_le_right _ _)
    omega
def balanced (r:ZMod 16):ℤ:=
  if r.val≤(-r).val then (r.val:ℤ) else -((-r).val:ℤ)
theorem balanced_cast (r:ZMod 16):(balanced r:ZMod 16)=r:=by
  unfold balanced
  split
  · simp
  · simp
theorem balanced_norm (r:ZMod 16):(balanced r).natAbs=lee r:=by
  unfold balanced lee
  by_cases h:r.val≤(-r).val
  · rw [if_pos h,min_eq_left h,Int.natAbs_natCast]
  · rw [if_neg h,min_eq_right (Nat.le_of_lt (Nat.lt_of_not_ge h)),Int.natAbs_neg,Int.natAbs_natCast]
theorem lee_minimum (r:ZMod 16):
    (∃ z:ℤ,(z:ZMod 16)=r∧z.natAbs=lee r)∧
    ∀ z:ℤ,(z:ZMod 16)=r→lee r≤z.natAbs := by
  exact ⟨⟨balanced r,balanced_cast r,balanced_norm r⟩,
    fun z h=>h ▸ lee_le_abs z⟩
theorem residue_injective : Function.Injective (fun p:Pair=>residue p.1 p.2) := by
  intro p q h
  apply Prod.ext
  · exact congrFun h 0
  · exact congrFun h 1
end MinkowskiQ16

#print axioms MinkowskiQ16.IVec
#print axioms MinkowskiQ16.RVec
#print axioms MinkowskiQ16.Pair
#print axioms MinkowskiQ16.a
#print axioms MinkowskiQ16.b
#print axioms MinkowskiQ16.residue
#print axioms MinkowskiQ16.lee
#print axioms MinkowskiQ16.weight
#print axioms MinkowskiQ16.lee_le_eight
#print axioms MinkowskiQ16.weight_le_48
#print axioms MinkowskiQ16.weight_zero
#print axioms MinkowskiQ16.weight_lower
#print axioms MinkowskiQ16.weight_attained
#print axioms MinkowskiQ16.histogram
#print axioms MinkowskiQ16.exact_histogram
#print axioms MinkowskiQ16.lee_le_abs
#print axioms MinkowskiQ16.balanced
#print axioms MinkowskiQ16.balanced_cast
#print axioms MinkowskiQ16.balanced_norm
#print axioms MinkowskiQ16.lee_minimum
#print axioms MinkowskiQ16.residue_injective
