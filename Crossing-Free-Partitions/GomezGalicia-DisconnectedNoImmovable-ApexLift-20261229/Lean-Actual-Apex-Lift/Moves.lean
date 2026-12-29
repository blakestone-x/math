import Partitions
namespace ApexLift
variable {C I W : Type*} [Fintype C] [Fintype I] [DecidableEq C] [DecidableEq I]
  [AddCommGroup W] [Module ℝ W]
variable {k : ℕ}

def Rename {X : Type*} (P Q : X→Fin k) : Prop :=
  ∃ π : Fin k≃Fin k,Q=π∘P

def Transfer {X : Type*} (P Q : X→Fin k) : Prop :=
  ∃ x,Q x≠P x ∧ ∀ y,y≠x→Q y=P y

def CoreLegal (p : C→W) (P : C→Fin k) : Prop :=
  Function.Surjective P ∧ CoreCF p P

def LiftLegal (p : C→W) (P : (C⊕I)→Fin k) : Prop :=
  Function.Surjective P ∧ LiftCF p P

def CoreIsolated (p : C→W) (P : C→Fin k) : Prop :=
  ∀ Q,CoreLegal p Q→¬Transfer P Q

def LiftStep (p : C→W) (P Q : (C⊕I)→Fin k) : Prop :=
  LiftLegal p P ∧ LiftLegal p Q ∧ (Rename P Q ∨ Transfer P Q)

def LiftPath (p : C→W) := Relation.ReflTransGen (LiftStep (I:=I) (k:=k) p)

def BigFibers {X : Type*} (P : X→Fin k) : Prop :=
  ∀ x,∃ y,y≠x ∧ P y=P x

theorem rename_refl {X : Type*} (P : X→Fin k) : Rename P P :=
  ⟨Equiv.refl _,rfl⟩

theorem rename_trans {X : Type*} {P Q R : X→Fin k} (h1 : Rename P Q) (h2 : Rename Q R) :
    Rename P R := by
  obtain ⟨π,hπ⟩:=h1
  obtain ⟨ρ,hρ⟩:=h2
  refine ⟨π.trans ρ,?_⟩
  rw [hρ,hπ]
  rfl

theorem rename_symm {X : Type*} {P Q : X→Fin k} (h : Rename P Q) : Rename Q P := by
  obtain ⟨π,rfl⟩:=h
  refine ⟨π.symm,?_⟩
  funext x
  simp

omit [DecidableEq C] in theorem core_cf_rename (p : C→W) (P : C→Fin k) (π : Fin k≃Fin k)
    (h : CoreCF p P) : CoreCF p (π∘P) := by
  intro j l hne
  have he (a : Fin k) : fiber (π∘P) a=fiber P (π.symm a) := by
    ext x
    simp [fiber,Equiv.apply_eq_iff_eq_symm_apply]
  unfold sourceHull
  rw [he,he]
  exact h _ _ (fun hh=>hne (π.symm.injective hh))

omit [DecidableEq C] in theorem core_legal_rename (p : C→W) (P : C→Fin k) (π : Fin k≃Fin k)
    (h : CoreLegal p P) : CoreLegal p (π∘P) :=
  ⟨π.surjective.comp h.1,core_cf_rename p P π h.2⟩

theorem transfer_rename {X : Type*} {P Q : X→Fin k} (π : Fin k≃Fin k) (h : Transfer P Q) :
    Transfer (π∘P) (π∘Q) := by
  obtain ⟨x,hx,hy⟩:=h
  exact ⟨x,fun hh=>hx (π.injective hh),fun y hy'=>congrArg π (hy y hy')⟩

omit [DecidableEq C] in theorem isolated_rename (p : C→W) (P : C→Fin k) (π : Fin k≃Fin k)
    (h : CoreIsolated p P) : CoreIsolated p (π∘P) := by
  intro Q hQ hT
  have ht:=transfer_rename π.symm hT
  have he : π.symm∘(π∘P)=P := by funext x; simp
  rw [he] at ht
  exact h _ (core_legal_rename p Q π.symm hQ) ht

theorem bigFibers_rename {X : Type*} {P Q : X→Fin k} (hP : BigFibers P) (h : Rename P Q) :
    BigFibers Q := by
  obtain ⟨π,rfl⟩:=h
  intro x
  obtain ⟨y,hy,he⟩:=hP x
  exact ⟨y,hy,congrArg π he⟩

