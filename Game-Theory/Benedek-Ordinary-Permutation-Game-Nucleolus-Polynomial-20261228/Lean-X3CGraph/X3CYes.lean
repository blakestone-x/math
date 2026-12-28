import X3CConnect

namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m)) (C : Finset (Fin (3*m)))
variable (hc : ∀ e : Fin (3*m), ∃! j : Occ m, j.1 ∈ C ∧ elem j=e)

noncomputable def chosen (e : Fin (3*m)) : Occ m := Classical.choose (hc e).exists

theorem chosen_spec (e : Fin (3*m)) :
    (chosen elem C hc e).1 ∈ C ∧ elem (chosen elem C hc e)=e :=
  Classical.choose_spec (hc e).exists

theorem chosen_of_selected (j : Occ m) (hj : j.1 ∈ C) :
    chosen elem C hc (elem j) = j := by
  obtain ⟨k,hk,hu⟩ := hc (elem j)
  exact (hu _ (chosen_spec elem C hc (elem j))).trans (hu j ⟨hj,rfl⟩).symm

noncomputable def yesForward : V m → V m
  | .a e => .s (chosen elem C hc e)
  | .b i => .b (finRotate (3*m) i)
  | .x i => .x i
  | .y i => .y i
  | .s j => if j.1 ∈ C then .a (elem j) else .s j
  | .t j => if j.1 ∈ C then .t (j.1,finRotate 3 j.2) else .t j

noncomputable def yesInverse : V m → V m
  | .a e => .s (chosen elem C hc e)
  | .b i => .b ((finRotate (3*m)).symm i)
  | .x i => .x i
  | .y i => .y i
  | .s j => if j.1 ∈ C then .a (elem j) else .s j
  | .t j => if j.1 ∈ C then .t (j.1,(finRotate 3).symm j.2) else .t j

theorem yes_left_inv (v : V m) : yesInverse elem C hc (yesForward elem C hc v) = v := by
  cases v with
  | a e => simp [yesForward,yesInverse,(chosen_spec elem C hc e).1,(chosen_spec elem C hc e).2]
  | b i => simp only [yesForward,yesInverse,Equiv.symm_apply_apply]
  | x i => rfl
  | y i => rfl
  | s j =>
    by_cases hj : j.1 ∈ C
    · simp [yesForward,yesInverse,hj,chosen_of_selected elem C hc j hj]
    · simp [yesForward,yesInverse,hj]
  | t j =>
    by_cases hj : j.1 ∈ C <;> simp [yesForward,yesInverse,hj]

theorem yes_right_inv (v : V m) : yesForward elem C hc (yesInverse elem C hc v) = v := by
  cases v with
  | a e => simp [yesForward,yesInverse,(chosen_spec elem C hc e).1,(chosen_spec elem C hc e).2]
  | b i => simp only [yesForward,yesInverse,Equiv.apply_symm_apply]
  | x i => rfl
  | y i => rfl
  | s j =>
    by_cases hj : j.1 ∈ C
    · simp [yesForward,yesInverse,hj,chosen_of_selected elem C hc j hj]
    · simp [yesForward,yesInverse,hj]
  | t j =>
    by_cases hj : j.1 ∈ C <;> simp [yesForward,yesInverse,hj]

noncomputable def yesPerm : Equiv.Perm (V m) :=
  ⟨yesForward elem C hc,yesInverse elem C hc,yes_left_inv elem C hc,yes_right_inv elem C hc⟩

def selectedOccurrences : Finset (Occ m) := C ×ˢ (Finset.univ : Finset (Fin 3))

theorem yes_feasible : Feasible elem (yesPerm elem C hc) Finset.univ ∅ (selectedOccurrences C) := by
  constructor
  · intro v
    change yesForward elem C hc v = v ∨ Arc elem v (yesForward elem C hc v)
    cases v with
    | a e => exact Or.inr (chosen_spec elem C hc e).2.symm
    | b i => exact Or.inr rfl
    | x i => exact Or.inl rfl
    | y i => exact Or.inl rfl
    | s j => by_cases hj : j.1 ∈ C <;> simp [yesForward,hj,Arc]
    | t j => by_cases hj : j.1 ∈ C <;> simp [yesForward,hj,Arc]
  · intro v hv
    change yesForward elem C hc v ≠ v at hv
    cases v with
    | a e => simp [Present]
    | b i => simp [Present]
    | x i => exact False.elim (hv rfl)
    | y i => exact False.elim (hv rfl)
    | s j =>
      simp [Present,selectedOccurrences]
      by_contra h
      exact hv (by simp [yesForward,h])
    | t j =>
      simp [Present,selectedOccurrences]
      by_contra h
      exact hv (by simp [yesForward,h])

