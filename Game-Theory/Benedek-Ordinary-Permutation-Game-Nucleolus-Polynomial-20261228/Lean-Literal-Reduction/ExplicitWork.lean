import CostModel

namespace X3CGraph
variable {m : ℕ}

local instance : DecidableEq (IndexedVertex m) := inferInstanceAs (DecidableEq ((Σ i : Owner m, Fin (literalLen i+1)) × Fin 2))

theorem occurrenceList_length (m : ℕ) : (occurrenceList m).length=9*m := by
  rw [← List.toFinset_card_of_nodup (occurrenceList_nodup m)]
  have he : (occurrenceList m).toFinset=Finset.univ := by ext j; simp [occurrenceList_complete]
  rw [he,Finset.card_univ]
  simp
  omega

theorem ownerList_length (m : ℕ) : (ownerList m).length=18*m := by
  rw [← List.toFinset_card_of_nodup (ownerList_nodup m)]
  have he : (ownerList m).toFinset=Finset.univ := by ext i; simp [ownerList_complete]
  rw [he,Finset.card_univ]
  simp
  omega

theorem cloneList_length (hm : 1≤m) : (cloneList m).length=3888*m*m*m := by
  rw [← List.toFinset_card_of_nodup (cloneList_nodup m)]
  have he : (cloneList m).toFinset=Finset.univ := by ext c; simp [cloneList_complete]
  rw [he,Finset.card_univ,literal_player_count_exact hm]

-- A bounded-word input table: 3m rows and three element indices in each row.
abbrev OccurrenceTable (m : ℕ) := Vector (Vector (Fin (3*m)) 3) (3*m)

def readOccurrence (table : OccurrenceTable m) (j : Occ m) : Fin (3*m) :=
  (table.get j.1).get j.2

def tabulateOccurrence (elem : Occ m → Fin (3*m)) : OccurrenceTable m :=
  Vector.ofFn (fun i => Vector.ofFn (fun j => elem (i,j)))

theorem read_tabulate (elem : Occ m → Fin (3*m)) (j : Occ m) :
    readOccurrence (tabulateOccurrence elem) j=elem j := by
  change ((Vector.ofFn (fun i => Vector.ofFn (fun j => elem (i,j))))[j.1.val])[j.2.val] = elem j
  simp

theorem input_table_entries (m : ℕ) : (occurrenceList m).length=9*m := occurrenceList_length m

def enumerateTable (table : OccurrenceTable m) :
    List ((IndexedVertex m × IndexedVertex m) × ℕ) :=
  (meteredEdgeList (readOccurrence table)).map (fun p => (p,encodedWeight p.1))

theorem enumerateTable_correct (table : OccurrenceTable m) :
    enumerateTable table=explicitWeightedEdges (readOccurrence table) := by
  unfold enumerateTable explicitWeightedEdges
  rw [meteredEdgeList_correct]

-- Each catalogue loop has its own linear charged cost in fixed-size output
-- records in this model, including loop tests, indexed arithmetic and appends.
def catalogueCharge (m : ℕ) : ℕ :=
  8*(occurrenceList m).length+8*(ownerList m).length+
    6*(cloneList m).length+4*(vertexList m).length

theorem catalogueCharge_bound (hm : 1≤m) : catalogueCharge m≤20*(vertexList m).length := by
  unfold catalogueCharge
  rw [occurrenceList_length,ownerList_length,cloneList_length hm,vertexList_length hm]
  have h1 := Nat.le_mul_of_pos_right m (show 0<m by omega)
  have h2 := Nat.le_mul_of_pos_right (m*m) (show 0<m by omega)
  nlinarith

-- Actual list scan of exact solver coordinates; each rational comparison
-- counts once in the exact-coordinate comparison submodel.
def decisionList (z : CloneChain.CloneOwner (@literalLen m) → ℚ) : Bool :=
  (cloneList m).any (fun c => decide (z c≠4))

theorem decisionList_equiv (z : CloneChain.CloneOwner (@literalLen m) → ℚ) :
    decisionList z=decisionFromPay z := by
  apply Bool.eq_iff_iff.mpr
  rw [decisionFromPay_true]
  unfold decisionList
  rw [List.any_eq_true]
  constructor
  · rintro ⟨c,hc,hn⟩ he
    simp [he,equalPay] at hn
  · intro hn
    by_contra hnone
    apply hn
    funext c
    by_contra hc
    exact hnone ⟨c,cloneList_complete c,by simpa [equalPay] using hc⟩

def reductionCharge (elem : Occ m → Fin (3*m)) : ℕ :=
  catalogueCharge m + 2*(pairList m).length + edgeCharges elem +
    12*(explicitWeightedEdges elem).length + (cloneList m).length

theorem reductionCharge_bound (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    reductionCharge elem≤84*(7776*m*m*m)^2 := by
  have hcat := catalogueCharge_bound hm
  have henum := enumerationCharge_degree_six elem hm
  have hc := cloneList_length hm
  have hv := vertexList_length hm
  have hmp : 0<m := by omega
  have hpos : 0<7776*m*m*m := by positivity
  have hsq : 7776*m*m*m≤(7776*m*m*m)^2 := by
    rw [pow_two]; exact Nat.le_mul_of_pos_right _ hpos
  have hhalf : 2*(3888*m*m*m)=7776*m*m*m := by ring
  have hcl : (cloneList m).length≤7776*m*m*m := by rw [hc]; omega
  rw [hv] at hcat
  unfold enumerationCharge at henum
  rw [hv] at henum
  unfold reductionCharge
  omega

theorem table_oracle_decision (table : OccurrenceTable m) (hm : 1≤m)
    (hD : DistinctSlots (readOccurrence table)) (h3 : DegreeThree (readOccurrence table))
    (z : CloneChain.CloneOwner (@literalLen m) → ℚ)
    (hz : FiniteGame.IsImputationNucleolus
      (expandedValue (readOccurrence table) (CloneChain.sourceDen m) literalLen) z) :
    decisionList z=true ↔ StandardExactCover (readOccurrence table) := by
  rw [decisionList_equiv]
  exact restricted_X3C_oracle_map _ hm hD h3 z hz

theorem reductionCharge_monomial (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    reductionCharge elem≤(84*7776^2)*m^6 := by
  have h := reductionCharge_bound elem hm
  convert h using 1; ring

theorem bounded_weight_word (hm : 1≤m) (a : IndexedVertex m) :
    encodedWeight a≤7776*m*m*m := by
  have hw := (encoded_weight_bounds hm a).2
  unfold denNat at hw
  have hmul := Nat.le_mul_of_pos_right (m*m) (show 0<m by omega)
  nlinarith


end X3CGraph

#print axioms X3CGraph.occurrenceList_length
#print axioms X3CGraph.ownerList_length
#print axioms X3CGraph.cloneList_length
#print axioms X3CGraph.OccurrenceTable
#print axioms X3CGraph.readOccurrence
#print axioms X3CGraph.tabulateOccurrence
#print axioms X3CGraph.read_tabulate
#print axioms X3CGraph.input_table_entries
#print axioms X3CGraph.enumerateTable
#print axioms X3CGraph.enumerateTable_correct
#print axioms X3CGraph.catalogueCharge
#print axioms X3CGraph.catalogueCharge_bound
#print axioms X3CGraph.decisionList
#print axioms X3CGraph.decisionList_equiv
#print axioms X3CGraph.reductionCharge
#print axioms X3CGraph.reductionCharge_bound
#print axioms X3CGraph.table_oracle_decision
#print axioms X3CGraph.reductionCharge_monomial
#print axioms X3CGraph.bounded_weight_word
