import Domain
namespace PivotSupport
variable {A B : Type*} [LinearOrder A] [LinearOrder B] [Fintype A] [Fintype B]

/-- Expose the actual effective tests as explicit arguments rather than using
    classical decidability internally. -/
def RootsExec (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (x : Assignment A B) : Finset A :=
  Finset.univ.filter fun a => ((Finset.univ : Finset B).filter
    (fun b => @decide (ok x (a,b)) (decOK x (a,b))=true)).Nonempty

omit [LinearOrder A] [LinearOrder B] in
theorem rootsExec_eq (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (x : Assignment A B) :
    RootsExec ok decOK x=InitialRoots ok x := by
  classical
  ext a
  rw [mem_roots]
  simp [RootsExec,Finset.Nonempty]

def MovesTo (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x y : Assignment A B) : Finset (Move A B) :=
  (S.product (Finset.univ : Finset B)).filter
    (fun m => @decide (ok x m) (decOK x m)=true ∧ applyMove x m=y)

theorem mem_movesTo (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x y : Assignment A B) (m : Move A B) :
    m∈MovesTo ok decOK S x y ↔ m.1∈S ∧ ok x m ∧ applyMove x m=y := by
  simp [MovesTo,Finset.mem_filter,Finset.mem_product]

def SuccessorsExec (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) : Finset (Assignment A B) :=
  ((S.product (Finset.univ : Finset B)).filter
    (fun m => @decide (ok x m) (decOK x m)=true)).image (applyMove x)

theorem successorsExec_eq (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) : SuccessorsExec ok decOK S x=Successors ok S x := by
  classical
  ext y
  rw [mem_successors]
  simp [SuccessorsExec,Finset.mem_image,Finset.mem_product,and_assoc]

def ReachExec (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) : ℕ→Finset (Assignment A B)
  | 0 => {x}
  | d+1 => ReachExec ok decOK S x d∪(ReachExec ok decOK S x d).biUnion (SuccessorsExec ok decOK S)

theorem reachExec_eq (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) :
    ReachExec ok decOK S x d=ReachLayer ok S x d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [ReachExec,ReachLayer,ih]
    congr 1
    apply Finset.biUnion_congr rfl
    intro a _
    exact successorsExec_eq ok decOK S a

def Preds (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) (y : Assignment A B) : Finset (Assignment A B) :=
  (ReachExec ok decOK S x d).filter fun z => (MovesTo ok decOK S z y).Nonempty

theorem new_state_has_pred (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x y : Assignment A B) (d : ℕ)
    (hy : y∈ReachExec ok decOK S x (d+1)) (hn : y∉ReachExec ok decOK S x d) :
    (Preds ok decOK S x d y).Nonempty := by
  rw [ReachExec,Finset.mem_union] at hy
  obtain ⟨z,hz,hz'⟩ := Finset.mem_biUnion.mp (hy.resolve_left hn)
  rw [successorsExec_eq] at hz'
  obtain ⟨m,hm,hok,he⟩ := (mem_successors ok S z y).mp hz'
  exact ⟨z,Finset.mem_filter.mpr ⟨hz,⟨m,(mem_movesTo ok decOK S z y m).2 ⟨hm,hok,he⟩⟩⟩⟩

variable [LinearOrder (Assignment A B)] [LinearOrder (Move A B)]

/-- Parent recovery by the least available predecessor and least legal move.
    Only states from the preceding finite layer are inspected. -/
def Recover (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) : ℕ→Assignment A B→Option (List (Move A B))
  | 0,y => if y=x then some [] else none
  | d+1,y =>
    if y∈ReachExec ok decOK S x d then Recover ok decOK S x d y
    else
      match Pick (Preds ok decOK S x d y) with
      | none => none
      | some z =>
        match Pick (MovesTo ok decOK S z y) with
        | none => none
        | some m => (Recover ok decOK S x d z).map (fun l => l++[m])

theorem recover_sound (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A) (x : Assignment A B)
    (d : ℕ) (y : Assignment A B) (l : List (Move A B))
    (h : Recover ok decOK S x d y=some l) :
    l.length ≤ d ∧ support l⊆S ∧ LegalPath ok x l ∧ endState x l=y := by
  induction d generalizing y l with
  | zero =>
    rw [Recover] at h
    split at h
    · rename_i he
      injection h with hh
      subst l
      exact ⟨by simp,by simp [support],trivial,he.symm⟩
    · cases h
  | succ d ih =>
    rw [Recover] at h
    split at h
    · obtain ⟨hl,hs,hlegal,he⟩ := ih y l h
      exact ⟨by omega,hs,hlegal,he⟩
    · cases hp : Pick (Preds ok decOK S x d y) with
      | none => rw [hp] at h; cases h
      | some z =>
        rw [hp] at h
        dsimp only at h
        cases hm : Pick (MovesTo ok decOK S z y) with
        | none => rw [hm] at h; cases h
        | some m =>
          rw [hm] at h
          dsimp only at h
          cases hr : Recover ok decOK S x d z with
          | none => rw [hr] at h; cases h
          | some r =>
            rw [hr,Option.map_some] at h
            injection h with heq
            subst l
            obtain ⟨hl,hs,hlegal,he⟩ := ih z r hr
            obtain ⟨hmS,hok,hmend⟩ := (mem_movesTo ok decOK S z y m).mp (pick_some_mem hm)
            refine ⟨by simp; omega,?_,?_,?_⟩
            · rw [support_append,support_single]
              exact Finset.union_subset hs (Finset.singleton_subset_iff.mpr hmS)
            · exact (legalPath_append x r [m]).2 ⟨hlegal,by rw [he]; exact ⟨hok,trivial⟩⟩
            · rw [endState_append,he]
              exact hmend

theorem recover_complete (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A) (x : Assignment A B)
    (d : ℕ) (y : Assignment A B) (hy : y∈ReachExec ok decOK S x d) :
    ∃ l, Recover ok decOK S x d y=some l := by
  induction d generalizing y with
  | zero =>
    have he : y=x := by simpa [ReachExec] using hy
    exact ⟨[],by simp [Recover,he]⟩
  | succ d ih =>
    rw [Recover]
    by_cases hn : y∈ReachExec ok decOK S x d
    · rw [if_pos hn]
      exact ih y hn
    · rw [if_neg hn]
      have hpred := new_state_has_pred ok decOK S x y d hy hn
      cases hp : Pick (Preds ok decOK S x d y) with
      | none =>
        rw [pick_none_empty hp] at hpred
        simp at hpred
      | some z =>
        dsimp only
        have hz := Finset.mem_filter.mp (pick_some_mem hp)
        cases hm : Pick (MovesTo ok decOK S z y) with
        | none =>
          have hh := hz.2
          rw [pick_none_empty hm] at hh
          simp at hh
        | some m =>
          dsimp only
          obtain ⟨l,hl⟩ := ih z hz.1
          exact ⟨l++[m],by rw [hl]; rfl⟩

#print axioms rootsExec_eq
#print axioms mem_movesTo
#print axioms successorsExec_eq
#print axioms reachExec_eq
#print axioms new_state_has_pred
#print axioms recover_sound
#print axioms recover_complete

end PivotSupport
