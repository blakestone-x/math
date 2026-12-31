import Std

/-!
Exact counting tree for 201-avoiding ascent sequences.
Words are stored in reverse chronological order; cons therefore appends a letter.
-/
namespace A202062.Counting

abbrev Word := List Nat

def peak : Word → Nat
  | [] => 0
  | a :: w => max a (peak w)

def rises : Word → Nat
  | [] => 0
  | [_] => 0
  | a :: b :: w => rises (b :: w) + if b < a then 1 else 0

/-- `forbidden w x` says an earlier descent straddles `x`. -/
def forbidden : Word → Nat → Bool
  | [], _ => false
  | b :: w, x => forbidden w x || (decide (b < x) && w.any (fun a => decide (x < a)))

def Avoids : Word → Prop
  | [] => True
  | b :: w => Avoids w ∧ forbidden w b = false

def Ascent : Word → Prop
  | [] => True
  | [b] => b = 0
  | a :: b :: w => Ascent (b :: w) ∧ a ≤ rises (b :: w) + 1

def Valid (w : Word) : Prop := Ascent w ∧ Avoids w

private theorem le_peak_of_mem {w : Word} {a : Nat} (h : a ∈ w) : a ≤ peak w := by
  induction w with
  | nil => simp at h
  | cons b w ih =>
    simp only [List.mem_cons] at h
    simp only [peak]
    rcases h with rfl | h
    · exact Nat.le_max_left .. 
    · exact Nat.le_trans (ih h) (Nat.le_max_right ..)

private theorem peak_mem {w : Word} (h : w ≠ []) : peak w ∈ w := by
  induction w with
  | nil => contradiction
  | cons b w ih =>
    cases w with
    | nil => simp [peak]
    | cons a tail =>
      simp only [peak] at *
      by_cases hb : max a (peak tail) ≤ b
      · simp [Nat.max_eq_left hb]
      · simp only [Nat.max_eq_right (by omega : b ≤ max a (peak tail))]
        exact List.mem_cons_of_mem _ (ih (by simp))

