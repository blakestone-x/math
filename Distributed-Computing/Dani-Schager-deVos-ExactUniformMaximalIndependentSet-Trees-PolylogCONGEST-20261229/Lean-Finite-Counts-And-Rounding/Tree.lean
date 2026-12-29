import CDF
namespace MIS

/- Arbitrary-degree finite rooted tree and its ordered child forest.
   The order is used only to expand the positive first-occupied sum. -/
mutual
  inductive RTree where
    | stub : RTree
    | node (p : Option Bool) (children : RForest) : RTree
  inductive RForest where
    | nil : RForest
    | cons (child : RTree) (rest : RForest) : RForest
end

mutual
  def treeSize : RTree→ℕ
    | .stub => 0
    | .node _ F => forestSize F+1
  def forestSize : RForest→ℕ
    | .nil => 0
    | .cons t F => treeSize t+forestSize F
end

/- Virtual boundary stubs have the exact triple (1,1,1) and size zero.
   Only actual vertices contribute rounding exponent and can be pinned. -/
mutual
  def exactTree : RTree→Triple ℝ
    | .stub => ⟨1,1,1⟩
    | .node p F => pin p (localCount (exactForest F))
  def exactForest : RForest→List (Triple ℝ)
    | .nil => []
    | .cons t F => exactTree t::exactForest F
end

def roundTriple (round : ℝ→ℝ) (t : Triple ℝ) : Triple ℝ :=
  ⟨round t.a,round t.b,round t.c⟩

mutual
  def roundedTree (round : ℝ→ℝ) : RTree→Triple ℝ
    | .stub => ⟨1,1,1⟩
    | .node p F => roundTriple round (pin p (localCount (roundedForest round F)))
  def roundedForest (round : ℝ→ℝ) : RForest→List (Triple ℝ)
    | .nil => []
    | .cons t F => roundedTree round t::roundedForest round F
end

def forestChildren (round : ℝ→ℝ) : RForest→List Child
  | .nil => []
  | .cons t F => ⟨exactTree t,roundedTree round t,treeSize t⟩::forestChildren round F

theorem forest_exact (round : ℝ→ℝ) (F : RForest) :
    (forestChildren round F).map Child.exact=exactForest F := by
  cases F with
  | nil => rfl
  | cons t F => simp [forestChildren,exactForest,forest_exact round F]

theorem forest_rounded (round : ℝ→ℝ) (F : RForest) :
    (forestChildren round F).map Child.rounded=roundedForest round F := by
  cases F with
  | nil => rfl
  | cons t F => simp [forestChildren,roundedForest,forest_rounded round F]

theorem forest_sizes (round : ℝ→ℝ) (F : RForest) :
    ((forestChildren round F).map Child.size).sum=forestSize F := by
  cases F with
  | nil => rfl
  | cons t F => simp [forestChildren,forestSize,forest_sizes round F]

theorem round_parent_bound (E : ℝ) (round : ℝ→ℝ) (hE : 1≤E)
    (hround : ∀z≥0,Bound E z (round z))
    (p : Option Bool) (xs : List Child)
    (h : ∀c∈xs,TripleBound (E^c.size) c.exact c.rounded) :
    TripleBound (E^((xs.map Child.size).sum+1))
      (pin p (localCount (xs.map Child.exact)))
      (roundTriple round (pin p (localCount (xs.map Child.rounded)))) := by
  have hb := local_count_bound E hE xs h p
  exact rounded_parent_budget E hE xs h p _ ⟨
    hround _ (hb.1.1.trans hb.1.2.1),
    hround _ (hb.2.1.1.trans hb.2.1.2.1),
    hround _ (hb.2.2.1.trans hb.2.2.2.1)⟩

/- Full tree induction: exact zeros and exponent equal to the
   number of actual vertices, independent of branching. -/
mutual
  theorem tree_error (E : ℝ) (round : ℝ→ℝ) (hE : 1≤E)
      (hround : ∀z≥0,Bound E z (round z)) (t : RTree) :
      TripleBound (E^treeSize t) (exactTree t) (roundedTree round t) := by
    cases t with
    | stub => simp [treeSize,exactTree,roundedTree,TripleBound,Bound]
    | node p F =>
      have h := round_parent_bound E round hE hround p (forestChildren round F)
        (forest_error E round hE hround F)
      rw [forest_exact,forest_rounded,forest_sizes] at h
      exact h
  theorem forest_error (E : ℝ) (round : ℝ→ℝ) (hE : 1≤E)
      (hround : ∀z≥0,Bound E z (round z)) (F : RForest) :
      ∀c∈forestChildren round F,TripleBound (E^c.size) c.exact c.rounded := by
    cases F with
    | nil => simp [forestChildren]
    | cons t F =>
      intro c hc
      rcases List.mem_cons.mp hc with rfl|hc
      · exact tree_error E round hE hround t
      · exact forest_error E round hE hround F c hc
end

theorem tree_zero_preserved (E : ℝ) (round : ℝ→ℝ) (hE : 1≤E)
    (hround : ∀z≥0,Bound E z (round z)) (t : RTree) :
    ((roundedTree round t).a=0 ↔ (exactTree t).a=0) ∧
    ((roundedTree round t).b=0 ↔ (exactTree t).b=0) ∧
    ((roundedTree round t).c=0 ↔ (exactTree t).c=0) := by
  obtain ⟨ha,hb,hc⟩ := tree_error E round hE hround t
  exact ⟨bound_zero_iff ha,bound_zero_iff hb,bound_zero_iff hc⟩

end MIS

#print axioms MIS.forest_exact
#print axioms MIS.forest_rounded
#print axioms MIS.forest_sizes
#print axioms MIS.round_parent_bound
#print axioms MIS.tree_error
#print axioms MIS.forest_error
#print axioms MIS.tree_zero_preserved

