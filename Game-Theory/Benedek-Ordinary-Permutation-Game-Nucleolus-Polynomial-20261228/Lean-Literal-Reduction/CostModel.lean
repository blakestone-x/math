import Enumerator

namespace X3CGraph
variable {m : ℕ}

-- Word-table cost model. Tags, fixed-size record reads/writes, arithmetic
-- and modular successor on one bounded word, equality/ordering of words,
-- Boolean branch, and indexed input-occurrence lookup are primitives.
-- Each branch below is explicitly charged a conservative fixed number of
-- such primitives, including tag dispatch and output.
structure MeteredCheck where
  result : Bool
  charge : ℕ

def arcMeter (elem : Occ m → Fin (3*m)) : V m → V m → MeteredCheck
  | .b i, .b j => ⟨decide (j=finRotate (3*m) i),6⟩
  | .x i, .x j => ⟨decide (j=finRotate (6*m) i),6⟩
  | .t i, .t j => ⟨decide (j.1=i.1 ∧ j.2=finRotate 3 i.2),9⟩
  | .a i, .s j => ⟨decide (i=elem j),6⟩
  | .s j, .a i => ⟨decide (i=elem j),6⟩
  | .y _, .s _ => ⟨true,3⟩
  | .s _, .y _ => ⟨true,3⟩
  | _, _ => ⟨false,3⟩

theorem arcMeter_correct (elem : Occ m → Fin (3*m)) (a b : V m) :
    (arcMeter elem a b).result=true ↔ Arc elem a b := by
  cases a <;> cases b <;> simp [arcMeter,Arc,Prod.ext_iff]

theorem arcMeter_charge (elem : Occ m → Fin (3*m)) (a b : V m) :
    (arcMeter elem a b).charge≤9 := by
  cases a <;> cases b <;> simp [arcMeter]

def nodeMeter (elem : Occ m → Fin (3*m)) (x y : LiteralNode m) : MeteredCheck :=
  if x.val=y.val then ⟨false,5⟩
  else if y.val.1=x.val.1 ∧ y.val.2=x.val.2+1 then ⟨true,10⟩
  else if x.val.2=literalLen (owner x.val.1) ∧ y.val.2=0 then
    let r := arcMeter elem x.val.1 y.val.1
    ⟨r.result,24+r.charge⟩
  else ⟨false,24⟩

theorem nodeMeter_correct (elem : Occ m → Fin (3*m)) (x y : LiteralNode m) :
    (nodeMeter elem x y).result=true ↔ literalArc elem x y := by
  unfold nodeMeter literalArc CloneChain.allowed
  by_cases he : x.val=y.val
  · have hxy : x=y := Subtype.ext he
    simp [hxy]
  · have hxy : x≠y := fun h => he (congrArg Subtype.val h)
    have hyx : y≠x := Ne.symm hxy
    by_cases hs : y.val.1=x.val.1 ∧ y.val.2=x.val.2+1
    · simp [he,hxy,hs]
    · by_cases hl : x.val.2=literalLen (owner x.val.1) ∧ y.val.2=0
      · simp [he,hxy,hyx,hl,arcMeter_correct]
      · simp [he,hxy,hyx,hs,hl]
        tauto

theorem nodeMeter_charge (elem : Occ m → Fin (3*m)) (x y : LiteralNode m) :
    (nodeMeter elem x y).charge≤33 := by
  unfold nodeMeter
  split_ifs
  · decide
  · decide
  · have h := arcMeter_charge elem x.val.1 y.val.1
    dsimp
    omega
  · decide

-- Decoding a clone-owner/slot record to an original tag/index node has
-- bounded tag, slot and arithmetic operations; charge 8 per endpoint.
def edgeMeter (elem : Occ m → Fin (3*m)) (a b : IndexedVertex m) : MeteredCheck :=
  let r := nodeMeter elem ((literalNodeEquiv m).symm a) ((literalNodeEquiv m).symm b)
  ⟨r.result,16+r.charge⟩

theorem edgeMeter_correct (elem : Occ m → Fin (3*m)) (a b : IndexedVertex m) :
    (edgeMeter elem a b).result=edgeBool elem a b := by
  apply Bool.eq_iff_iff.mpr
  rw [edgeBool_correct]
  exact nodeMeter_correct elem _ _

