import Chronological
import OMAStatements.S_arxiv_2109_09928

namespace A202062.LeftToSolve
open A202062.Counting
open OMA.S_arxiv_2109_09928

def toNatWord {n : Nat} (w : Fin n → Fin (n+1)) (i : Nat) : Nat :=
  if h : i < n then (w ⟨i,h⟩).val else 0

theorem toNatWord_apply {n : Nat} (w : Fin n → Fin (n+1)) (i : Fin n) :
    toNatWord w i.val = (w i).val := by simp [toNatWord, i.isLt]

theorem prefixAscents_eq {n : Nat} (w : Fin n → Fin (n+1)) (i : Fin n) :
    prefixAscents w i = ascEdges (toNatWord w) i.val := by
  classical
  let l := (List.range (i.val-1)).filter (fun j =>
      decide (toNatWord w j < toNatWord w (j+1)))
  have hl : l.Nodup := List.Nodup.filter _ List.nodup_range
  unfold prefixAscents
  have hs : {j : Nat | ∃ h : j+1 < i.val,
      w ⟨j,by omega⟩ < w ⟨j+1,by omega⟩} = (l.toFinset : Set Nat) := by
    ext j
    simp only [l, Set.mem_setOf_eq, Finset.mem_coe, List.mem_toFinset, List.mem_filter,
      List.mem_range, decide_eq_true_eq]
    constructor
    · rintro ⟨h,hlt⟩
      have hj : j < n := by omega
      have hj' : j+1 < n := by omega
      exact ⟨by omega, by simpa [toNatWord,hj,hj'] using hlt⟩
    · rintro ⟨h,hlt⟩
      have h' : j+1 < i.val := by omega
      have hj : j < n := by omega
      have hj' : j+1 < n := by omega
      exact ⟨h',by simpa [toNatWord,hj,hj'] using hlt⟩
  rw [hs, Set.ncard_coe_finset, List.toFinset_card_of_nodup hl]
  rfl

theorem pref_matches {n : Nat} (w : Fin n → Fin (n+1)) :
    Valid (pref (toNatWord w) n) ↔ IsAscentSequence w ∧ Avoids201 w := by
  unfold Valid IsAscentSequence Avoids201
  rw [pref_ascent,pref_avoids]
  constructor
  · rintro ⟨ha,hb⟩
    refine ⟨?_,?_⟩
    · intro i
      simpa only [toNatWord_apply, prefixAscents_eq] using ha i.val i.isLt
    · intro i j k hij hjk H
      apply hb i.val j.val k.val hij hjk k.isLt
      change (w j).val < (w k).val ∧ (w k).val < (w i).val at H
      simpa only [toNatWord_apply] using H
  · rintro ⟨ha,hb⟩
    refine ⟨?_,?_⟩
    · intro i hi
      have e : toNatWord w i = (w ⟨i,hi⟩).val := toNatWord_apply w ⟨i,hi⟩
      rw [e]
      simpa only [prefixAscents_eq] using ha ⟨i,hi⟩
    · intro i j k hij hjk hk H
      have hi' : i < n := by omega
      have hj' : j < n := by omega
      apply hb ⟨i,hi'⟩ ⟨j,hj'⟩ ⟨k,hk⟩ hij hjk
      change (w ⟨j,hj'⟩).val < (w ⟨k,hk⟩).val ∧
        (w ⟨k,hk⟩).val < (w ⟨i,hi'⟩).val
      simpa [toNatWord,hi',hj',hk] using H

theorem rises_le_length (w : List Nat) : rises w ≤ w.length := by
  induction w with
  | nil => simp [rises]
  | cons a w ih =>
    cases w with
    | nil => simp [rises]
    | cons b w =>
      simp only [rises, List.length_cons] at ih ⊢
      split <;> omega

theorem peak_bounds_of_mem {w : List Nat} {a : Nat} (h : a ∈ w) : a ≤ peak w := by
  induction w with
  | nil => simp at h
  | cons b w ih =>
    simp only [List.mem_cons, peak] at h ⊢
    rcases h with rfl | h
    · exact Nat.le_max_left _ _
    · exact (ih h).trans (Nat.le_max_right _ _)

def fromList {n : Nat} (l : List Nat) (hl : l.length = n) (ha : Ascent l) (i : Fin n) :
    Fin (n+1) :=
  ⟨l.reverse[i.val]'(by simpa [hl] using i.isLt), by
    have hm : l.reverse[i.val]'(by simpa [hl] using i.isLt) ∈ l := by
      rw [← List.mem_reverse]; exact List.getElem_mem _
    have p := peak_bounds_of_mem hm
    have q := (peak_le_rises ha).trans (rises_le_length l)
    omega⟩

theorem pref_fromList {n : Nat} (l : List Nat) (hl : l.length = n) (ha : Ascent l) :
    pref (toNatWord (fromList l hl ha)) n = l := by
  unfold pref
  have h : (List.ofFn fun i : Fin n => toNatWord (fromList l hl ha) i.val) = l.reverse := by
    apply List.ext_getElem (by simp [hl])
    intro i hi hj
    rw [List.getElem_ofFn,toNatWord_apply]
    rfl
  rw [h,List.reverse_reverse]

theorem pref_injective (n : Nat) :
    Function.Injective (fun w : Fin n → Fin (n+1) => pref (toNatWord w) n) := by
  intro a b h
  funext i
  apply Fin.ext
  have ij : n-1-i.val < n := by have := i.isLt; omega
  have H : (pref (toNatWord a) n)[n-1-i.val]? = (pref (toNatWord b) n)[n-1-i.val]? :=
    congrArg (fun w : List Nat => w[n-1-i.val]?) h
  rw [pref_entry _ ij, pref_entry _ ij] at H
  have hrev : n-1-(n-1-i.val)=i.val := by have := i.isLt; omega
  simpa only [hrev,toNatWord_apply,Option.some.injEq] using H

theorem count_eq_upstream (n : Nat) : countAvoiders n = (count n : Int) := by
  classical
  unfold countAvoiders count
  congr 1
  let s : Set (Fin n → Fin (n+1)) := {w | IsAscentSequence w ∧ Avoids201 w}
  let t : Set (List Nat) := (words n).toFinset
  change s.ncard = (words n).length
  have hcard : s.ncard = t.ncard := by
    apply Set.ncard_congr (fun w _ => pref (toNatWord w) n)
    · intro w hw
      have hv := (pref_matches w).mpr hw
      exact Finset.mem_coe.mpr (List.mem_toFinset.mpr (mem_words.mpr ⟨pref_length _ _, hv⟩))
    · intro a b ha hb e
      exact pref_injective n e
    · intro l hl
      have hm := mem_words.mp (List.mem_toFinset.mp (Finset.mem_coe.mp hl))
      let w := fromList l hm.1 hm.2.1
      have hword : pref (toNatWord w) n = l := pref_fromList _ _ _
      have hv : Valid (pref (toNatWord w) n) := hword.symm ▸ hm.2
      exact ⟨w,(pref_matches w).mp hv,hword⟩
  rw [hcard]
  exact (Set.ncard_coe_finset _).trans (List.toFinset_card_of_nodup (words_nodup n))

#print axioms count_eq_upstream

end A202062.LeftToSolve

