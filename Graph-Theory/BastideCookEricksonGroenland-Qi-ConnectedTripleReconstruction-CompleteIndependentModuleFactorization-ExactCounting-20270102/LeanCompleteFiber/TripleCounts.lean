import TripleLocal

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

theorem fiber_card [Finite V] [Fintype (Block G)] :
    Nat.card (Fiber G) = ∏ S : Block G, Nat.card (LocalChoice G S) := by
  rw [Nat.card_congr (fiberEquiv G),Nat.card_pi]

abbrev MatchingGraphs (W : Type*) := {K : SimpleGraph W // MatchingOn K Set.univ}
abbrev AntiMatchingGraphs (W : Type*) := {K : SimpleGraph W // AntiMatchingOn K Set.univ}

theorem induced_matching (S : Set V) (h : MatchingOn G S) :
    MatchingOn (G.induce S) Set.univ := by
  intro x _ y _ z _ hxy hxz
  exact Subtype.ext (h x.val x.property y.val y.property z.val z.property hxy hxz)

theorem induced_anti (S : Set V) (h : AntiMatchingOn G S) :
    AntiMatchingOn (G.induce S) Set.univ := by
  intro x _ y _ z _ hxy hxz h1 h2
  exact Subtype.ext (h x.val x.property y.val y.property z.val z.property
    (fun he=>hxy (Subtype.ext he)) (fun he=>hxz (Subtype.ext he)) h1 h2)

def matchingChoiceEquiv (S : Block G) (h : MatchingOn G S.val) :
    LocalChoice G S ≃ MatchingGraphs S.val where
  toFun K := ⟨K.val, (local_matching_iff (G.induce S.val) K.val Set.univ (induced_matching G S.val h)).mp
    (fun a _ b _ c _=>K.property a b c)⟩
  invFun K := ⟨K.val,fun a b c=> (local_matching_iff (G.induce S.val) K.val Set.univ (induced_matching G S.val h)).mpr K.property
    a (Set.mem_univ _) b (Set.mem_univ _) c (Set.mem_univ _)⟩
  left_inv _ := rfl
  right_inv _ := rfl

def antiChoiceEquiv (S : Block G) (h : AntiMatchingOn G S.val) :
    LocalChoice G S ≃ AntiMatchingGraphs S.val where
  toFun K := ⟨K.val, (local_anti_iff (G.induce S.val) K.val Set.univ (induced_anti G S.val h)).mp
    (fun a _ b _ c _=>K.property a b c)⟩
  invFun K := ⟨K.val,fun a b c=> (local_anti_iff (G.induce S.val) K.val Set.univ (induced_anti G S.val h)).mpr K.property
    a (Set.mem_univ _) b (Set.mem_univ _) c (Set.mem_univ _)⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem compl_matching_iff (K : SimpleGraph V) :
    MatchingOn Kᶜ Set.univ ↔ AntiMatchingOn K Set.univ := by
  constructor
  · intro h x hx y hy z hz hxy hxz h1 h2
    exact h x hx y hy z hz ⟨hxy,h1⟩ ⟨hxz,h2⟩
  · intro h x hx y hy z hz h1 h2
    exact h x hx y hy z hz h1.1 h2.1 h1.2 h2.2

def antiMatchingEquiv : AntiMatchingGraphs V ≃ MatchingGraphs V where
  toFun K := ⟨K.valᶜ,(compl_matching_iff K.val).mpr K.property⟩
  invFun K := ⟨K.valᶜ,(compl_matching_iff K.valᶜ).mp (by simpa using K.property)⟩
  left_inv K := Subtype.ext (compl_compl K.val)
  right_inv K := Subtype.ext (compl_compl K.val)

theorem matching_choice_card (S : Block G) (h : MatchingOn G S.val) :
    Nat.card (LocalChoice G S) = Nat.card (MatchingGraphs S.val) :=
  Nat.card_congr (matchingChoiceEquiv G S h)

theorem anti_choice_card (S : Block G) (h : AntiMatchingOn G S.val) :
    Nat.card (LocalChoice G S) = Nat.card (MatchingGraphs S.val) :=
  Nat.card_congr ((antiChoiceEquiv G S h).trans antiMatchingEquiv)

end ConnectedTriple

#print axioms ConnectedTriple.fiber_card
#print axioms ConnectedTriple.MatchingGraphs
#print axioms ConnectedTriple.AntiMatchingGraphs
#print axioms ConnectedTriple.induced_matching
#print axioms ConnectedTriple.induced_anti
#print axioms ConnectedTriple.matchingChoiceEquiv
#print axioms ConnectedTriple.antiChoiceEquiv
#print axioms ConnectedTriple.compl_matching_iff
#print axioms ConnectedTriple.antiMatchingEquiv
#print axioms ConnectedTriple.matching_choice_card
#print axioms ConnectedTriple.anti_choice_card
