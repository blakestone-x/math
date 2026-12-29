import Hooks
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
namespace ApexLift
variable {X : Type*} {k : ℕ}

def PartRep (L : (X→Fin k)→Prop) := {P : X→Fin k // L P}

def partSetoid (L : (X→Fin k)→Prop) : Setoid (PartRep L) where
  r P Q := Rename P.val Q.val
  iseqv := ⟨fun P=>rename_refl P.val,fun h=>rename_symm h,fun h g=>rename_trans h g⟩

abbrev UnorderedPart (L : (X→Fin k)→Prop) := Quotient (partSetoid L)

def partClass (L : (X→Fin k)→Prop) (P : PartRep L) : UnorderedPart L :=
  Quotient.mk (partSetoid L) P

theorem partClass_eq (L : (X→Fin k)→Prop) (P Q : PartRep L) :
    partClass L P=partClass L Q ↔ Rename P.val Q.val :=
  Quotient.eq

def PartStep (L : (X→Fin k)→Prop) (P Q : X→Fin k) : Prop :=
  L P ∧ L Q ∧ (Rename P Q ∨ Transfer P Q)

theorem transfer_symm {P Q : X→Fin k} (h : Transfer P Q) : Transfer Q P := by
  obtain ⟨x,hx,hy⟩:=h
  exact ⟨x,Ne.symm hx,fun y hne=>(hy y hne).symm⟩

theorem transfer_donor_of_surjective {P Q : X→Fin k} (hQ : Function.Surjective Q) (h : Transfer P Q) :
    ∀ x,Q x≠P x→∃ y,y≠x ∧ P y=P x := by
  obtain ⟨a,ha,hb⟩:=h
  intro x hx
  have hxa : x=a := by by_contra hn; exact hx (hb x hn)
  subst x
  obtain ⟨y,hy⟩:=hQ (P a)
  have hyne : y≠a := fun he=>ha (he ▸ hy)
  exact ⟨y,hyne,(hb y hyne).symm.trans hy⟩

def partGraph (L : (X→Fin k)→Prop) (hSurj : ∀ P,L P→Function.Surjective P) :
    SimpleGraph (UnorderedPart L) where
  Adj a b := ∃ P Q : PartRep L,partClass L P=a ∧ partClass L Q=b ∧ Transfer P.val Q.val
  symm := by
    intro a b h
    obtain ⟨P,Q,hP,hQ,hT⟩:=h
    exact ⟨Q,P,hQ,hP,transfer_symm hT⟩
  loopless := ⟨by
    intro a h
    obtain ⟨P,Q,hP,hQ,hT⟩:=h
    have he : Rename P.val Q.val := (partClass_eq L P Q).1 (hP.trans hQ.symm)
    exact (transfer_not_rename hT (transfer_donor_of_surjective (hSurj Q.val Q.property) hT)) he⟩

theorem part_path_rename (L : (X→Fin k)→Prop) (P Q : PartRep L)
    (h : partClass L P=partClass L Q) : Relation.ReflTransGen (PartStep L) P.val Q.val :=
  Relation.ReflTransGen.single ⟨P.property,Q.property,Or.inl ((partClass_eq L P Q).1 h)⟩

theorem quotient_path_lifts (L : (X→Fin k)→Prop) (hSurj : ∀ P,L P→Function.Surjective P)
    (P Q : PartRep L) (h : (partGraph L hSurj).Reachable (partClass L P) (partClass L Q)) :
    Relation.ReflTransGen (PartStep L) P.val Q.val := by
  rw [SimpleGraph.reachable_iff_reflTransGen] at h
  have lift (q : UnorderedPart L) (h : Relation.ReflTransGen (partGraph L hSurj).Adj (partClass L P) q) :
      ∃ R : PartRep L, partClass L R=q ∧ Relation.ReflTransGen (PartStep L) P.val R.val := by
    induction h with
    | refl => exact ⟨P,rfl,Relation.ReflTransGen.refl⟩
    | tail _ hstep ih =>
      obtain ⟨R,hR,hpath⟩:=ih
      obtain ⟨S,T,hS,hT,htr⟩:=hstep
      have he := part_path_rename L R S (hR.trans hS.symm)
      exact ⟨T,hT,(hpath.trans he).tail ⟨S.property,T.property,Or.inr htr⟩⟩
  obtain ⟨R,hR,hpath⟩:=lift _ h
  exact hpath.trans (part_path_rename L R Q hR)

theorem quotient_adj_of_transfer (L : (X→Fin k)→Prop) (hSurj : ∀ P,L P→Function.Surjective P)
    (P Q : PartRep L) (hT : Transfer P.val Q.val) :
    (partGraph L hSurj).Adj (partClass L P) (partClass L Q) :=
  ⟨P,Q,rfl,rfl,hT⟩

variable {C I W : Type*} [Fintype C] [Fintype I] [DecidableEq C] [DecidableEq I]
  [AddCommGroup W] [Module ℝ W]

noncomputable def coreGraph (p : C→W) (k : ℕ) : SimpleGraph (UnorderedPart (CoreLegal (k:=k) p)) :=
  partGraph (CoreLegal p) (fun _ h=>h.1)

noncomputable def liftedGraph (p : C→W) (I : Type*) [Fintype I] [DecidableEq I] (k : ℕ) :
    SimpleGraph (UnorderedPart (LiftLegal (I:=I) (k:=k) p)) :=
  partGraph (LiftLegal p) (fun _ h=>h.1)

omit [DecidableEq C] in theorem graph_three_connected_to_core (p : C→W)
    (h : ∀ a b, (coreGraph p 3).Reachable a b) : Core3Connected p := by
  intro P Q hP hQ
  exact quotient_path_lifts (CoreLegal p) (fun _ h=>h.1) ⟨P,hP⟩ ⟨Q,hQ⟩
    (h (partClass _ ⟨P,hP⟩) (partClass _ ⟨Q,hQ⟩))

omit [DecidableEq C] in theorem graph_core_isolated_to_core (p : C→W) (P : C→Fin k) (hP : CoreLegal p P)
    (hIso : ∀ b,¬(coreGraph p k).Adj (partClass _ ⟨P,hP⟩) b) :
    CoreIsolated p P := by
  intro Q hQ hT
  exact hIso _ (quotient_adj_of_transfer (CoreLegal p) (fun _ h=>h.1) ⟨P,hP⟩ ⟨Q,hQ⟩ hT)

omit [DecidableEq C] in theorem graph_lift_result (p : C→W)
    (hDisc : ∃ P Q : (C⊕I)→Fin k,LiftLegal p P ∧ LiftLegal p Q ∧ ¬LiftPath p P Q)
    (hMove : ∀ P : (C⊕I)→Fin k,LiftLegal p P→∃ Q,LiftLegal p Q ∧ Transfer P Q ∧ ¬Rename P Q) :
    (∃ a b,¬(liftedGraph p I k).Reachable a b) ∧
      ∀ a,∃ b,(liftedGraph p I k).Adj a b := by
  constructor
  · obtain ⟨P,Q,hP,hQ,hn⟩:=hDisc
    refine ⟨partClass _ ⟨P,hP⟩,partClass _ ⟨Q,hQ⟩,?_⟩
    intro h
    exact hn (quotient_path_lifts (LiftLegal p) (fun _ h=>h.1) ⟨P,hP⟩ ⟨Q,hQ⟩ h)
  · intro a
    induction a using Quotient.inductionOn with
    | _ P =>
      obtain ⟨Q,hQ,hT,_⟩:=hMove P.val P.property
      exact ⟨partClass _ ⟨Q,hQ⟩,quotient_adj_of_transfer (LiftLegal p) (fun _ h=>h.1) P ⟨Q,hQ⟩ hT⟩

end ApexLift
#print axioms ApexLift.PartRep
#print axioms ApexLift.partSetoid
#print axioms ApexLift.UnorderedPart
#print axioms ApexLift.partClass
#print axioms ApexLift.partClass_eq
#print axioms ApexLift.PartStep
#print axioms ApexLift.transfer_symm
#print axioms ApexLift.transfer_donor_of_surjective
#print axioms ApexLift.partGraph
#print axioms ApexLift.part_path_rename
#print axioms ApexLift.quotient_path_lifts
#print axioms ApexLift.quotient_adj_of_transfer
#print axioms ApexLift.coreGraph
#print axioms ApexLift.liftedGraph
#print axioms ApexLift.graph_three_connected_to_core
#print axioms ApexLift.graph_core_isolated_to_core
#print axioms ApexLift.graph_lift_result
