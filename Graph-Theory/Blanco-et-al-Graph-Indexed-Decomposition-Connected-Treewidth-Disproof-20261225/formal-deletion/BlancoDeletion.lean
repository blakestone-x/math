module
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

@[expose] public section
namespace BlancoDeletion

open SimpleGraph Finset

variable {V : Type*} [DecidableEq V]

/-- A graph-indexed bag decomposition, given by actual walks in the indexing
graph connecting all occurrences of each vertex. When the indexing graph
is a tree, these are precisely the three tree decomposition axioms. -/
structure BagDecomposition (H T : SimpleGraph V) (B : V → Finset V) : Prop where
  cover : ∀ v, ∃ t, v ∈ B t
  edge : ∀ v w, H.Adj v w → ∃ t, v ∈ B t ∧ w ∈ B t
  occurrence : ∀ v t u, v ∈ B t → v ∈ B u →
    ∃ p : T.Walk t u, ∀ z ∈ p.support, v ∈ B z

/-- Indices and vertices retained after deleting S. -/
def keep (S : Finset V) : Set V := {v | v ∉ S}

instance (S : Finset V) : DecidablePred (fun v => v ∈ keep S) :=
  fun v => inferInstanceAs (Decidable (v ∉ S))

/-- The union of deleted index bags, restricted to retained graph vertices. -/
def core (S : Finset V) (B : V → Finset V) : Finset (keep S) :=
  (S.biUnion B).subtype (fun v => v ∈ keep S)

/-- The exact repaired bags, on the retained spanning forest indices. -/
def repair (S : Finset V) (B : V → Finset V) (t : keep S) : Finset (keep S) :=
  (B t).subtype (fun v => v ∈ keep S) ∪ core S B

theorem mem_core_iff (S : Finset V) (B : V → Finset V) (v : keep S) :
    v ∈ core S B ↔ ∃ u ∈ S, (v : V) ∈ B u := by
  simp [core]

theorem mem_repair_iff (S : Finset V) (B : V → Finset V) (t v : keep S) :
    v ∈ repair S B t ↔ (v : V) ∈ B t ∨ v ∈ core S B := by
  simp [repair]

/-- The retained original decomposition-forest is acyclic and extends to
an actual spanning tree of the induced retained graph. -/
theorem extend_retained_forest (H T : SimpleGraph V) (hTH : T ≤ H)
    (hT : T.IsTree) (S : Finset V) (hG : (H.induce (keep S)).Connected) :
    ∃ U : SimpleGraph (keep S), T.induce (keep S) ≤ U ∧
      U ≤ H.induce (keep S) ∧ U.IsTree := by
  have hle : T.induce (keep S) ≤ H.induce (keep S) := fun _ _ h => hTH h
  exact hG.exists_isTree_le_of_le_of_isAcyclic hle (hT.isAcyclic.induce (keep S))

