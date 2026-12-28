import X3CYes

namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))
variable (hsurj : Function.Surjective elem)

noncomputable def representative (e : Fin (3*m)) : Occ m := Classical.choose (hsurj e)

theorem representative_spec (e : Fin (3*m)) : elem (representative elem hsurj e)=e :=
  Classical.choose_spec (hsurj e)

theorem representative_inj : Function.Injective (representative elem hsurj) := by
  intro a b h
  rw [← representative_spec elem hsurj a,← representative_spec elem hsurj b,h]

noncomputable def used : Finset (Occ m) := Finset.univ.image (representative elem hsurj)

theorem mem_used (e : Fin (3*m)) : representative elem hsurj e ∈ used elem hsurj :=
  Finset.mem_image.mpr ⟨e,Finset.mem_univ _,rfl⟩

theorem representative_of_used (j : Occ m) (hj : j ∈ used elem hsurj) :
    representative elem hsurj (elem j)=j := by
  obtain ⟨e,_,he⟩ := Finset.mem_image.mp hj
  rw [← he,representative_spec elem hsurj e]

theorem used_card : (used elem hsurj).card=3*m := by
  rw [used,Finset.card_image_of_injective _ (representative_inj elem hsurj)]
  simp

noncomputable def remaining : Finset (Occ m) := (used elem hsurj)ᶜ

theorem remaining_card : (remaining elem hsurj).card=6*m := by
  rw [remaining,Finset.card_compl,used_card elem hsurj]
  simp
  omega

noncomputable def remainingEquiv : Fin (6*m) ≃ (remaining elem hsurj) :=
  Fintype.equivOfCardEq (by simp [remaining_card elem hsurj])

noncomputable def grandForward : V m → V m
  | .a e => .s (representative elem hsurj e)
  | .b i => .b (finRotate (3*m) i)
  | .x i => .x (finRotate (6*m) i)
  | .y i => .s ((remainingEquiv elem hsurj i).val)
  | .s j => if hj : j ∈ used elem hsurj then .a (elem j)
            else .y ((remainingEquiv elem hsurj).symm ⟨j,by simpa [remaining] using hj⟩)
  | .t j => .t (j.1,finRotate 3 j.2)

noncomputable def grandInverse : V m → V m
  | .a e => .s (representative elem hsurj e)
  | .b i => .b ((finRotate (3*m)).symm i)
  | .x i => .x ((finRotate (6*m)).symm i)
  | .y i => .s ((remainingEquiv elem hsurj i).val)
  | .s j => if hj : j ∈ used elem hsurj then .a (elem j)
            else .y ((remainingEquiv elem hsurj).symm ⟨j,by simpa [remaining] using hj⟩)
  | .t j => .t (j.1,(finRotate 3).symm j.2)

theorem remaining_not_used (i : Fin (6*m)) :
    (remainingEquiv elem hsurj i).val ∉ used elem hsurj := by
  have h := (remainingEquiv elem hsurj i).property
  change (remainingEquiv elem hsurj i).val ∈ remaining elem hsurj at h
  exact Finset.mem_compl.mp h

theorem grand_left_inv (v : V m) :
    grandInverse elem hsurj (grandForward elem hsurj v)=v := by
  cases v with
  | a e => simp [grandForward,grandInverse,mem_used elem hsurj e,representative_spec elem hsurj e]
  | b i => simp only [grandForward,grandInverse,Equiv.symm_apply_apply]
  | x i => simp only [grandForward,grandInverse,Equiv.symm_apply_apply]
  | y i =>
    simp only [grandForward,grandInverse,dif_neg (remaining_not_used elem hsurj i)]
    change V.y ((remainingEquiv elem hsurj).symm (remainingEquiv elem hsurj i)) = V.y i
    rw [Equiv.symm_apply_apply]
  | s j =>
    by_cases hj : j ∈ used elem hsurj
    · simp [grandForward,grandInverse,hj,representative_of_used elem hsurj j hj]
    · simp only [grandForward,grandInverse,dif_neg hj,Equiv.apply_symm_apply]
  | t j => simp only [grandForward,grandInverse,Equiv.symm_apply_apply,Prod.eta]

