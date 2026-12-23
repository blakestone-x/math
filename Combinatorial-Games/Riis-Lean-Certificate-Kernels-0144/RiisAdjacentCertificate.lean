import Mathlib

/-! A finite tournament certificate theorem for a linear order with only
    adjacent reversed comparisons. The concrete data below transcribes the
    77 backward pairs from the published p7 low-pool receipt (9440 rows).
    The arithmetic sign census is an external input, not asserted by this file. -/
namespace RiisAdjacentTournament
open Relation
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def beats (s : Nat → Prop) (a b : Nat) : Prop :=
  (a < b ∧ ¬(b=a+1 ∧ s a)) ∨ (b < a ∧ a=b+1 ∧ s b)

def reach (s : Nat → Prop) (a b : Nat) : Prop := ReflTransGen (beats s) a b

def mutualReach (s : Nat → Prop) (a b : Nat) : Prop := reach s a b ∧ reach s b a

theorem cut_forward (s : Nat→Prop) (k : Nat) (hk : ¬s k) {a b : Nat}
    (hab : reach s a b) (ha : k<a) : k<b := by
  induction hab with
  | refl => exact ha
  | @tail b c hab hbc ih =>
    unfold beats at hbc
    rcases hbc with ⟨h,_⟩|⟨h,h',hs⟩
    · omega
    · by_contra hn
      have : c=k := by omega
      subst c
      exact hk hs

theorem swaps_between_of_mutual (s : Nat→Prop) {a b k : Nat}
    (hm : mutualReach s a b) (ha : a≤k) (hb : k<b) : s k := by
  by_contra hk
  have H := cut_forward s k hk hm.2 hb
  omega

theorem isolated_swap_no_path (s : Nat→Prop) (k : Nat)
    (hk : s k) (hp : k=0 ∨ ¬s (k-1)) (hn : ¬s (k+1)) :
    ¬reach s k (k+1) := by
  intro h
  have inv {x : Nat} (h : reach s k x) : x=k ∨ k+2≤x := by
    induction h with
    | refl => exact Or.inl rfl
    | @tail a b h' hab ih =>
      unfold beats at hab
      rcases ih with heq|ha
      · subst a
        rcases hab with ⟨hab, hnot⟩|⟨hab, heq,hs⟩
        · right
          by_contra hsmall
          exact hnot ⟨by omega,hk⟩
        · have hb : b=k-1 := by omega
          subst b
          rcases hp with hz|hp
          · omega
          · contradiction
      · right
        rcases hab with ⟨h,_⟩|⟨h,h',hs⟩
        · omega
        · have hlow : k+1 ≤ b := by omega
          by_contra hsmall
          have hb : b=k+1 := by omega
          exact hn (hb ▸ hs)
  have H := inv h
  omega

theorem sorted_cycle_iff (s : Nat→Prop) {a b c : Nat} (hab : a<b) (hbc : b<c) :
    ((beats s a b ∧ beats s b c ∧ beats s c a) ∨
       (beats s b a ∧ beats s c b ∧ beats s a c)) ↔
     b=a+1 ∧ c=b+1 ∧ s a ∧ s b := by
  unfold beats
  constructor
  · rintro (⟨_,_,⟨h,_⟩|⟨_,h,_⟩⟩|⟨(⟨h,_⟩|⟨_,h1,hs1⟩),(⟨h,_⟩|⟨_,h2,hs2⟩),_⟩)
    all_goals first | omega | exact ⟨h1,h2,hs1,hs2⟩
  · rintro ⟨h1,h2,hs1,hs2⟩
    exact Or.inr ⟨Or.inr ⟨hab,h1,hs1⟩, Or.inr ⟨hbc,h2,hs2⟩,
      Or.inl ⟨lt_trans hab hbc, by omega⟩⟩

theorem triple_mutual (s : Nat→Prop) (k : Nat) (h1 : s k) (h2 : s (k+1))
    {a b : Nat} (ha : k≤a ∧ a≤k+2) (hb : k≤b ∧ b≤k+2) :
    mutualReach s a b := by
  have e1 : reach s (k+1) k := ReflTransGen.single (Or.inr ⟨by omega,rfl,h1⟩)
  have e2 : reach s (k+2) (k+1) := ReflTransGen.single (Or.inr ⟨by omega,by omega,h2⟩)
  have e3 : reach s k (k+2) := ReflTransGen.single (Or.inl ⟨by omega,by omega⟩)
  have through (x : Nat) (hx : k≤x ∧ x≤k+2) : reach s k x ∧ reach s x k := by
    have H : x=k ∨ x=k+1 ∨ x=k+2 := by omega
    rcases H with rfl|rfl|rfl
    · exact ⟨ReflTransGen.refl,ReflTransGen.refl⟩
    · exact ⟨e3.trans e2,e1⟩
    · exact ⟨e3,e2.trans e1⟩
  exact ⟨(through a ha).2.trans (through b hb).1,
    (through b hb).2.trans (through a ha).1⟩

