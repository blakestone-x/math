import EvenGadget
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

theorem odd_connector_outer (S : Source I W) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    ∀ i a : _, (oddInstance (R:=R) S hcs hs0 hR).nbr (S.flip i,a) ⟨s-1,by omega⟩=(S.next i,a) := by
  intro i a
  change oddNbr S s (S.flip i,a) ⟨s-1,by omega⟩ = _
  unfold oddNbr
  rw [if_pos (show s-1<s by omega)]
  simp [outerTop,S.flip_invol]

theorem odd_connector_middle (S : Source I W) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    ∀ i a : _, (oddInstance (R:=R) S hcs hs0 hR).nbr (i,a) ⟨s,by omega⟩=(S.flip i,a) := by
  intro i a
  change oddNbr S s (i,a) ⟨s,by omega⟩ = _
  have hrev : (Fin.rev (⟨s,by omega⟩:Fin c)).val=s := by rw [Fin.val_rev]; change c-(s+1)=s; omega
  unfold oddNbr
  rw [if_neg (show ¬s<s by omega),if_neg (by rw [hrev]; omega)]

theorem even_connector_outer (S : Source I W) (head : I→ℕ) (hh : ∀ i,head i+head (S.flip i)=1)
    (hcs : c=2*s+2) (hs0 : 0<s) (hR : s<R) (hR1 : 1<R) :
    ∀ i a : _, (evenInstance (R:=R) S head hh hcs hR hR1).nbr (S.flip i,a) ⟨s-1,by omega⟩=(S.next i,a) := by
  intro i a
  change evenNbr S head s (S.flip i,a) ⟨s-1,by omega⟩=_
  unfold evenNbr
  rw [if_pos (show s-1<s by omega)]
  simp [outerTop,S.flip_invol]

theorem even_connector_middle (S : Source I W) (head : I→ℕ) (hh : ∀ i,head i+head (S.flip i)=1)
    (hcs : c=2*s+2) (hR : s<R) (hR1 : 1<R) :
    ∀ i a : _, (evenInstance (R:=R) S head hh hcs hR hR1).nbr (S.flip i,a) ⟨s,by omega⟩=(i,a+(head i:ZMod R)) := by
  intro i a
  change evenNbr S head s (S.flip i,a) ⟨s,by omega⟩ = _
  have hrev : (Fin.rev (⟨s,by omega⟩:Fin c)).val=s+1 := by rw [Fin.val_rev]; change c-(s+1)=s+1; omega
  unfold evenNbr
  rw [if_neg (show ¬s<s by omega),if_neg (by rw [hrev]; omega),if_pos rfl]
  simp [evenMidOut,S.flip_invol]

theorem odd_actual_soundness (S : Source I W) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R)
    (rep : W→I) (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i)) :
    (∃ m,DisjointFamily (oddInstance (R:=R) S hcs hs0 hR) m) →
      ∃ A,KneserColoring S.src S.flip c s A := by
  intro h
  obtain ⟨C,hC⟩:=(family_iff_prefix (oddInstance (R:=R) S hcs hs0 hR)).1 h
  exact odd_source_homomorphism _ C hC S.src S.flip S.next rep htrans S.flip_invol hcs hs0
    (odd_connector_outer S hcs hs0 hR) (odd_connector_middle S hcs hs0 hR)

theorem even_actual_soundness [Fact R.Prime] (S : Source I W) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hcs : c=2*s+2) (hs0 : 0<s) (hR : s<R) (hR1 : 1<R)
    (rep : W→I) (length : I→ℕ) (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i))
    (hreturn : ∀ i,(S.next : I→I)^[length i] i=i)
    (hpositive : ∀ i,0<shiftCount S.next head (length i) i)
    (hsmall : ∀ i,shiftCount S.next head (length i) i<R) :
    (∃ m,DisjointFamily (evenInstance (R:=R) S head hh hcs hR hR1) m) →
      ∃ A,KneserColoring S.src S.flip c s A := by
  intro h
  obtain ⟨C,hC⟩:=(family_iff_prefix (evenInstance (R:=R) S head hh hcs hR hR1)).1 h
  exact even_source_homomorphism _ C hC S.src S.flip S.next rep head length htrans S.flip_invol
    hreturn hpositive hsmall hcs hs0 (even_connector_outer S head hh hcs hs0 hR hR1)
    (even_connector_middle S head hh hcs hR hR1)

end Roommates
#print axioms Roommates.odd_connector_outer
#print axioms Roommates.odd_connector_middle
#print axioms Roommates.even_connector_outer
#print axioms Roommates.even_connector_middle
#print axioms Roommates.odd_actual_soundness
#print axioms Roommates.even_actual_soundness