theorem edgeMeter_charge (elem : Occ m → Fin (3*m)) (a b : IndexedVertex m) :
    (edgeMeter elem a b).charge≤49 := by
  unfold edgeMeter
  have h := nodeMeter_charge elem ((literalNodeEquiv m).symm a) ((literalNodeEquiv m).symm b)
  dsimp
  omega

-- Actual edge scan uses the metered predicate; exact same output list.
def meteredEdgeList (elem : Occ m → Fin (3*m)) : List (IndexedVertex m × IndexedVertex m) :=
  (pairList m).filter (fun p => (edgeMeter elem p.1 p.2).result)

theorem meteredEdgeList_correct (elem : Occ m → Fin (3*m)) :
    meteredEdgeList elem=explicitEdgeList elem := by
  simp [meteredEdgeList,explicitEdgeList,edgeMeter_correct]

def edgeCharges (elem : Occ m → Fin (3*m)) : ℕ :=
  ((pairList m).map (fun p => (edgeMeter elem p.1 p.2).charge)).sum

theorem list_sum_charge_bound {A : Type*} (f : A→ℕ) (B : ℕ) (h : ∀ a, f a≤B)
    (l : List A) : (l.map f).sum≤B*l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    have ha := h a
    omega

theorem edgeCharges_bound (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    edgeCharges elem≤49*(7776*m*m*m)^2 := by
  rw [← pairList_length hm]
  exact list_sum_charge_bound (fun p : IndexedVertex m × IndexedVertex m => (edgeMeter elem p.1 p.2).charge) 49 (fun p => edgeMeter_charge elem p.1 p.2) _

-- The charged enumerator model: at most 20 primitives per vertex emitted
-- by the nested catalogue, 2 per ordered pair iterator, the actual metered
-- edge predicate, and 12 per emitted weighted edge (fixed integer formula).
def enumerationCharge (elem : Occ m → Fin (3*m)) : ℕ :=
  20*(vertexList m).length + 2*(pairList m).length + edgeCharges elem +
    12*(explicitWeightedEdges elem).length

theorem enumerationCharge_bound (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    enumerationCharge elem≤20*(7776*m*m*m)+63*(7776*m*m*m)^2 := by
  have h1 := edgeCharges_bound elem hm
  have h2 := explicitWeightedEdges_length elem hm
  unfold enumerationCharge
  rw [vertexList_length hm,pairList_length hm]
  omega

theorem enumerationCharge_degree_six (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    enumerationCharge elem≤83*(7776*m*m*m)^2 := by
  have h := enumerationCharge_bound elem hm
  have hmp : 0<m := by omega
  have hnp : 0<7776*m*m*m := by positivity
  have hn : 1≤7776*m*m*m := by omega
  have hsq : 7776*m*m*m≤(7776*m*m*m)^2 := by
    rw [pow_two]; exact Nat.le_mul_of_pos_right _ (by omega)
  omega

end X3CGraph

#print axioms X3CGraph.MeteredCheck
#print axioms X3CGraph.arcMeter
#print axioms X3CGraph.arcMeter_correct
#print axioms X3CGraph.arcMeter_charge
#print axioms X3CGraph.nodeMeter
#print axioms X3CGraph.nodeMeter_correct
#print axioms X3CGraph.nodeMeter_charge
#print axioms X3CGraph.edgeMeter
#print axioms X3CGraph.edgeMeter_correct
#print axioms X3CGraph.edgeMeter_charge
#print axioms X3CGraph.meteredEdgeList
#print axioms X3CGraph.meteredEdgeList_correct
#print axioms X3CGraph.edgeCharges
#print axioms X3CGraph.list_sum_charge_bound
#print axioms X3CGraph.edgeCharges_bound
#print axioms X3CGraph.enumerationCharge
#print axioms X3CGraph.enumerationCharge_bound
#print axioms X3CGraph.enumerationCharge_degree_six
#print axioms X3CGraph.MeteredCheck.mk
#print axioms X3CGraph.MeteredCheck.result
#print axioms X3CGraph.MeteredCheck.charge
