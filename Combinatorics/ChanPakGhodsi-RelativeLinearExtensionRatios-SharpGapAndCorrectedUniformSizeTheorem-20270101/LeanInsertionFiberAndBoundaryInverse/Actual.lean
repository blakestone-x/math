import Mean
namespace ChanPakShuffle
open scoped BigOperators
open ChanPakInsertion

noncomputable def lowerCap {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) (i:Fin k):Fin (M+1) := by
  classical
  exact (insert 0 ((Finset.univ.filter (fun j:Fin M=>r (.inl j) (.inr i))).image Fin.succ)).max' (by simp)

noncomputable def upperCap {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) (i:Fin k):Fin (M+1) := by
  classical
  exact (insert (Fin.last M) ((Finset.univ.filter (fun j:Fin M=>r (.inr i) (.inl j))).image Fin.castSucc)).min' (by simp)

theorem lowerCap_iff {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) (i:Fin k) (t:Fin (M+1)):
    lowerCap r i ≤ t ↔ ∀j:Fin M,r (.inl j) (.inr i)→j.val<t.val := by
  classical
  constructor
  · intro h j hj
    have H:j.succ≤lowerCap r i:=by
      unfold lowerCap
      apply Finset.le_max' _ _
      exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨j,by simp [hj],rfl⟩)
    exact lt_of_lt_of_le (Fin.castSucc_lt_succ) (H.trans h)
  · intro h
    unfold lowerCap
    apply Finset.max'_le
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl|ha
    · exact Fin.zero_le _
    · obtain ⟨j,hj,rfl⟩:=Finset.mem_image.mp ha
      exact h j (Finset.mem_filter.mp hj).2

theorem upperCap_iff {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) (i:Fin k) (t:Fin (M+1)):
    t≤upperCap r i↔∀j:Fin M,r (.inr i) (.inl j)→t.val≤j.val := by
  classical
  constructor
  · intro h j hj
    have H:upperCap r i≤j.castSucc:=by
      unfold upperCap
      apply Finset.min'_le _ _
      exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨j,by simp [hj],rfl⟩)
    exact h.trans H
  · intro h
    unfold upperCap
    apply Finset.le_min'
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl|ha
    · exact Fin.le_last _
    · obtain ⟨j,hj,rfl⟩:=Finset.mem_image.mp ha
      exact h j (Finset.mem_filter.mp hj).2

theorem actual_fiber_caps {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) (s:Fin (M+1))
    (hcrossL:∀j i,r (.inl j) (.inr i)→j.val<s.val)
    (hcrossU:∀i j,r (.inr i) (.inl j)→s.val≤j.val):
    ∀i,lowerCap r i≤s ∧ s≤upperCap r i := by
  intro i
  exact ⟨(lowerCap_iff r i s).2 (fun j=>hcrossL j i),
    (upperCap_iff r i s).2 (fun j=>hcrossU i j)⟩

theorem actual_fiber_valid {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop)
    (hB:∀j l,r (.inl j) (.inl l)→j<l)
    (hC:∀i h,r (.inr i) (.inr h)→i<h)
    (g:Gaps M k):
    validRank r (shuffleRank g) ↔ boundedGaps (lowerCap r) (upperCap r) g := by
  constructor
  · intro H i
    refine ⟨(lowerCap_iff r i _).2 ?_,(upperCap_iff r i _).2 ?_⟩
    · intro j hj
      have HH:=H (.inl j) (.inr i) hj
      rw [shuffle_inl,shuffle_inr,(pos_cross g j i).1] at HH
      exact HH
    · intro j hj
      have HH:=H (.inr i) (.inl j) hj
      rw [shuffle_inl,shuffle_inr,(pos_cross g j i).2] at HH
      exact HH
  · intro H x y h
    rcases x with j|i <;> rcases y with l|h'
    · exact posB_strict g (hB _ _ h)
    · rw [shuffle_inl,shuffle_inr,(pos_cross g j h').1]
      exact (lowerCap_iff r h' _).1 (H h').1 j h
    · rw [shuffle_inl,shuffle_inr,(pos_cross g l i).2]
      exact (upperCap_iff r i _).1 (H i).2 l h
    · exact posC_strict g (hC _ _ h)

def actualFiber {M k:ℕ} (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop) :=
  {q:chainShuffle M k // validRank r q.val}

noncomputable def actual_fiber_equiv {M k:ℕ}
    (r:Sum (Fin M) (Fin k)→Sum (Fin M) (Fin k)→Prop)
    (hB:∀j l,r (.inl j) (.inl l)→j<l)
    (hC:∀i h,r (.inr i) (.inr h)→i<h):
    actualFiber r≃Orders (fiberRel (lowerCap r) (upperCap r)) (M+k) :=
  ((gapShuffleEquiv M k).subtypeEquiv (fun g=>(actual_fiber_valid r hB hC g).symm)).symm.trans
    (fiberEquiv _ _)

end ChanPakShuffle
#print axioms ChanPakShuffle.lowerCap_iff
#print axioms ChanPakShuffle.upperCap_iff
#print axioms ChanPakShuffle.actual_fiber_caps
#print axioms ChanPakShuffle.actual_fiber_valid
#print axioms ChanPakShuffle.actual_fiber_equiv