theorem rotate_no_fixed (n : ℕ) (hn : 2 ≤ n) (i : Fin n) :
    finRotate n i ≠ i := by
  cases n with
  | zero => omega
  | succ n =>
    intro h
    by_cases hi : i.val < n
    · have e : i = ⟨i.val,by have := i.isLt; omega⟩ := Fin.ext rfl
      conv at h => lhs; rw [e,finRotate_of_lt hi]
      have hv := congrArg Fin.val h
      change i.val+1 = i.val at hv
      omega
    · have e : i = Fin.last n := Fin.ext (by have := i.isLt; change i.val=n; omega)
      rw [e,finRotate_last] at h
      have hv := congrArg Fin.val h
      change 0=n at hv
      omega

theorem yes_moved_count (hm : 1 ≤ m) (hC : C.card=m) :
    movedCount (yesPerm elem C hc) = 12*m := by
  have ha : activeSet (yesPerm elem C hc) V.a = Finset.univ := by
    ext i
    simp [mem_activeSet,yesPerm,yesForward]
  have hb : activeSet (yesPerm elem C hc) V.b = Finset.univ := by
    ext i
    simp [mem_activeSet,yesPerm,yesForward]
    simpa [finRotate_apply] using rotate_no_fixed _ (show 2≤3*m by omega) i
  have hx : activeSet (yesPerm elem C hc) V.x = ∅ := by
    ext i
    simp [mem_activeSet,yesPerm,yesForward]
  have hy : activeSet (yesPerm elem C hc) V.y = ∅ := by
    ext i
    simp [mem_activeSet,yesPerm,yesForward]
  have hs : activeSet (yesPerm elem C hc) V.s = selectedOccurrences C := by
    ext i
    by_cases hi : i.1∈C <;> simp [mem_activeSet,yesPerm,yesForward,selectedOccurrences,hi]
  have ht : activeSet (yesPerm elem C hc) V.t = selectedOccurrences C := by
    ext i
    by_cases hi : i.1∈C <;> simp [mem_activeSet,yesPerm,yesForward,selectedOccurrences,hi]
    intro he
    have h2 := congrArg Prod.snd he
    exact (rotate_no_fixed 3 (by decide) i.2) (by simp at h2 ⊢)
  unfold movedCount
  rw [ha,hb,hx,hy,hs,ht]
  simp [selectedOccurrences,Finset.card_product,hC]
  omega

theorem literal_yes_witness (hm : 1≤m) (hC : C.card=m) :
    Feasible elem (yesPerm elem C hc) Finset.univ ∅ (selectedOccurrences C) ∧
    CloneChain.sourceSlack m (3*m) 0 (3*m) (movedCount (yesPerm elem C hc)) =
      -(1/(18*(m:ℚ))) := by
  refine ⟨yes_feasible elem C hc,?_⟩
  rw [yes_moved_count elem C hc hm hC]
  have hmq : (1:ℚ) ≤ m := by exact_mod_cast hm
  have hn : (m:ℚ) ≠ 0 := by linarith
  simp [CloneChain.sourceSlack,CloneChain.sourceP,CloneChain.sourceQ,CloneChain.sourceR,CloneChain.sourceDen]
  field_simp [hn]
  ring

theorem exists_yes_negative (hm : 1≤m) (hE : ExactCover elem) :
    ∃ T : Finset (Occ m), ∃ σ : Equiv.Perm (V m),
      Feasible elem σ Finset.univ ∅ T ∧ T.card=3*m ∧
      CloneChain.sourceSlack m (Finset.univ : Finset (Fin (3*m))).card
        (∅ : Finset (Fin (6*m))).card T.card (movedCount σ) = -(1/(18*(m:ℚ))) := by
  obtain ⟨C,hC,hc⟩ := hE
  have hTc : (selectedOccurrences C).card = 3*m := by
    simp [selectedOccurrences,Finset.card_product,hC,Nat.mul_comm]
  obtain ⟨hf,hs⟩ := literal_yes_witness elem C hc hm hC
  refine ⟨selectedOccurrences C,yesPerm elem C hc,hf,hTc,?_⟩
  simpa [hTc] using hs


end X3CGraph

#print axioms X3CGraph.chosen
#print axioms X3CGraph.chosen_spec
#print axioms X3CGraph.chosen_of_selected
#print axioms X3CGraph.yesForward
#print axioms X3CGraph.yesInverse
#print axioms X3CGraph.yes_left_inv
#print axioms X3CGraph.yes_right_inv
#print axioms X3CGraph.yesPerm
#print axioms X3CGraph.selectedOccurrences
#print axioms X3CGraph.yes_feasible
#print axioms X3CGraph.rotate_no_fixed
#print axioms X3CGraph.yes_moved_count
#print axioms X3CGraph.literal_yes_witness
#print axioms X3CGraph.exists_yes_negative
