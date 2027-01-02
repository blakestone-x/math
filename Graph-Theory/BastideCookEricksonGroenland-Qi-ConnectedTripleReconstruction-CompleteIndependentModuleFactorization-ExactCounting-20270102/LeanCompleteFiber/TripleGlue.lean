import TripleBlocks

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

abbrev Block := {S : Set V // MaximalBlock G S}
abbrev LocalChoice (S : Block G) := {K : SimpleGraph S.val // SameTriple (G.induce S.val) K}
abbrev Fiber := {H : SimpleGraph V // SameTriple G H}

def restrictBlock (H : Fiber G) (S : Block G) : LocalChoice G S :=
  ⟨H.val.induce S.val, by
    intro a b c hab hac hbc
    exact H.property a.val b.val c.val
      (fun he=>hab (Subtype.ext he)) (fun he=>hac (Subtype.ext he)) (fun he=>hbc (Subtype.ext he))⟩

def glueGraph (K : ∀ S : Block G, LocalChoice G S) : SimpleGraph V where
  Adj x y :=
    (∃ S : Block G, ∃ hx : x∈S.val, ∃ hy : y∈S.val, (K S).val.Adj ⟨x,hx⟩ ⟨y,hy⟩) ∨
    (¬Shared G x y ∧ G.Adj x y)
  symm := by
    rintro x y (⟨S,hx,hy,hh⟩|⟨hn,hG⟩)
    · exact Or.inl ⟨S,hy,hx,hh.symm⟩
    · exact Or.inr ⟨fun h=>hn (shared_symm G h),hG.symm⟩
  loopless := ⟨by
    rintro x (⟨S,hx,hy,hh⟩|⟨_,hG⟩)
    · exact hh.ne rfl
    · exact hG.ne rfl⟩

theorem glue_outside (K : ∀ S : Block G, LocalChoice G S) {a b : V}
    (hn : ¬Shared G a b) : (glueGraph G K).Adj a b ↔ G.Adj a b := by
  change (_ ∨ (¬Shared G a b ∧ G.Adj a b)) ↔ _
  constructor
  · rintro (⟨S,ha,hb,hh⟩|⟨_,hh⟩)
    · exact (hn ⟨S.val,S.property,ha,hb⟩).elim
    · exact hh
  · exact fun hh=>Or.inr ⟨hn,hh⟩

theorem glue_inside (K : ∀ S : Block G, LocalChoice G S) (S : Block G)
    (a b : S.val) : (glueGraph G K).Adj a.val b.val ↔ (K S).val.Adj a b := by
  constructor
  · rintro (⟨T,ha,hb,hh⟩|⟨hn,_⟩)
    · have he : S=T := Subtype.ext (maximal_blocks_eq_of_inter G S.property T.property ⟨a.val,a.property,ha⟩)
      subst T
      exact hh
    · exact (hn ⟨S.val,S.property,a.property,b.property⟩).elim
  · intro hh
    exact Or.inl ⟨S,a.property,b.property,hh⟩

set_option maxHeartbeats 1000000 in
def glueFiber [Finite V] (K : ∀ S : Block G, LocalChoice G S) : Fiber G :=
  ⟨glueGraph G K, (sameTriple_iff_blocks G _).mpr ⟨
    fun a b hn=>(glue_outside G K hn).symm,
    by
      intro S hs a ha b hb c hc hab hac hbc
      let T : Block G := ⟨S,hs⟩
      have hh := (K T).property ⟨a,ha⟩ ⟨b,hb⟩ ⟨c,hc⟩
        (fun he=>hab (congrArg Subtype.val he))
        (fun he=>hac (congrArg Subtype.val he))
        (fun he=>hbc (congrArg Subtype.val he))
      have h1 := glue_inside G K T ⟨a,ha⟩ ⟨b,hb⟩
      have h2 := glue_inside G K T ⟨a,ha⟩ ⟨c,hc⟩
      have h3 := glue_inside G K T ⟨b,hb⟩ ⟨c,hc⟩
      change Triple G a b c ↔ Triple (K T).val ⟨a,ha⟩ ⟨b,hb⟩ ⟨c,hc⟩ at hh
      unfold Triple at hh ⊢
      rw [h1,h2,h3]
      exact hh⟩⟩

def fiberEquiv [Finite V] : Fiber G ≃ (∀ S : Block G, LocalChoice G S) where
  toFun H := restrictBlock G H
  invFun K := glueFiber G K
  left_inv H := by
    apply Subtype.ext
    ext a b
    change (glueGraph G (restrictBlock G H)).Adj a b ↔ H.val.Adj a b
    by_cases h : Shared G a b
    · obtain ⟨S,hs,ha,hb⟩ := h
      exact glue_inside G (restrictBlock G H) ⟨S,hs⟩ ⟨a,ha⟩ ⟨b,hb⟩
    · exact (glue_outside G (restrictBlock G H) h).trans (((sameTriple_iff_blocks G H.val).mp H.property).1 a b h)
  right_inv K := by
    funext S
    apply Subtype.ext
    ext a b
    exact glue_inside G K S a b

end ConnectedTriple

#print axioms ConnectedTriple.Block
#print axioms ConnectedTriple.LocalChoice
#print axioms ConnectedTriple.Fiber
#print axioms ConnectedTriple.restrictBlock
#print axioms ConnectedTriple.glueGraph
#print axioms ConnectedTriple.glue_outside
#print axioms ConnectedTriple.glue_inside
#print axioms ConnectedTriple.glueFiber
#print axioms ConnectedTriple.fiberEquiv