def p7Swaps : Finset Nat := {8,31,36,55,67,81,99,116,118,121,145,148,174,177,186,210,214,238,251,255,258,287,300,304,307,346,351,355,412,417,421,453,478,485,490,563,564,570,654,655,732,768,869,880,1019,1161,1341,1356,1535,1550,1582,1789,1821,2016,2048,2355,2450,2653,3000,3021,3371,3392,3585,3588,3829,3851,4069,4277,4299,4862,5416,5810,6284,6418,6523,7390,8263}

def p7S : Nat→Prop := fun k => k ∈ p7Swaps

theorem swap_count : p7Swaps.card=77 := by decide

theorem consecutive_certificate :
    p7Swaps.filter (fun k => k+1 ∈ p7Swaps) = {563,654} := by decide

theorem consecutive_iff (k : Nat) : p7S k ∧ p7S (k+1) ↔ k=563 ∨ k=654 := by
  have H := Finset.ext_iff.mp consecutive_certificate k
  simpa [p7S,Finset.mem_filter,Finset.mem_insert,Finset.mem_singleton] using H

theorem p7_sorted_triangles {a b c : Nat} (hab : a<b) (hbc : b<c) :
    ((beats p7S a b ∧ beats p7S b c ∧ beats p7S c a) ∨
       (beats p7S b a ∧ beats p7S c b ∧ beats p7S a c)) ↔
    (a=563 ∧ b=564 ∧ c=565) ∨ (a=654 ∧ b=655 ∧ c=656) := by
  rw [sorted_cycle_iff _ hab hbc]
  constructor
  · rintro ⟨rfl,rfl,ha,hb⟩
    have H := (consecutive_iff a).mp ⟨ha,hb⟩
    omega
  · rintro (⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩)
    · exact ⟨rfl,rfl,(consecutive_iff _).mpr (Or.inl rfl)⟩
    · exact ⟨rfl,rfl,(consecutive_iff _).mpr (Or.inr rfl)⟩

theorem p7_mutual_sorted {a b : Nat} (hab : a<b) :
    mutualReach p7S a b ↔ (563≤a ∧ b≤565) ∨ (654≤a ∧ b≤656) := by
  constructor
  · intro H
    have ha := swaps_between_of_mutual p7S H (k:=a) (by omega) hab
    by_cases hdist : a+2≤b
    · have ha1 := swaps_between_of_mutual p7S H (k:=a+1) (by omega) (by omega)
      have casesA := (consecutive_iff a).mp ⟨ha,ha1⟩
      have hbound : b≤a+2 := by
        by_contra hb
        have ha2 := swaps_between_of_mutual p7S H (k:=a+2) (by omega) (by omega)
        have casesB := (consecutive_iff (a+1)).mp ⟨ha1,ha2⟩
        omega
      omega
    · have heq : b=a+1 := by omega
      subst b
      by_cases hnext : p7S (a+1)
      · have := (consecutive_iff a).mp ⟨ha,hnext⟩
        omega
      · have hprev : a≠0 ∧ p7S (a-1) := by
          by_contra hn
          have hp : a=0 ∨ ¬p7S (a-1) := by tauto
          exact isolated_swap_no_path p7S a ha hp hnext H.1
        have e : a-1+1=a := by omega
        have hs : p7S (a-1+1) := by rw [e]; exact ha
        have := (consecutive_iff (a-1)).mp ⟨hprev.2,hs⟩
        omega
  · intro H
    rcases H with H|H
    · have hs := (consecutive_iff 563).mpr (Or.inl rfl)
      exact triple_mutual p7S 563 hs.1 hs.2 (by omega) (by omega)
    · have hs := (consecutive_iff 654).mpr (Or.inr rfl)
      exact triple_mutual p7S 654 hs.1 hs.2 (by omega) (by omega)

end RiisAdjacentTournament

#print axioms RiisAdjacentTournament.p7_sorted_triangles
#print axioms RiisAdjacentTournament.p7_mutual_sorted
