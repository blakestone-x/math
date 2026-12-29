import Kneser
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Logic.Equiv.Fin.Rotate
namespace Roommates
variable {W : Type*} [Fintype W] [DecidableEq W]
variable (H : SimpleGraph W) [DecidableRel H.Adj]

abbrev Incidence := Σ w:W,H.neighborSet w

def graphFlip : Incidence H ≃ Incidence H :=
  ⟨fun i=>⟨i.2.val,⟨i.1,H.symm i.2.property⟩⟩,
   fun i=>⟨i.2.val,⟨i.1,H.symm i.2.property⟩⟩,
   fun i=>by cases i; rfl,
   fun i=>by cases i; rfl⟩

noncomputable def neighborEnum (w : W) : H.neighborSet w ≃ Fin (H.degree w) :=
  (Fintype.equivFin _).trans (finCongr (H.card_neighborSet_eq_degree w))

noncomputable def neighborRotate (w : W) : H.neighborSet w ≃ H.neighborSet w :=
  ((neighborEnum H w).trans (finRotate (H.degree w))).trans (neighborEnum H w).symm

noncomputable def graphNext : Incidence H ≃ Incidence H :=
  Equiv.sigmaCongrRight (neighborRotate H)

omit [DecidableEq W] in theorem graphNext_fst (i : Incidence H) : (graphNext H i).1=i.1 := rfl

