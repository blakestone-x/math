import ActualEdgeStep
namespace GelChain
open GelToken

def encodeAt (k v : Nat) : Nat := if k≤v ∧ v<k+45 then v-k else v+45

theorem encodeAt_injective (k : Nat) : Function.Injective (encodeAt k) := by
  intro a b h
  unfold encodeAt at h
  split at h <;> split at h <;> omega

theorem encodeAt_add (k a : Nat) (ha:a<45) : encodeAt k (k+a)=a := by
  simp [encodeAt,ha]

def EncodedRep (k : Nat) (s : State) (es : List (Nat×Nat)) (A : Set Nat) : Prop :=
  bitSet s.active=encodeAt k '' A ∧
    patternSet s=(fun P=>encodeAt k '' P) '' occupiedPatterns es A

theorem represented_encoded_step (k : Nat) (s s' : State) (es : List (Nat×Nat))
    (A : Set Nat) (a b : Nat) (ha:a<45) (hb:b<45) (hab:a≠b)
    (hrep : EncodedRep k s es A)
    (hfa : k+a∈A ∨ ∀ e∈es,e.1≠k+a ∧ e.2≠k+a)
    (hfb : k+b∈A ∨ ∀ e∈es,e.1≠k+b ∧ e.2≠k+b)
    (hprev:noCollision es) (hstep:edgeStep s (a,b)=some s') :
    noCollision ((k+a,k+b)::es) ∧ EncodedRep k s' ((k+a,k+b)::es) (insert (k+b) (insert (k+a) A)) := by
  let f := encodeAt k
  let E := es.map (mapEdge f)
  let B := f '' A
  have hA : bitSet s.active=B := hrep.1
  have hP : patternSet s=occupiedPatterns E B := by
    exact hrep.2.trans (occupiedPatterns_map f (encodeAt_injective k) es A).symm
  have hfresh (x : Nat) (hx:x<45) (hfx : k+x∈A ∨ ∀ e∈es,e.1≠k+x ∧ e.2≠k+x) :
      x∈B ∨ ∀ e∈E,e.1≠x ∧ e.2≠x := by
    have hx' : f (k+x)=x := encodeAt_add k x hx
    rcases hfx with h|h
    · exact Or.inl ⟨k+x,h,hx'⟩
    · right
      intro e he
      obtain ⟨e',he',rfl⟩:=List.mem_map.mp he
      obtain ⟨h1,h2⟩:=h e' he'
      change f e'.1≠x ∧ f e'.2≠x
      rw [← hx']
      exact ⟨fun hh=>h1 ((encodeAt_injective k) hh),fun hh=>h2 ((encodeAt_injective k) hh)⟩
  have h := represented_step s s' E B a b hA hP (hfresh a ha hfa) (hfresh b hb hfb) hab
    ((noCollision_map f (encodeAt_injective k) es).mpr hprev) hstep
  have hE : ((k+a,k+b)::es).map (mapEdge f)=(a,b)::E := by simp [E,f,mapEdge,encodeAt_add,ha,hb]
  have hB : f '' insert (k+b) (insert (k+a) A)=insert b (insert a B) := by
    simp [f,B,Set.image_insert_eq,encodeAt_add,ha,hb]
  refine ⟨(noCollision_map f (encodeAt_injective k) _).mp (hE ▸ h.1),?_⟩
  refine ⟨h.2.1.trans hB.symm,?_⟩
  rw [← occupiedPatterns_map f (encodeAt_injective k),hE,hB]
  exact h.2.2

end GelChain

#print axioms GelChain.encodeAt
#print axioms GelChain.encodeAt_injective
#print axioms GelChain.encodeAt_add
#print axioms GelChain.EncodedRep
#print axioms GelChain.represented_encoded_step
