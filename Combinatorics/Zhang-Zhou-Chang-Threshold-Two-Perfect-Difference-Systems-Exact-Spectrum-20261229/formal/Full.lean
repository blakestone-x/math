import Mathlib.Tactic
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

namespace ThresholdTwoPSDSFormal

structure Block where
  a : ℕ
  b : ℕ
  c : ℕ
  deriving DecidableEq, Repr

def good (B : Block) : Prop := 0 < B.a ∧ B.a < B.b ∧ B.b < B.c

instance (B : Block) : Decidable (good B) := by unfold good; infer_instance

def differences (B : Block) : List ℕ :=
  [B.a,B.b,B.c,B.b-B.a,B.c-B.a,B.c-B.b]

def total (L : List Block) : List ℕ := L.flatMap differences

def psds (m : ℕ) (L : List Block) : Prop :=
  L.length = m ∧ (∀ B ∈ L, good B) ∧ (total L).Perm (List.range' 2 (6*m))

def completion (d : ℕ) : Block := ⟨d,d+2,2*d+3⟩

def leaveTail (d : ℕ) : List ℕ := [d,d+2,2*d+3,2,d+3,d+1]

theorem completion_good {d : ℕ} (hd : 4 ≤ d) : good (completion d) := by
  unfold good completion
  dsimp
  omega

theorem completion_differences (d : ℕ) : differences (completion d) = leaveTail d := by
  unfold differences completion leaveTail
  dsimp
  have h1 : d+2-d=2 := by omega
  have h2 : 2*d+3-d=d+3 := by omega
  have h3 : 2*d+3-(d+2)=d+1 := by omega
  rw [h1,h2,h3]

theorem completion_distinct {d : ℕ} (hd : 4 ≤ d) :
    (1 :: leaveTail d).Nodup := by
  simp [leaveTail,List.nodup_cons]; omega

theorem total_length (L : List Block) : (total L).length = 6*L.length := by
  induction L with
  | nil => rfl
  | cons B L ih =>
    simp only [total, List.flatMap_cons, List.length_append, List.length_cons]
    change 6 + (total L).length = 6*(L.length+1)
    omega

theorem complete_packing {m d : ℕ} (_hm : 1 ≤ m) (hd : 4 ≤ d) (L : List Block)
    (hg : ∀ B ∈ L, good B)
    (hp : (total L ++ 1 :: leaveTail d).Perm (List.range' 1 (6*m+1))) :
    psds m (completion d :: L) := by
  have hl := hp.length_eq
  simp only [List.length_append, List.length_cons, List.length_range'] at hl
  change (total L).length + 7 = 6*m+1 at hl
  rw [total_length] at hl
  refine ⟨by simp; omega, ?_, ?_⟩
  · intro B hB
    rcases List.mem_cons.mp hB with rfl|hB
    · exact completion_good hd
    · exact hg B hB
  · have h := List.perm_append_comm (l₁ := 1::leaveTail d) (l₂ := total L)
    have h2 := h.trans hp
    rw [List.range'_succ] at h2
    have h3 := h2.cons_inv
    change (leaveTail d ++ total L).Perm (List.range' 2 (6*m)) at h3
    simpa [total,completion_differences] using h3

def ins (x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::ins x ys

def sort : List ℕ → List ℕ
  | [] => []
  | x::xs => ins x (sort xs)

theorem ins_perm (x : ℕ) (L : List ℕ) : (ins x L).Perm (x::L) := by
  induction L with
  | nil => rfl
  | cons y ys ih =>
    rw [ins]
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap _ _ _)

theorem sort_perm (L : List ℕ) : (sort L).Perm L := by
  induction L with
  | nil => rfl
  | cons x xs ih => exact (ins_perm x (sort xs)).trans (ih.cons x)

theorem check_sound (m : ℕ) (L : List Block)
    (hL : L.length = m) (hg : L.all (fun B => decide (good B)) = true)
    (hs : sort (total L) = List.range' 2 (6*m)) :
    psds m L := by
  refine ⟨hL, ?_, ?_⟩
  · intro B hB
    exact of_decide_eq_true ((List.all_eq_true.mp hg) B hB)
  · exact (sort_perm (total L)).symm.trans (List.Perm.of_eq hs)

def witness5 : List Block := [⟨2,13,28⟩,⟨3,22,30⟩,⟨4,20,29⟩,⟨5,17,23⟩,⟨7,21,31⟩]

theorem verified5 : psds 5 witness5 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness6 : List Block := [⟨2,28,33⟩,⟨3,21,32⟩,⟨6,22,36⟩,⟨8,12,35⟩,⟨9,19,34⟩,⟨13,20,37⟩]

theorem verified6 : psds 6 witness6 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness7 : List Block := [⟨2,18,42⟩,⟨3,25,36⟩,⟨4,34,39⟩,⟨6,15,38⟩,⟨8,27,37⟩,⟨12,26,43⟩,⟨13,20,41⟩]

theorem verified7 : psds 7 witness7 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness8 : List Block := [⟨2,27,44⟩,⟨3,24,39⟩,⟨4,26,38⟩,⟨6,29,49⟩,⟨7,40,48⟩,⟨10,19,47⟩,⟨11,16,46⟩,⟨13,31,45⟩]

theorem verified8 : psds 8 witness8 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness9 : List Block := [⟨2,33,52⟩,⟨3,28,48⟩,⟨4,39,53⟩,⟨5,27,43⟩,⟨7,13,47⟩,⟨9,17,46⟩,⟨10,36,51⟩,⟨11,32,55⟩,⟨12,30,54⟩]

theorem verified9 : psds 9 witness9 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness10 : List Block := [⟨2,10,51⟩,⟨3,38,58⟩,⟨4,27,61⟩,⟨5,37,53⟩,⟨6,39,52⟩,⟨9,40,59⟩,⟨11,28,54⟩,⟨12,42,56⟩,⟨15,36,60⟩,⟨18,25,47⟩]

theorem verified10 : psds 10 witness10 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness11 : List Block := [⟨2,37,57⟩,⟨3,46,63⟩,⟨5,36,61⟩,⟨6,50,59⟩,⟨7,30,58⟩,⟨10,14,52⟩,⟨11,26,65⟩,⟨16,24,64⟩,⟨18,45,67⟩,⟨19,32,66⟩,⟨21,33,62⟩]

theorem verified11 : psds 11 witness11 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness12 : List Block := [⟨2,29,52⟩,⟨3,12,58⟩,⟨4,39,65⟩,⟨5,53,69⟩,⟨6,44,66⟩,⟨7,40,70⟩,⟨8,49,67⟩,⟨10,25,72⟩,⟨11,32,68⟩,⟨13,37,56⟩,⟨17,51,71⟩,⟨28,42,73⟩]

theorem verified12 : psds 12 witness12 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness13 : List Block := [⟨2,21,70⟩,⟨3,47,69⟩,⟨4,32,55⟩,⟨5,65,77⟩,⟨6,46,59⟩,⟨7,63,71⟩,⟨10,27,62⟩,⟨11,37,78⟩,⟨15,45,76⟩,⟨16,54,74⟩,⟨18,42,75⟩,⟨25,34,73⟩,⟨29,43,79⟩]

theorem verified13 : psds 13 witness13 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness14 : List Block := [⟨4,46,82⟩,⟨5,64,80⟩,⟨6,31,74⟩,⟨7,56,77⟩,⟨9,62,76⟩,⟨10,51,73⟩,⟨12,15,81⟩,⟨13,48,71⟩,⟨17,28,72⟩,⟨18,57,83⟩,⟨19,52,79⟩,⟨24,32,61⟩,⟨30,50,84⟩,⟨38,40,85⟩]

theorem verified14 : psds 14 witness14 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness15 : List Block := [⟨2,38,84⟩,⟨3,47,60⟩,⟨4,43,71⟩,⟨5,70,77⟩,⟨6,30,86⟩,⟨8,18,63⟩,⟨11,73,89⟩,⟨12,61,87⟩,⟨14,48,88⟩,⟨15,66,91⟩,⟨17,52,85⟩,⟨19,41,83⟩,⟨20,29,79⟩,⟨21,53,90⟩,⟨23,54,81⟩]

theorem verified15 : psds 15 witness15 := by
  apply check_sound
  · decide
  · decide
  · decide

def witness16 : List Block := [⟨3,56,75⟩,⟨4,52,96⟩,⟨5,59,69⟩,⟨6,79,94⟩,⟨7,9,90⟩,⟨8,39,86⟩,⟨11,66,82⟩,⟨12,42,74⟩,⟨13,38,89⟩,⟨14,35,84⟩,⟨17,60,97⟩,⟨18,68,95⟩,⟨22,45,85⟩,⟨24,58,91⟩,⟨26,46,87⟩,⟨28,57,93⟩]

theorem verified16 : psds 16 witness16 := by
  apply check_sound
  · decide
  · decide
  · decide

theorem small_existence {m : ℕ} (h5 : 5 ≤ m) (h16 : m ≤ 16) :
    ∃ L : List Block, psds m L := by
  interval_cases m
  · exact ⟨witness5, verified5⟩
  · exact ⟨witness6, verified6⟩
  · exact ⟨witness7, verified7⟩
  · exact ⟨witness8, verified8⟩
  · exact ⟨witness9, verified9⟩
  · exact ⟨witness10, verified10⟩
  · exact ⟨witness11, verified11⟩
  · exact ⟨witness12, verified12⟩
  · exact ⟨witness13, verified13⟩
  · exact ⟨witness14, verified14⟩
  · exact ⟨witness15, verified15⟩
  · exact ⟨witness16, verified16⟩

theorem all_large_conditional
    (source : ∀ m : ℕ, 17 ≤ m → ∃ d : ℕ, 4 ≤ d ∧
       ∃ L : List Block, (∀ B ∈ L, good B) ∧
         (total L ++ 1 :: leaveTail d).Perm (List.range' 1 (6*m+1)))
    {m : ℕ} (hm : 5 ≤ m) : ∃ L : List Block, psds m L := by
  by_cases h : m ≤ 16
  · exact small_existence hm h
  · obtain ⟨d,hd,L,hg,hp⟩ := source m (by omega)
    exact ⟨completion d :: L, complete_packing (by omega) hd L hg hp⟩

#print axioms completion_good
#print axioms completion_differences
#print axioms completion_distinct
#print axioms total_length
#print axioms complete_packing
#print axioms ins_perm
#print axioms sort_perm
#print axioms check_sound
#print axioms verified5
#print axioms verified6
#print axioms verified7
#print axioms verified8
#print axioms verified9
#print axioms verified10
#print axioms verified11
#print axioms verified12
#print axioms verified13
#print axioms verified14
#print axioms verified15
#print axioms verified16
#print axioms small_existence
#print axioms all_large_conditional
end ThresholdTwoPSDSFormal
