import Mathlib.Tactic
namespace ReservoirRecordsFormal
def wet (f : Nat → Nat) (n i : Nat) : Prop :=
  (∃ j, j < i ∧ f i < f j) ∧ (∃ j, i < j ∧ j < n ∧ f i < f j)
def leftRecord (f : Nat → Nat) (i : Nat) : Prop :=
  ∀ j < i, f j ≤ f i
def rightRecord (f : Nat → Nat) (n i : Nat) : Prop :=
  ∀ j, i < j → j < n → f j ≤ f i
def maximum (f : Nat → Nat) (n M : Nat) : Prop :=
  M < n ∧ ∀ j < n, j ≠ M → f j < f M
def reservoir (f : Nat → Nat) (n a b : Nat) : Prop :=
  a+2 ≤ b ∧ b < n ∧ ¬ wet f n a ∧ ¬ wet f n b ∧
  ∀ i, a < i → i < b → wet f n i
def leftBlock (f : Nat → Nat) (a b : Nat) : Prop :=
  a+2 ≤ b ∧ leftRecord f a ∧ leftRecord f b ∧
  ∀ i, a < i → i < b → ¬leftRecord f i
def rightBlock (f : Nat → Nat) (n a b : Nat) : Prop :=
  a+2 ≤ b ∧ rightRecord f n a ∧ rightRecord f n b ∧
  ∀ i, a < i → i < b → ¬rightRecord f n i
theorem max_dry {f n M} (hM : maximum f n M) : ¬ wet f n M := by
 intro h
 obtain ⟨j,hj,hlt⟩ := h.1
 have hn : j<n := lt_trans hj hM.1
 have hneq : j ≠ M := by omega
 exact (not_lt_of_ge (hM.2 j hn hneq).le) hlt
theorem max_left {f n M} (hM : maximum f n M) : leftRecord f M := by
 intro j hj
 exact (hM.2 j (lt_trans hj hM.1) (ne_of_lt hj)).le
theorem max_right {f n M} (hM : maximum f n M) : rightRecord f n M := by
 intro j hj hn
 exact (hM.2 j hn (ne_of_gt hj)).le
theorem wet_left_iff {f n M i} (hM : maximum f n M) (hi : i < M) :
 wet f n i ↔ ¬leftRecord f i := by
 constructor
 · intro h hr
   obtain ⟨j,hj,hf⟩ := h.1
   exact (not_lt_of_ge (hr j hj)) hf
 · intro h
   unfold leftRecord at h
   push Not at h
   obtain ⟨j,hj,hf⟩ := h
   exact ⟨⟨j,hj,hf⟩,⟨M,hi,hM.1,hM.2 i (lt_trans hi hM.1) (ne_of_lt hi)⟩⟩
theorem wet_right_iff {f n M i} (hM : maximum f n M) (hi : M < i) (hin : i < n) :
 wet f n i ↔ ¬rightRecord f n i := by
 constructor
 · intro h hr
   obtain ⟨j,hj,hn,hf⟩ := h.2
   exact (not_lt_of_ge (hr j hj hn)) hf
 · intro h
   unfold rightRecord at h
   push Not at h
   obtain ⟨j,hj,hn,hf⟩ := h
   exact ⟨⟨M,hi,hM.2 i hin (ne_of_gt hi)⟩,⟨j,hj,hn,hf⟩⟩
theorem dry_left_iff {f n M i} (hM : maximum f n M) (hi : i ≤ M) :
 ¬wet f n i ↔ leftRecord f i := by
 by_cases he : i=M
 · subst i
   exact ⟨fun _ => max_left hM, fun _ => max_dry hM⟩
 · rw [wet_left_iff hM (lt_of_le_of_ne hi he)]
   exact not_not
theorem dry_right_iff {f n M i} (hM : maximum f n M) (hi : M ≤ i) (hin : i<n) :
 ¬wet f n i ↔ rightRecord f n i := by
 by_cases he : i=M
 · subst i
   exact ⟨fun _ => max_right hM, fun _ => max_dry hM⟩
 · rw [wet_right_iff hM (lt_of_le_of_ne hi (Ne.symm he)) hin]
   exact not_not
theorem reservoir_record_blocks {f n M a b} (hM : maximum f n M) :
 reservoir f n a b ↔
 (b ≤ M ∧ leftBlock f a b) ∨ (M ≤ a ∧ b < n ∧ rightBlock f n a b) := by
 constructor
 · rintro ⟨hab,hbn,hwa,hwb,hw⟩
   by_cases hbM : b ≤ M
   · left
     refine ⟨hbM,hab,(dry_left_iff hM (by omega)).mp hwa,(dry_left_iff hM hbM).mp hwb,?_⟩
     intro i hia hib
     exact (wet_left_iff hM (by omega)).mp (hw i hia hib)
   · right
     have hMa : M ≤ a := by
       by_contra! h
       exact max_dry hM (hw M h (by omega))
     refine ⟨hMa,hbn,hab,(dry_right_iff hM hMa (by omega)).mp hwa,
       (dry_right_iff hM (by omega) hbn).mp hwb,?_⟩
     intro i hia hib
     exact (wet_right_iff hM (by omega) (by omega)).mp (hw i hia hib)
 · intro h
   rcases h with ⟨hbM,hab,ha,hb,hi⟩ | ⟨hMa,hbn,hab,ha,hb,hi⟩
   · refine ⟨hab,lt_of_le_of_lt hbM hM.1,
      (dry_left_iff hM (by omega)).mpr ha,(dry_left_iff hM hbM).mpr hb,?_⟩
     intro i hia hib
     exact (wet_left_iff hM (by omega)).mpr (hi i hia hib)
   · refine ⟨hab,hbn,(dry_right_iff hM hMa (by omega)).mpr ha,
       (dry_right_iff hM (by omega) hbn).mpr hb,?_⟩
     intro i hia hib
     exact (wet_right_iff hM (by omega) (by omega)).mpr (hi i hia hib)
