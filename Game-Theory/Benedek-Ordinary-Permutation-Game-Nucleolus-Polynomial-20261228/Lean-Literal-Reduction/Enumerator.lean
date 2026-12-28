import SourceX3C
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.FinRange
import Mathlib.Data.Finset.Card

namespace X3CGraph
variable {m : ℕ}

local instance : DecidableEq (IndexedVertex m) := inferInstanceAs (DecidableEq ((Σ i : Owner m, Fin (literalLen i+1)) × Fin 2))

def sumList {A B : Type*} (as : List A) (bs : List B) : List (A⊕B) :=
  as.map Sum.inl ++ bs.map Sum.inr

theorem mem_sumList_inl {A B : Type*} (as : List A) (bs : List B) (a : A) :
    Sum.inl a ∈ sumList as bs ↔ a∈as := by simp [sumList]

theorem mem_sumList_inr {A B : Type*} (as : List A) (bs : List B) (b : B) :
    Sum.inr b ∈ sumList as bs ↔ b∈bs := by simp [sumList]

theorem nodup_sumList {A B : Type*} (as : List A) (bs : List B)
    (ha : as.Nodup) (hb : bs.Nodup) : (sumList as bs).Nodup := by
  unfold sumList
  rw [List.nodup_append]
  refine ⟨ha.map (fun _ _ h => Sum.inl.inj h),hb.map (fun _ _ h => Sum.inr.inj h),?_⟩
  intro x hx y hy hxy
  obtain ⟨a,_,ha'⟩ := List.mem_map.mp hx
  obtain ⟨b,_,hb'⟩ := List.mem_map.mp hy
  have hh : (Sum.inl a : A⊕B)=Sum.inr b := ha'.trans (hxy.trans hb'.symm)
  cases hh

def occurrenceList (m : ℕ) : List (Occ m) :=
  (List.finRange (3*m)).product (List.finRange 3)

theorem occurrenceList_complete (j : Occ m) : j∈occurrenceList m := by
  rcases j with ⟨a,b⟩
  exact List.mem_product.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩

theorem occurrenceList_nodup (m : ℕ) : (occurrenceList m).Nodup :=
  (List.nodup_finRange _).product (List.nodup_finRange _)

def ownerList (m : ℕ) : List (Owner m) :=
  sumList (List.finRange (3*m)) (sumList (List.finRange (6*m)) (occurrenceList m))

theorem ownerList_complete (i : Owner m) : i∈ownerList m := by
  rcases i with i | i | i <;> simp [ownerList,mem_sumList_inl,mem_sumList_inr,occurrenceList_complete]

theorem ownerList_nodup (m : ℕ) : (ownerList m).Nodup :=
  nodup_sumList _ _ (List.nodup_finRange _)
    (nodup_sumList _ _ (List.nodup_finRange _) (occurrenceList_nodup m))

def cloneList (m : ℕ) : List (CloneChain.CloneOwner (@literalLen m)) :=
  (ownerList m).sigma (fun i => List.finRange (literalLen i+1))

theorem cloneList_complete (c : CloneChain.CloneOwner (@literalLen m)) : c∈cloneList m := by
  rcases c with ⟨i,j⟩
  simp [cloneList,ownerList_complete]

theorem cloneList_nodup (m : ℕ) : (cloneList m).Nodup :=
  (ownerList_nodup m).sigma (fun _ => List.nodup_finRange _)

def vertexList (m : ℕ) : List (IndexedVertex m) :=
  (cloneList m).product (List.finRange 2)

theorem vertexList_complete (a : IndexedVertex m) : a∈vertexList m := by
  rcases a with ⟨c,j⟩
  exact List.mem_product.mpr ⟨cloneList_complete c,List.mem_finRange _⟩

theorem vertexList_nodup (m : ℕ) : (vertexList m).Nodup :=
  (cloneList_nodup m).product (List.nodup_finRange 2)

theorem vertexList_length (hm : 1≤m) : (vertexList m).length=7776*m*m*m := by
  rw [← List.toFinset_card_of_nodup (vertexList_nodup m)]
  have h : (vertexList m).toFinset=Finset.univ := by
    ext a
    simp [vertexList_complete]
  rw [h,Finset.card_univ,encoded_cardinality hm]

