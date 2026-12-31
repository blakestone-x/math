import SetDR.Realization

namespace SetDR
variable {C : Type*} {n : ℕ}

def ValidLists (A : C → Finset Dist) (key : Fin n → Fin n → C) (strict : Bool) : Prop :=
  (∀ i, A (key i i)={0}) ∧
  (∀ i j x, x∈A (key i j) → 0≤x) ∧
  (strict=true → ∀ i j, i≠j → ∀ x, x∈A (key i j) → 0<x)

def Realizable (A : C → Finset Dist) (key : Fin n → Fin n → C) (sym strict : Bool)
    (d : Matrix n) : Prop :=
  MatrixAllowed A key d ∧ ∃ G : WeightedGraph n, Realizes G d ∧
    (sym=true → SymmetricEdges G) ∧ (strict=true → PositiveEdges G)

def KeySemantics (key : Fin n → Fin n → C) (sym : Bool) : Prop :=
  ∀ d : Matrix n, KeyRespect key d ↔ (sym=true → SymmetricMatrix d)

theorem directed_key_semantics (n : ℕ) : KeySemantics (directedKey (n:=n)) false := by
  intro d
  exact ⟨fun _ h => by contradiction,fun _ => directed_respect d⟩

theorem symmetric_key_semantics (n : ℕ) : KeySemantics (symmetricKey (n:=n)) true := by
  intro d
  exact ⟨fun hd _ => (symmetric_respect d).1 hd,fun h => (symmetric_respect d).2 (h rfl)⟩

theorem feasible_realizable_iff (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (sym strict : Bool) (hl : ValidLists A key strict) (hk : KeySemantics key sym)
    (d : Matrix n) : MatrixFeasible A key d ↔ Realizable A key sym strict d := by
  constructor
  · rintro ⟨hA,ht,hr⟩
    have hn : NonnegativeMatrix d := fun i j => hl.2.1 i j _ (hA i j)
    have hz : ZeroDiagonal d := by
      intro i
      have H := hA i i
      rw [hl.1 i] at H
      simpa using H
    refine ⟨hA,completeGraph d hn,complete_realizes d hn hz ht,?_,?_⟩
    · intro h
      exact complete_symmetric d hn ((hk d).1 hr h)
    · intro h
      exact complete_positive d hn (fun i j hne => hl.2.2 h i j hne _ (hA i j))
  · rintro ⟨ha,G,hG,hs,hp⟩
    exact ⟨ha,realizes_triangle hG,(hk d).2 fun h => realizes_symmetric hG (hs h)⟩

def GraphCorrect (A : C → Finset Dist) (key : Fin n → Fin n → C) (sym strict : Bool) :
    MatrixResult n → Prop
  | .yes d => Realizable A key sym strict d ∧
      ∀ e, Realizable A key sym strict e → ∀ i j, e i j≤d i j
  | .no => ¬∃ d, Realizable A key sym strict d
  | .exhausted => False

theorem source_graph_correct [Fintype C] [DecidableEq C]
    (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (surj : ∀ c : C, ∃ i j, key i j=c) (sym strict : Bool)
    (hl : ValidLists A key strict) (hk : KeySemantics key sym) :
    GraphCorrect A key sym strict (solveMatrix A key) := by
  have hc := solveMatrix_correct A key surj
  cases h : solveMatrix A key with
  | yes d =>
    rw [h] at hc
    exact ⟨(feasible_realizable_iff A key sym strict hl hk d).1 hc.1,
      fun e he => hc.2 e ((feasible_realizable_iff A key sym strict hl hk e).2 he)⟩
  | no =>
    rw [h] at hc
    rintro ⟨e,he⟩
    exact hc ⟨e,(feasible_realizable_iff A key sym strict hl hk e).2 he⟩
  | exhausted =>
    rw [h] at hc
    exact hc

theorem source_directed_setdr {n : ℕ} (A : Fin n×Fin n → Finset Dist) (strict : Bool)
    (hl : ValidLists A directedKey strict) :
    GraphCorrect A directedKey false strict (solveMatrix A directedKey) :=
  source_graph_correct A directedKey directed_surj false strict hl (directed_key_semantics n)

theorem source_undirected_setdr {n : ℕ} (A : OrderedPair n → Finset Dist) (strict : Bool)
    (hl : ValidLists A symmetricKey strict) :
    GraphCorrect A symmetricKey true strict (solveMatrix A symmetricKey) :=
  source_graph_correct A symmetricKey symmetric_surj true strict hl (symmetric_key_semantics n)

theorem greatest_realizable_unique (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (sym strict : Bool) {d e : Matrix n}
    (hd : GraphCorrect A key sym strict (.yes d))
    (he : GraphCorrect A key sym strict (.yes e)) : d=e := by
  funext i j
  exact le_antisymm (he.2 d hd.1 i j) (hd.2 e he.1 i j)

-- The initial fuel is exactly the sum of permissible list-position drops,
-- including diagonal coordinates (whose singleton {0} contributes zero).
theorem initial_budget {C R : Type*} [Fintype C] [DecidableEq C] [LinearOrder R] [Add R] [AddLeftMono R] [AddRightMono R]
    (A : C → Finset R) (h : ∀ c, (A c).Nonempty) :
    rank (initial A h) = (∑ c, (A c).card)-Fintype.card C := by
  rw [rank_initial]
  have H : (∑ c : C, ((A c).card-1)) + Fintype.card C=∑ c, (A c).card := by
    rw [← Finset.card_univ,Finset.card_eq_sum_ones,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro c _
    have hh := Finset.card_pos.mpr (h c)
    omega
  omega

end SetDR

#print axioms SetDR.directed_key_semantics
#print axioms SetDR.symmetric_key_semantics
#print axioms SetDR.feasible_realizable_iff
#print axioms SetDR.source_graph_correct
#print axioms SetDR.source_directed_setdr
#print axioms SetDR.source_undirected_setdr
#print axioms SetDR.greatest_realizable_unique
#print axioms SetDR.initial_budget
