import TripleMatchingNumber

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

def addIsolate (v : V) (K : MatchingGraphs {x : V // x≠v}) : MatchingGraphs V :=
  ⟨{
    Adj x y := ∃ hx : x≠v, ∃ hy : y≠v, K.val.Adj ⟨x,hx⟩ ⟨y,hy⟩
    symm := by rintro x y ⟨hx,hy,h⟩; exact ⟨hy,hx,h.symm⟩
    loopless := ⟨by rintro x ⟨hx,hy,h⟩; exact h.ne rfl⟩ },
    by
      rintro x _ y _ z _ ⟨hx,hy,h1⟩ ⟨_,hz,h2⟩
      exact congrArg Subtype.val (K.property ⟨x,hx⟩ (Set.mem_univ _) ⟨y,hy⟩ (Set.mem_univ _) ⟨z,hz⟩ (Set.mem_univ _) h1 h2)⟩

def addPair (v w : V) (hvw : v≠w) (K : MatchingGraphs {x : V // x≠v ∧ x≠w}) : MatchingGraphs V :=
  ⟨{
    Adj x y := pairEdge v w x y ∨ ∃ hx : x≠v ∧ x≠w, ∃ hy : y≠v ∧ y≠w, K.val.Adj ⟨x,hx⟩ ⟨y,hy⟩
    symm := by
      rintro x y (h|⟨hx,hy,h⟩)
      · unfold pairEdge at *; exact Or.inl (by tauto)
      · exact Or.inr ⟨hy,hx,h.symm⟩
    loopless := ⟨by
      rintro x (h|⟨hx,hy,h⟩)
      · unfold pairEdge at h; exact hvw (by aesop)
      · exact h.ne rfl⟩ },
    by
      rintro x _ y _ z _ (h1|⟨hx,hy,h1⟩) (h2|⟨hx',hz,h2⟩)
      · unfold pairEdge at *; rcases h1 with h|h <;> rcases h2 with hh|hh <;> aesop
      · unfold pairEdge at h1; tauto
      · unfold pairEdge at h2; tauto
      · exact congrArg Subtype.val (K.property ⟨x,hx⟩ (Set.mem_univ _) ⟨y,hy⟩ (Set.mem_univ _) ⟨z,hz⟩ (Set.mem_univ _) h1 h2)⟩

def restrictMatching (K : MatchingGraphs V) (S : Set V) : MatchingGraphs S :=
  ⟨K.val.induce S,induced_matching K.val S (fun x _ y _ z _=>K.property x (Set.mem_univ _) y (Set.mem_univ _) z (Set.mem_univ _))⟩

theorem addIsolate_restrict (K : MatchingGraphs V) (v : V)
    (hn : ∀ w, ¬K.val.Adj v w) :
    addIsolate v (restrictMatching K {x | x≠v}) = K := by
  apply Subtype.ext
  ext x y
  change (∃ hx : x≠v, ∃ hy : y≠v, K.val.Adj x y) ↔ K.val.Adj x y
  constructor
  · rintro ⟨_,_,h⟩
    exact h
  · intro h
    have hx : x≠v := fun he=>hn y (he ▸ h)
    have hy : y≠v := fun he=>hn x (he ▸ h.symm)
    exact ⟨hx,hy,h⟩

theorem addPair_restrict (K : MatchingGraphs V) (v w : V)
    (h : K.val.Adj v w) :
    addPair v w h.ne (restrictMatching K {x | x≠v ∧ x≠w}) = K := by
  apply Subtype.ext
  ext x y
  change (pairEdge v w x y ∨ ∃ hx : x≠v ∧ x≠w,∃ hy : y≠v ∧ y≠w,K.val.Adj x y) ↔ K.val.Adj x y
  constructor
  · rintro ((⟨rfl,rfl⟩|⟨rfl,rfl⟩)|⟨_,_,hh⟩)
    · exact h
    · exact h.symm
    · exact hh
  · intro hh
    by_cases hxv : x=v
    · subst x
      exact Or.inl (Or.inl ⟨rfl,K.property v (Set.mem_univ _) y (Set.mem_univ _) w (Set.mem_univ _) hh h⟩)
    by_cases hxw : x=w
    · subst x
      exact Or.inl (Or.inr ⟨rfl,K.property w (Set.mem_univ _) y (Set.mem_univ _) v (Set.mem_univ _) hh h.symm⟩)
    by_cases hyv : y=v
    · subst y
      exact (hxw (K.property v (Set.mem_univ _) x (Set.mem_univ _) w (Set.mem_univ _) hh.symm h)).elim
    by_cases hyw : y=w
    · subst y
      exact (hxv (K.property w (Set.mem_univ _) x (Set.mem_univ _) v (Set.mem_univ _) hh.symm h.symm)).elim
    exact Or.inr ⟨⟨hxv,hxw⟩,⟨hyv,hyw⟩,hh⟩

theorem restrict_addIsolate (v : V) (K : MatchingGraphs {x : V // x≠v}) :
    restrictMatching (addIsolate v K) {x | x≠v} = K := by
  apply Subtype.ext
  ext x y
  change (∃ hx : x.val≠v,∃ hy : y.val≠v,K.val.Adj ⟨x.val,hx⟩ ⟨y.val,hy⟩) ↔ K.val.Adj x y
  exact ⟨fun ⟨_,_,h⟩=>h,fun h=>⟨x.property,y.property,h⟩⟩

theorem restrict_addPair (v w : V) (h : v≠w) (K : MatchingGraphs {x : V // x≠v ∧ x≠w}) :
    restrictMatching (addPair v w h K) {x | x≠v ∧ x≠w} = K := by
  apply Subtype.ext
  ext x y
  change (pairEdge v w x.val y.val ∨ ∃ hx : x.val≠v ∧ x.val≠w,∃ hy : y.val≠v ∧ y.val≠w,K.val.Adj ⟨x.val,hx⟩ ⟨y.val,hy⟩) ↔ K.val.Adj x y
  constructor
  · rintro (he|⟨_,_,hh⟩)
    · unfold pairEdge at he
      have hx : x.val≠v ∧ x.val≠w := x.property
      exact False.elim (by tauto)
    · exact hh
  · exact fun hh=>Or.inr ⟨x.property,y.property,hh⟩

end ConnectedTriple

#print axioms ConnectedTriple.addIsolate
#print axioms ConnectedTriple.addPair
#print axioms ConnectedTriple.restrictMatching
#print axioms ConnectedTriple.addIsolate_restrict
#print axioms ConnectedTriple.addPair_restrict
#print axioms ConnectedTriple.restrict_addIsolate
#print axioms ConnectedTriple.restrict_addPair
