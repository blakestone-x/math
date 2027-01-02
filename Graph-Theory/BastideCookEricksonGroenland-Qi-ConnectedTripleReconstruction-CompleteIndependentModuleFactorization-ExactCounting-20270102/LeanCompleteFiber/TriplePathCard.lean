import TriplePathGraph

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

theorem path_fiber_card_aux {a b c d : V}
    (hall : ∀ x : V, x=a ∨ x=b ∨ x=c ∨ x=d)
    (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d)
    (h1 : G.Adj a b) (h2 : G.Adj b c) (h3 : G.Adj c d)
    (h4 : ¬G.Adj a c) (h5 : ¬G.Adj a d) (h6 : ¬G.Adj b d) :
    Nat.card (Fiber G) = 2 := by
  classical
  have hG := path_bits_graph G hall hab hac had hbc hbd hcd h1 h2 h3 h4 h5 h6
  let first : Fiber G := ⟨G,fun _ _ _ _ _ _=>Iff.rfl⟩
  let second : Fiber G := ⟨orderedPath a c b d,by rw [hG]; exact path_swap_same hall hab hac had hbc hbd hcd⟩
  have hne : first≠second := by
    intro he
    have hh := congrArg Subtype.val he
    have he' : G = orderedPath a c b d := hh
    rw [he'] at h1
    simp [orderedPath,pairEdge,hab,hac,hbc,had] at h1
  let f : Bool → Fiber G := fun b=>if b then second else first
  have hinj : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f,hne.symm]
  have hsurj : Function.Surjective f := by
    intro K
    rcases path_local_bits G K.val hab hac had hbc hbd hcd h1 h2 h3 h4 h5 h6
      (fun x _ y _ z _=>K.property x y z) with hh|hh
    · refine ⟨false,Subtype.ext ?_⟩
      change G=K.val
      exact hG.trans (path_bits_graph K.val hall hab hac had hbc hbd hcd hh.1 hh.2.1 hh.2.2.1 hh.2.2.2.1 hh.2.2.2.2.1 hh.2.2.2.2.2).symm
    · refine ⟨true,Subtype.ext ?_⟩
      change orderedPath a c b d=K.val
      have hall' : ∀ x : V,x=a∨x=c∨x=b∨x=d := fun x=>by have hh := hall x; tauto
      exact (path_bits_graph K.val hall' hac hab had hbc.symm hcd hbd hh.1 hh.2.1.symm hh.2.2.1 hh.2.2.2.1 hh.2.2.2.2.1 hh.2.2.2.2.2).symm
  rw [← Nat.card_congr (Equiv.ofBijective f ⟨hinj,hsurj⟩)]
  simp [Nat.card_eq_fintype_card]

theorem path_choice_card (S : Block G) (hs : PathFourOn G S.val) :
    Nat.card (LocalChoice G S)=2 := by
  obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,hset,h1,h2,h3,h4,h5,h6⟩ := hs
  let aa : S.val := ⟨a,by rw [hset];simp⟩
  let bb : S.val := ⟨b,by rw [hset];simp⟩
  let cc : S.val := ⟨c,by rw [hset];simp⟩
  let dd : S.val := ⟨d,by rw [hset];simp⟩
  have hh (x : S.val) : x=aa ∨ x=bb ∨ x=cc ∨ x=dd := by
    have hx : x.val∈({a,b,c,d}:Set V) := hset ▸ x.property
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with he|he|he|he
    · exact Or.inl (Subtype.ext he)
    · exact Or.inr (Or.inl (Subtype.ext he))
    · exact Or.inr (Or.inr (Or.inl (Subtype.ext he)))
    · exact Or.inr (Or.inr (Or.inr (Subtype.ext he)))
  exact path_fiber_card_aux (G.induce S.val) hh
    (fun he=>hab (congrArg Subtype.val he)) (fun he=>hac (congrArg Subtype.val he))
    (fun he=>had (congrArg Subtype.val he)) (fun he=>hbc (congrArg Subtype.val he))
    (fun he=>hbd (congrArg Subtype.val he)) (fun he=>hcd (congrArg Subtype.val he))
    h1 h2 h3 h4 h5 h6

end ConnectedTriple

#print axioms ConnectedTriple.path_fiber_card_aux
#print axioms ConnectedTriple.path_choice_card
