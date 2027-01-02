import MarkedAssembly
import Instantiation

namespace TreeNormalized
open TreeProfile TreeAllocation TreeFirstLevel Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def baseBranch0 {L:Type*} (f:Partial L (Vertex L0)) : Valid DegreeField := deletedValid f
def baseBranch1 {L:Type*} (f:Partial L (Vertex L0)) : Valid DegreeField := deletedValid (transportPartial baseVertexEquiv f)

def mixedBranch {L:Type*} (M s i:ℕ) (f:Partial L (Vertex L0)) : Valid DegreeField :=
  if i<M-s then baseBranch0 f else baseBranch1 f

theorem mixedBranch_regular {L:Type*} (M s i:ℕ) (f:Partial L (Vertex L0)) :
    Regular (raw (mixedBranch M s i f)) := by
  unfold mixedBranch baseBranch0 baseBranch1
  split <;> exact deletedRaw_regular _

theorem mixedBranch_normalized {L:Type*} (M s i:ℕ) (f:Partial L (Vertex L0)) :
    normalized (baseGroup L) (mixedBranch M s i f)=mixedProfile baseProfile0 baseProfile1 M s i f := by
  unfold mixedBranch mixedProfile
  split <;> rfl

def firstActualBranch {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) : Valid DegreeField :=
  assembleMarked (mixedBranch M s) (mixedBranch_regular M s) M f

theorem firstActualBranch_regular {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    Regular (raw (firstActualBranch M s f)) :=
  assembleMarked_regular _ _ _ _

theorem firstActualBranch_normalized {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    normalized (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (firstActualBranch M s f)=
      firstLevelProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M) M s f := by
  unfold firstActualBranch
  rw [assembleMarked_normalized]
  unfold firstLevelProfile degreeFirstAlive degreeFirstDeleted
  have he:(fun i (f:Partial L (Vertex L0))=>normalized (baseGroup L) (mixedBranch M s i f))=
      mixedProfile baseProfile0 baseProfile1 M s := by
    funext i f
    exact mixedBranch_normalized M s i f
  rw [he]

def parityActualChild {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (i:ℕ)
    (f:Partial L (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i)) :
    Valid DegreeField :=
  firstActualBranch M (copyType (paritySet M ε) M i) f

theorem parityActualChild_regular {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (i:ℕ)
    (f:Partial L (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i)) :
    Regular (raw (parityActualChild M ε i f)) :=
  firstActualBranch_regular _ _ _

def parityActualBranch {L:Type*} [Fintype L] (M:ℕ) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) : Valid DegreeField :=
  assembleMarked (parityActualChild M ε) (parityActualChild_regular M ε) (paritySize M ε) f

theorem parityActualBranch_output {L:Type*} [Fintype L] (M:ℕ) (hM:0<M) (ε:Bool)
    (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    actualOutput (parityActualBranch M ε f)=
      twoLevelRootProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
        (degreeSecondAlive L M) (degreeSecondDeleted L M) M ε f := by
  unfold parityActualBranch
  rw [assembleMarked_output (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M)]
  unfold twoLevelRootProfile parityProfile degreeSecondAlive degreeSecondDeleted
  have he:(fun i (f:Partial L (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i))=>normalized (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M)
      (parityActualChild M ε i f)) =
      (fun i f=>firstLevelProfile baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M) M
        (copyType (paritySet M ε) M i) f) := by
    funext i f
    exact firstActualBranch_normalized M _ f
  rw [he]
  have hn:paritySize M ε=paritySize M true := by cases ε <;> simp [paritySize_equal M hM]
  have h0 : rootReadAlive degreeFieldVar edgeFieldVar (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M ε) =
      rootReadAlive degreeFieldVar edgeFieldVar (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M true) := by rw [hn]
  have h1 : rootReadDeleted (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M ε) =
      rootReadDeleted (firstBase degreeFieldVar edgeFieldVar (baseGroup L) M) (paritySize M true) := by rw [hn]
  rw [h0,h1]
  by_cases hh:TreeAllocation.support (left f)=∅
  · simp only [rootedProfile,if_pos hh]
    rfl
  · simp only [rootedProfile,if_neg hh]
    rfl

def determinantCount {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (J:Finset L) (z:RawOutput DegreeField) : ℕ :=
  ((univ:Finset (Partial L (fullVertexType (Vertex L0) M ε))).filter
      (fun f=>TreeAllocation.support f=J ∧ actualOutput (parityActualBranch M ε f)=z)).card

theorem determinantCount_match {L:Type*} [Fintype L] (M:ℕ) (hM:0<M) (ε:Bool) (J:Finset L) (z:RawOutput DegreeField) :
    determinantCount M ε J z=
      twoLevelCount baseProfile0 baseProfile1 (degreeFirstAlive L M) (degreeFirstDeleted L M)
        (degreeSecondAlive L M) (degreeSecondDeleted L M) M ε J z := by
  unfold determinantCount twoLevelCount
  congr 1
  apply Finset.filter_congr
  intro f hf
  rw [parityActualBranch_output M hM ε f]
  exact Iff.rfl

theorem actual_recursive_determinant_counts {L:Type*} [Fintype L] (M:ℕ) (J:Finset L) (hJ:J.card<M)
    (z:RawOutput DegreeField) :
    determinantCount M true J z=determinantCount M false J z := by
  rw [determinantCount_match M (by omega) true,determinantCount_match M (by omega) false]
  exact actual_base_two_level_count M J hJ z

#print axioms mixedBranch_regular
#print axioms mixedBranch_normalized
#print axioms firstActualBranch_regular
#print axioms firstActualBranch_normalized
#print axioms parityActualChild_regular
#print axioms parityActualBranch_output
#print axioms determinantCount_match
#print axioms actual_recursive_determinant_counts

end
end TreeNormalized
