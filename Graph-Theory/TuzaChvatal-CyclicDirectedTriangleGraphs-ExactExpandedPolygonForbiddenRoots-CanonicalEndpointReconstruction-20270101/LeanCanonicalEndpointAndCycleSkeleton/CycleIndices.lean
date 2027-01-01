import Orientation
namespace TuzaCyclic
open Finset
def cycleAdjLinear (n:ℕ) (i j:Fin n) : Prop :=
  i.val+1=j.val ∨ j.val+1=i.val ∨ (i.val+1=n∧j.val=0) ∨ (j.val+1=n∧i.val=0)
def nextIndex (n:ℕ) (hn:0<n) (i:Fin n) : Fin n := ⟨(i.val+1)%n,Nat.mod_lt _ hn⟩
def prevIndex (n:ℕ) (hn:0<n) (i:Fin n) : Fin n := ⟨(i.val+n-1)%n,Nat.mod_lt _ hn⟩
theorem nextIndex_cases (n:ℕ) (hn:0<n) (i:Fin n) :
    (nextIndex n hn i).val=if i.val+1<n then i.val+1 else 0 := by
  unfold nextIndex
  by_cases h:i.val+1<n
  · simp [h,Nat.mod_eq_of_lt h]
  · have he:i.val+1=n:=by omega
    simp [he]
theorem prevIndex_cases (n:ℕ) (hn:0<n) (i:Fin n) :
    (prevIndex n hn i).val=if i.val=0 then n-1 else i.val-1 := by
  change (i.val+n-1)%n=if i.val=0 then n-1 else i.val-1
  by_cases h:i.val=0
  · simp [h,Nat.mod_eq_of_lt (by omega : n-1<n)]
  · have he:i.val+n-1=(i.val-1)+n:=by omega
    rw [show (i.val+n-1)%n=((i.val-1)+n)%n by rw [he]]
    simp [h,Nat.mod_eq_of_lt (by omega : i.val-1<n)]
theorem next_prev (n:ℕ) (hn:0<n) (i:Fin n) :
    nextIndex n hn (prevIndex n hn i)=i := by
  apply Fin.ext
  rw [nextIndex_cases,prevIndex_cases]
  split <;> split <;> omega
theorem prev_next (n:ℕ) (hn:0<n) (i:Fin n) :
    prevIndex n hn (nextIndex n hn i)=i := by
  apply Fin.ext
  rw [prevIndex_cases,nextIndex_cases]
  split <;> split <;> omega
theorem next_ne (n:ℕ) (hn:2≤n) (i:Fin n) : i≠nextIndex n (by omega) i := by
  intro h
  have hh:=congrArg Fin.val h
  rw [nextIndex_cases] at hh
  split at hh <;> omega
theorem cycleAdj_next (n:ℕ) (hn:2≤n) (i:Fin n) :
    cycleAdjLinear n i (nextIndex n (by omega) i) := by
  unfold cycleAdjLinear
  rw [nextIndex_cases]
  split <;> omega
theorem cycleAdj_symm (n:ℕ) (i j:Fin n) : cycleAdjLinear n i j↔cycleAdjLinear n j i := by
  unfold cycleAdjLinear
  tauto
theorem cycleAdj_no_triangle (n:ℕ) (hn:4≤n) (i j k:Fin n)
    (hij:cycleAdjLinear n i j) (hik:cycleAdjLinear n i k) (hjk:cycleAdjLinear n j k) : False := by
  unfold cycleAdjLinear at *
  rcases hij with h|h|h|h <;> rcases hik with h'|h'|h'|h' <;> rcases hjk with h''|h''|h''|h'' <;> omega
theorem cycleAdj_iff_next_or_prev (n:ℕ) (hn:2≤n) (i j:Fin n) :
    cycleAdjLinear n i j↔j=nextIndex n (by omega) i∨j=prevIndex n (by omega) i := by
  simp only [Fin.ext_iff,nextIndex_cases,prevIndex_cases,cycleAdjLinear]
  split <;> split <;> omega
theorem cycle_prev_next_distinct (n:ℕ) (hn:3≤n) (i:Fin n) :
    prevIndex n (by omega) i≠nextIndex n (by omega) i := by
  intro h
  have hh:=congrArg Fin.val h
  rw [prevIndex_cases,nextIndex_cases] at hh
  split at hh <;> split at hh <;> omega
end TuzaCyclic

#print axioms TuzaCyclic.cycleAdjLinear
#print axioms TuzaCyclic.nextIndex
#print axioms TuzaCyclic.prevIndex
#print axioms TuzaCyclic.nextIndex_cases
#print axioms TuzaCyclic.prevIndex_cases
#print axioms TuzaCyclic.next_prev
#print axioms TuzaCyclic.prev_next
#print axioms TuzaCyclic.next_ne
#print axioms TuzaCyclic.cycleAdj_next
#print axioms TuzaCyclic.cycleAdj_symm
#print axioms TuzaCyclic.cycleAdj_no_triangle
#print axioms TuzaCyclic.cycleAdj_iff_next_or_prev
#print axioms TuzaCyclic.cycle_prev_next_distinct
