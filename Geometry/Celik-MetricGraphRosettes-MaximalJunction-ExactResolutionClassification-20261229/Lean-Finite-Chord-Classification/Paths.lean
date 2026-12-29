import Half
namespace Celik
open Finset
open Tree

/- The root triangle is the path endpoint iff every internal node of
   the recursive two-subpolygon decomposition has at most one
   nondegenerate child. -/
def rootedPath : Tree Unit → Bool
  | .nil => true
  | .node _ l r => (decide (l=.nil) && rootedPath r) ||
      (decide (r=.nil) && rootedPath l)

def pathTrees (n : ℕ) : Finset (Tree Unit) :=
    (treesOfNumNodesEq n).filter (fun t => rootedPath t=true)

def addLeft : Tree Unit ↪ Tree Unit :=
  ⟨fun t => .node () .nil t,fun _ _ h => (Tree.node.inj h).2.2⟩
def addRight : Tree Unit ↪ Tree Unit :=
  ⟨fun t => .node () t .nil,fun _ _ h => (Tree.node.inj h).2.1⟩

theorem path_mem (t : Tree Unit) (n : ℕ) :
    t∈pathTrees n ↔ t.numNodes=n ∧ rootedPath t=true := by
  simp [pathTrees]

theorem one_node_path_count : (pathTrees 1).card=1 := by
  have he : pathTrees 1={Tree.node () .nil .nil} := by
    ext t
    rw [path_mem]
    constructor
    · rintro ⟨hn,_⟩
      cases t with
      | nil => simp at hn
      | node v l r =>
        cases v
        simp only [Tree.numNodes] at hn
        have hl : l=.nil := by
          by_contra h
          have := (numNodes_pos l).2 h
          omega
        have hr : r=.nil := by
          by_contra h
          have := (numNodes_pos r).2 h
          omega
        simp [hl,hr]
    · intro h
      have he := mem_singleton.mp h
      rw [he]
      decide
  rw [he,card_singleton]

theorem path_step (n : ℕ) :
    pathTrees (n+1)=(pathTrees n).map addLeft ∪ (pathTrees n).map addRight := by
  ext t
  cases t with
  | nil => simp [path_mem,addLeft,addRight]
  | node v l r =>
    cases v
    constructor
    · intro h
      obtain ⟨hs,hpath⟩ := (path_mem _ _).1 h
      simp only [rootedPath,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at hpath
      simp only [Tree.numNodes] at hs
      rcases hpath with ⟨rfl,hr⟩|⟨rfl,hl⟩
      · exact mem_union_left _ (mem_map.mpr ⟨r,(path_mem _ _).2 ⟨by simp at hs; omega,hr⟩,rfl⟩)
      · exact mem_union_right _ (mem_map.mpr ⟨l,(path_mem _ _).2 ⟨by simp at hs; omega,hl⟩,rfl⟩)
    · intro h
      rcases mem_union.mp h with h|h
      · obtain ⟨s,hs,he⟩ := mem_map.mp h
        have hh := (path_mem _ _).1 hs
        change Tree.node () .nil s=Tree.node () l r at he
        obtain ⟨_,hl,hr⟩ := Tree.node.inj he
        subst l; subst r
        exact (path_mem _ _).2 ⟨by simp [hh.1],by simp [rootedPath,hh.2]⟩
      · obtain ⟨s,hs,he⟩ := mem_map.mp h
        have hh := (path_mem _ _).1 hs
        change Tree.node () s .nil=Tree.node () l r at he
        obtain ⟨_,hl,hr⟩ := Tree.node.inj he
        subst l; subst r
        exact (path_mem _ _).2 ⟨by simp [hh.1],by simp [rootedPath,hh.2]⟩

theorem path_step_disjoint (n : ℕ) (hn : 0<n) :
    Disjoint ((pathTrees n).map addLeft) ((pathTrees n).map addRight) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨l,hl,he⟩ := mem_map.mp hx
  obtain ⟨r,hr,hf⟩ := mem_map.mp hy
  have h := he.trans hf.symm
  change Tree.node () .nil l=Tree.node () r .nil at h
  have hh := (Tree.node.inj h).2.2
  have hn' := (path_mem l n).1 hl
  simp [hh] at hn'
  omega

theorem path_count (m : ℕ) : (pathTrees (m+1)).card=2^m := by
  induction m with
  | zero => simpa using one_node_path_count
  | succ m ih =>
    rw [path_step,card_union_of_disjoint (path_step_disjoint (m+1) (by omega)),
      card_map,card_map,ih,pow_succ]
    omega

def halfPathPatterns (n a : ℕ) : Finset (Finset (ℕ×ℕ)) :=
  (pathTrees n).map ⟨fun t => intervalEdges t a, intervalEdges_injective a⟩

theorem half_path_pattern_count (m a : ℕ) : (halfPathPatterns (m+1) a).card=2^m := by
  rw [halfPathPatterns,card_map,path_count]

/- The diameter index together with the actual interval chord set of
   the chosen half determines a normalized central pattern. -/
def normalizedPatterns (g : ℕ) : Finset (Fin g × Finset (ℕ×ℕ)) :=
    univ ×ˢ halfPatterns (g-1) 0

def normalizedPathPatterns (g : ℕ) : Finset (Fin g × Finset (ℕ×ℕ)) :=
    univ ×ˢ halfPathPatterns (g-1) 0

theorem normalized_count (g : ℕ) (hg : 2≤g) :
    (normalizedPatterns g).card=(2*g-2).choose (g-1) := by
  rw [normalizedPatterns,card_product,card_univ,Fintype.card_fin,half_pattern_count]
  have h := succ_mul_catalan_eq_centralBinom (g-1)
  rw [show g-1+1=g by omega] at h
  rw [h,Nat.centralBinom,show 2*(g-1)=2*g-2 by omega]

theorem normalized_path_count (g : ℕ) (hg : 2≤g) :
    (normalizedPathPatterns g).card=g*2^(g-2) := by
  rw [normalizedPathPatterns,card_product,card_univ,Fintype.card_fin,
    show g-1=g-2+1 by omega, half_path_pattern_count]

end Celik

#print axioms Celik.path_mem
#print axioms Celik.one_node_path_count
#print axioms Celik.path_step
#print axioms Celik.path_step_disjoint
#print axioms Celik.path_count
#print axioms Celik.half_path_pattern_count
#print axioms Celik.normalized_count
#print axioms Celik.normalized_path_count
