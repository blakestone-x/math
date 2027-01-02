import Regular

namespace TreeNormalized
open TreeProfile Matrix
noncomputable section
attribute [local instance] Classical.propDecidable

theorem outerRoot_adjugate {K:Type*} [CommRing K] (x:K) (cs:List (Child K)) :
    (outerRoot x cs).adjugate (Sum.inl ()) (Sum.inl ())=(forestMatrix cs).det := by
  rw [Matrix.adjugate_apply]
  have he:(outerRoot x cs).updateRow (Sum.inl ()) (Pi.single (Sum.inl ()) 1) =
      Matrix.fromBlocks (1:Matrix Unit Unit K) 0 (forestRow cs)ᵀ (forestMatrix cs) := by
    ext i j
    cases i <;> cases j <;> simp [outerRoot,Matrix.updateRow_apply,Matrix.fromBlocks]
  rw [he,Matrix.det_fromBlocks_zero₁₂,Matrix.det_one,one_mul]

def assembledAliveBranch {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Branch K)) : Branch K :=
  let e:=Fintype.equivFin (Unit⊕ForestIndex (bs.map (branchAttached z)))
  {n:=Fintype.card (Unit⊕ForestIndex (bs.map (branchAttached z))),
    absent:=Matrix.reindex e e (assembledMatrix x z 0 bs),
    present:=Matrix.reindex e e (assembledMatrix x z 1 bs),
    survivingRoot:=some (e (Sum.inl ()))}

def assembledDeletedBranch {K:Type*} [Field K] (bs:List (Branch K)) : Branch K :=
  let e:=Fintype.equivFin (ForestIndex (bs.map branchDetached))
  {n:=Fintype.card (ForestIndex (bs.map branchDetached)),
    absent:=Matrix.reindex e e (rootRemovedMatrix bs),
    present:=Matrix.reindex e e (rootRemovedMatrix bs),
    survivingRoot:=none}

theorem assembledAlive_F0 {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Branch K)) :
    branchF0 (assembledAliveBranch x z bs)=(assembledMatrix x z 0 bs).det :=
  Matrix.det_reindex_self _ _

theorem assembledAlive_F1 {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Branch K)) :
    branchF1 (assembledAliveBranch x z bs)=(assembledMatrix x z 1 bs).det :=
  Matrix.det_reindex_self _ _

theorem assembledAlive_B {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Branch K)) :
    branchB (assembledAliveBranch x z bs)=(forestMatrix (bs.map (branchAttached z))).det := by
  unfold branchB assembledAliveBranch
  dsimp
  rw [Matrix.adjugate_submatrix_equiv_self,Matrix.submatrix_apply]
  simp only [Equiv.symm_apply_apply]
  exact outerRoot_adjugate _ _

theorem assembledDeleted_F0 {K:Type*} [Field K] (bs:List (Branch K)) :
    branchF0 (assembledDeletedBranch bs)=(rootRemovedMatrix bs).det :=
  Matrix.det_reindex_self _ _

theorem assembledDeleted_F1 {K:Type*} [Field K] (bs:List (Branch K)) :
    branchF1 (assembledDeletedBranch bs)=(rootRemovedMatrix bs).det :=
  Matrix.det_reindex_self _ _

theorem assembledDeleted_B {K:Type*} [Field K] (bs:List (Branch K)) :
    branchB (assembledDeletedBranch bs)=0 := rfl

theorem rawProduct_regular (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) :
    Regular (rawProduct bs) := by
  induction bs with
  | nil=>exact regular_one
  | cons b bs ih=>
    change Regular (raw b*rawProduct bs)
    exact regular_mul (h b (by simp)) (ih (fun a ha=>h a (by simp [ha])))

theorem rootAlive_raw_actual {K:Type*} [Field K] (x:ℕ→K) (z:K) (bs:List (Valid K)) :
    rootAlive x z (rawProduct bs) =
      (1,(assembledMatrix x z 0 (bs.map Subtype.val)).det,
        (assembledMatrix x z 1 (bs.map Subtype.val)).det,
        (forestMatrix ((bs.map Subtype.val).map (branchAttached z))).det) := by
  rw [←raw_restored 1 bs]
  exact rootReadAlive_actual x z 1 bs

