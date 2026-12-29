import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.Tactic
namespace Celik
open Finset
open Tree

/- Recursive triangulation of interval polygon [a,a+n+1], represented
   by root triangle split at a+|left|+1. Store the base edge of every
   nondegenerate recursive piece; this includes the outer base exactly
   once. -/
def intervalEdges : Tree Unit → ℕ → Finset (ℕ×ℕ)
  | .nil,_ => ∅
  | .node _ l r,a =>
      insert (a,a+l.numNodes+r.numNodes+2)
        (intervalEdges l a ∪ intervalEdges r (a+l.numNodes+1))

theorem edge_bounds (t : Tree Unit) (a : ℕ) :
    ∀e∈intervalEdges t a,a≤e.1 ∧ e.1+2≤e.2 ∧ e.2≤a+t.numNodes+1 := by
  induction t generalizing a with
  | nil => simp [intervalEdges]
  | node u l r ihl ihr =>
    intro e he
    simp only [intervalEdges,mem_insert,mem_union] at he
    rcases he with rfl|he|he
    · simp; omega
    · obtain ⟨h1,h2,h3⟩ := ihl a e he
      simp only [Tree.numNodes]
      omega
    · obtain ⟨h1,h2,h3⟩ := ihr (a+l.numNodes+1) e he
      simp only [Tree.numNodes]
      omega

theorem base_mem (t : Tree Unit) (a : ℕ) (ht : t≠.nil) :
    (a,a+t.numNodes+1)∈intervalEdges t a := by
  cases t with
  | nil => contradiction
  | node u l r => simp [intervalEdges, Nat.add_assoc]

theorem numNodes_pos (t : Tree Unit) : 0<t.numNodes ↔ t≠.nil := by
  cases t <;> simp

theorem left_right_disjoint (l r : Tree Unit) (a : ℕ) :
    Disjoint (intervalEdges l a) (intervalEdges r (a+l.numNodes+1)) := by
  apply disjoint_left.mpr
  intro e heL heR
  obtain ⟨_,h2,h3⟩ := edge_bounds l a e heL
  obtain ⟨h1,_,_⟩ := edge_bounds r (a+l.numNodes+1) e heR
  omega

theorem base_not_children (l r : Tree Unit) (a : ℕ) :
    (a,a+l.numNodes+r.numNodes+2)∉intervalEdges l a ∪ intervalEdges r (a+l.numNodes+1) := by
  intro h
  rcases mem_union.mp h with h|h
  · have hh := (edge_bounds l a _ h).2.2
    simp at hh
  · have hh := (edge_bounds r (a+l.numNodes+1) _ h).1
    simp at hh

theorem edge_count (t : Tree Unit) (a : ℕ) :
    (intervalEdges t a).card=t.numNodes := by
  induction t generalizing a with
  | nil => rfl
  | node u l r ihl ihr =>
    rw [intervalEdges,card_insert_of_notMem (base_not_children l r a),
      card_union_of_disjoint (left_right_disjoint l r a),ihl,ihr]
    rfl

/- Maximal endpoint of a non-base chord incident to the left endpoint
   identifies the root triangle split. If there is no such chord,
   the left child is nil and the split is a+1. -/
theorem left_split_bound (l r : Tree Unit) (a k : ℕ)
    (hmem : (a,k)∈intervalEdges (.node () l r) a)
    (hnot : k≠a+l.numNodes+r.numNodes+2) :
    k≤a+l.numNodes+1 := by
  simp only [intervalEdges,mem_insert,Prod.mk.injEq,true_and,mem_union] at hmem
  rcases hmem with he|he|he
  · contradiction
  · exact (edge_bounds l a _ he).2.2
  · have hh := (edge_bounds r (a+l.numNodes+1) _ he).1
    simp at hh

theorem left_split_mem (l r : Tree Unit) (a : ℕ) (hl : l≠.nil) :
    (a,a+l.numNodes+1)∈intervalEdges (.node () l r) a := by
  exact mem_insert_of_mem (mem_union_left _ (base_mem l a hl))

