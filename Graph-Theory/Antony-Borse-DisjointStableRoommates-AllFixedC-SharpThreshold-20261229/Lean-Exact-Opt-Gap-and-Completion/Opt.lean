import Gap
namespace Roommates
variable {V : Type*} {c : ℕ} {G : Instance V c}

def FamilySize (G : Instance V c) (n : ℕ) (m : Fin n→V→Option (Fin c)) : Prop :=
  (∀ j,Stable G (m j)) ∧ (∀ j k v r,m j v=some r→m k v=some r→j=k) ∧ Function.Injective m

theorem family_distinct [Nonempty V] (m : Fin c→V→Option (Fin c)) (hm : DisjointFamily G m) :
    Function.Injective m := by
  intro j k he
  let v : V := Classical.choice inferInstance
  obtain ⟨r,hr⟩:=stable_perfect G (m j) (hm.1 j) v
  exact hm.2 j k v r hr (he ▸ hr)

theorem family_size_bound [Nonempty V] {n : ℕ} (m : Fin n→V→Option (Fin c)) (hm : FamilySize G n m) :
    n≤c := by
  classical
  let v : V := Classical.choice inferInstance
  choose p hp using fun h=>stable_perfect G (m h) (hm.1 h) v
  have hinj : Function.Injective p := by
    intro j k he
    exact hm.2.1 j k v (p j) (hp j) (he ▸ hp k)
  have h:=Fintype.card_le_of_injective p hinj
  simpa using h

theorem family_pair_of_ge_two {n : ℕ} (m : Fin n→V→Option (Fin c)) (hm : FamilySize G n m)
    (hn : 2≤n) : ∃ p,SelectedPair G p := by
  refine ⟨fun j=>m ⟨j.val,by have h:=j.isLt; omega⟩,⟨?_,?_⟩⟩
  · exact fun j=>hm.1 _
  · intro v r h0 h1
    have he:=hm.2.1 ⟨0,by omega⟩ ⟨1,by omega⟩ v r h0 h1
    have hval:=congrArg Fin.val he
    change 0=1 at hval
    omega

theorem single_family (m : V→Option (Fin c)) (hm : Stable G m) :
    ∃ M,FamilySize G 1 M := by
  refine ⟨fun _=>m,⟨fun _=>hm,?_,?_⟩⟩
  · intro j k _ _ _ _; exact Subsingleton.elim _ _
  · intro j k _; exact Subsingleton.elim _ _

theorem full_family [Nonempty V] (m : Fin c→V→Option (Fin c)) (hm : DisjointFamily G m) :
    FamilySize G c m := ⟨hm.1,hm.2,family_distinct m hm⟩

def ExactOpt (G : Instance V c) (n : ℕ) : Prop :=
  (∃ m,FamilySize G n m) ∧ ∀ k m,FamilySize G k m→k≤n

theorem opt_full [Nonempty V] (h : ∃ m,DisjointFamily G m) : ExactOpt G c := by
  obtain ⟨m,hm⟩:=h
  exact ⟨⟨m,full_family m hm⟩,fun k m hm=>family_size_bound m hm⟩

theorem opt_one (hfeasible : ∃ m,Stable G m) (hno : ¬∃ p,SelectedPair G p) : ExactOpt G 1 := by
  obtain ⟨m,hm⟩:=hfeasible
  refine ⟨single_family m hm,?_⟩
  intro k M hM
  by_contra! h
  exact hno (family_pair_of_ge_two M hM (by omega))

theorem exact_opt_promise_gap {W : Type*} [Fintype W] [DecidableEq W] [Nonempty W]
    (H : SimpleGraph W) [DecidableRel H.Adj] {R s : ℕ} [NeZero R] (hs0 : 0<s) (hR : s<R) :
    let c:=2*s+1
    let S:=sourceFromGraph (augment H) (augment_min_degree H)
    let G:=oddInstance (R:=R) S (show c=2*s+1 from rfl) hs0 hR
    (∃ m,Stable G m) ∧
    ((∃ f,CycleHom H s f)→ExactOpt G c) ∧
    ((¬∃ f,GraphThreeColor H f)→ExactOpt G 1) := by
  dsimp only
  let S:=sourceFromGraph (augment H) (augment_min_degree H)
  let G:=oddInstance (R:=R) S (show 2*s+1=2*s+1 from rfl) hs0 hR
  obtain ⟨hfeas,hyes,hno⟩:=arbitrary_promise_gap (R:=R) H (show 2*s+1=2*s+1 from rfl) hs0 hR
  let w : W := Classical.choice inferInstance
  let i : Incidence (augment H) := graphRep (augment H) (augment_min_degree H) (Sum.inl w)
  letI : Nonempty (Incidence (augment H) × ZMod R) := ⟨(i,0)⟩
  exact ⟨hfeas,fun h=>opt_full (hyes h),fun h=>opt_one hfeas (hno h)⟩

end Roommates
#print axioms Roommates.FamilySize
#print axioms Roommates.family_distinct
#print axioms Roommates.family_size_bound
#print axioms Roommates.family_pair_of_ge_two
#print axioms Roommates.single_family
#print axioms Roommates.full_family
#print axioms Roommates.ExactOpt
#print axioms Roommates.opt_full
#print axioms Roommates.opt_one
#print axioms Roommates.exact_opt_promise_gap
