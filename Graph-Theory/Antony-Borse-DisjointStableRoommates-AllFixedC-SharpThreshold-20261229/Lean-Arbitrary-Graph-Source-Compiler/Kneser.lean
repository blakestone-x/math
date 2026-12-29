import Reduction
namespace Roommates
open Finset
variable {c s : ℕ}

noncomputable def kneserInterval (hc : 2*s+1≤c) (a : ZMod (2*s+1)) :
    Finset (Fin c) :=
  letI : NeZero (2*s+1) := ⟨by omega⟩
  univ.image (fun i : Fin s => ⟨(a+(i.val:ZMod (2*s+1))).val,(ZMod.val_lt _).trans_le hc⟩)

theorem kneserInterval_card (hc : 2*s+1≤c) (a : ZMod (2*s+1)) :
    (kneserInterval hc a).card=s := by
  letI : NeZero (2*s+1) := ⟨by omega⟩
  unfold kneserInterval
  rw [card_image_of_injective,card_univ,Fintype.card_fin]
  intro p q he
  have hv:=congrArg Fin.val he
  change (a+(p.val:ZMod (2*s+1))).val=(a+(q.val:ZMod (2*s+1))).val at hv
  have he' : a+(p.val:ZMod (2*s+1))=a+(q.val:ZMod (2*s+1)) := by
    rw [←ZMod.natCast_zmod_val (a+(p.val:ZMod (2*s+1))),←ZMod.natCast_zmod_val (a+(q.val:ZMod (2*s+1))),hv]
  have h := congrArg ZMod.val (add_left_cancel he')
  rw [ZMod.val_natCast_of_lt (by have hp:=p.isLt; omega),ZMod.val_natCast_of_lt (by have hq:=q.isLt; omega)] at h
  exact Fin.ext h

theorem kneserInterval_disjoint (hc : 2*s+1≤c) (a : ZMod (2*s+1)) :
    Disjoint (kneserInterval hc a) (kneserInterval hc (a+(s:ZMod (2*s+1)))) := by
  letI : NeZero (2*s+1) := ⟨by omega⟩
  apply Finset.disjoint_left.2
  intro x hx hy
  obtain ⟨p,_,hp⟩:=Finset.mem_image.mp hx
  obtain ⟨q,_,hq⟩:=Finset.mem_image.mp hy
  have h := congrArg Fin.val (hp.trans hq.symm)
  change (a+(p.val:ZMod (2*s+1))).val=(a+(s:ZMod (2*s+1))+(q.val:ZMod (2*s+1))).val at h
  have he : a+(p.val:ZMod (2*s+1))=a+((s+q.val:ℕ):ZMod (2*s+1)) := by
    rw [←ZMod.natCast_zmod_val (a+(p.val:ZMod (2*s+1))),Nat.cast_add,←add_assoc,
      ←ZMod.natCast_zmod_val (a+(s:ZMod (2*s+1))+(q.val:ZMod (2*s+1))),h]
  have hval:=congrArg ZMod.val (add_left_cancel he)
  rw [ZMod.val_natCast_of_lt (by have hp0:=p.isLt; omega),
    ZMod.val_natCast_of_lt (by have hq0:=q.isLt; omega)] at hval
  have hp0:=p.isLt
  omega

theorem kneser_odd_closed_walk (hc : 2*s+1≤c) :
    ∃ A : ℕ→Finset (Fin c), (∀ n,(A n).card=s) ∧
      (∀ n,Disjoint (A n) (A (n+1))) ∧ A (2*s+1)=A 0 := by
  letI : NeZero (2*s+1) := ⟨by omega⟩
  let A : ℕ→Finset (Fin c):=fun n=>kneserInterval hc ((n:ZMod (2*s+1))*s)
  refine ⟨A,⟨?_,?_,?_⟩⟩
  · exact fun n=>kneserInterval_card hc _
  · intro n
    have he : A (n+1)=kneserInterval hc (((n:ZMod (2*s+1))*s)+s) := by
      unfold A
      push_cast
      congr 1
      ring
    rw [he]
    exact kneserInterval_disjoint hc _
  · change kneserInterval hc (((2*s+1:ℕ):ZMod (2*s+1))*s)=kneserInterval hc ((0:ZMod (2*s+1))*s)
    rw [ZMod.natCast_self]

end Roommates
#print axioms Roommates.kneserInterval
#print axioms Roommates.kneserInterval_card
#print axioms Roommates.kneserInterval_disjoint
#print axioms Roommates.kneser_odd_closed_walk
