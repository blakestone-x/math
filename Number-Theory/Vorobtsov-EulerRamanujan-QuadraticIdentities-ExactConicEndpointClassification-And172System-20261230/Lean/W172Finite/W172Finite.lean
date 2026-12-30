import Mathlib.Data.Nat.Basic
import Mathlib.Tactic

namespace W172Finite

def cubeSearch (n lo hi : ℕ) : ℕ → ℕ
  | 0=>lo
  | fuel+1=>
    if lo<hi then
      let mid:=(lo+hi)/2
      if mid^3<n then cubeSearch n (mid+1) hi fuel else cubeSearch n lo mid fuel
    else lo

theorem cubeSearch_correct (c lo hi fuel : ℕ) (hl : lo≤c) (hh : c≤hi) (hf : hi-lo≤fuel) :
    cubeSearch (c^3) lo hi fuel=c := by
  induction fuel generalizing lo hi with
  | zero =>
    have he : lo=c := by omega
    exact he
  | succ fuel ih =>
    unfold cubeSearch
    split
    · rename_i hli
      let mid := (lo+hi)/2
      have hm1 : lo≤mid := by dsimp [mid]; omega
      have hm2 : mid<hi := by dsimp [mid]; omega
      change (if mid^3<c^3 then cubeSearch (c^3) (mid+1) hi fuel else cubeSearch (c^3) lo mid fuel)=c
      split
      · rename_i h
        have h' : mid<c := (Nat.pow_lt_pow_iff_left (by decide : 3≠0)).mp h
        exact ih (mid+1) hi (by omega) hh (by omega)
      · rename_i h
        have h' : c≤mid := (Nat.pow_le_pow_iff_left (by decide : 3≠0)).mp (le_of_not_gt h)
        exact ih lo mid hl h' (by omega)
    · omega

def candidate (a b : ℕ) : ℕ := cubeSearch (172^3-a^3-b^3) 0 171 171

def checkPair (a b : ℕ) : Bool :=
  let c := candidate a b
  if 0<a ∧ a≤b ∧ b≤c ∧ c<172 ∧ a^3+b^3+c^3=172^3 then
    decide (a=1 ∧ b=135 ∧ c=138)
  else true

def checkAll : Bool := (List.range 172).all (fun a=>(List.range 172).all (checkPair a))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem checkAll_true : checkAll=true := by decide +kernel

theorem positive_base_unique (a b c : ℕ) (ha : 0<a) (hab : a≤b) (hbc : b≤c)
    (hc : c<172) (h : a^3+b^3+c^3=172^3) :
    a=1 ∧ b=135 ∧ c=138 := by
  have hn : 172^3-a^3-b^3=c^3 := by omega
  have hcan : candidate a b=c := by unfold candidate; rw [hn]; exact cubeSearch_correct c 0 171 171 (by omega) (by omega) (by omega)
  have hh := checkAll_true
  unfold checkAll at hh
  have h1 := List.all_eq_true.mp hh a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  unfold checkPair at h2
  rw [hcan] at h2
  simp [ha,hab,hbc,hc,h] at h2
  exact h2

end W172Finite

#print axioms W172Finite.cubeSearch_correct
#print axioms W172Finite.checkAll_true
#print axioms W172Finite.positive_base_unique
