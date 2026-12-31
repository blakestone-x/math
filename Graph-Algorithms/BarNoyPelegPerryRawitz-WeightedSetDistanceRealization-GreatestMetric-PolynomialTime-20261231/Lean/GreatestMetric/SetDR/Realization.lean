import SetDR.Matrix

namespace SetDR

structure WeightedGraph (n : ℕ) where
  edge : Fin n → Fin n → Option ℚ
  loopless : ∀ i, edge i i=none
  nonnegative : ∀ i j w, edge i j=some w → 0≤w

def SymmetricEdges {n : ℕ} (G : WeightedGraph n) : Prop := ∀ i j, G.edge i j=G.edge j i

def PositiveEdges {n : ℕ} (G : WeightedGraph n) : Prop :=
  ∀ i j w, G.edge i j=some w → 0<w

inductive Walk {n : ℕ} (G : WeightedGraph n) : Fin n → Fin n → ℚ → Prop
  | nil (i) : Walk G i i 0
  | cons {i j k w l} : G.edge i j=some w → Walk G j k l → Walk G i k (w+l)

theorem Walk.append {n : ℕ} {G : WeightedGraph n} {i j k : Fin n} {a b : ℚ}
    (h : Walk G i j a) (h' : Walk G j k b) : Walk G i k (a+b) := by
  induction h with
  | nil => simpa using h'
  | cons he _ ih =>
    rw [add_assoc]
    exact .cons he (ih h')

theorem Walk.nonneg {n : ℕ} {G : WeightedGraph n} {i j : Fin n} {w : ℚ}
    (h : Walk G i j w) : 0≤w := by
  induction h with
  | nil => rfl
  | @cons i j k w l he _ ih => exact add_nonneg (G.nonnegative _ _ _ he) ih

theorem Walk.pos_of_ne {n : ℕ} {G : WeightedGraph n} (hp : PositiveEdges G)
    {i j : Fin n} {w : ℚ} (h : Walk G i j w) (hne : i≠j) : 0<w := by
  cases h with
  | nil => exact (hne rfl).elim
  | cons he hw => exact add_pos_of_pos_of_nonneg (hp _ _ _ he) hw.nonneg

theorem Walk.reverse {n : ℕ} {G : WeightedGraph n} (hs : SymmetricEdges G)
    {i j : Fin n} {w : ℚ} (h : Walk G i j w) : Walk G j i w := by
  induction h with
  | nil => exact .nil _
  | @cons i j k w l he _ ih =>
    have H : G.edge j i=some w := (hs j i).trans he
    have hn : Walk G j i w := by simpa using Walk.cons H (Walk.nil i)
    have hh := ih.append hn
    rwa [add_comm] at hh

def NonnegativeMatrix {n : ℕ} (d : Matrix n) : Prop := ∀ i j, 0≤d i j

def ZeroDiagonal {n : ℕ} (d : Matrix n) : Prop := ∀ i, d i i=0

def StrictOffDiagonal {n : ℕ} (d : Matrix n) : Prop := ∀ i j, i≠j → 0<d i j

-- Literal shortest-distance semantics. Every finite walk is bounded below
-- by the claimed value, and every finite value has a walk of exactly that
-- length. Top means no walk (proved below).
def Realizes {n : ℕ} (G : WeightedGraph n) (d : Matrix n) : Prop :=
  ∀ i j, (∀ w : ℚ, Walk G i j w → d i j≤(w : Dist)) ∧
    (d i j≠⊤ → ∃ w : ℚ, Walk G i j w ∧ (w : Dist)=d i j)

theorem realizes_top_iff {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) (i j : Fin n) :
    d i j=⊤ ↔ ¬∃ w, Walk G i j w := by
  constructor
  · rintro ht ⟨w,hw⟩
    have H := (h i j).1 w hw
    rw [ht,WithTop.top_le_iff] at H
    exact WithTop.coe_ne_top H
  · intro hn
    by_contra ht
    obtain ⟨w,hw,_⟩ := (h i j).2 ht
    exact hn ⟨w,hw⟩

theorem realizes_nonnegative {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) : NonnegativeMatrix d := by
  intro i j
  by_cases ht : d i j=⊤
  · simp [ht]
  · obtain ⟨w,hw,he⟩ := (h i j).2 ht
    rw [← he,← WithTop.coe_zero,WithTop.coe_le_coe]
    exact hw.nonneg

theorem realizes_diagonal {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) : ZeroDiagonal d := by
  intro i
  exact le_antisymm (by simpa using (h i i).1 0 (.nil i)) (realizes_nonnegative h i i)

theorem realizes_triangle {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) : MatrixTriangle d := by
  intro i j k
  by_cases h1 : d i k=⊤
  · simp [h1]
  · by_cases h2 : d k j=⊤
    · simp [h2]
    · obtain ⟨a,ha,he⟩ := (h i k).2 h1
      obtain ⟨b,hb,hf⟩ := (h k j).2 h2
      rw [← he,← hf,← WithTop.coe_add]
      exact (h i j).1 _ (ha.append hb)

theorem realizes_strict {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) (hp : PositiveEdges G) : StrictOffDiagonal d := by
  intro i j hne
  by_cases ht : d i j=⊤
  · simp [ht]
  · obtain ⟨w,hw,he⟩ := (h i j).2 ht
    rw [← he,← WithTop.coe_zero]
    exact_mod_cast hw.pos_of_ne hp hne

theorem realizes_symmetric {n : ℕ} {G : WeightedGraph n} {d : Matrix n}
    (h : Realizes G d) (hs : SymmetricEdges G) : SymmetricMatrix d := by
  have hle (i j : Fin n) : d i j≤d j i := by
    by_cases ht : d j i=⊤
    · simp [ht]
    · obtain ⟨w,hw,he⟩ := (h j i).2 ht
      rw [← he]
      exact (h i j).1 w (hw.reverse hs)
  exact fun i j => le_antisymm (hle i j) (hle j i)

def completeEdge {n : ℕ} (d : Matrix n) (i j : Fin n) : Option ℚ :=
  if i=j then none else if h : d i j=⊤ then none else some ((d i j).untop h)

def completeGraph {n : ℕ} (d : Matrix n) (hn : NonnegativeMatrix d) : WeightedGraph n where
  edge := completeEdge d
  loopless := by intro i; simp [completeEdge]
  nonnegative := by
    intro i j w he
    unfold completeEdge at he
    split at he
    · contradiction
    · split at he
      · contradiction
      · rename_i h
        have hw : (d i j).untop h=w := Option.some.inj he
        have hh := hn i j
        rw [← WithTop.coe_untop (d i j) h,hw,← WithTop.coe_zero,WithTop.coe_le_coe] at hh
        exact hh

theorem completeEdge_value {n : ℕ} {d : Matrix n} {i j : Fin n} {w : ℚ}
    (he : completeEdge d i j=some w) : d i j=(w : Dist) := by
  unfold completeEdge at he
  split at he
  · contradiction
  · split at he
    · contradiction
    · rename_i h
      have hw : (d i j).untop h=w := Option.some.inj he
      rw [← WithTop.coe_untop (d i j) h,hw]

theorem completeEdge_exists {n : ℕ} {d : Matrix n} {i j : Fin n}
    (hne : i≠j) (ht : d i j≠⊤) :
    ∃ w : ℚ, completeEdge d i j=some w ∧ (w : Dist)=d i j := by
  exact ⟨(d i j).untop ht,by simp [completeEdge,hne,ht],WithTop.coe_untop _ _⟩

theorem complete_positive {n : ℕ} (d : Matrix n) (hn : NonnegativeMatrix d)
    (hp : StrictOffDiagonal d) : PositiveEdges (completeGraph d hn) := by
  intro i j w he
  have hne : i≠j := fun h => by subst j; simp [completeGraph,completeEdge] at he
  have hh := hp i j hne
  rw [completeEdge_value he,← WithTop.coe_zero] at hh
  exact_mod_cast hh

theorem complete_symmetric {n : ℕ} (d : Matrix n) (hn : NonnegativeMatrix d)
    (hs : SymmetricMatrix d) : SymmetricEdges (completeGraph d hn) := by
  intro i j
  change completeEdge d i j=completeEdge d j i
  unfold completeEdge
  have H := hs i j
  by_cases he : i=j
  · subst j; rfl
  · have he' := Ne.symm he
    rw [if_neg he,if_neg he',H]

theorem complete_walk_bound {n : ℕ} (d : Matrix n) (hn : NonnegativeMatrix d)
    (hz : ZeroDiagonal d) (ht : MatrixTriangle d) {i j : Fin n} {w : ℚ}
    (h : Walk (completeGraph d hn) i j w) : d i j≤(w : Dist) := by
  induction h with
  | nil i => rw [hz i,WithTop.coe_zero]
  | @cons i j k w l he _ ih =>
    have H := ht i k j
    rw [completeEdge_value he] at H
    exact H.trans (by rw [WithTop.coe_add]; exact add_le_add le_rfl ih)

theorem complete_realizes {n : ℕ} (d : Matrix n) (hn : NonnegativeMatrix d)
    (hz : ZeroDiagonal d) (ht : MatrixTriangle d) : Realizes (completeGraph d hn) d := by
  intro i j
  refine ⟨fun _ => complete_walk_bound d hn hz ht,?_⟩
  intro htop
  by_cases he : i=j
  · subst j
    exact ⟨0,.nil i,by simp [hz i]⟩
  · obtain ⟨w,hw,heq⟩ := completeEdge_exists he htop
    refine ⟨w,?_,heq⟩
    simpa using Walk.cons (G:=completeGraph d hn) hw (Walk.nil j)

theorem metric_iff_graph {n : ℕ} (d : Matrix n) :
    (NonnegativeMatrix d ∧ ZeroDiagonal d ∧ MatrixTriangle d) ↔
      ∃ G : WeightedGraph n, Realizes G d := by
  constructor
  · rintro ⟨hn,hz,ht⟩
    exact ⟨completeGraph d hn,complete_realizes d hn hz ht⟩
  · rintro ⟨G,h⟩
    exact ⟨realizes_nonnegative h,realizes_diagonal h,realizes_triangle h⟩

theorem metric_iff_undirected_graph {n : ℕ} (d : Matrix n) :
    (NonnegativeMatrix d ∧ ZeroDiagonal d ∧ MatrixTriangle d ∧ SymmetricMatrix d) ↔
      ∃ G : WeightedGraph n, SymmetricEdges G ∧ Realizes G d := by
  constructor
  · rintro ⟨hn,hz,ht,hs⟩
    exact ⟨completeGraph d hn,complete_symmetric d hn hs,complete_realizes d hn hz ht⟩
  · rintro ⟨G,hs,h⟩
    exact ⟨realizes_nonnegative h,realizes_diagonal h,realizes_triangle h,realizes_symmetric h hs⟩

theorem metric_iff_positive_graph {n : ℕ} (d : Matrix n) :
    (NonnegativeMatrix d ∧ ZeroDiagonal d ∧ MatrixTriangle d ∧ StrictOffDiagonal d) ↔
      ∃ G : WeightedGraph n, PositiveEdges G ∧ Realizes G d := by
  constructor
  · rintro ⟨hn,hz,ht,hp⟩
    exact ⟨completeGraph d hn,complete_positive d hn hp,complete_realizes d hn hz ht⟩
  · rintro ⟨G,hp,h⟩
    exact ⟨realizes_nonnegative h,realizes_diagonal h,realizes_triangle h,realizes_strict h hp⟩

end SetDR

#print axioms SetDR.Walk.append
#print axioms SetDR.Walk.nonneg
#print axioms SetDR.Walk.pos_of_ne
#print axioms SetDR.Walk.reverse
#print axioms SetDR.realizes_top_iff
#print axioms SetDR.realizes_nonnegative
#print axioms SetDR.realizes_diagonal
#print axioms SetDR.realizes_triangle
#print axioms SetDR.realizes_strict
#print axioms SetDR.realizes_symmetric
#print axioms SetDR.completeEdge_value
#print axioms SetDR.completeEdge_exists
#print axioms SetDR.complete_positive
#print axioms SetDR.complete_symmetric
#print axioms SetDR.complete_walk_bound
#print axioms SetDR.complete_realizes
#print axioms SetDR.metric_iff_graph
#print axioms SetDR.metric_iff_undirected_graph
#print axioms SetDR.metric_iff_positive_graph
