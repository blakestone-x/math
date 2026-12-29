import Moves
namespace ApexLift
variable {C I W : Type*} [Fintype C] [Fintype I] [DecidableEq C] [DecidableEq I]
  [AddCommGroup W] [Module ℝ W]
variable {k : ℕ}

def CoreStep (p : C→W) (P Q : C→Fin k) : Prop :=
  CoreLegal p P ∧ CoreLegal p Q ∧ (Rename P Q ∨ Transfer P Q)

def CorePath (p : C→W) := Relation.ReflTransGen (CoreStep (k:=k) p)

def Core3Connected (p : C→W) : Prop :=
  ∀ P Q : C→Fin 3,CoreLegal p P→CoreLegal p Q→CorePath p P Q

def Core3Two (p : C→W) : Prop :=
  ∃ P Q : C→Fin 3,CoreLegal p P ∧ CoreLegal p Q ∧ ¬Rename P Q

omit [DecidableEq C] in theorem isolated_path_rename (p : C→W) (P Q : C→Fin k) (hIso : CoreIsolated p P)
    (hPath : CorePath p P Q) : Rename P Q := by
  induction hPath with
  | refl => exact rename_refl P
  | tail _ hStep ih =>
    rcases hStep.2.2 with he|ht
    · exact rename_trans ih he
    · obtain ⟨π,hπ⟩:=ih
      have he:=isolated_rename p P π hIso
      rw [←hπ] at he
      exact (he _ hStep.2.1 ht).elim

omit [DecidableEq C] in theorem connected_three_movable (p : C→W) (hc : Core3Connected p) (ht : Core3Two p) :
    ∀ P : C→Fin 3,CoreLegal p P→∃ Q,CoreLegal p Q ∧ Transfer P Q := by
  intro P hP
  classical
  by_contra! hn
  have hIso : CoreIsolated p P := fun Q hQ=>hn Q hQ
  obtain ⟨A,B,hA,hB,hne⟩:=ht
  have hPA:=isolated_path_rename p P A hIso (hc P A hP hA)
  have hPB:=isolated_path_rename p P B hIso (hc P B hP hB)
  exact hne (rename_trans (rename_symm hPA) hPB)

theorem update_surj {X : Type*} [DecidableEq X] (P : X→Fin k) (hP : Function.Surjective P)
    (x y : X) (hne : y≠x) (hSame : P y=P x) (j : Fin k) :
    Function.Surjective (Function.update P x j) := by
  intro l
  obtain ⟨z,hz⟩:=hP l
  by_cases he:z=x
  · subst z
    exact ⟨y,by rw [Function.update_of_ne hne,hSame,hz]⟩
  · exact ⟨z,by rw [Function.update_of_ne he,hz]⟩

theorem apex_move (p : C→W) (hp : Function.Injective p) (P : (C⊕I)→Fin k)
    (hP : LiftLegal p P) (hk : 2≤k) (i : I)
    (hDonor : ∃ y,y≠Sum.inr i ∧ P y=P (Sum.inr i)) :
    ∃ Q,LiftLegal p Q ∧ Transfer P Q ∧ ¬Rename P Q := by
  classical
  obtain ⟨y,hy,hyp⟩:=hDonor
  have hchoose : ∃ j:Fin k,j≠P (Sum.inr i) := by
    by_cases he:P (Sum.inr i)=⟨0,by omega⟩
    · refine ⟨⟨1,by omega⟩,?_⟩
      rw [he]
      intro hh; have hval:=congrArg Fin.val hh; change 1=0 at hval; omega
    · exact ⟨⟨0,by omega⟩,Ne.symm he⟩
  obtain ⟨j,hj⟩:=hchoose
  let Q:=Function.update P (Sum.inr i) j
  have hT : Transfer P Q := ⟨Sum.inr i,by simp [Q,hj],fun z hz=>Function.update_of_ne hz _ _⟩
  have hcore : restrict Q=restrict P := by
    funext c
    change Function.update P (Sum.inr i) j (Sum.inl c)=P (Sum.inl c)
    exact Function.update_of_ne Sum.inl_ne_inr _ _
  have hQ : LiftLegal p Q := by
    refine ⟨update_surj P hP.1 _ y hy hyp j,?_⟩
    apply (lift_crossing_iff p hp Q).2
    rw [hcore]
    exact (lift_crossing_iff p hp P).1 hP.2
  refine ⟨Q,hQ,hT,transfer_not_rename hT ?_⟩
  intro z hz
  have he : z=Sum.inr i := by
    by_contra hh
    exact hz (Function.update_of_ne hh _ _)
  subst z
  exact ⟨y,hy,hyp⟩

