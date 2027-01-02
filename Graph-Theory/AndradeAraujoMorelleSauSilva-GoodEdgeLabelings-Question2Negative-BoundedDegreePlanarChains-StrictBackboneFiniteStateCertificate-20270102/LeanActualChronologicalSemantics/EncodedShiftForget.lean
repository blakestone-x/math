import EncodedEdgeStep
namespace GelChain
open GelToken

theorem encodeAt_eq_sub (k v : Nat) (hl:k≤v) (hu:v<k+45) : encodeAt k v=v-k := by
  simp [encodeAt,hl,hu]

theorem encode_shift_image (k : Nat) (P : Set Nat)
    (hP : ∀ v∈P,k+10≤v ∧ v<k+45) :
    encodeAt (k+5) '' P={j | j+5∈encodeAt k '' P} := by
  ext j
  constructor
  · rintro ⟨v,hv,rfl⟩
    obtain ⟨hl,hu⟩:=hP v hv
    refine ⟨v,hv,?_⟩
    rw [encodeAt_eq_sub k v (by omega) hu,encodeAt_eq_sub (k+5) v (by omega) (by omega)]
    omega
  · rintro ⟨v,hv,he⟩
    obtain ⟨hl,hu⟩:=hP v hv
    refine ⟨v,hv,?_⟩
    rw [encodeAt_eq_sub k v (by omega) hu] at he
    rw [encodeAt_eq_sub (k+5) v (by omega) (by omega)]
    omega

theorem encode_forget_image (k : Nat) (P : Set Nat)
    (hP : ∀ v∈P,k≤v ∧ v<k+45) :
    encodeAt k '' (P∩{v | k+10≤v})=(encodeAt k '' P)∩{j | 10≤j} := by
  ext j
  constructor
  · rintro ⟨v,⟨hv,hh⟩,rfl⟩
    obtain ⟨hl,hu⟩:=hP v hv
    refine ⟨⟨v,hv,rfl⟩,?_⟩
    change 10≤encodeAt k v
    rw [encodeAt_eq_sub k v hl hu]
    change k+10≤v at hh
    omega
  · rintro ⟨⟨v,hv,rfl⟩,hh⟩
    obtain ⟨hl,hu⟩:=hP v hv
    exact ⟨v,⟨hv,by simp only [Set.mem_setOf_eq] at hh ⊢; rw [encodeAt_eq_sub k v hl hu] at hh; omega⟩,rfl⟩

theorem tokenPattern_subset (es : List (Nat×Nat)) (A : Set Nat) (u : Nat) :
    tokenPattern es A u⊆A := fun _ h=>h.1

theorem represented_encoded_shift (k : Nat) (s : State) (es : List (Nat×Nat)) (A : Set Nat)
    (hrep : EncodedRep k s es A) (hA : ∀ v∈A,k+10≤v ∧ v<k+45) :
    EncodedRep (k+5) (shift s) es A := by
  classical
  refine ⟨?_,?_⟩
  · change bitSet (s.active>>>5)=_
    rw [bitSet_shift,hrep.1,encode_shift_image k A hA]
  · change patternSet ⟨s.active>>>5,canonical (s.patterns.map (·>>>5))⟩=_
    rw [patternSet_map s (·>>>5) (fun P=>{j | j+5∈P}) _ bitSet_shift (by rfl),hrep.2]
    ext Q
    constructor
    · rintro ⟨_,P,⟨R,hR,rfl⟩,hQ⟩
      obtain ⟨hRnon,u,rfl⟩:=hR
      refine ⟨tokenPattern es A u,?_,?_⟩
      · exact ⟨hRnon,u,rfl⟩
      · change encodeAt (k+5) '' tokenPattern es A u=Q
        rw [encode_shift_image k (tokenPattern es A u) (fun v hv=>hA v hv.1)]
        exact hQ.symm
    · rintro ⟨P,hP,rfl⟩
      obtain ⟨⟨v,hv⟩,u,rfl⟩:=hP
      refine ⟨⟨encodeAt (k+5) v,v,hv,rfl⟩,encodeAt k '' tokenPattern es A u,?_,?_⟩
      · exact ⟨tokenPattern es A u,⟨⟨v,hv⟩,u,rfl⟩,rfl⟩
      · exact encode_shift_image k _ (fun v hv=>hA v hv.1)

theorem represented_encoded_forget (k : Nat) (s : State) (es : List (Nat×Nat)) (A : Set Nat)
    (hrep : EncodedRep k s es A) (hA : ∀ v∈A,k≤v ∧ v<k+45) :
    EncodedRep k (forget s) es (A∩{v | k+10≤v}) := by
  classical
  refine ⟨?_,?_⟩
  · change bitSet (forgetMask s.active)=_
    rw [bitSet_forget,hrep.1,encode_forget_image k A hA]
  · change patternSet ⟨forgetMask s.active,canonical (s.patterns.map forgetMask)⟩=_
    rw [patternSet_map s forgetMask (fun P=>P∩{j | 10≤j}) _ bitSet_forget (by rfl),hrep.2]
    rw [occupiedPatterns_projection es A _ Set.inter_subset_left]
    ext Q
    constructor
    · rintro ⟨hQ,P,⟨R,hR,rfl⟩,rfl⟩
      have hRsub : R⊆A := by obtain ⟨_,u,rfl⟩:=hR; exact tokenPattern_subset es A u
      have he := encode_forget_image k R (fun v hv=>hA v (hRsub hv))
      have hnon : (R∩(A∩{v | k+10≤v})).Nonempty := by
        obtain ⟨x,hx⟩:=hQ
        have hx' : x∈encodeAt k '' (R∩{v | k+10≤v}) := he.symm ▸ hx
        obtain ⟨v,⟨hv,hv'⟩,rfl⟩:=hx'
        exact ⟨v,hv,hRsub hv,hv'⟩
      refine ⟨R∩(A∩{v | k+10≤v}),⟨hnon,R,hR,rfl⟩,?_⟩
      have heR : R∩(A∩{v | k+10≤v})=R∩{v | k+10≤v} := by
        ext v; exact ⟨fun h=>⟨h.1,h.2.2⟩,fun h=>⟨h.1,hRsub h.1,h.2⟩⟩
      change encodeAt k '' (R∩(A∩{v | k+10≤v}))=encodeAt k '' R∩{j | 10≤j}
      rw [heR,he]
    · rintro ⟨P,⟨hP,R,hR,rfl⟩,rfl⟩
      have hRsub : R⊆A := by obtain ⟨_,u,rfl⟩:=hR; exact tokenPattern_subset es A u
      have heR : R∩(A∩{v | k+10≤v})=R∩{v | k+10≤v} := by
        ext v; exact ⟨fun h=>⟨h.1,h.2.2⟩,fun h=>⟨h.1,hRsub h.1,h.2⟩⟩
      refine ⟨?_,encodeAt k '' R,⟨R,hR,rfl⟩,?_⟩
      · obtain ⟨v,hv⟩:=hP
        exact ⟨encodeAt k v,v,hv,rfl⟩
      · change encodeAt k '' (R∩(A∩{v | k+10≤v}))=encodeAt k '' R∩{j | 10≤j}
        rw [heR,encode_forget_image k R (fun v hv=>hA v (hRsub hv))]

end GelChain

#print axioms GelChain.encodeAt_eq_sub
#print axioms GelChain.encode_shift_image
#print axioms GelChain.encode_forget_image
#print axioms GelChain.tokenPattern_subset
#print axioms GelChain.represented_encoded_shift
#print axioms GelChain.represented_encoded_forget
