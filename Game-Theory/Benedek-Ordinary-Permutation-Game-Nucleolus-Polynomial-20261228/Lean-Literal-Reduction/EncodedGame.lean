import Encoding

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ}

def decodePerm (π : Equiv.Perm (IndexedVertex m)) : Equiv.Perm (LiteralNode m) :=
  (literalNodeEquiv m).trans (π.trans (literalNodeEquiv m).symm)

def encodePerm (σ : Equiv.Perm (LiteralNode m)) : Equiv.Perm (IndexedVertex m) :=
  (literalNodeEquiv m).symm.trans (σ.trans (literalNodeEquiv m))

theorem decode_at (π : Equiv.Perm (IndexedVertex m)) (a : IndexedVertex m) :
    decodePerm π ((literalNodeEquiv m).symm a) = (literalNodeEquiv m).symm (π a) := by
  simp [decodePerm,Equiv.trans_apply]

theorem decode_encode (σ : Equiv.Perm (LiteralNode m)) : decodePerm (encodePerm σ)=σ := by
  ext n
  simp [decodePerm,encodePerm,Equiv.trans_apply]

theorem decode_fixed_iff (π : Equiv.Perm (IndexedVertex m)) (a : IndexedVertex m) :
    decodePerm π ((literalNodeEquiv m).symm a) = (literalNodeEquiv m).symm a ↔ π a=a := by
  rw [decode_at]
  exact (literalNodeEquiv m).symm.injective.eq_iff

def EncodedFeasible (elem : Occ m → Fin (3*m))
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) (π : Equiv.Perm (IndexedVertex m)) : Prop :=
  (∀ a, π a=a ∨ (a,π a)∈encodedEdges elem) ∧ ∀ a, π a≠a → encodedPlayer a∈T

theorem encoded_feasible_iff (elem : Occ m → Fin (3*m))
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) (π : Equiv.Perm (IndexedVertex m)) :
    EncodedFeasible elem T π ↔ CloneChain.ExpandedFeasible (Arc elem)
       (CloneChain.coalitionPresent literalLen owner T) (decodePerm π) := by
  constructor
  · rintro ⟨h1,h2⟩
    constructor
    · intro n
      let a := literalNodeEquiv m n
      have hn : (literalNodeEquiv m).symm a = n := by simp [a]
      rcases h1 a with he | he
      · rw [← hn,decode_at,he]
        exact Or.inl rfl
      · have hb : edgeBool elem a (π a)=true := (Finset.mem_filter.mp he).2
        have ha := (edgeBool_correct elem a (π a)).mp hb
        rw [← hn,decode_at]
        exact ha.2
    · intro n hn
      let a := literalNodeEquiv m n
      have he : (literalNodeEquiv m).symm a=n := by simp [a]
      have hmove : π a≠a := by
        intro h
        exact hn (he ▸ (decode_fixed_iff π a).mpr h)
      have hp := h2 a hmove
      change literalOwner n ∈ T
      rw [← he,encoded_player_correct]
      exact hp
  · rintro ⟨h1,h2⟩
    constructor
    · intro a
      by_cases he : π a=a
      · exact Or.inl he
      · right
        have hm : decodePerm π ((literalNodeEquiv m).symm a) ≠ (literalNodeEquiv m).symm a :=
          fun h => he ((decode_fixed_iff π a).mp h)
        have ha := h1 ((literalNodeEquiv m).symm a)
        rw [decode_at] at ha
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_univ _,(edgeBool_correct elem a (π a)).mpr ⟨?_,ha⟩⟩
        exact fun h => he ((literalNodeEquiv m).symm.injective h.symm)
    · intro a ha
      have h := h2 ((literalNodeEquiv m).symm a) (fun h => ha ((decode_fixed_iff π a).mp h))
      change literalOwner ((literalNodeEquiv m).symm a) ∈ T at h
      rwa [encoded_player_correct] at h

def encodedUtility (π : Equiv.Perm (IndexedVertex m)) : ℚ :=
  ∑ a, if π a=a then 0 else (encodedWeight a:ℚ)