theorem transfer_surjective {X : Type*} {P Q : X→Fin k} (hP : Function.Surjective P)
    (hbig : BigFibers P) (hT : Transfer P Q) : Function.Surjective Q := by
  obtain ⟨x,hx,hy⟩:=hT
  intro j
  obtain ⟨a,ha⟩:=hP j
  by_cases he : a=x
  · subst a
    obtain ⟨b,hb,hb'⟩:=hbig x
    exact ⟨b,(hy b hb).trans (hb'.trans ha)⟩
  · exact ⟨a,(hy a he).trans ha⟩

theorem transfer_not_rename {X : Type*} {P Q : X→Fin k} (hT : Transfer P Q)
    (hother : ∀ x,Q x≠P x→∃ y,y≠x ∧ P y=P x) : ¬Rename P Q := by
  rintro ⟨π,hπ⟩
  obtain ⟨x,hx,hy⟩:=hT
  obtain ⟨y,hyne,hyp⟩:=hother x hx
  have he1 : Q x=Q y := by rw [hπ]; exact congrArg π hyp.symm
  exact hx (he1.trans ((hy y hyne).trans hyp))

omit [Fintype C] [Fintype I] [DecidableEq C] [DecidableEq I] in theorem restrict_transfer (P Q : (C⊕I)→Fin k) (hT : Transfer P Q) :
    restrict P=restrict Q ∨ Transfer (restrict P) (restrict Q) := by
  obtain ⟨x,hx,hy⟩:=hT
  cases x with
  | inl c =>
    right
    exact ⟨c,hx,fun y hne=>hy (Sum.inl y) (fun hh=>hne (Sum.inl.inj hh))⟩
  | inr i =>
    left
    funext c
    exact (hy (Sum.inl c) Sum.inl_ne_inr).symm

theorem lock_step (p : C→W) (hp : Function.Injective p) (C0 : C→Fin k)
    (hC : CoreLegal p C0) (hBig : BigFibers C0) (hIso : CoreIsolated p C0)
    (P Q : (C⊕I)→Fin k) (hLock : Rename C0 (restrict P)) (hStep : LiftStep p P Q) :
    Rename C0 (restrict Q) := by
  rcases hStep.2.2 with hR|hT
  · obtain ⟨π,hπ⟩:=hR
    apply rename_trans hLock
    refine ⟨π,?_⟩
    funext c
    exact congrFun hπ (Sum.inl c)
  · rcases restrict_transfer P Q hT with he|ht
    · rw [←he]
      exact hLock
    · obtain ⟨π,hπ⟩:=hLock
      have hPcore : CoreLegal p (restrict P) := by rw [hπ]; exact core_legal_rename p C0 π hC
      have hBigP : BigFibers (restrict P) := bigFibers_rename hBig ⟨π,hπ⟩
      have hQcore : CoreLegal p (restrict Q) :=
        ⟨transfer_surjective hPcore.1 hBigP ht,(lift_crossing_iff p hp Q).1 hStep.2.1.2⟩
      have hIsoP : CoreIsolated p (restrict P) := by rw [hπ]; exact isolated_rename p C0 π hIso
      exact (hIsoP _ hQcore ht).elim

theorem lock_path (p : C→W) (hp : Function.Injective p) (C0 : C→Fin k)
    (hC : CoreLegal p C0) (hBig : BigFibers C0) (hIso : CoreIsolated p C0)
    (P Q : (C⊕I)→Fin k) (hLock : Rename C0 (restrict P)) (hPath : LiftPath p P Q) :
    Rename C0 (restrict Q) := by
  induction hPath with
  | refl => exact hLock
  | tail _ hStep ih => exact lock_step p hp C0 hC hBig hIso _ _ ih hStep

theorem lift_all_apices (p : C→W) (hp : Function.Injective p) (P : C→Fin k)
    (hP : CoreLegal p P) (j : Fin k) :
    ∃ Q : (C⊕I)→Fin k,LiftLegal p Q ∧ restrict Q=P := by
  let Q : (C⊕I)→Fin k:=Sum.elim P (fun _=>j)
  refine ⟨Q,⟨?_,?_⟩,rfl⟩
  · intro l
    obtain ⟨c,hc⟩:=hP.1 l
    exact ⟨Sum.inl c,hc⟩
  · exact (lift_crossing_iff p hp Q).2 hP.2

theorem lifted_disconnected (p : C→W) (hp : Function.Injective p) (C0 C1 : C→Fin k)
    (h0 : CoreLegal p C0) (h1 : CoreLegal p C1) (hBig : BigFibers C0)
    (hIso : CoreIsolated p C0) (hDifferent : ¬Rename C0 C1) (j : Fin k) :
    ∃ P Q : (C⊕I)→Fin k,LiftLegal p P ∧ LiftLegal p Q ∧ ¬LiftPath p P Q := by
  obtain ⟨P,hP,hPcore⟩:=lift_all_apices (I:=I) p hp C0 h0 j
  obtain ⟨Q,hQ,hQcore⟩:=lift_all_apices (I:=I) p hp C1 h1 j
  refine ⟨P,Q,hP,hQ,?_⟩
  intro hpath
  have hlock : Rename C0 (restrict P) := by rw [hPcore]; exact rename_refl C0
  have he:=lock_path p hp C0 h0 hBig hIso P Q hlock hpath
  rw [hQcore] at he
  exact hDifferent he

end ApexLift
#print axioms ApexLift.Rename
#print axioms ApexLift.Transfer
#print axioms ApexLift.CoreLegal
#print axioms ApexLift.LiftLegal
#print axioms ApexLift.CoreIsolated
#print axioms ApexLift.LiftStep
#print axioms ApexLift.LiftPath
#print axioms ApexLift.BigFibers
#print axioms ApexLift.rename_refl
#print axioms ApexLift.rename_trans
#print axioms ApexLift.rename_symm
#print axioms ApexLift.core_cf_rename
#print axioms ApexLift.core_legal_rename
#print axioms ApexLift.transfer_rename
#print axioms ApexLift.isolated_rename
#print axioms ApexLift.bigFibers_rename
#print axioms ApexLift.transfer_surjective
#print axioms ApexLift.transfer_not_rename
#print axioms ApexLift.restrict_transfer
#print axioms ApexLift.lock_step
#print axioms ApexLift.lock_path
#print axioms ApexLift.lift_all_apices
#print axioms ApexLift.lifted_disconnected