theorem blocks_disjoint_sides {f n M a b} (hl : b ≤ M ∧ leftBlock f a b)
 (hr : M ≤ a ∧ b < n ∧ rightBlock f n a b) : False := by
 have hh := hl.2.1
 omega
theorem reservoir_width (a b : Nat) :
  (Finset.Ioo a b).card = b-a-1 := by
 simp [Nat.card_Ioo]
theorem block_values_left {f a b} (h : leftBlock f a b) :
 ∀ i, a ≤ i → i < b → f i ≤ f a := by
 intro i
 induction i using Nat.strong_induction_on with
 | h i ih =>
   intro hai hib
   by_cases he : i=a
   · subst i; exact le_rfl
   · have hn := h.2.2.2 i (lt_of_le_of_ne hai (Ne.symm he)) hib
     unfold leftRecord at hn
     push Not at hn
     obtain ⟨j,hji,hf⟩ := hn
     by_cases hja : j<a
     · exact le_trans hf.le (h.2.1 j hja)
     · exact le_trans hf.le (ih j hji (by omega) (by omega))
theorem next_record_increases {f a b} (h : leftBlock f a b) (hne : f a ≠ f b) :
 f a < f b := by
 have hab : a < b := by have hh:=h.1; omega
 exact lt_of_le_of_ne (h.2.2.1 a hab) hne
theorem block_values_right {f n a b} (h : rightBlock f n a b) :
 ∀ i, a < i → i ≤ b → f i ≤ f b := by
 have aux : ∀ k i, b - i = k → a < i → i ≤ b → f i ≤ f b := by
   intro k
   induction k using Nat.strong_induction_on with
   | h k ih =>
     intro i hki hai hib
     by_cases he : i=b
     · subst i; exact le_rfl
     · have hn := h.2.2.2 i hai (lt_of_le_of_ne hib he)
       unfold rightRecord at hn
       push Not at hn
       obtain ⟨j,hij,hjn,hf⟩ := hn
       by_cases hbj : b<j
       · exact le_trans hf.le (h.2.2.1 j hbj hjn)
       · exact le_trans hf.le (ih (b-j) (by omega) j rfl (by omega) (by omega))
 intro i hai hib
 exact aux (b-i) i rfl hai hib
theorem next_right_record_increases {f n a b} (h : rightBlock f n a b) (hbn : b<n)
 (hne : f b ≠ f a) : f b < f a := by
 have hab : a < b := by have hh:=h.1; omega
 exact lt_of_le_of_ne (h.2.1 b hab hbn) hne
theorem left_block_from_maxima {f a b} (hab : a+2 ≤ b) (ha : leftRecord f a)
 (hba : f a < f b) (hinner : ∀ i, a < i → i < b → f i < f a) :
 leftBlock f a b := by
 refine ⟨hab,ha,?_,?_⟩
 · intro j hj
   by_cases hja : j < a
   · exact le_trans (ha j hja) hba.le
   · by_cases he : j=a
     · subst j; exact hba.le
     · exact le_trans (hinner j (by omega) hj).le hba.le
 · intro i hia hib hr
   exact (not_lt_of_ge (hr a hia)) (hinner i hia hib)
theorem right_block_from_maxima {f n a b} (hab : a+2 ≤ b) (hbn : b<n)
 (hb : rightRecord f n b) (hba : f b < f a)
 (hinner : ∀ i, a < i → i < b → f i < f b) : rightBlock f n a b := by
 refine ⟨hab,?_,hb,?_⟩
 · intro j hj hjn
   by_cases hbj : b<j
   · exact le_trans (hb j hbj hjn) hba.le
   · by_cases he : j=b
     · subst j; exact hba.le
     · exact le_trans (hinner j hj (by omega)).le hba.le
 · intro i hia hib hr
   exact (not_lt_of_ge (hr b hib hbn)) (hinner i hia hib)
end ReservoirRecordsFormal
#print axioms ReservoirRecordsFormal.max_dry
#print axioms ReservoirRecordsFormal.max_left
#print axioms ReservoirRecordsFormal.max_right
#print axioms ReservoirRecordsFormal.wet_left_iff
#print axioms ReservoirRecordsFormal.wet_right_iff
#print axioms ReservoirRecordsFormal.dry_left_iff
#print axioms ReservoirRecordsFormal.dry_right_iff
#print axioms ReservoirRecordsFormal.reservoir_record_blocks
#print axioms ReservoirRecordsFormal.blocks_disjoint_sides
#print axioms ReservoirRecordsFormal.reservoir_width
#print axioms ReservoirRecordsFormal.block_values_left
#print axioms ReservoirRecordsFormal.next_record_increases
#print axioms ReservoirRecordsFormal.block_values_right
#print axioms ReservoirRecordsFormal.next_right_record_increases
#print axioms ReservoirRecordsFormal.left_block_from_maxima
#print axioms ReservoirRecordsFormal.right_block_from_maxima
