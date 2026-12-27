import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open scoped BigOperators
namespace NestedLanes

variable {V C S : Type*} [Fintype V] [DecidableEq V] [DecidableEq C] [DecidableEq S]

abbrev Clone (w : V → ℕ) := Σ v : V, Fin (w v)


def laneGraph (G : SimpleGraph V) (s : V → S) (w : V → ℕ) : SimpleGraph (Clone w) where
  Adj x y := G.Adj x.1 y.1 ∧ (s x.1 ≠ s y.1 ∨ x.2.val = y.2.val)
  symm := by
    intro x y h
    exact ⟨G.symm h.1, h.2.elim (fun h => Or.inl (Ne.symm h)) (fun h => Or.inr h.symm)⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

def Indep {X : Type*} (G : SimpleGraph X) (I : Finset X) : Prop :=
  ∀ x ∈ I, ∀ y ∈ I, ¬ G.Adj x y

def Clique {X : Type*} (G : SimpleGraph X) (I : Finset X) : Prop :=
  ∀ x ∈ I, ∀ y ∈ I, x ≠ y → G.Adj x y

theorem card_clones (w : V → ℕ) : Fintype.card (Clone w) = ∑ v : V, w v := by
  simp [Clone]

def allCopies (w : V → ℕ) (I : Finset V) : Finset (Clone w) :=
  I.sigma fun v => Finset.univ

theorem card_allCopies (w : V → ℕ) (I : Finset V) :
    (allCopies w I).card = ∑ v ∈ I, w v := by
  unfold allCopies
  simp [Finset.card_sigma]

theorem allCopies_indep (G : SimpleGraph V) (s : V → S) (w : V → ℕ)
    (I : Finset V) (hI : Indep G I) : Indep (laneGraph G s w) (allCopies w I) := by
  intro x hx y hy h
  exact hI x.1 (Finset.mem_sigma.mp hx).1 y.1 (Finset.mem_sigma.mp hy).1 h.1

theorem clique_projection (G : SimpleGraph V) (s : V → S) (w : V → ℕ)
    (I : Finset (Clone w)) (hI : Clique (laneGraph G s w) I) :
    Clique G (I.image fun x => x.1) ∧ (I.image fun x => x.1).card = I.card := by
  constructor
  · intro v hv u hu hne
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hu
    exact (hI x hx y hy (fun h => hne (congrArg Sigma.fst h))).1
  · apply Finset.card_image_iff.mpr
    intro x hx y hy heq
    by_contra hne
    have h := (hI x hx y hy hne).1
    change x.1 = y.1 at heq
    rw [heq] at h
    exact G.irrefl h