def pairList (m : ℕ) : List (IndexedVertex m × IndexedVertex m) :=
  (vertexList m).product (vertexList m)

theorem pairList_complete (p : IndexedVertex m × IndexedVertex m) : p∈pairList m := by
  rcases p with ⟨a,b⟩
  exact List.mem_product.mpr ⟨vertexList_complete a,vertexList_complete b⟩

theorem pairList_nodup (m : ℕ) : (pairList m).Nodup :=
  (vertexList_nodup m).product (vertexList_nodup m)

theorem pairList_length (hm : 1≤m) : (pairList m).length=(7776*m*m*m)^2 := by
  change ((vertexList m) ×ˢ (vertexList m)).length = (7776*m*m*m)^2
  rw [List.length_product,vertexList_length hm,pow_two]

def explicitEdgeList (elem : Occ m → Fin (3*m)) : List (IndexedVertex m × IndexedVertex m) :=
  (pairList m).filter (fun p => edgeBool elem p.1 p.2)

theorem explicitEdgeList_correct (elem : Occ m → Fin (3*m)) :
    (explicitEdgeList elem).toFinset=encodedEdges elem := by
  ext p
  simp [explicitEdgeList,encodedEdges,pairList_complete]

theorem explicitEdgeList_nodup (elem : Occ m → Fin (3*m)) : (explicitEdgeList elem).Nodup :=
  (pairList_nodup m).filter _

def explicitWeightedEdges (elem : Occ m → Fin (3*m)) :
    List ((IndexedVertex m × IndexedVertex m) × ℕ) :=
  (explicitEdgeList elem).map (fun p => (p,encodedWeight p.1))

theorem explicitWeightedEdges_correct (elem : Occ m → Fin (3*m))
    (p : IndexedVertex m × IndexedVertex m) (w : ℕ) :
    (p,w)∈explicitWeightedEdges elem ↔ p∈encodedEdges elem ∧ w=encodedWeight p.1 := by
  simp only [explicitWeightedEdges,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨q,hq,he,hw⟩
    subst q
    exact ⟨by rw [← explicitEdgeList_correct]; exact List.mem_toFinset.mpr hq,hw.symm⟩
  · rintro ⟨hp,rfl⟩
    exact ⟨p,List.mem_toFinset.mp (by rwa [explicitEdgeList_correct]),rfl,rfl⟩

theorem explicitWeightedEdges_length (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    (explicitWeightedEdges elem).length≤(7776*m*m*m)^2 := by
  simp only [explicitWeightedEdges,List.length_map]
  rw [← pairList_length hm]
  exact List.length_filter_le _ _

end X3CGraph

#print axioms X3CGraph.sumList
#print axioms X3CGraph.mem_sumList_inl
#print axioms X3CGraph.mem_sumList_inr
#print axioms X3CGraph.nodup_sumList
#print axioms X3CGraph.occurrenceList
#print axioms X3CGraph.occurrenceList_complete
#print axioms X3CGraph.occurrenceList_nodup
#print axioms X3CGraph.ownerList
#print axioms X3CGraph.ownerList_complete
#print axioms X3CGraph.ownerList_nodup
#print axioms X3CGraph.cloneList
#print axioms X3CGraph.cloneList_complete
#print axioms X3CGraph.cloneList_nodup
#print axioms X3CGraph.vertexList
#print axioms X3CGraph.vertexList_complete
#print axioms X3CGraph.vertexList_nodup
#print axioms X3CGraph.vertexList_length
#print axioms X3CGraph.pairList
#print axioms X3CGraph.pairList_complete
#print axioms X3CGraph.pairList_nodup
#print axioms X3CGraph.pairList_length
#print axioms X3CGraph.explicitEdgeList
#print axioms X3CGraph.explicitEdgeList_correct
#print axioms X3CGraph.explicitEdgeList_nodup
#print axioms X3CGraph.explicitWeightedEdges
#print axioms X3CGraph.explicitWeightedEdges_correct
#print axioms X3CGraph.explicitWeightedEdges_length
