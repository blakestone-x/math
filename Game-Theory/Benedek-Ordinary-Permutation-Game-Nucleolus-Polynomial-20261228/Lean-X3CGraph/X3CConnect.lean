import X3CGraph
import SourceCountGap

open scoped BigOperators
namespace X3CGraph

abbrev VIndex (m : ℕ) := Fin (3*m) ⊕ (Fin (3*m) ⊕ (Fin (6*m) ⊕
  (Fin (6*m) ⊕ (Occ m ⊕ Occ m))))

def indexVertex {m : ℕ} : VIndex m → V m
  | .inl i => .a i
  | .inr (.inl i) => .b i
  | .inr (.inr (.inl i)) => .x i
  | .inr (.inr (.inr (.inl i))) => .y i
  | .inr (.inr (.inr (.inr (.inl i)))) => .s i
  | .inr (.inr (.inr (.inr (.inr i)))) => .t i

def vertexIndex {m : ℕ} : V m → VIndex m
  | .a i => .inl i
  | .b i => .inr (.inl i)
  | .x i => .inr (.inr (.inl i))
  | .y i => .inr (.inr (.inr (.inl i)))
  | .s i => .inr (.inr (.inr (.inr (.inl i))))
  | .t i => .inr (.inr (.inr (.inr (.inr i))))

def vertexEquiv (m : ℕ) : VIndex m ≃ V m where
  toFun := indexVertex
  invFun := vertexIndex
  left_inv i := by
    rcases i with i | i | i | i | i | i <;> rfl
  right_inv v := by cases v <;> rfl

instance instFintypeV (m : ℕ) : Fintype (V m) := Fintype.ofEquiv (VIndex m) (vertexEquiv m)

variable {m : ℕ}

theorem indicator_count {B : Type*} [Fintype B] [DecidableEq B]
    (σ : Equiv.Perm (V m)) (ctor : B → V m) :
    (∑ i, if σ (ctor i) = ctor i then (0:ℚ) else 1) = ((activeSet σ ctor).card : ℚ) := by
  calc
    _ = ∑ i ∈ activeSet σ ctor, (1:ℚ) := by rw [activeSet,Finset.sum_filter]; simp [ite_not]
    _ = _ := by simp

theorem actual_moved_count (σ : Equiv.Perm (V m)) :
    CloneChain.baseUtility (fun _ _ => (1:ℚ)) σ = (movedCount σ : ℚ) := by
  unfold CloneChain.baseUtility
  calc
    (∑ v : V m, if σ v = v then (0:ℚ) else 1) =
      (∑ i : VIndex m, if σ (indexVertex i) = indexVertex i then (0:ℚ) else 1) :=
        (Fintype.sum_equiv (vertexEquiv m) _ _ (fun _ => rfl)).symm
    _ = _ := by
      simp only [Fintype.sum_sum_type,indexVertex,movedCount,Nat.cast_add]
      have ha := indicator_count σ (B := Fin (3*m)) V.a
      have hb := indicator_count σ (B := Fin (3*m)) V.b
      have hx := indicator_count σ (B := Fin (6*m)) V.x
      have hy := indicator_count σ (B := Fin (6*m)) V.y
      have hs := indicator_count σ (B := Occ m) V.s
      have ht := indicator_count σ (B := Occ m) V.t
      calc
        _ = (activeSet σ V.a).card + ((activeSet σ V.b).card + ((activeSet σ V.x).card + ((activeSet σ V.y).card + ((activeSet σ V.s).card + (activeSet σ V.t).card : ℚ)))) :=
          congrArg₂ (·+·) ha (congrArg₂ (·+·) hb (congrArg₂ (·+·) hx (congrArg₂ (·+·) hy (congrArg₂ (·+·) hs ht))))
        _ = _ := by ring

theorem literal_graph_NO_gap
    (elem : Occ m → Fin (3*m)) (hN : ¬ExactCover elem)
    (hm : 1 ≤ m) (σ : Equiv.Perm (V m))
    (A : Finset (Fin (3*m))) (X : Finset (Fin (6*m))) (T : Finset (Occ m))
    (H : Feasible elem σ A X T)
    (hn : 0 < A.card+X.card+T.card)
    (hp : ¬(A.card=3*m ∧ X.card=6*m ∧ T.card=9*m)) :
    1 / CloneChain.sourceDen m ≤
      CloneChain.sourceSlack m A.card X.card T.card (movedCount σ) := by
  apply CloneChain.literal_source_gap m A.card X.card T.card (movedCount σ) hm
  · simpa using Finset.card_le_univ (s := A)
  · simpa using Finset.card_le_univ (s := X)
  · have ht := Finset.card_le_univ (s := T); simp at ht; omega
  · exact hn
  · exact hp
  · exact graph_count_bound elem σ H.1 A X T H.2
  · exact exceptional_no_cover_bound elem σ H.1 A X T H.2 hN

end X3CGraph

#print axioms X3CGraph.VIndex
#print axioms X3CGraph.indexVertex
#print axioms X3CGraph.vertexIndex
#print axioms X3CGraph.vertexEquiv
#print axioms X3CGraph.indicator_count
#print axioms X3CGraph.actual_moved_count
#print axioms X3CGraph.literal_graph_NO_gap
#print axioms X3CGraph.instFintypeV