omit [DecidableEq W] in theorem graphNext_ne (hmin : ∀ w,2≤H.degree w) (i : Incidence H) :
    graphNext H i≠i := by
  intro he
  obtain ⟨w,u⟩:=i
  have he' : neighborRotate H w u=u := by simpa [graphNext] using he
  have he'' := congrArg (neighborEnum H w) he'
  change neighborEnum H w ((neighborEnum H w).symm (finRotate (H.degree w) (neighborEnum H w u)))=neighborEnum H w u at he''
  rw [Equiv.apply_symm_apply] at he''
  let p:=neighborEnum H w u
  have hp:=p.isLt
  have hdeg:=hmin w
  have hh : finRotate (H.degree w) p=p := he''
  letI : NeZero (H.degree w) := ⟨by omega⟩
  have hval := congrArg Fin.val hh
  rw [finRotate_apply,Fin.val_add,Fin.val_one',Nat.mod_eq_of_lt (show 1<H.degree w by omega)] at hval
  by_cases hlt : p.val+1<H.degree w
  · rw [Nat.mod_eq_of_lt hlt] at hval
    omega
  · have heq : p.val+1=H.degree w := by omega
    rw [heq,Nat.mod_self] at hval
    omega

noncomputable def sourceFromGraph (hmin : ∀ w,2≤H.degree w) : Source (Incidence H) W where
  src := Sigma.fst
  flip := graphFlip H
  next := graphNext H
  flip_invol := fun i=>(graphFlip H).left_inv i
  no_loop := fun i=>by
    intro he
    have h:=i.2.property
    change H.Adj i.1 i.2.val at h
    change i.2.val=i.1 at he
    rw [he] at h
    exact H.loopless.irrefl _ h
  next_same := graphNext_fst H
  next_ne := graphNext_ne H hmin
  simple := by
    intro i j h1 h2
    obtain ⟨v,u⟩:=i
    obtain ⟨v',u'⟩:=j
    change v=v' at h1
    subst v'
    change u.val=u'.val at h2
    have he : u=u' := Subtype.ext h2
    subst u'
    rfl


theorem finRotate_iterate_val {d : ℕ} (hd : 1<d) (p : Fin d) (n : ℕ) :
    ((finRotate d : Fin d→Fin d)^[n] p).val=(p.val+n)%d := by
  letI : NeZero d:=⟨by omega⟩
  induction n with
  | zero => simp [Nat.mod_eq_of_lt p.isLt]
  | succ n ih =>
    rw [Function.iterate_succ_apply',finRotate_apply,Fin.val_add,Fin.val_one',
      Nat.mod_eq_of_lt hd,ih,Nat.mod_add_mod]
    congr 1

omit [DecidableEq W] in
theorem graphNext_iterate (w : W) (u : H.neighborSet w) (n : ℕ) :
    (graphNext H : Incidence H→Incidence H)^[n] ⟨w,u⟩ =
      ⟨w,(neighborEnum H w).symm ((finRotate (H.degree w) : Fin (H.degree w)→Fin (H.degree w))^[n] (neighborEnum H w u))⟩ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply']
    change (Sigma.mk w ((neighborEnum H w).symm (finRotate (H.degree w) (neighborEnum H w ((neighborEnum H w).symm _)))) : Incidence H)=_
    rw [Equiv.apply_symm_apply]

noncomputable def graphRep (hmin : ∀ w,2≤H.degree w) (w : W) : Incidence H :=
  ⟨w,(neighborEnum H w).symm ⟨0,by have h:=hmin w; omega⟩⟩

omit [DecidableEq W] in theorem graphNext_trans (hmin : ∀ w,2≤H.degree w) (i : Incidence H) :
    ∃ n,(graphNext H : Incidence H→Incidence H)^[n] i=graphRep H hmin i.1 := by
  obtain ⟨w,u⟩:=i
  let p:=neighborEnum H w u
  have hp:=p.isLt
  have hd:=hmin w
  refine ⟨H.degree w-p.val,?_⟩
  rw [graphNext_iterate]
  have he : (finRotate (H.degree w) : Fin (H.degree w)→Fin (H.degree w))^[H.degree w-p.val] p =
      (⟨0,by omega⟩ : Fin (H.degree w)) := by
    apply Fin.ext
    rw [finRotate_iterate_val (by omega)]
    have hh : p.val+(H.degree w-p.val)=H.degree w := by omega
    rw [hh,Nat.mod_self]
  unfold graphRep
  rw [he]

omit [DecidableEq W] in theorem graphNext_return (hmin : ∀ w,2≤H.degree w) (i : Incidence H) :
    (graphNext H : Incidence H→Incidence H)^[H.degree i.1] i=i := by
  obtain ⟨w,u⟩:=i
  let p:=neighborEnum H w u
  have hd:=hmin w
  have hp:=p.isLt
  rw [graphNext_iterate]
  have he : (finRotate (H.degree w) : Fin (H.degree w)→Fin (H.degree w))^[H.degree w] p=p := by
    apply Fin.ext
    rw [finRotate_iterate_val (by omega),Nat.add_mod_right,Nat.mod_eq_of_lt hp]
  rw [he,Equiv.symm_apply_apply]

def GraphKneserColoring (H : SimpleGraph W) (c s : ℕ) (A : W→Finset (Fin c)) : Prop :=
  (∀ w,(A w).card=s) ∧ ∀ v w,H.Adj v w→Disjoint (A v) (A w)

omit [DecidableEq W] in theorem graphKneser_iff (hmin : ∀ w,2≤H.degree w) (A : W→Finset (Fin c)) :
    GraphKneserColoring H c s A ↔ KneserColoring (sourceFromGraph H hmin).src (sourceFromGraph H hmin).flip c s A := by
  constructor
  · rintro ⟨ha,hb⟩
    exact ⟨ha,fun i=>hb i.1 i.2.val i.2.property⟩
  · rintro ⟨ha,hb⟩
    exact ⟨ha,fun v w h=>hb ⟨v,⟨w,h⟩⟩⟩

omit [DecidableEq W] in theorem graph_odd_exact (hmin : ∀ w,2≤H.degree w) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    (∃ m,DisjointFamily (oddInstance (R:=R) (sourceFromGraph H hmin) hcs hs0 hR) m) ↔
      ∃ A,GraphKneserColoring H c s A := by
  rw [odd_exact_reduction (sourceFromGraph H hmin) hcs hs0 hR (graphRep H hmin) (graphNext_trans H hmin)]
  exact exists_congr (fun A=>(graphKneser_iff H hmin A).symm)

omit [DecidableEq W] in theorem graph_cubic_exact [NeZero R] (hmin : ∀ w,2≤H.degree w) (hR : 1<R) :
    (∃ m,StablePair (oddInstance (R:=R) (s:=1) (c:=3) (sourceFromGraph H hmin) (by decide) (by decide) hR) m) ↔
      ∃ A,GraphKneserColoring H 3 1 A := by
  rw [cubic_exact_reduction (sourceFromGraph H hmin) hR (graphRep H hmin) (graphNext_trans H hmin)]
  exact exists_congr (fun A=>(graphKneser_iff H hmin A).symm)

end Roommates
#print axioms Roommates.Incidence
#print axioms Roommates.graphFlip
#print axioms Roommates.neighborEnum
#print axioms Roommates.neighborRotate
#print axioms Roommates.graphNext
#print axioms Roommates.graphNext_fst
#print axioms Roommates.graphNext_ne
#print axioms Roommates.sourceFromGraph
#print axioms Roommates.finRotate_iterate_val
#print axioms Roommates.graphNext_iterate
#print axioms Roommates.graphRep
#print axioms Roommates.graphNext_trans
#print axioms Roommates.graphNext_return
#print axioms Roommates.GraphKneserColoring
#print axioms Roommates.graphKneser_iff
#print axioms Roommates.graph_odd_exact
#print axioms Roommates.graph_cubic_exact