/-- Transport of actual connected occurrence walks, retaining every original
forest edge. This lemma constructs the repaired tree decomposition itself. -/
theorem repair_is_decomposition
    (H T : SimpleGraph V) (B : V → Finset V) (hB : BagDecomposition H T B)
    (S : Finset V) (U : SimpleGraph (keep S))
    (hTU : T.induce (keep S) ≤ U) (hU : U.Connected) :
    BagDecomposition (H.induce (keep S)) U (repair S B) := by
  classical
  have hsome : Nonempty (keep S) := hU.nonempty
  refine ⟨?_,?_,?_⟩
  · intro v
    obtain ⟨t,ht⟩ := hB.cover (v : V)
    by_cases hS : t ∈ S
    · let t0 : keep S := Classical.choice hsome
      exact ⟨t0,(mem_repair_iff S B t0 v).mpr
        (Or.inr ((mem_core_iff S B v).mpr ⟨t,hS,ht⟩))⟩
    · exact ⟨⟨t,hS⟩,(mem_repair_iff S B ⟨t,hS⟩ v).mpr (Or.inl ht)⟩
  · intro v w hvw
    obtain ⟨t,hv,hw⟩ := hB.edge (v : V) (w : V) hvw
    by_cases hS : t ∈ S
    · let t0 : keep S := Classical.choice hsome
      exact ⟨t0,(mem_repair_iff S B t0 v).mpr
        (Or.inr ((mem_core_iff S B v).mpr ⟨t,hS,hv⟩)),
        (mem_repair_iff S B t0 w).mpr
        (Or.inr ((mem_core_iff S B w).mpr ⟨t,hS,hw⟩))⟩
    · exact ⟨⟨t,hS⟩,(mem_repair_iff S B ⟨t,hS⟩ v).mpr (Or.inl hv),
        (mem_repair_iff S B ⟨t,hS⟩ w).mpr (Or.inl hw)⟩
  · intro v t u ht hu
    by_cases hc : v ∈ core S B
    · obtain ⟨p⟩ := hU.preconnected t u
      exact ⟨p,fun z _ => (mem_repair_iff S B z v).mpr (Or.inr hc)⟩
    · have hbt := ((mem_repair_iff S B t v).mp ht).resolve_right hc
      have hbu := ((mem_repair_iff S B u v).mp hu).resolve_right hc
      obtain ⟨p,hp⟩ := hB.occurrence (v:V) (t:V) (u:V) hbt hbu
      have hkeep : ∀ z ∈ p.support, z ∈ keep S := by
        intro z hz
        change z ∉ S
        intro hzs
        exact hc ((mem_core_iff S B v).mpr ⟨z,hzs,hp z hz⟩)
      let pF : (T.induce (keep S)).Walk t u := p.induce (keep S) hkeep
      let pU : U.Walk t u := pF.mapLe hTU
      refine ⟨pU,?_⟩
      intro z hz
      have hzF : z ∈ pF.support := by simpa only [pU, Walk.support_mapLe_eq_support] using hz
      have hback : pF.map (Embedding.induce (G := T) (keep S)).toHom = p := by
        exact Walk.map_induce p hkeep
      have hsupport : pF.support.map (Embedding.induce (G := T) (keep S)).toHom = p.support := by
        rw [← Walk.support_map,hback]; rfl
      have hzOld : (z:V) ∈ p.support := by
        rw [←hsupport]
        exact List.mem_map.mpr ⟨z,hzF,rfl⟩
      exact (mem_repair_iff S B z v).mpr (Or.inl (hp z hzOld))

/-- The exact sharpened bag-size estimate. -/
theorem repair_card_le_core (S : Finset V) (B : V → Finset V)
    (k : ℕ) (hsize : ∀ t, (B t).card ≤ k) (t : keep S) :
    (repair S B t).card ≤ k + (core S B).card := by
  unfold repair
  calc
    _ ≤ ((B t).subtype (fun v => v ∈ keep S)).card + (core S B).card := card_union_le _ _
    _ ≤ k + (core S B).card := by
      rw [card_subtype]
      exact Nat.add_le_add_right ((card_filter_le _ _).trans (hsize t)) _

theorem core_card_le (S : Finset V) (B : V → Finset V)
    (k : ℕ) (hsize : ∀ t, (B t).card ≤ k) :
    (core S B).card ≤ S.card*k := by
  unfold core
  rw [card_subtype]
  exact (card_filter_le _ _).trans (card_biUnion_le_card_mul _ _ _ (fun t _ => hsize t))

/-- Full deletion-transfer construction. Original max bag size ≤k, new max
bag size ≤(s+1)k, and the repaired decomposition is indexed by an actual
spanning tree of the retained graph which extends the original forest. -/
theorem graph_indexed_decomposition_deletion_transfer
    (H T : SimpleGraph V) (B : V → Finset V)
    (hTH : T ≤ H) (hT : T.IsTree) (hB : BagDecomposition H T B)
    (k : ℕ) (hsize : ∀ t, (B t).card ≤ k) (S : Finset V)
    (hG : (H.induce (keep S)).Connected) :
    ∃ U : SimpleGraph (keep S), T.induce (keep S) ≤ U ∧
      U ≤ H.induce (keep S) ∧ U.IsTree ∧
      BagDecomposition (H.induce (keep S)) U (repair S B) ∧
      (∀ t, (repair S B t).card ≤ k + (core S B).card) ∧
      (∀ t, (repair S B t).card ≤ (S.card+1)*k) := by
  obtain ⟨U,hTU,hUH,hU⟩ := extend_retained_forest H T hTH hT S hG
  refine ⟨U,hTU,hUH,hU,repair_is_decomposition H T B hB S U hTU hU.connected,
    repair_card_le_core S B k hsize,?_⟩
  intro t
  calc
    _ ≤ k + (core S B).card := repair_card_le_core S B k hsize t
    _ ≤ k + S.card*k := Nat.add_le_add_left (core_card_le S B k hsize) _
    _ = (S.card+1)*k := by rw [Nat.add_mul,one_mul,Nat.add_comm]