theorem root_split_unique (l r l' r' : Tree Unit) (a : ℕ)
    (he : intervalEdges (.node () l r) a=intervalEdges (.node () l' r') a) :
    l.numNodes=l'.numNodes := by
  have hsize := congrArg Finset.card he
  simp only [edge_count,Tree.numNodes] at hsize
  apply Nat.le_antisymm
  · by_cases hl : l=.nil
    · simp [hl]
    · have hh := left_split_mem l r a hl
      rw [he] at hh
      have hlt : a+l.numNodes+1≠a+l'.numNodes+r'.numNodes+2 := by omega
      have h := left_split_bound l' r' a (a+l.numNodes+1) hh hlt
      omega
  · by_cases hl : l'=.nil
    · simp [hl]
    · have hh := left_split_mem l' r' a hl
      rw [←he] at hh
      have hlt : a+l'.numNodes+1≠a+l.numNodes+r.numNodes+2 := by omega
      have h := left_split_bound l r a (a+l'.numNodes+1) hh hlt
      omega

theorem left_filter (l r : Tree Unit) (a : ℕ) :
    (intervalEdges (.node () l r) a).filter (fun e => e.2≤a+l.numNodes+1) =
      intervalEdges l a := by
  ext e
  constructor
  · intro he
    obtain ⟨hh,hb⟩ := mem_filter.mp he
    simp only [intervalEdges,mem_insert,mem_union] at hh
    rcases hh with rfl|hh|hh
    · simp at hb
    · exact hh
    · obtain ⟨h1,h2,_⟩ := edge_bounds r (a+l.numNodes+1) e hh
      omega
  · intro he
    exact mem_filter.mpr ⟨mem_insert_of_mem (mem_union_left _ he),(edge_bounds l a e he).2.2⟩

theorem right_filter (l r : Tree Unit) (a : ℕ) :
    (intervalEdges (.node () l r) a).filter (fun e => a+l.numNodes+1≤e.1) =
      intervalEdges r (a+l.numNodes+1) := by
  ext e
  constructor
  · intro he
    obtain ⟨hh,hb⟩ := mem_filter.mp he
    simp only [intervalEdges,mem_insert,mem_union] at hh
    rcases hh with rfl|hh|hh
    · simp at hb
    · obtain ⟨_,h2,h3⟩ := edge_bounds l a e hh
      omega
    · exact hh
  · intro he
    exact mem_filter.mpr ⟨mem_insert_of_mem (mem_union_right _ he),(edge_bounds r (a+l.numNodes+1) e he).1⟩

theorem intervalEdges_injective (a : ℕ) : Function.Injective (fun t => intervalEdges t a) := by
  intro t u
  induction t generalizing u a with
  | nil =>
    intro he
    have hc := congrArg Finset.card he
    simp only [edge_count,Tree.numNodes] at hc
    cases u <;> simp_all
  | node v l r ihl ihr =>
    cases v
    cases u with
    | nil =>
      intro he
      have hc := congrArg Finset.card he
      simp only [edge_count,Tree.numNodes] at hc
      omega
    | node w l' r' =>
      cases w
      intro he
      change intervalEdges (.node () l r) a=intervalEdges (.node () l' r') a at he
      have hs := root_split_unique l r l' r' a he
      have hleft : intervalEdges l a=intervalEdges l' a := by
        rw [←left_filter l r a,←left_filter l' r' a,he,hs]
      have hright : intervalEdges r (a+l.numNodes+1)=intervalEdges r' (a+l.numNodes+1) := by
        calc
          _ = (intervalEdges (.node () l r) a).filter (fun e => a+l.numNodes+1≤e.1) := (right_filter l r a).symm
          _ = (intervalEdges (.node () l' r') a).filter (fun e => a+l'.numNodes+1≤e.1) := by rw [he,hs]
          _ = intervalEdges r' (a+l'.numNodes+1) := right_filter l' r' a
          _ = _ := by rw [hs]
      rw [ihl a hleft,ihr (a+l.numNodes+1) hright]

/- Actual finite families of interval chord sets, one per rooted
   recursive triangulation. -/
def halfPatterns (n a : ℕ) : Finset (Finset (ℕ×ℕ)) :=
   (treesOfNumNodesEq n).map ⟨fun t => intervalEdges t a,intervalEdges_injective a⟩

theorem half_pattern_count (n a : ℕ) : (halfPatterns n a).card=catalan n := by
  rw [halfPatterns,card_map,treesOfNumNodesEq_card_eq_catalan]

end Celik

#print axioms Celik.edge_bounds
#print axioms Celik.base_mem
#print axioms Celik.numNodes_pos
#print axioms Celik.left_right_disjoint
#print axioms Celik.base_not_children
#print axioms Celik.edge_count
#print axioms Celik.left_split_bound
#print axioms Celik.left_split_mem
#print axioms Celik.root_split_unique
#print axioms Celik.left_filter
#print axioms Celik.right_filter
#print axioms Celik.intervalEdges_injective
#print axioms Celik.half_pattern_count
