import Mathlib.Tactic

namespace KingGridFormal
abbrev V := Fin 9
def mask (u : V) : ℕ :=
  match u.val with
  | 0 => 26
  | 1 => 61
  | 2 => 50
  | 3 => 211
  | 4 => 495
  | 5 => 406
  | 6 => 152
  | 7 => 376
  | _ => 176

def adjacent (u v : V) : Bool := (mask u).testBit v.val

theorem adjacent_iff (u v : V) : adjacent u v = true ↔
  u ≠ v ∧ u.val / 3 ≤ v.val / 3 + 1 ∧ v.val / 3 ≤ u.val / 3 + 1 ∧
    u.val % 3 ≤ v.val % 3 + 1 ∧ v.val % 3 ≤ u.val % 3 + 1 := by
  fin_cases u <;> fin_cases v <;> decide

def rightOK : List V → Bool
  | [] => true
  | v::xs => !([true,false,true].isSublist (xs.map (adjacent v))) && rightOK xs

def valid (xs : List V) : Bool := rightOK xs && rightOK xs.reverse

theorem right_sublist {xs ys : List V} (h : xs.Sublist ys) :
    rightOK ys = true → rightOK xs = true := by
  induction h with
  | slnil => simp [rightOK]
  | cons a h ih =>
    intro hy
    simp [rightOK] at hy
    exact ih hy.2
  | cons_cons a h ih =>
    intro hy
    simp only [rightOK, Bool.and_eq_true, Bool.not_eq_true'] at *
    refine ⟨?_, ih hy.2⟩
    cases he : [true,false,true].isSublist (List.map (adjacent a) _) with
    | false => rfl
    | true =>
      have ht := List.isSublist_iff_sublist.mp he
      have hu := List.isSublist_iff_sublist.mpr (ht.trans (h.map (adjacent a)))
      rw [hy.1] at hu
      contradiction

theorem valid_sublist {xs ys : List V} (h : xs.Sublist ys) :
    valid ys = true → valid xs = true := by
  simp only [valid, Bool.and_eq_true]
  exact fun hy => ⟨right_sublist h hy.1, right_sublist h.reverse hy.2⟩

theorem right_suffix (l r : List V) (v : V) (h : rightOK (l ++ v::r) = true) :
    ¬ [true,false,true].Sublist (r.map (adjacent v)) := by
  have hv := right_sublist (List.sublist_append_right l (v::r)) h
  simp [rightOK] at hv
  intro hh
  have ht := List.isSublist_iff_sublist.mpr hh
  rw [hv.1] at ht
  contradiction

def front : ℕ → List (List V)
  | 0 => [[]]
  | n+1 => (front n).flatMap fun xs =>
    ((List.finRange 9).filter fun v => !(xs.contains v) && valid (xs ++ [v])).map
      fun v => xs ++ [v]

theorem complete (xs : List V) (hn : xs.Nodup) (hv : valid xs = true) :
    xs ∈ front xs.length := by
  induction xs using List.reverseRecOn with
  | nil => simp [front]
  | append_singleton xs v ih =>
    have hh := List.nodup_append.mp hn
    have hm : v ∉ xs := by
      intro hm
      exact hh.2.2 v hm v (by simp) rfl
    have hpre := valid_sublist (List.sublist_append_left xs [v]) hv
    rw [List.length_append, List.length_singleton, front]
    apply List.mem_flatMap.mpr
    refine ⟨xs, ih hh.1 hpre, List.mem_map.mpr ⟨v, List.mem_filter.mpr ⟨List.mem_finRange v, ?_⟩, rfl⟩⟩
    simp [hm, hv]

def noExt : ℕ → List V → Bool
  | 0, _ => false
  | n+1, xs => (List.finRange 9).all fun v =>
    xs.contains v || !valid (xs ++ [v]) || noExt n (xs ++ [v])

theorem noExt_sound (ys xs : List V) (hn : (xs ++ ys).Nodup)
    (hv : valid (xs ++ ys) = true) : noExt ys.length xs = false := by
  induction ys generalizing xs with
  | nil => rfl
  | cons v ys ih =>
    rw [List.length_cons, noExt]
    cases he : ((List.finRange 9).all fun w =>
      xs.contains w || !valid (xs ++ [w]) || noExt ys.length (xs ++ [w])) with
    | false => rfl
    | true =>
      have h := List.all_eq_true.mp he v (List.mem_finRange v)
      have hsub : (xs ++ [v]).Sublist (xs ++ v::ys) := by
        simp
      have hy := valid_sublist hsub hv
      have hnod : (xs ++ [v]).Nodup := hn.sublist hsub
      have hm : v ∉ xs := fun hh => (List.nodup_append.mp hnod).2.2 v hh v (by simp) rfl
      have hrec : noExt ys.length (xs ++ [v]) = false := ih (xs ++ [v])
        (by simpa using hn) (by simpa using hv)
      simp [hm,hy,hrec] at h

theorem right_characterization (xs : List V) :
    rightOK xs = true ↔ ∀ l v r, xs = l ++ v::r →
      ¬ [true,false,true].Sublist (r.map (adjacent v)) := by
  constructor
  · intro h l v r he
    rw [he] at h
    exact right_suffix l r v h
  · induction xs with
    | nil => simp [rightOK]
    | cons x xs ih =>
      intro h
      simp only [rightOK, Bool.and_eq_true, Bool.not_eq_true']
      constructor
      · cases ht : [true,false,true].isSublist (xs.map (adjacent x)) with
        | false => rfl
        | true => exact False.elim (h [] x xs rfl (List.isSublist_iff_sublist.mp ht))
      · apply ih
        intro l v r he
        exact h (x::l) v r (by simp [he])
        
theorem noOrderFromSoundPrefix (xs ys : List V) (hblock : noExt ys.length xs = true)
    (hn : (xs ++ ys).Nodup)
    (hr : ∀ l v r, xs ++ ys = l ++ v::r →
      ¬ [true,false,true].Sublist (r.map (adjacent v)))
    (hl : ∀ l v r, (xs ++ ys).reverse = l ++ v::r →
      ¬ [true,false,true].Sublist (r.map (adjacent v))) : False := by
  have hok : valid (xs++ys) = true := by
    simp only [valid, Bool.and_eq_true]
    exact ⟨(right_characterization (xs++ys)).mpr hr, (right_characterization (xs++ys).reverse).mpr hl⟩
  rw [noExt_sound ys xs hn hok] at hblock
  contradiction

def sym (s : Fin 8) (v : V) : V :=
  (match s.val with
  | 0 => ([0,1,2,3,4,5,6,7,8] : List V)
  | 1 => ([0,3,6,1,4,7,2,5,8] : List V)
  | 2 => ([6,7,8,3,4,5,0,1,2] : List V)
  | 3 => ([6,3,0,7,4,1,8,5,2] : List V)
  | 4 => ([2,1,0,5,4,3,8,7,6] : List V)
  | 5 => ([2,5,8,1,4,7,0,3,6] : List V)
  | 6 => ([8,7,6,5,4,3,2,1,0] : List V)
  | _ => ([8,5,2,7,4,1,6,3,0] : List V)
  ).getD v.val 0

set_option maxHeartbeats 0 in
theorem sym_inj (s : Fin 8) : Function.Injective (sym s) := by
  intro x y
  fin_cases s <;> fin_cases x <;> fin_cases y <;> decide

set_option maxHeartbeats 0 in
theorem sym_adj (s : Fin 8) (u v : V) :
    adjacent (sym s u) (sym s v) = adjacent u v := by
  fin_cases s <;> fin_cases u <;> fin_cases v <;> decide

def reps : List (V × V) := [(0,1),(0,2),(0,4),(0,5),(0,8),(1,0),(1,3),(1,4),(1,6),(1,7),(4,0),(4,1)]

set_option maxHeartbeats 0 in
theorem sym_rep (v w : V) (h : v ≠ w) :
    ∃ s : Fin 8, (sym s v,sym s w) ∈ reps := by
  fin_cases v <;> fin_cases w <;> (first | contradiction | decide)

theorem right_map (s : Fin 8) (xs : List V) : rightOK (xs.map (sym s)) = rightOK xs := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    simp only [List.map_cons, rightOK, List.map_map, Function.comp_def, ih, sym_adj]

theorem valid_map (s : Fin 8) (xs : List V) : valid (xs.map (sym s)) = valid xs := by
  simp only [valid, ← List.map_reverse, right_map]

set_option maxRecDepth 50000 in
set_option maxHeartbeats 0 in
theorem rep_block : ∀ p ∈ reps, noExt 7 [p.1,p.2] = true := by
  intro p hp
  simp only [reps, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | h
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rw [h]
    rfl

theorem obstruction (xs : List V) (hlen : xs.length = 9) (hn : xs.Nodup) :
    valid xs = false := by
  cases xs with
  | nil => simp at hlen
  | cons v xs =>
    cases xs with
    | nil => simp at hlen
    | cons w ys =>
      have hne : v ≠ w := by
        intro he
        subst w
        simp at hn
      obtain ⟨s, hs⟩ := sym_rep v w hne
      have hlen' : (ys.map (sym s)).length = 7 := by
        simp at hlen ⊢
        omega
      have hn' : ([sym s v,sym s w] ++ ys.map (sym s)).Nodup := by
        simpa using (List.Nodup.map (sym_inj s) hn)
      cases hv : valid (v::w::ys) with
      | false => rfl
      | true =>
        have hv' : valid ([sym s v,sym s w] ++ ys.map (sym s)) = true := by
          simpa using ((valid_map s (v::w::ys)).trans hv)
        have hh := noExt_sound (ys.map (sym s)) [sym s v,sym s w] hn' hv'
        rw [hlen',rep_block _ hs] at hh
        contradiction

theorem noDirectionalOrder (xs : List V) (hlen : xs.length = 9)
    (hn : xs.Nodup)
    (hr : ∀ l v r, xs = l ++ v::r → ¬ [true,false,true].Sublist (r.map (adjacent v)))
    (hl : ∀ l v r, xs.reverse = l ++ v::r →
      ¬ [true,false,true].Sublist (r.map (adjacent v))) : False := by
  have hok : valid xs = true := by
    simp only [valid, Bool.and_eq_true]
    exact ⟨(right_characterization xs).mpr hr, (right_characterization xs.reverse).mpr hl⟩
  rw [obstruction xs hlen hn] at hok
  contradiction

#print axioms adjacent_iff
#print axioms right_sublist
#print axioms valid_sublist
#print axioms right_suffix
#print axioms complete
#print axioms noExt_sound
#print axioms right_characterization
#print axioms noOrderFromSoundPrefix
#print axioms sym_inj
#print axioms sym_adj
#print axioms sym_rep
#print axioms right_map
#print axioms valid_map
#print axioms rep_block
#print axioms obstruction
#print axioms noDirectionalOrder
end KingGridFormal
