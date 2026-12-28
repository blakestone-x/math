import LiteralSize
import OracleDecision

namespace X3CGraph
variable {m : ℕ}

def arcDecidable (elem : Occ m → Fin (3*m)) (a b : V m) : Decidable (Arc elem a b) := by
  cases a <;> cases b <;> unfold Arc <;> infer_instance

def literalNodeDecEq : DecidableEq (LiteralNode m) :=
  inferInstanceAs (DecidableEq {p : V m × ℕ // p.2 ≤ literalLen (owner p.1)})

def literalArcDecidable (elem : Occ m → Fin (3*m)) (x y : LiteralNode m) :
    Decidable (literalArc elem x y) := by
  letI : DecidableEq (LiteralNode m) := literalNodeDecEq
  letI : DecidableRel (Arc elem) := arcDecidable elem
  unfold literalArc CloneChain.allowed
  infer_instance

abbrev IndexedVertex (m : ℕ) := CloneChain.CloneOwner (@literalLen m) × Fin 2

def edgeBool (elem : Occ m → Fin (3*m)) (a b : IndexedVertex m) : Bool :=
  @decide _ (literalArcDecidable elem ((literalNodeEquiv m).symm a) ((literalNodeEquiv m).symm b))

theorem edgeBool_correct (elem : Occ m → Fin (3*m)) (a b : IndexedVertex m) :
    edgeBool elem a b = true ↔ literalArc elem ((literalNodeEquiv m).symm a) ((literalNodeEquiv m).symm b) := by
  unfold edgeBool
  simp only [decide_eq_true_eq]

def encodedEdges (elem : Occ m → Fin (3*m)) : Finset (IndexedVertex m × IndexedVertex m) :=
  Finset.univ.filter (fun p => edgeBool elem p.1 p.2 = true)

def encodedWeight (a : IndexedVertex m) : ℕ := literalWeight ((literalNodeEquiv m).symm a)

theorem encoded_weight_bounds (hm : 1≤m) (a : IndexedVertex m) :
    1≤encodedWeight a ∧ encodedWeight a≤4*denNat m :=
  literal_weight_bounds hm _

theorem encoded_edge_weight_correct (elem : Occ m → Fin (3*m)) (hm : 1≤m)
    (a b : IndexedVertex m) (h : (a,b)∈encodedEdges elem) :
    CloneChain.arcUtility (fun _ _ : V m => 4*CloneChain.sourceDen m)
      ((literalNodeEquiv m).symm a) ((literalNodeEquiv m).symm b) = (encodedWeight a:ℚ) := by
  have hE : edgeBool elem a b = true := (Finset.mem_filter.mp h).2
  exact literal_arc_weight_exact hm _ _ (Ne.symm ((edgeBool_correct elem a b).mp hE).1)

theorem encoded_cardinality (hm : 1≤m) : Fintype.card (IndexedVertex m)=7776*m*m*m := by
  rw [Fintype.card_prod,Fintype.card_fin,literal_player_count_exact hm]
  ring

theorem encoded_edge_bound (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    (encodedEdges elem).card ≤ (7776*m*m*m)^2 := by
  have h := Finset.card_le_univ (s := encodedEdges elem)
  rw [Fintype.card_prod,encoded_cardinality hm] at h
  simpa [pow_two] using h

-- Explicit graph encoding with a finite vertex type, decidable adjacency, and integer edge weights.
-- The player of an indexed vertex is simply its first projection, so each player has two vertices.
def encodedPlayer (a : IndexedVertex m) : CloneChain.CloneOwner (@literalLen m) := a.1

theorem encoded_player_correct (a : IndexedVertex m) :
    literalOwner ((literalNodeEquiv m).symm a)=encodedPlayer a := by
  change (literalNodeEquiv m ((literalNodeEquiv m).symm a)).1=a.1
  rw [Equiv.apply_symm_apply]

end X3CGraph

#print axioms X3CGraph.arcDecidable
#print axioms X3CGraph.literalNodeDecEq
#print axioms X3CGraph.literalArcDecidable
#print axioms X3CGraph.IndexedVertex
#print axioms X3CGraph.edgeBool
#print axioms X3CGraph.edgeBool_correct
#print axioms X3CGraph.encodedEdges
#print axioms X3CGraph.encodedWeight
#print axioms X3CGraph.encoded_weight_bounds
#print axioms X3CGraph.encoded_edge_weight_correct
#print axioms X3CGraph.encoded_cardinality
#print axioms X3CGraph.encoded_edge_bound
#print axioms X3CGraph.encodedPlayer
#print axioms X3CGraph.encoded_player_correct
