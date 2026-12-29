import Completeness
import Cubic
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

theorem odd_exact_reduction (S : Source I W) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R)
    (rep : W→I) (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i)) :
    (∃ m,DisjointFamily (oddInstance (R:=R) S hcs hs0 hR) m) ↔
      ∃ A,KneserColoring S.src S.flip c s A := by
  constructor
  · exact odd_actual_soundness S hcs hs0 hR rep htrans
  · rintro ⟨A,hA⟩
    exact odd_actual_complete S A hA hcs hs0 hR

theorem even_exact_reduction [Fact R.Prime] (S : Source I W) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hcs : c=2*s+2) (hs0 : 0<s) (hR : s<R) (hR1 : 1<R)
    (rep : W→I) (length : I→ℕ) (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i))
    (hreturn : ∀ i,(S.next : I→I)^[length i] i=i)
    (hpositive : ∀ i,0<shiftCount S.next head (length i) i)
    (hsmall : ∀ i,shiftCount S.next head (length i) i<R) :
    (∃ m,DisjointFamily (evenInstance (R:=R) S head hh hcs hR hR1) m) ↔
      ∃ A,KneserColoring S.src S.flip c s A := by
  constructor
  · exact even_actual_soundness S head hh hcs hs0 hR hR1 rep length htrans hreturn hpositive hsmall
  · rintro ⟨A,hA⟩
    exact even_actual_complete S A hA head hh hcs hR hR1

theorem triple_pair {V : Type*} (G : Instance V 3) (M : Fin 3→V→Option (Fin 3))
    (hM : DisjointFamily G M) : ∃ m,StablePair G m := by
  refine ⟨fun h=>M ⟨h.val,by have h0:=h.isLt; omega⟩,⟨?_,?_⟩⟩
  · intro h; exact hM.1 _
  · intro v r h0 h1
    have he:=hM.2 0 1 v r h0 h1
    omega

theorem cubic_exact_reduction [Fintype I] [NeZero R] (S : Source I W) (hR : 1<R)
    (rep : W→I) (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i)) :
    (∃ m,StablePair (oddInstance (R:=R) (s:=1) (c:=3) S (by decide) (by decide) hR) m) ↔
      ∃ A,KneserColoring S.src S.flip 3 1 A := by
  let G:=oddInstance (R:=R) (s:=1) (c:=3) S (by decide) (by decide) hR
  have htri := odd_exact_reduction (R:=R) S (show 3=2*1+1 by decide) (by decide) hR rep htrans
  change (∃ m,StablePair G m) ↔ _
  constructor
  · rintro ⟨m,hm⟩
    obtain ⟨M,hM,_,_⟩:=cubic_pair_completion G m hm
    exact htri.1 ⟨M,hM⟩
  · intro h
    obtain ⟨M,hM⟩:=htri.2 h
    exact triple_pair G M hM

end Roommates
#print axioms Roommates.odd_exact_reduction
#print axioms Roommates.even_exact_reduction
#print axioms Roommates.triple_pair
#print axioms Roommates.cubic_exact_reduction