-- If each apex is alone, its assigned label belongs to no other point.
def ApexSingletons (P : (C⊕I)→Fin k) : Prop :=
  ∀ i y,P y=P (Sum.inr i)→y=Sum.inr i

def remainingLabels (P : (C⊕I)→Fin k) : Finset (Fin k) :=
  Finset.univ \ (Finset.univ.image (fun i:I=>P (Sum.inr i)))

omit [Fintype C] [DecidableEq C] [DecidableEq I] in theorem remaining_card (P : (C⊕I)→Fin k) (hS : ApexSingletons P) :
    (remainingLabels P).card=k-Fintype.card I := by
  classical
  have hinj : Function.Injective (fun i:I=>P (Sum.inr i)) := by
    intro a b he
    exact Sum.inr.inj (hS b _ he)
  rw [remainingLabels,Finset.card_sdiff,Finset.inter_univ,Finset.card_univ,Fintype.card_fin,
    Finset.card_image_of_injective _ hinj,Finset.card_univ]

omit [Fintype C] [DecidableEq C] [DecidableEq I] in theorem core_label_remaining (P : (C⊕I)→Fin k) (hS : ApexSingletons P) (c : C) :
    P (Sum.inl c)∈remainingLabels P := by
  rw [remainingLabels,Finset.mem_sdiff,Finset.mem_image]
  refine ⟨Finset.mem_univ _,?_⟩
  rintro ⟨i,_,he⟩
  exact Sum.inl_ne_inr (hS i _ he.symm)

omit [Fintype C] [DecidableEq C] [DecidableEq I] in theorem remaining_label_core (P : (C⊕I)→Fin k) (hP : Function.Surjective P)
    (j : ↥(remainingLabels P)) : ∃ c,P (Sum.inl c)=j.val := by
  obtain ⟨z,hz⟩:=hP j.val
  cases z with
  | inl c => exact ⟨c,hz⟩
  | inr i =>
    have h:=Finset.mem_sdiff.mp j.property
    exact (h.2 (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,hz⟩)).elim

omit [Fintype C] [DecidableEq C] [DecidableEq I] in theorem apex_label_not_remaining (P : (C⊕I)→Fin k) (i : I) :
    P (Sum.inr i)∉remainingLabels P := by
  intro he
  exact (Finset.mem_sdiff.mp he).2 (Finset.mem_image_of_mem _ (Finset.mem_univ i))


