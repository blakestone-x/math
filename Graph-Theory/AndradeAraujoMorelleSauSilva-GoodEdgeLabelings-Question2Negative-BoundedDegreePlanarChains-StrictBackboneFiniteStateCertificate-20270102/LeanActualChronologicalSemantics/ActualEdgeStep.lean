import BitSetSemantics
namespace GelChain
open GelToken

theorem represented_step (s s' : State) (es : List (Nat×Nat)) (A : Set Nat) (a b : Nat)
    (hA : bitSet s.active=A) (hP : patternSet s=occupiedPatterns es A)
    (hfa : a∈A ∨ ∀ e∈es,e.1≠a ∧ e.2≠a)
    (hfb : b∈A ∨ ∀ e∈es,e.1≠b ∧ e.2≠b)
    (hab:a≠b) (hprev:noCollision es) (hstep:edgeStep s (a,b)=some s') :
    noCollision ((a,b)::es) ∧
    bitSet s'.active=insert b (insert a A) ∧
    patternSet s'=occupiedPatterns ((a,b)::es) (insert b (insert a A)) := by
  classical
  let s1 := introduce s a
  let A1 := insert a A
  let s2 := introduce s1 b
  let A2 := insert b A1
  obtain ⟨hA1,hP1⟩:=represented_introduce s es A a hA hP hfa
  have hfb' : b∈A1 ∨ ∀ e∈es,e.1≠b ∧ e.2≠b :=
    hfb.imp (fun h=>Or.inr h) id
  obtain ⟨hA2,hP2⟩:=represented_introduce s1 es A1 b hA1 hP1 hfb'
  have ha : a∈A2 := by simp [A2,A1]
  have hb : b∈A2 := by simp [A2]
  have hcollision := represented_collision s2 es A2 a b hP2 ha hb
  change (if s2.patterns.any (fun p=>p.testBit a && p.testBit b) then none else
    some ⟨s2.active, canonical (s2.patterns.map (fun p=>
      if p.testBit a || p.testBit b then p ||| (1<<<a) ||| (1<<<b) else p))⟩)=some s' at hstep
  split at hstep
  · contradiction
  · rename_i hno
    have hd : Disjoint (tokens es a) (tokens es b) := by
      by_contra hn
      exact hno (hcollision.mpr hn)
    have he := Option.some.inj hstep
    subst s'
    refine ⟨⟨hprev,hab,hd⟩,hA2,?_⟩
    change patternSet ⟨s2.active, canonical (s2.patterns.map (fun p=>
      if p.testBit a || p.testBit b then p ||| (1<<<a) ||| (1<<<b) else p))⟩=
        occupiedPatterns ((a,b)::es) A2
    rw [patternSet_map s2 _ (mergePattern a b) _ (fun p=>bitSet_merge p a b) (by simp)]
    rw [hP2,occupiedPatterns_merge es A2 a b ha hb]
    ext Q
    constructor
    · rintro ⟨_,P,hP,hQ⟩
      exact ⟨P,hP,hQ.symm⟩
    · rintro ⟨P,hP,rfl⟩
      refine ⟨?_,P,hP,rfl⟩
      obtain ⟨v,hv⟩:=hP.1
      refine ⟨v,?_⟩
      unfold mergePattern
      split
      · exact Or.inl hv
      · exact hv

end GelChain

#print axioms GelChain.represented_step