theorem rootDeleted_raw_actual {K:Type*} [Field K] (bs:List (Valid K)) :
    rootDeleted (rawProduct bs)=
      (0,(rootRemovedMatrix (bs.map Subtype.val)).det,(rootRemovedMatrix (bs.map Subtype.val)).det,0) := by
  rw [←raw_restored 1 bs]
  exact rootReadDeleted_actual 1 bs

def validAlive (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) : Valid DegreeField := by
  have hr:=rootAlive_regular (rawProduct_regular bs h)
  rw [rootAlive_raw_actual] at hr
  refine ⟨assembledAliveBranch degreeFieldVar edgeFieldVar (bs.map Subtype.val),?_,?_⟩
  · rw [assembledAlive_F0]
    exact specializes_nonzero hr.1 one_ne_zero
  · rw [assembledAlive_F1]
    exact specializes_nonzero hr.2.1 one_ne_zero

def validDeleted (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) : Valid DegreeField := by
  have hr:=rootDeleted_regular (rawProduct_regular bs h)
  rw [rootDeleted_raw_actual] at hr
  refine ⟨assembledDeletedBranch (bs.map Subtype.val),?_,?_⟩
  · rw [assembledDeleted_F0]
    exact specializes_nonzero hr.1 one_ne_zero
  · rw [assembledDeleted_F1]
    exact specializes_nonzero hr.2.1 one_ne_zero

theorem validAlive_output (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) :
    actualOutput (validAlive bs h)=rootAlive degreeFieldVar edgeFieldVar (rawProduct bs) := by
  rw [rootAlive_raw_actual]
  unfold actualOutput
  change ((1:ℤ),branchF0 (assembledAliveBranch degreeFieldVar edgeFieldVar (bs.map Subtype.val)),
    branchF1 (assembledAliveBranch degreeFieldVar edgeFieldVar (bs.map Subtype.val)),
    branchB (assembledAliveBranch degreeFieldVar edgeFieldVar (bs.map Subtype.val)))=_
  rw [assembledAlive_F0,assembledAlive_F1,assembledAlive_B]

theorem validDeleted_output (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) :
    actualOutput (validDeleted bs h)=rootDeleted (rawProduct bs) := by
  rw [rootDeleted_raw_actual]
  unfold actualOutput
  change ((0:ℤ),branchF0 (assembledDeletedBranch (bs.map Subtype.val)),
    branchF1 (assembledDeletedBranch (bs.map Subtype.val)),
    branchB (assembledDeletedBranch (bs.map Subtype.val)))=_
  rw [assembledDeleted_F0,assembledDeleted_F1,assembledDeleted_B]

theorem validAlive_regular (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) :
    Regular (raw (validAlive bs h)) := by
  have hr:=rootAlive_regular (rawProduct_regular bs h)
  have hh:=rawOfOutput_regular _ hr.1 hr.2.1 ⟨1,hr.2.2⟩
  rw [←validAlive_output bs h,rawOfOutput_valid] at hh
  exact hh.1

theorem validDeleted_regular (bs:List (Valid DegreeField)) (h:∀b∈bs,Regular (raw b)) :
    Regular (raw (validDeleted bs h)) := by
  have hr:=rootDeleted_regular (rawProduct_regular bs h)
  have hh:=rawOfOutput_regular _ hr.1 hr.2.1 ⟨0,hr.2.2⟩
  rw [←validDeleted_output bs h,rawOfOutput_valid] at hh
  exact hh.1

#print axioms outerRoot_adjugate
#print axioms assembledAlive_F0
#print axioms assembledAlive_F1
#print axioms assembledAlive_B
#print axioms assembledDeleted_F0
#print axioms assembledDeleted_F1
#print axioms assembledDeleted_B
#print axioms rawProduct_regular
#print axioms rootAlive_raw_actual
#print axioms rootDeleted_raw_actual
#print axioms validAlive_output
#print axioms validDeleted_output
#print axioms validAlive_regular
#print axioms validDeleted_regular

end
end TreeNormalized