theorem singleton_apices_move (p : C→W) (hp : Function.Injective p) (P : (C⊕I)→Fin k)
    (hP : LiftLegal p P) (hS : ApexSingletons P) (hcard : k-Fintype.card I=3)
    (hMove : ∀ R : C→Fin 3,CoreLegal p R→∃ T,CoreLegal p T ∧ Transfer R T) :
    ∃ Q,LiftLegal p Q ∧ Transfer P Q ∧ ¬Rename P Q := by
  classical
  let R:=↥(remainingLabels P)
  have hcardR : Fintype.card R=3 := by
    rw [Fintype.card_coe,remaining_card P hS,hcard]
  let E : R≃Fin 3:=Fintype.equivFinOfCardEq hcardR
  let P3 : C→Fin 3:=fun c=>E ⟨P (Sum.inl c),core_label_remaining P hS c⟩
  have hP3back : ∀ c,(E.symm (P3 c)).val=P (Sum.inl c) := by
    intro c
    simp [P3]
  have hP3surj : Function.Surjective P3 := by
    intro j
    obtain ⟨c,hc⟩:=remaining_label_core P hP.1 (E.symm j)
    refine ⟨c,?_⟩
    apply E.symm.injective
    apply Subtype.ext
    rw [hP3back]
    exact hc
  have hfiber : ∀ j:Fin 3,fiber P3 j=fiber (restrict P) (E.symm j).val := by
    intro j
    ext c
    simp only [fiber,Finset.mem_filter,Finset.mem_univ,true_and,restrict]
    constructor
    · intro he
      rw [←hP3back c,he]
    · intro he
      apply E.symm.injective
      apply Subtype.ext
      rw [hP3back,he]
  have hP3cf : CoreCF p P3 := by
    intro j l hne
    have hf : (E.symm j).val≠(E.symm l).val := fun he=>hne (E.symm.injective (Subtype.ext he))
    unfold sourceHull
    rw [hfiber,hfiber]
    exact (lift_crossing_iff p hp P).1 hP.2 _ _ hf
  obtain ⟨Q3,hQ3,hT3⟩:=hMove P3 ⟨hP3surj,hP3cf⟩
  let Q : (C⊕I)→Fin k := Sum.elim (fun c=>(E.symm (Q3 c)).val) (fun i=>P (Sum.inr i))
  have hQsurj : Function.Surjective Q := by
    intro j
    by_cases hj:j∈remainingLabels P
    · obtain ⟨c,hc⟩:=hQ3.1 (E ⟨j,hj⟩)
      refine ⟨Sum.inl c,?_⟩
      change (E.symm (Q3 c)).val=j
      rw [hc,Equiv.symm_apply_apply]
    · have he : j∈Finset.univ.image (fun i:I=>P (Sum.inr i)) := by
        by_contra hnot
        exact hj (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hnot⟩)
      obtain ⟨i,_,hi⟩:=Finset.mem_image.mp he
      exact ⟨Sum.inr i,hi⟩
  have hQfiber : ∀ j:Fin 3,fiber Q3 j=fiber (restrict Q) (E.symm j).val := by
    intro j
    ext c
    simp only [fiber,Finset.mem_filter,Finset.mem_univ,true_and,restrict,Q,Sum.elim_inl]
    constructor
    · intro h; rw [h]
    · intro h; exact E.symm.injective (Subtype.ext h)
  have hEmpty : ∀ j:Fin k,j∉remainingLabels P→fiber (restrict Q) j=∅ := by
    intro j hj
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro c hc
    have he:(E.symm (Q3 c)).val=j := by simpa [fiber,restrict,Q] using hc
    have hm: (E.symm (Q3 c)).val∈remainingLabels P := (E.symm (Q3 c)).property
    exact hj (he ▸ hm)
  have hQcf : CoreCF p (restrict Q) := by
    intro j l hne
    by_cases hj:j∈remainingLabels P
    · by_cases hl:l∈remainingLabels P
      · let a:=E ⟨j,hj⟩
        let b:=E ⟨l,hl⟩
        have hab:a≠b := fun he=>hne (congrArg Subtype.val (E.injective he))
        have he1 : fiber Q3 a=fiber (restrict Q) j := by rw [hQfiber]; simp [a]
        have he2 : fiber Q3 b=fiber (restrict Q) l := by rw [hQfiber]; simp [b]
        have hh:=hQ3.2 a b hab
        unfold sourceHull at hh ⊢
        rwa [he1,he2] at hh
      · unfold sourceHull
        rw [hEmpty l hl]
        simp
    · unfold sourceHull
      rw [hEmpty j hj]
      simp
  have hQlegal : LiftLegal p Q := ⟨hQsurj,(lift_crossing_iff p hp Q).2 hQcf⟩
  obtain ⟨x,hx,hy⟩:=hT3
  have hxold : Q (Sum.inl x)≠P (Sum.inl x) := by
    intro he
    change (E.symm (Q3 x)).val=P (Sum.inl x) at he
    rw [←hP3back x] at he
    exact hx (E.symm.injective (Subtype.ext he))
  have hyold : ∀ y : C⊕I,y≠Sum.inl x→Q y=P y := by
    intro y hne
    cases y with
    | inl c =>
      change (E.symm (Q3 c)).val=P (Sum.inl c)
      rw [hy c (fun he=>hne (congrArg Sum.inl he)),hP3back]
    | inr i => rfl
  have hT : Transfer P Q := ⟨Sum.inl x,hxold,hyold⟩
  refine ⟨Q,hQlegal,hT,transfer_not_rename hT ?_⟩
  intro y hyn
  have he:y=Sum.inl x := by by_contra hn; exact hyn (hyold y hn)
  subst y
  obtain ⟨c,hc⟩:=hQ3.1 (P3 x)
  have hne:c≠x := fun he=>hx (he ▸ hc)
  have hsame : P3 c=P3 x := (hy c hne).symm.trans hc
  refine ⟨Sum.inl c,fun he=>hne (Sum.inl.inj he),?_⟩
  rw [←hP3back c,←hP3back x,hsame]