/-- The occurrence-walk formulation is equivalent to the usual connected
induced occurrence sets and edge coverage. -/
theorem bagDecomposition_iff_connected_occurrences
    (H T : SimpleGraph V) (B : V → Finset V) :
    BagDecomposition H T B ↔
    (∀ v w, H.Adj v w → ∃ t, v ∈ B t ∧ w ∈ B t) ∧
    (∀ v, (T.induce {t | v ∈ B t}).Connected) := by
  constructor
  · intro h
    refine ⟨h.edge,?_⟩
    intro v
    obtain ⟨t,ht⟩ := h.cover v
    refine { preconnected := ?_, nonempty := ⟨⟨t,ht⟩⟩ }
    intro a b
    obtain ⟨p,hp⟩ := h.occurrence v a b a.property b.property
    exact ⟨p.induce {t | v ∈ B t} hp⟩
  · rintro ⟨hedge,hocc⟩
    refine ⟨?_,hedge,?_⟩
    · intro v
      obtain ⟨t⟩ := (hocc v).nonempty
      exact ⟨t,t.property⟩
    · intro v t u ht hu
      let s : Set V := {x | v ∈ B x}
      obtain ⟨p⟩ := (hocc v).preconnected ⟨t,ht⟩ ⟨u,hu⟩
      let f : T.induce s →g T := (Embedding.induce (G := T) s).toHom
      refine ⟨p.map f,?_⟩
      intro z hz
      have hm := Walk.support_map f p
      have hz' : z ∈ p.support.map f := hm ▸ hz
      obtain ⟨q,hq,hqz⟩ := List.mem_map.mp hz'
      have hval : (q : V) = z := hqz
      rw [← hval]
      exact q.property

/-- Existence of a spanning-tree-indexed decomposition with maximum bag
cardinality at most k. Thus k=width+1 in the conventional definition. -/
def hasBoundedIndexDecomposition (H : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ (T : SimpleGraph V) (B : V → Finset V), T ≤ H ∧ T.IsTree ∧
    BagDecomposition H T B ∧ ∀ t, (B t).card ≤ k

theorem bounded_index_decomposition_delete
    (H : SimpleGraph V) (k : ℕ) (S : Finset V)
    (hG : (H.induce (keep S)).Connected)
    (h : hasBoundedIndexDecomposition H k) :
    hasBoundedIndexDecomposition (H.induce (keep S)) ((S.card+1)*k) := by
  obtain ⟨T,B,hTH,hT,hB,hsize⟩ := h
  obtain ⟨U,_,hUH,hU,hB',_,hsize'⟩ :=
    graph_indexed_decomposition_deletion_transfer H T B hTH hT hB k hsize S hG
  exact ⟨U,repair S B,hUH,hU,hB',hsize'⟩

/-- The exact lower-bound transfer in contrapositive form. -/
theorem obstruction_transfer (H : SimpleGraph V) (k : ℕ) (S : Finset V)
    (hG : (H.induce (keep S)).Connected)
    (h : ¬hasBoundedIndexDecomposition (H.induce (keep S)) ((S.card+1)*k)) :
    ¬hasBoundedIndexDecomposition H k :=
  fun hH => h (bounded_index_decomposition_delete H k S hG hH)

#print axioms bagDecomposition_iff_connected_occurrences
#print axioms bounded_index_decomposition_delete
#print axioms obstruction_transfer
#print axioms extend_retained_forest
#print axioms repair_is_decomposition
#print axioms core_card_le
#print axioms repair_card_le_core
#print axioms graph_indexed_decomposition_deletion_transfer
end BlancoDeletion