private theorem any_gt_peak (w : Word) (x : Nat) :
    w.any (fun a => decide (x < a)) = true ↔ x < peak w := by
  simp only [List.any_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨a, ha, h⟩
    exact Nat.lt_of_lt_of_le h (le_peak_of_mem ha)
  · intro h
    cases w with
    | nil => simp [peak] at h
    | cons a w => exact ⟨_, peak_mem (by simp), h⟩

theorem forbidden_cons (b : Nat) (w : Word) (x : Nat) :
    forbidden (b :: w) x = true ↔ forbidden w x = true ∨ (b < x ∧ x < peak w) := by
  simp only [forbidden, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, any_gt_peak]

theorem forbidden_above_peak {w : Word} {x : Nat} (h : peak w ≤ x) :
    forbidden w x = false := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [← Bool.not_eq_true, forbidden_cons]
    simp only [peak, Nat.max_le] at h
    rw [ih h.2]
    simp [Nat.not_lt.mpr h.2]

private theorem last_le_peak {b : Nat} {w : Word} : b ≤ peak (b :: w) :=
  Nat.le_max_left ..

theorem peak_le_rises {w : Word} (hw : Ascent w) : peak w ≤ rises w := by
  induction w with
  | nil => decide
  | cons b w ih =>
    cases w with
    | nil => simp [Ascent] at hw; simp [hw, peak, rises]
    | cons a tail =>
      change Ascent (a :: tail) ∧ b ≤ rises (a :: tail) + 1 at hw
      have h := ih hw.1
      change max b (peak (a :: tail)) ≤ rises (a :: tail) + (if a < b then 1 else 0)
      have ha : a ≤ peak (a :: tail) := last_le_peak
      by_cases hab : a < b
      · simp [hab, Nat.max_le]; omega
      · simp [hab, Nat.max_le]; omega

def legalBelow (w : Word) : List Nat :=
  (List.range (peak w)).filter (fun b => !forbidden w b)

theorem mem_legalBelow {w : Word} {x : Nat} :
    x ∈ legalBelow w ↔ x < peak w ∧ forbidden w x = false := by
  simp [legalBelow]

/-- The old last entry bounds every admissible new letter strictly below the old maximum. -/
theorem low_le_last {b x : Nat} {w : Word} (hx : x ∈ legalBelow (b :: w)) : x ≤ b := by
  obtain ⟨hle, hforb⟩ := mem_legalBelow.mp hx
  by_cases hh : x ≤ b
  · exact hh
  have h : b < x := by omega
  have hp : x < peak w := by rw [peak, Nat.max_def] at hle; split at hle <;> omega
  have := (forbidden_cons b w x).2 (Or.inr ⟨h, hp⟩)
  simp [hforb] at this

def state (w : Word) : Nat × Nat × Bool :=
  (legalBelow w |>.length, rises w + 1 - peak w,
    match w with | [] => false | last :: _ => decide (last = peak w))

def children (w : Word) : List Word :=
  ((List.range (rises w + 2)).filter (fun b => !forbidden w b)).map (· :: w)

theorem mem_children {w : Word} {x : Nat} (hn : w ≠ []) (hw : Valid w) :
    x :: w ∈ children w ↔ Valid (x :: w) := by
  cases w with
  | nil => contradiction
  | cons a l =>
    rcases hw with ⟨ha, hb⟩
    simp only [children, List.mem_map, List.mem_filter, List.mem_range, Bool.not_eq_true',
      List.cons.injEq, and_true, exists_eq_right]
    change (x < rises (a :: l) + 2 ∧ forbidden (a :: l) x = false) ↔
      (Ascent (a :: l) ∧ x ≤ rises (a :: l) + 1) ∧
        (Avoids (a :: l) ∧ forbidden (a :: l) x = false)
    simp [ha, hb]
    omega

/-- Enumerate every length exactly by recursively appending a legal letter. -/
def words : Nat → List Word
  | 0 => [[]]
  | 1 => [[0]]
  | n + 2 => (words (n+1)).flatMap children

theorem mem_words {w : Word} {n : Nat} :
    w ∈ words n ↔ w.length = n ∧ Valid w := by
  induction n generalizing w with
  | zero => cases w <;> simp [words, Valid, Ascent, Avoids]
  | succ n ih =>
    cases n with
    | zero => cases w with
      | nil => simp [words]
      | cons b w =>
        cases w <;> simp [words, Valid, Ascent, Avoids, forbidden]
    | succ n =>
      cases w with
      | nil => simp [words, children]
      | cons b w =>
        have hn : w.length = n+1 → w ≠ [] := by intro h e; simp [e] at h
        rw [words, List.mem_flatMap]
        constructor
        · rintro ⟨a, ha, hc⟩
          have ⟨hl, hv⟩ := ih.mp ha
          have he : a = w := by
            simp [children] at hc
            obtain ⟨x, _, h⟩ := hc
            exact h.2
          subst a
          exact ⟨by simp [hl], (mem_children (hn hl) hv).mp hc⟩
        · rintro ⟨hl, hv⟩
          have hl' : w.length = n+1 := by simpa using hl
          have hv' : Valid w := by
            cases w with
            | nil => simp at hl'
            | cons a l => exact ⟨hv.1.1, hv.2.1⟩
          exact ⟨w, ih.mpr ⟨hl', hv'⟩, (mem_children (hn hl') hv').mpr hv⟩


theorem legalBelow_low {w : Word} {x : Nat} (hx : x < peak w) :
    legalBelow (x :: w) = (legalBelow w).filter (fun y => decide (y ≤ x)) := by
  unfold legalBelow
  rw [peak, Nat.max_eq_right (Nat.le_of_lt hx), List.filter_filter]
  apply List.filter_congr
  intro y hy
  have hy' := List.mem_range.mp hy
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.not_eq_true', Bool.and_eq_true, decide_eq_true_eq]
  simp only [← Bool.not_eq_true, forbidden_cons, hy', and_true, not_or, Nat.not_lt]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> exact ⟨h₂,h₁⟩

theorem legalBelow_high {w : Word} {x : Nat} (hx : peak w ≤ x) :
    legalBelow (x :: w) = legalBelow w ++ (List.range (x - peak w)).map (peak w + ·) := by
  have he : x = peak w + (x - peak w) := by omega
  have hr : List.range x = List.range (peak w) ++ (List.range (x - peak w)).map (peak w + ·) := by
    conv => lhs; rw [he]
    exact List.range_add
  unfold legalBelow
  rw [peak, Nat.max_eq_left hx, hr, List.filter_append]
  congr 1
  · apply List.filter_congr
    intro y hy
    have hy' := List.mem_range.mp hy
    apply Bool.eq_iff_iff.mpr
    have hxy : ¬ x < y := by omega
    simp only [Bool.not_eq_true', ← Bool.not_eq_true, forbidden_cons, hxy, false_and, or_false]
  · apply List.filter_eq_self.mpr
    intro y hy
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hy
    have h := forbidden_above_peak (w := w) (x := peak w + i) (by omega)
    have hi' := List.mem_range.mp hi
    rw [Bool.not_eq_true', ← Bool.not_eq_true, forbidden_cons, h]
    simp only [Bool.false_eq_true, false_or, not_and]
    omega

private theorem length_filter_le_getElem (l : List Nat) (h : l.Pairwise (· < ·))
    (k : Nat) (hk : k < l.length) : (l.filter (fun x => decide (x ≤ l[k]))).length = k+1 := by
  induction l generalizing k with
  | nil => simp at hk
  | cons a l ih =>
    have ⟨ha, hl⟩ := List.pairwise_cons.mp h
    cases k with
    | zero =>
      have he : (l.filter (fun x => decide (x ≤ a))) = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro x hx
        have := ha x hx
        simp; omega
      simpa using ha
    | succ k =>
      have hk' : k < l.length := by simpa using hk
      have hklt := ha _ (List.getElem_mem hk')
      simp only [List.getElem_cons_succ, List.filter_cons]
      split
      · simp only [List.length_cons]; exact congrArg (· + 1) (ih hl k hk')
      · rename_i h; exact (h (decide_eq_true (Nat.le_of_lt hklt))).elim

/-- All three transition rules, proved as an ordered list equality (multiplicities retained). -/
def step (q : Nat × Nat × Bool) : List (Nat × Nat × Bool) :=
  let (a,s,h) := q
  (List.range a).map (fun i => (i+1,s,false)) ++
    ((a,s + (if h then 0 else 1),true) ::
      (List.range s).map (fun j => (a+(j+1),s+1-(j+1),true)))

private theorem low_branch {w : Word} {a : Nat} (i : Nat)
    (hi : i < (legalBelow (a :: w)).length) :
    state ((legalBelow (a :: w))[i] :: a :: w) =
      (i+1, (state (a :: w)).2.1, false) := by
  let l := legalBelow (a :: w)
  let b := l[i]
  have hb := List.getElem_mem (l := l) hi
  have hb' := (mem_legalBelow.mp hb).1
  have hba := low_le_last hb
  have hnd : l.Pairwise (· < ·) := List.Pairwise.filter _ List.pairwise_lt_range
  have hrank := length_filter_le_getElem l hnd i hi
  change ((legalBelow (b :: a :: w)).length, rises (b :: a :: w) + 1 - peak (b :: a :: w),
      decide (b = peak (b :: a :: w))) = _
  rw [legalBelow_low hb', peak, Nat.max_eq_right (by omega : b ≤ peak (a :: w))]
  have hr : rises (b :: a :: w) = rises (a :: w) := by
    change rises (a :: w) + (if a < b then 1 else 0) = _
    have hna : ¬ a < b := Nat.not_lt.mpr hba
    rw [if_neg hna, Nat.add_zero]
  rw [hr, decide_eq_false (by omega : b ≠ peak (a :: w))]
  exact congrArg (fun n => (n,rises (a :: w) + 1 - peak (a :: w),false)) hrank

private theorem mid_branch (a : Nat) (w : Word) (hw : Ascent (a :: w)) :
    state (peak (a :: w) :: a :: w) =
      ((state (a :: w)).1, (state (a :: w)).2.1 + (if (state (a :: w)).2.2 then 0 else 1), true) := by
  let m := peak (a :: w)
  let r := rises (a :: w)
  have hma : a ≤ m := last_le_peak
  have hpeak : peak (m :: a :: w) = m := by
    change max m m = m
    exact Nat.max_self _
  change ((legalBelow (m :: a :: w)).length,
    (r + (if a < m then 1 else 0)) + 1 - peak (m :: a :: w),
    decide (m = peak (m :: a :: w))) =
    ((legalBelow (a :: w)).length, r + 1 - m + (if decide (a = m) then 0 else 1), true)
  rw [legalBelow_high (show peak (a :: w) ≤ m from Nat.le_refl _), hpeak]
  have h₀ : r ≥ m := peak_le_rises hw
  have hdiff : m - peak (a :: w) = 0 := Nat.sub_self _
  simp only [hdiff, List.range_zero, List.map_nil, List.append_nil, decide_true, Prod.mk.injEq,
    true_and, and_true, decide_eq_true_eq]
  by_cases h : a = m
  · have hn : ¬ a < m := by omega
    rw [if_neg hn, if_pos h]
    simp
  · have hlt : a < m := by omega
    simp only [h, hlt, if_false, if_true]
    omega

private theorem high_branch (a : Nat) (w : Word) (j : Nat) (hj : 0 < j)
    (hw : Ascent (a :: w)) :
    state ((peak (a :: w)+j) :: a :: w) =
      ((state (a :: w)).1+j, (state (a :: w)).2.1+1-j, true) := by
  have hm := peak_le_rises hw
  have ha : a ≤ peak (a :: w) := last_le_peak
  have hx : peak (a :: w) ≤ peak (a :: w)+j := by omega
  have hx' : a < peak (a :: w)+j := by omega
  change ((legalBelow ((peak (a :: w)+j) :: a :: w)).length, rises ((peak (a :: w)+j) :: a :: w)+1 -
      peak ((peak (a :: w)+j) :: a :: w), decide (peak (a :: w)+j = peak ((peak (a :: w)+j) :: a :: w))) = _
  have hp : peak ((peak (a :: w)+j) :: a :: w) = peak (a :: w)+j := Nat.max_eq_left hx
  have hr : rises ((peak (a :: w)+j) :: a :: w) = rises (a :: w)+1 := by
    change rises (a :: w) + (if a < peak (a :: w)+j then 1 else 0) = _
    simp [hx']
  rw [legalBelow_high hx, hp, hr]
  simp only [List.length_append, List.length_map, List.length_range, Nat.add_sub_cancel_left,
    decide_true, state, Prod.mk.injEq, and_true, true_and]
  omega

theorem children_states (a : Nat) (w : Word) (hw : Ascent (a :: w)) :
    (children (a :: w)).map state = step (state (a :: w)) := by
  let l := a :: w
  let m := peak l
  let s := rises l + 1 - m
  have hle : m ≤ rises l := peak_le_rises hw
  have hr : List.range (rises l + 2) =
      List.range m ++ (List.range (s+1)).map (m + ·) := by
    have hh : rises l + 2 = m + (s + 1) := by dsimp [s]; omega
    rw [hh, List.range_add]
  have hfilter : ((List.range (s+1)).map (m + ·)).filter (fun b => !forbidden l b) =
      (List.range (s+1)).map (m + ·) := by
    apply List.filter_eq_self.mpr
    intro b hb
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hb
    simp [forbidden_above_peak (by omega : peak l ≤ m+i)]
  change (((List.range (rises l + 2)).filter (fun b => !forbidden l b)).map (· :: l)).map state = _
  rw [hr, List.filter_append, hfilter]
  simp only [List.map_map, List.map_append]
  change (legalBelow l).map (fun i => state (i :: l)) ++
    ((List.range (s+1)).map (fun i => state ((m+i) :: l))) = _
  rw [List.range_succ_eq_map]
  simp only [List.map_cons, List.map_map, Nat.add_zero]
  have hlo : (legalBelow l).map (fun b => state (b :: l)) =
      (List.range (legalBelow l).length).map (fun i => (i+1,s,false)) := by
    apply List.ext_getElem
    · simp
    · intro i hi₁ hi₂
      simp only [List.getElem_map, List.getElem_range]
      exact low_branch i (by simpa using hi₁)
  have hhi : (List.range s).map (fun j => state ((m+(j+1)) :: l)) =
      (List.range s).map (fun j => ((legalBelow l).length+(j+1),s+1-(j+1),true)) := by
    apply List.map_congr_left
    intro j _
    exact high_branch a w (j+1) (by omega) hw
  change (legalBelow l).map (fun i => state (i :: l)) ++
    (state (m :: l) :: (List.range s).map (fun j => state ((m+(j+1)) :: l))) = _
  rw [hlo, mid_branch a w hw, hhi]
  rfl


theorem forbidden_iff_descent {w : Word} {x : Nat} :
    forbidden w x = true ↔ ∃ lo hi, lo < x ∧ x < hi ∧ List.Sublist [lo,hi] w := by
  induction w with
  | nil => simp [forbidden]
  | cons b w ih =>
    rw [forbidden_cons, ih]
    constructor
    · rintro (⟨lo, hi, h₁, h₂, h⟩ | ⟨h₁,h₂⟩)
      · exact ⟨lo,hi,h₁,h₂,h.cons b⟩
      · have hp : List.Sublist [peak w] w := List.singleton_sublist.mpr (peak_mem (by
          intro he; simp [he, peak] at h₂))
        exact ⟨b,peak w,h₁,h₂,hp.cons_cons b⟩
    · rintro ⟨lo,hi,h₁,h₂,h⟩
      cases h with
      | cons _ h => exact Or.inl ⟨lo,hi,h₁,h₂,h⟩
      | cons_cons _ h =>
        exact Or.inr ⟨h₁, Nat.lt_of_lt_of_le h₂ (le_peak_of_mem (List.singleton_sublist.mp h))⟩

/-- Reversing the word puts the occurrence's middle, small, large entries in that order. -/
theorem avoids_iff_no_sublist {w : Word} :
    Avoids w ↔ ¬ ∃ mid lo hi, lo < mid ∧ mid < hi ∧ List.Sublist [mid,lo,hi] w := by
  induction w with
  | nil => simp [Avoids]
  | cons b w ih =>
    rw [Avoids, ih, ← Bool.not_eq_true, forbidden_iff_descent]
    constructor
    · rintro ⟨hw, hb⟩ ⟨mid,lo,hi,h₁,h₂,h⟩
      cases h with
      | cons _ h => exact hw ⟨mid,lo,hi,h₁,h₂,h⟩
      | cons_cons _ h => exact hb ⟨lo,hi,h₁,h₂,h⟩
    · intro h
      exact ⟨fun ⟨mid,lo,hi,h₁,h₂,hs⟩ => h ⟨mid,lo,hi,h₁,h₂,hs.cons b⟩,
        fun ⟨lo,hi,h₁,h₂,hs⟩ => h ⟨b,lo,hi,h₁,h₂,hs.cons_cons b⟩⟩

private theorem children_nodup (w : Word) : (children w).Nodup := by
  unfold children List.Nodup
  rw [List.pairwise_map]
  apply List.Pairwise.imp_of_mem _ (List.filter_sublist.nodup List.nodup_range)
  simp

private theorem of_mem_children {w u : Word} (h : u ∈ children w) : u.tail = w := by
  simp [children] at h
  obtain ⟨x, _, rfl⟩ := h
  rfl

private theorem flatMap_children_nodup {l : List Word} (h : l.Nodup) :
    (l.flatMap children).Nodup := by
  induction l with
  | nil => simp
  | cons w l ih =>
    obtain ⟨hn, hl⟩ := List.nodup_cons.mp h
    rw [List.flatMap_cons]
    apply List.pairwise_append.mpr
    refine ⟨children_nodup w, ih hl, ?_⟩
    intro a ha b hb e
    obtain ⟨u, hu, hm⟩ := List.mem_flatMap.mp hb
    subst b
    have he := (of_mem_children ha).symm.trans (of_mem_children hm)
    exact hn (he ▸ hu)

theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ n =>
      rw [words]
      exact flatMap_children_nodup ih

/-- State list for nonempty words of length `n+1`, retaining every copy of a label. -/
def levels : Nat → List (Nat × Nat × Bool)
  | 0 => [(0,1,true)]
  | n+1 => (levels n).flatMap step

theorem states_eq_levels (n : Nat) : (words (n+1)).map state = levels n := by
  have flatMap_congr {α β : Type} {f g : α → List β} (l : List α)
      (h : ∀ a ∈ l, f a = g a) : l.flatMap f = l.flatMap g := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      simp only [List.flatMap_cons]
      rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]
  induction n with
  | zero => decide
  | succ n ih =>
    rw [words, levels, ← ih, List.flatMap_map, List.map_flatMap]
    apply flatMap_congr
    intro w hw
    have ⟨hl, hv⟩ := mem_words.mp hw
    cases w with
    | nil => simp at hl
    | cons a w => exact children_states a w hv.1

/-- Number of all 201-avoiding ascent sequences, including the empty sequence. -/
def count (n : Nat) : Nat := (words n).length

/-- The compact tree gives the genuine counts at every length, not just a numerical prefix. -/
theorem count_eq_levels_length (n : Nat) : count (n+1) = (levels n).length := by
  rw [← states_eq_levels, List.length_map]
  rfl

theorem initial_counts : (List.range 5).map count = [1,1,2,5,15] := by decide


end A202062.Counting


#print axioms A202062.Counting.forbidden_cons
#print axioms A202062.Counting.forbidden_above_peak
#print axioms A202062.Counting.peak_le_rises
#print axioms A202062.Counting.mem_legalBelow
#print axioms A202062.Counting.low_le_last
#print axioms A202062.Counting.mem_children
#print axioms A202062.Counting.mem_words
#print axioms A202062.Counting.legalBelow_low
#print axioms A202062.Counting.legalBelow_high
#print axioms A202062.Counting.children_states
#print axioms A202062.Counting.forbidden_iff_descent
#print axioms A202062.Counting.avoids_iff_no_sublist
#print axioms A202062.Counting.words_nodup
#print axioms A202062.Counting.states_eq_levels
#print axioms A202062.Counting.count_eq_levels_length
#print axioms A202062.Counting.initial_counts