theorem lifted_no_isolated_kminus3 (p : C→W) (hp : Function.Injective p) (hk : 4≤k)
    (hcard : Fintype.card I=k-3) (hc : Core3Connected p) (ht : Core3Two p) :
    ∀ P : (C⊕I)→Fin k,LiftLegal p P→
      ∃ Q,LiftLegal p Q ∧ Transfer P Q ∧ ¬Rename P Q := by
  intro P hP
  classical
  by_cases hS:ApexSingletons P
  · exact singleton_apices_move p hp P hP hS (by omega) (connected_three_movable p hc ht)
  · unfold ApexSingletons at hS
    push Not at hS
    obtain ⟨i,y,hy,hne⟩:=hS
    exact apex_move p hp P hP (by omega) i ⟨y,hne,hy⟩

theorem lifted_disconnected_no_isolated (p : C→W) (hp : Function.Injective p)
    (hk : 4≤k) (hcard : Fintype.card I=k-3) (C0 C1 : C→Fin k)
    (h0 : CoreLegal p C0) (h1 : CoreLegal p C1) (hBig : BigFibers C0)
    (hIso : CoreIsolated p C0) (hDifferent : ¬Rename C0 C1)
    (hc : Core3Connected p) (ht : Core3Two p) :
    (∃ P Q : (C⊕I)→Fin k,LiftLegal p P ∧ LiftLegal p Q ∧ ¬LiftPath p P Q) ∧
    (∀ P : (C⊕I)→Fin k,LiftLegal p P→∃ Q,LiftLegal p Q ∧ Transfer P Q ∧ ¬Rename P Q) :=
  ⟨lifted_disconnected p hp C0 C1 h0 h1 hBig hIso hDifferent ⟨0,by omega⟩,
    lifted_no_isolated_kminus3 p hp hk hcard hc ht⟩

end ApexLift
#print axioms ApexLift.CoreStep
#print axioms ApexLift.CorePath
#print axioms ApexLift.Core3Connected
#print axioms ApexLift.Core3Two
#print axioms ApexLift.isolated_path_rename
#print axioms ApexLift.connected_three_movable
#print axioms ApexLift.update_surj
#print axioms ApexLift.apex_move
#print axioms ApexLift.ApexSingletons
#print axioms ApexLift.remainingLabels
#print axioms ApexLift.remaining_card
#print axioms ApexLift.core_label_remaining
#print axioms ApexLift.remaining_label_core
#print axioms ApexLift.apex_label_not_remaining
#print axioms ApexLift.singleton_apices_move
#print axioms ApexLift.lifted_no_isolated_kminus3
#print axioms ApexLift.lifted_disconnected_no_isolated