theorem grand_right_inv (v : V m) :
    grandForward elem hsurj (grandInverse elem hsurj v)=v := by
  cases v with
  | a e => simp [grandForward,grandInverse,mem_used elem hsurj e,representative_spec elem hsurj e]
  | b i => simp only [grandForward,grandInverse,Equiv.apply_symm_apply]
  | x i => simp only [grandForward,grandInverse,Equiv.apply_symm_apply]
  | y i =>
    simp only [grandForward,grandInverse,dif_neg (remaining_not_used elem hsurj i)]
    change V.y ((remainingEquiv elem hsurj).symm (remainingEquiv elem hsurj i)) = V.y i
    rw [Equiv.symm_apply_apply]
  | s j =>
    by_cases hj : j ∈ used elem hsurj
    · simp [grandForward,grandInverse,hj,representative_of_used elem hsurj j hj]
    · simp only [grandForward,grandInverse,dif_neg hj,Equiv.apply_symm_apply]
  | t j => simp only [grandForward,grandInverse,Equiv.apply_symm_apply,Prod.eta]

noncomputable def grandPerm : Equiv.Perm (V m) :=
  ⟨grandForward elem hsurj,grandInverse elem hsurj,grand_left_inv elem hsurj,grand_right_inv elem hsurj⟩

theorem grand_feasible :
    Feasible elem (grandPerm elem hsurj) Finset.univ Finset.univ Finset.univ := by
  constructor
  · intro v
    change grandForward elem hsurj v = v ∨ Arc elem v (grandForward elem hsurj v)
    right
    cases v with
    | a e => exact (representative_spec elem hsurj e).symm
    | b i => rfl
    | x i => rfl
    | y i => trivial
    | s j => by_cases hj : j ∈ used elem hsurj <;> simp [grandForward,hj,Arc]
    | t j => rfl
  · intro v _
    cases v <;> simp [Present]

theorem grand_all_moved (hm : 1≤m) (v : V m) : grandPerm elem hsurj v ≠ v := by
  change grandForward elem hsurj v ≠ v
  cases v with
  | a e => simp [grandForward]
  | b i =>
    intro h
    exact rotate_no_fixed _ (by omega) i (V.b.inj h)
  | x i =>
    intro h
    exact rotate_no_fixed _ (by omega) i (V.x.inj h)
  | y i => simp [grandForward]
  | s j => by_cases hj : j ∈ used elem hsurj <;> simp [grandForward,hj]
  | t j =>
    intro h
    exact rotate_no_fixed 3 (by decide) j.2 (congrArg Prod.snd (V.t.inj h))

theorem grand_count (hm : 1≤m) : movedCount (grandPerm elem hsurj)=36*m := by
  have h {B : Type} [Fintype B] [DecidableEq B] (ctor : B → V m) :
      activeSet (grandPerm elem hsurj) ctor = Finset.univ := by
    ext i
    simp [mem_activeSet,grand_all_moved elem hsurj hm]
  unfold movedCount
  rw [h V.a,h V.b,h V.x,h V.y,h V.s,h V.t]
  simp
  omega

theorem grand_count_upper (σ : Equiv.Perm (V m)) : movedCount σ ≤ 36*m := by
  have ha := Finset.card_le_univ (s := activeSet σ V.a)
  have hb := Finset.card_le_univ (s := activeSet σ V.b)
  have hx := Finset.card_le_univ (s := activeSet σ V.x)
  have hy := Finset.card_le_univ (s := activeSet σ V.y)
  have hs := Finset.card_le_univ (s := activeSet σ V.s)
  have ht := Finset.card_le_univ (s := activeSet σ V.t)
  simp at ha hb hx hy hs ht
  unfold movedCount
  omega

end X3CGraph

#print axioms X3CGraph.representative
#print axioms X3CGraph.representative_spec
#print axioms X3CGraph.representative_inj
#print axioms X3CGraph.used
#print axioms X3CGraph.mem_used
#print axioms X3CGraph.representative_of_used
#print axioms X3CGraph.used_card
#print axioms X3CGraph.remaining
#print axioms X3CGraph.remaining_card
#print axioms X3CGraph.remainingEquiv
#print axioms X3CGraph.grandForward
#print axioms X3CGraph.grandInverse
#print axioms X3CGraph.remaining_not_used
#print axioms X3CGraph.grand_left_inv
#print axioms X3CGraph.grand_right_inv
#print axioms X3CGraph.grandPerm
#print axioms X3CGraph.grand_feasible
#print axioms X3CGraph.grand_all_moved
#print axioms X3CGraph.grand_count
#print axioms X3CGraph.grand_count_upper