abbrev NodeSigma (m : ℕ) := Σ a : V m, Fin (literalLen (owner a)+1)

def sigmaNodeEquiv (m : ℕ) : NodeSigma m ≃ LiteralNode m where
  toFun p := CloneChain.indexed p.1 p.2
  invFun x := ⟨x.val.1,⟨x.val.2, by have h := x.property; change x.val.2≤literalLen (owner x.val.1) at h; omega⟩⟩
  left_inv p := by cases p; rfl
  right_inv x := by cases x; rfl

theorem encodedUtility_exact (hm : 1≤m) (π : Equiv.Perm (IndexedVertex m)) :
    CloneChain.expandedUtility (fun _ _ : V m => 4*CloneChain.sourceDen m) (decodePerm π) =
      encodedUtility π := by
  unfold CloneChain.expandedUtility CloneChain.chainUtility encodedUtility
  rw [← Fintype.sum_sigma']
  apply Fintype.sum_equiv ((sigmaNodeEquiv m).trans (literalNodeEquiv m))
  intro p
  let x := (sigmaNodeEquiv m) p
  let a := literalNodeEquiv m x
  change CloneChain.arcUtility (fun _ _ : V m => 4*CloneChain.sourceDen m) x (decodePerm π x) =
    if π a=a then 0 else (encodedWeight a:ℚ)
  have hx : (literalNodeEquiv m).symm a=x := by simp [a]
  by_cases ha : π a=a
  · have hfix := (decode_fixed_iff π a).mpr ha
    rw [hx] at hfix
    simp [CloneChain.arcUtility,hfix,ha]
  · have hmove : decodePerm π x≠x := by
      intro h
      exact ha ((decode_fixed_iff π a).mp (hx ▸ h))
    rw [if_neg ha,literal_arc_weight_exact hm x _ hmove]
    simp [encodedWeight,hx]

def encodedValues (elem : Occ m → Fin (3*m))
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) : Set ℚ :=
  {v | ∃ π, EncodedFeasible elem T π ∧ encodedUtility π=v}

theorem encodedValues_exact (elem : Occ m → Fin (3*m)) (hm : 1≤m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    encodedValues elem T =
    CloneChain.expandedValues (fun _ _ : V m => 4*CloneChain.sourceDen m) (Arc elem)
      (CloneChain.coalitionPresent literalLen owner T) := by
  ext v
  constructor
  · rintro ⟨π,hπ,hv⟩
    exact ⟨decodePerm π,(encoded_feasible_iff elem T π).mp hπ,(encodedUtility_exact hm π).trans hv⟩
  · rintro ⟨σ,hσ,hv⟩
    refine ⟨encodePerm σ, (encoded_feasible_iff elem T (encodePerm σ)).mpr (by rwa [decode_encode]),?_⟩
    rw [← encodedUtility_exact hm,decode_encode,hv]

theorem encoded_graph_actual_value (elem : Occ m → Fin (3*m)) (hm : 1≤m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    IsGreatest (encodedValues elem T) (expandedValue elem (CloneChain.sourceDen m) literalLen T) := by
  rw [encodedValues_exact elem hm T]
  exact literal_actual_weighted_optimum elem hm T

end X3CGraph

#print axioms X3CGraph.decodePerm
#print axioms X3CGraph.encodePerm
#print axioms X3CGraph.decode_at
#print axioms X3CGraph.decode_encode
#print axioms X3CGraph.decode_fixed_iff
#print axioms X3CGraph.EncodedFeasible
#print axioms X3CGraph.encoded_feasible_iff
#print axioms X3CGraph.encodedUtility
#print axioms X3CGraph.NodeSigma
#print axioms X3CGraph.sigmaNodeEquiv
#print axioms X3CGraph.encodedUtility_exact
#print axioms X3CGraph.encodedValues
#print axioms X3CGraph.encodedValues_exact
#print axioms X3CGraph.encoded_graph_actual_value