theorem selected_heaviest (G : SimpleGraph V) (s : V → S) (q : V → C)
    (w : V → ℕ)
    (hs : ∀ v u, q v = q u → s v = s u)
    (hc : ∀ v u, q v = q u → v ≠ u → G.Adj v u)
    (he : ∀ v u, s v = s u → G.Adj v u → q v = q u)
    (I : Finset (Clone w)) (hI : Indep (laneGraph G s w) I) :
    ∃ J : Finset V, Indep G J ∧ I.card ≤ ∑ v ∈ J, w v := by
  classical
  let classes := I.image (fun x => q x.1)
  have existsRep (c : {c // c ∈ classes}) :
      ∃ x : Clone w, x ∈ I ∧ q x.1 = c.1 ∧
        ∀ y ∈ I, q y.1 = c.1 → w y.1 ≤ w x.1 := by
    let F := I.filter (fun x => q x.1 = c.1)
    have hn : F.Nonempty := by
      obtain ⟨x,hx,hq⟩ := Finset.mem_image.mp c.2
      exact ⟨x,Finset.mem_filter.mpr ⟨hx,hq⟩⟩
    obtain ⟨x,hx,hm⟩ := Finset.exists_max_image F (fun x => w x.1) hn
    exact ⟨x,(Finset.mem_filter.mp hx).1,(Finset.mem_filter.mp hx).2,
      fun y hy hq => hm y (Finset.mem_filter.mpr ⟨hy,hq⟩)⟩
  choose rep hrepI hrepQ hrepMax using existsRep
  let r : {c // c ∈ classes} → V := fun c => (rep c).1
  have hr : Function.Injective r := by
    intro c d h
    apply Subtype.ext
    exact (hrepQ c).symm.trans ((congrArg q h).trans (hrepQ d))
  let J := Finset.univ.image r
  refine ⟨J, ?_, ?_⟩
  · intro v hv u hu hadj
    obtain ⟨c,_,rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨d,_,rfl⟩ := Finset.mem_image.mp hu
    by_cases hsame : s (r c) = s (r d)
    · have hq := he _ _ hsame hadj
      have hcd : c = d := Subtype.ext ((hrepQ c).symm.trans (hq.trans (hrepQ d)))
      subst d
      exact G.irrefl hadj
    · exact hI (rep c) (hrepI c) (rep d) (hrepI d) ⟨hadj,Or.inl hsame⟩
  · let cl : {x // x ∈ I} → {c // c ∈ classes} :=
      fun x => ⟨q x.1.1, Finset.mem_image.mpr ⟨x.1,x.2,rfl⟩⟩
    let f : {x // x ∈ I} → Σ c : {c // c ∈ classes}, Fin (w (r c)) :=
      fun x => ⟨cl x, ⟨x.1.2.val, lt_of_lt_of_le x.1.2.isLt
        (hrepMax (cl x) x.1 x.2 rfl)⟩⟩
    have hf : Function.Injective f := by
      intro x y h
      have hq : q x.1.1 = q y.1.1 := congrArg (fun a => a.1.1) h
      have hl : x.1.2.val = y.1.2.val := congrArg (fun a => a.2.val) h
      have hv : x.1.1 = y.1.1 := by
        by_contra hn
        exact hI x.1 x.2 y.1 y.2 ⟨hc _ _ hq hn,Or.inr hl⟩
      apply Subtype.ext
      cases x with
      | mk x hx =>
        cases y with
        | mk y hy =>
          cases x with
          | mk v l =>
            cases y with
            | mk u m =>
              dsimp at hv hl
              subst u
              have hm : l = m := Fin.ext hl
              subst m
              rfl
    have hcard := Fintype.card_le_of_injective f hf
    rw [Fintype.card_coe, Fintype.card_sigma] at hcard
    simp only [Fintype.card_fin] at hcard
    rw [show ∑ v ∈ J, w v = ∑ c : {c // c ∈ classes}, w (r c) by
      unfold J
      rw [Finset.sum_image (fun _ _ _ _ h => hr h)]]
    exact hcard

theorem exact_maxima (G : SimpleGraph V) (s : V → S) (q : V → C)
    (w : V → ℕ)
    (hs : ∀ v u, q v = q u → s v = s u)
    (hc : ∀ v u, q v = q u → v ≠ u → G.Adj v u)
    (he : ∀ v u, s v = s u → G.Adj v u → q v = q u) :
    ∃ J : Finset V, Indep G J ∧
      (∀ K : Finset V, Indep G K → ∑ v ∈ K, w v ≤ ∑ v ∈ J, w v) ∧
      Indep (laneGraph G s w) (allCopies w J) ∧
      (allCopies w J).card = ∑ v ∈ J, w v ∧
      (∀ I : Finset (Clone w), Indep (laneGraph G s w) I → I.card ≤ (allCopies w J).card) := by
  classical
  let F : Finset (Finset V) := Finset.univ.powerset.filter (Indep G)
  have hF : F.Nonempty := by
    refine ⟨∅,Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.empty_subset _),?_⟩⟩
    simp [Indep]
  obtain ⟨J,hJ,hm⟩ := Finset.exists_max_image F (fun K => ∑ v ∈ K, w v) hF
  have hJI : Indep G J := (Finset.mem_filter.mp hJ).2
  have hmax (K : Finset V) (hK : Indep G K) : ∑ v ∈ K, w v ≤ ∑ v ∈ J, w v :=
    hm K (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),hK⟩)
  refine ⟨J,hJI,hmax,allCopies_indep G s w J hJI,card_allCopies w J,?_⟩
  intro I hI
  obtain ⟨K,hK,hbound⟩ := selected_heaviest G s q w hs hc he I hI
  rw [card_allCopies]
  exact hbound.trans (hmax K hK)

theorem clique_bound (G : SimpleGraph V) (s : V → S) (w : V → ℕ)
    (b : ℕ) (hb : ∀ J : Finset V, Clique G J → J.card ≤ b)
    (I : Finset (Clone w)) (hI : Clique (laneGraph G s w) I) : I.card ≤ b := by
  obtain ⟨hc,heq⟩ := clique_projection G s w I hI
  rw [←heq]
  exact hb _ hc


end NestedLanes

#print axioms NestedLanes.Clone
#print axioms NestedLanes.laneGraph
#print axioms NestedLanes.Indep
#print axioms NestedLanes.Clique
#print axioms NestedLanes.card_clones
#print axioms NestedLanes.allCopies
#print axioms NestedLanes.card_allCopies
#print axioms NestedLanes.allCopies_indep
#print axioms NestedLanes.clique_projection
#print axioms NestedLanes.selected_heaviest
#print axioms NestedLanes.exact_maxima
#print axioms NestedLanes.clique_bound
