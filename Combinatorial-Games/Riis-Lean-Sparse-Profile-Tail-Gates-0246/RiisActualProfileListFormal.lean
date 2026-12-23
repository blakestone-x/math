import Mathlib
import RiisCatalogActualFormal
import RiisDescriptorCoverageFormal
noncomputable section
open Finset Classical
namespace RiisActualProfileList
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation
open RiisP16FiniteGates RiisDescriptorCoverage RiisCatalogActual

def comp (w : Bits) (j : Nat) : Comp := (j-ones w j,ones w j)
theorem len_comp (w : Bits) (j : Nat) : len (comp w j)=j := Nat.sub_add_cancel (ones_le w j)

def profileList (w : Bits) (n : Nat) : List Comp :=
  ((profile w n).sort (·≥·)).map (comp w)

theorem filter_comp (w : Bits) (j : Nat) (l : List Nat) :
    (l.map (comp w)).filter (fun c=>len c==j) =
      (l.filter (fun k=>k==j)).map (comp w) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons,List.filter_cons,len_comp]
    cases H:a==j <;> simp [H,ih]

theorem filter_nodup_eq (l : List Nat) (j : Nat) (hl : l.Nodup) :
    l.filter (fun k=>k==j)=if j∈l then [j] else [] := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have H:=List.nodup_cons.mp hl
    by_cases h:a=j
    · subst a
      simp [List.filter_cons,ih H.2,H.1]
    · have h' : (a==j)=false := by simp [h]
      have hh : ¬j=a := Ne.symm h
      simp [List.filter_cons,h',hh,ih H.2]

theorem actual_profile_represents (w : Bits) (n : Nat) :
    represents w n (profileList w n) := by
  intro j
  unfold profileList
  rw [filter_comp,filter_nodup_eq _ _ (sort_nodup _ _)]
  unfold datum
  by_cases H : 0 < j ∧ border w n j
  · have HA : j∈(profile w n).sort (·≥·) := (mem_sort _).mpr ((mem_profile _ _ _).mpr H)
    rw [if_pos HA,if_pos H]
    simp only [List.map_cons,List.map_nil,comp,Nat.sub_sub_self (ones_le w j)]
  · have HA : j∉(profile w n).sort (·≥·) := fun HH=>H ((mem_profile _ _ _).mp ((mem_sort _).mp HH))
    rw [if_neg HA,if_neg H]
    rfl

/-- Every genuine list is nonempty for positive length, with its full
    composition at the head. Other entries are exactly proper borders. -/
theorem full_is_head (w : Bits) (n : Nat) (hn : 0 < n) :
    (profileList w n).head?=some (comp w n) := by
  have HM : n∈profile w n := full_mem w n hn
  unfold profileList
  rw [List.head?_map]
  have H : ((profile w n).sort (·≥·)).head?=some n := by
    -- largest prefix length is n; the descending sorted list starts there
    have Hmax : ∀ k∈profile w n,k ≤ n := fun k hk=>((mem_profile _ _ _).mp hk).2.1
    have HS := sort_sorted (·≥·) (profile w n)
    have Hmem : n∈(profile w n).sort (·≥·) := (mem_sort _).mpr HM
    cases E : (profile w n).sort (·≥·) with
    | nil => simp [E] at Hmem
    | cons a l =>
      have ha' : a∈(profile w n).sort (·≥·) := by rw [E];exact List.mem_cons_self
      have ha : a∈profile w n := (mem_sort _).mp ha'
      have Hle := Hmax a ha
      rw [E] at HS Hmem
      have Hge : n ≤ a := by
        rcases List.mem_cons.mp Hmem with rfl|H
        · exact le_rfl
        · exact (List.pairwise_cons.mp HS).1 n H
      have he : a=n := le_antisymm Hle Hge
      simp [he]
  rw [H]
  rfl

end RiisActualProfileList
#print axioms RiisActualProfileList.actual_profile_represents
#print axioms RiisActualProfileList.full_is_head

