import Normalized
import FirstLevel

namespace TreeNormalized
open TreeProfile TreeAllocation TreeFirstLevel Matrix Finset
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

abbrev DegreePoly := MvPolynomial ℕ ℚ
abbrev DegreeField := FractionRing DegreePoly

def degreeVar (d:ℕ) : DegreePoly := MvPolynomial.X (d+1)
def edgeVar : DegreePoly := MvPolynomial.X 0

def allDiagEval : DegreePoly→+*ℚ :=
  MvPolynomial.eval₂Hom (RingHom.id ℚ) (fun d=>if d=0 then 0 else 1)

theorem allDiagEval_degree (d:ℕ) : allDiagEval (degreeVar d)=1 := by simp [allDiagEval,degreeVar]
theorem allDiagEval_edge : allDiagEval edgeVar=0 := by simp [allDiagEval,edgeVar]

def survives {L : Type*} {t:Shape} (f:Partial L (Vertex t)) (v:Vertex t) : Prop :=
  ¬∃i,f.1 i=some v

def Survivors {L : Type*} {t:Shape} (f:Partial L (Vertex t)) := {v:Vertex t // survives f v}

instance {L : Type*} {t:Shape} (f:Partial L (Vertex t)) : Fintype (Survivors f) := by
  unfold Survivors
  infer_instance

def deletedDegree {L : Type*} {t:Shape} (f:Partial L (Vertex t)) (v:Survivors f) : ℕ :=
  (univ.filter (fun w:Survivors f=>Adj t v.1 w.1)).card

def deletedPencil {L R : Type*} [CommRing R] {t:Shape}
    (x:ℕ→R) (z:R) (f:Partial L (Vertex t)) (parent:Bool) :
    Matrix (Survivors f) (Survivors f) R :=
  fun i j=>if i=j then x (deletedDegree f i+(if parent && decide (i.1=root t) then 1 else 0))
    else if Adj t i.1 j.1 then z else 0

theorem deletedPencil_identity {L : Type*} {t:Shape} (f:Partial L (Vertex t)) (parent:Bool) :
    (deletedPencil degreeVar edgeVar f parent).map allDiagEval=1 := by
  ext i j
  change allDiagEval (deletedPencil degreeVar edgeVar f parent i j) = _
  unfold deletedPencil
  by_cases h:i=j
  · subst j; rw [if_pos rfl,allDiagEval_degree,Matrix.one_apply_eq]
  · rw [if_neg h,Matrix.one_apply_ne h]
    split <;> simp [allDiagEval_edge]

theorem deletedPencil_nonzero {L : Type*} {t:Shape} (f:Partial L (Vertex t)) (parent:Bool) :
    (deletedPencil degreeVar edgeVar f parent).det≠0 := by
  intro h
  have he:allDiagEval ((deletedPencil degreeVar edgeVar f parent).det)=1 := by
    rw [RingHom.map_det]
    change ((deletedPencil degreeVar edgeVar f parent).map allDiagEval).det=1
    rw [deletedPencil_identity,Matrix.det_one]
  rw [h,map_zero] at he
  exact zero_ne_one he

theorem deletedPencil_map {L R S : Type*} [CommRing R] [CommRing S] {t:Shape}
    (x:ℕ→R) (z:R) (f:Partial L (Vertex t)) (parent:Bool) (φ:R→+*S) :
    (deletedPencil x z f parent).map φ=deletedPencil (φ ∘ x) (φ z) f parent := by
  ext i j
  change φ (deletedPencil x z f parent i j)=deletedPencil (φ ∘ x) (φ z) f parent i j
  unfold deletedPencil
  split <;> try rfl
  split <;> simp

def degreeFieldVar (d:ℕ) : DegreeField := algebraMap DegreePoly DegreeField (degreeVar d)
def edgeFieldVar : DegreeField := algebraMap DegreePoly DegreeField edgeVar

theorem deletedPencil_field_nonzero {L : Type*} {t:Shape} (f:Partial L (Vertex t)) (parent:Bool) :
    (deletedPencil degreeFieldVar edgeFieldVar f parent).det≠0 := by
  let φ:=algebraMap DegreePoly DegreeField
  have he:(deletedPencil degreeVar edgeVar f parent).map φ=deletedPencil degreeFieldVar edgeFieldVar f parent :=
    deletedPencil_map _ _ _ _ _
  rw [←he]
  change (φ.mapMatrix (deletedPencil degreeVar edgeVar f parent)).det≠0
  rw [←RingHom.map_det]
  exact (map_ne_zero_iff φ (IsFractionRing.injective DegreePoly DegreeField)).2 (deletedPencil_nonzero f parent)

def deletedBranch {L : Type*} {t:Shape} (f:Partial L (Vertex t)) : Branch DegreeField :=
  let e:=Fintype.equivFin (Survivors f)
  {n:=Fintype.card (Survivors f),
   absent:=Matrix.reindex e e (deletedPencil degreeFieldVar edgeFieldVar f false),
   present:=Matrix.reindex e e (deletedPencil degreeFieldVar edgeFieldVar f true),
   survivingRoot:= if h:survives f (root t) then some (e ⟨root t,h⟩) else none}

theorem deletedBranch_F0 {L : Type*} {t:Shape} (f:Partial L (Vertex t)) :
    branchF0 (deletedBranch f)=(deletedPencil degreeFieldVar edgeFieldVar f false).det := by
  unfold branchF0 deletedBranch
  exact Matrix.det_reindex_self _ _

theorem deletedBranch_F1 {L : Type*} {t:Shape} (f:Partial L (Vertex t)) :
    branchF1 (deletedBranch f)=(deletedPencil degreeFieldVar edgeFieldVar f true).det := by
  unfold branchF1 deletedBranch
  exact Matrix.det_reindex_self _ _

theorem deletedBranch_B_survived {L : Type*} {t:Shape} (f:Partial L (Vertex t))
    (h:survives f (root t)) :
    branchB (deletedBranch f)=(deletedPencil degreeFieldVar edgeFieldVar f true).adjugate ⟨root t,h⟩ ⟨root t,h⟩ := by
  unfold branchB deletedBranch
  dsimp
  rw [dif_pos h]
  simp [Matrix.reindex_apply]

theorem deletedBranch_B_removed {L : Type*} {t:Shape} (f:Partial L (Vertex t))
    (h:¬survives f (root t)) : branchB (deletedBranch f)=0 := by
  unfold branchB deletedBranch
  dsimp
  rw [dif_neg h]
  rfl

def deletedValid {L : Type*} {t:Shape} (f:Partial L (Vertex t)) : Valid DegreeField :=
  ⟨deletedBranch f,by rw [deletedBranch_F0]; exact deletedPencil_field_nonzero f false,
    by rw [deletedBranch_F1]; exact deletedPencil_field_nonzero f true⟩

#print axioms allDiagEval_degree
#print axioms allDiagEval_edge
#print axioms deletedPencil_identity
#print axioms deletedPencil_nonzero
#print axioms deletedPencil_map
#print axioms deletedPencil_field_nonzero
#print axioms deletedBranch_F0
#print axioms deletedBranch_F1
#print axioms deletedBranch_B_survived
#print axioms deletedBranch_B_removed

theorem survives_empty {L:Type*} (t:Shape) (v:Vertex t) :
    survives (emptyPartial L (Vertex t)) v := by simp [survives,emptyPartial]

def noDeleteEquiv (L:Type*) (t:Shape) : Survivors (emptyPartial L (Vertex t)) ≃ Vertex t where
  toFun v:=v.1
  invFun v:=⟨v,survives_empty t v⟩
  left_inv _:=Subtype.ext rfl
  right_inv _:=rfl

theorem noDelete_degree {L:Type*} {t:Shape} (v:Survivors (emptyPartial L (Vertex t))) :
    deletedDegree (emptyPartial L (Vertex t)) v = degree t v.1 := by
  unfold deletedDegree degree
  apply Finset.card_bijective (noDeleteEquiv L t) (noDeleteEquiv L t).bijective
  intro i
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,mem_neighbors,noDeleteEquiv,Equiv.coe_fn_mk]

theorem deletedPencil_noDelete {L R:Type*} [CommRing R] (t:Shape) (x:ℕ→R) (z:R) (parent:Bool) :
    Matrix.reindex (noDeleteEquiv L t) (noDeleteEquiv L t)
      (deletedPencil x z (emptyPartial L (Vertex t)) parent)=actualPencil x z t parent := by
  ext i j
  rw [Matrix.reindex_apply,Matrix.submatrix_apply]
  have he : (noDeleteEquiv L t).symm i=(noDeleteEquiv L t).symm j ↔ i=j :=
    (noDeleteEquiv L t).symm.injective.eq_iff
  unfold deletedPencil actualPencil
  simp only [he,noDelete_degree,degreePlus]
  change (if i=j then x (degree t i+(if parent && decide (i=root t) then 1 else 0)) else if Adj t i j then z else 0)=_
  cases parent <;> by_cases h:i=root t <;> simp [h]

theorem deletedPencil_noDelete_det {L R:Type*} [CommRing R] (t:Shape) (x:ℕ→R) (z:R) (parent:Bool) :
    (deletedPencil x z (emptyPartial L (Vertex t)) parent).det=(actualPencil x z t parent).det := by
  rw [←Matrix.det_reindex_self (noDeleteEquiv L t),deletedPencil_noDelete]

theorem deletedBranch_empty_F0 (L:Type*) (t:Shape) :
    branchF0 (deletedBranch (emptyPartial L (Vertex t)))=(actualPencil degreeFieldVar edgeFieldVar t false).det := by
  rw [deletedBranch_F0,deletedPencil_noDelete_det]

theorem deletedBranch_empty_F1 (L:Type*) (t:Shape) :
    branchF1 (deletedBranch (emptyPartial L (Vertex t)))=(actualPencil degreeFieldVar edgeFieldVar t true).det := by
  rw [deletedBranch_F1,deletedPencil_noDelete_det]

theorem deletedBranch_empty_B (L:Type*) (t:Shape) :
    branchB (deletedBranch (emptyPartial L (Vertex t)))=
      (actualPencil degreeFieldVar edgeFieldVar t true).adjugate (root t) (root t) := by
  rw [deletedBranch_B_survived _ (survives_empty t (root t))]
  have he:=congrArg (fun A:Matrix (Vertex t) (Vertex t) DegreeField=>A.adjugate (root t) (root t))
    (deletedPencil_noDelete (L:=L) t degreeFieldVar edgeFieldVar true)
  change (Matrix.reindex (noDeleteEquiv L t) (noDeleteEquiv L t)
    (deletedPencil degreeFieldVar edgeFieldVar (emptyPartial L (Vertex t)) true)).adjugate (root t) (root t)=_ at he
  rw [Matrix.adjugate_reindex,Matrix.reindex_apply,Matrix.submatrix_apply] at he
  exact he

theorem deletedBranch_empty_eta (L:Type*) (t:Shape) :
    (deletedBranch (emptyPartial L (Vertex t))).survivingRoot.isSome=true := by
  unfold deletedBranch
  dsimp
  rw [dif_pos (survives_empty t (root t))]
  rfl

theorem arbitrary_base_pencils {R:Type*} [CommRing R] [Algebra ℚ R] (x:ℕ→R) (z:R) :
    (actualPencil x z L0 false).det=(actualPencil x z L1 false).det ∧
    (actualPencil x z L0 true).det=(actualPencil x z L1 true).det ∧
    (actualPencil x z L0 true).adjugate (root L0) (root L0)=
      (actualPencil x z L1 true).adjugate (root L1) (root L1) := by
  let φ:TreeProfile.Poly→+*R := MvPolynomial.eval₂Hom (algebraMap ℚ R)
    (fun i=>if i=0 then x 1 else if i=1 then x 3 else if i=2 then z else x 2)
  have ha:φ aP=x 1 := by simp [φ,aP]
  have hb:φ bP=x 3 := by simp [φ,bP]
  have hz:φ zP=z := by simp [φ,zP]
  have hc:φ cP=x 2 := by simp [φ,cP]
  have h0:=congrArg φ base_actual_root_absent
  rw [RingHom.map_det,RingHom.map_det] at h0
  change ((rootChanged aP bP zP cP L0).map φ).det=((rootChanged aP bP zP cP L1).map φ).det at h0
  rw [rootChanged_map,rootChanged_map,ha,hb,hz,hc] at h0
  have h1:=congrArg φ base_actual_universal.1
  rw [RingHom.map_det,RingHom.map_det] at h1
  change ((treeMatrix aP bP zP L0).map φ).det=((treeMatrix aP bP zP L1).map φ).det at h1
  rw [treeMatrix_map,treeMatrix_map,ha,hb,hz] at h1
  have hB:=congrArg φ base_actual_universal.2
  rw [boundary_map,boundary_map,ha,hb,hz] at hB
  have hL0: actualPencil x z L0 false=rootChanged (x 1) (x 3) z (x 2) L0 :=
    actualPencil_absent_node _ _ _ _
  have hL1: actualPencil x z L1 false=rootChanged (x 1) (x 3) z (x 2) L1 :=
    actualPencil_absent_node _ _ _ _
  rw [hL0,hL1,actualPencil_present,actualPencil_present,adjugate_root,adjugate_root]
  exact ⟨h0,h1,hB⟩

theorem base_raw_unmarked_equal (L:Type*) :
    raw (deletedValid (emptyPartial L (Vertex L0)))=raw (deletedValid (emptyPartial L (Vertex L1))) := by
  have h:=arbitrary_base_pencils degreeFieldVar edgeFieldVar
  have h0 : branchF0 (deletedBranch (emptyPartial L (Vertex L0)))=
      branchF0 (deletedBranch (emptyPartial L (Vertex L1))) := by rw [deletedBranch_empty_F0,deletedBranch_empty_F0,h.1]
  have h1 : branchF1 (deletedBranch (emptyPartial L (Vertex L0)))=
      branchF1 (deletedBranch (emptyPartial L (Vertex L1))) := by rw [deletedBranch_empty_F1,deletedBranch_empty_F1,h.2.1]
  have hB : branchB (deletedBranch (emptyPartial L (Vertex L0)))=
      branchB (deletedBranch (emptyPartial L (Vertex L1))) := by rw [deletedBranch_empty_B,deletedBranch_empty_B,h.2.2]
  unfold raw
  apply Prod.ext
  · change Multiplicative.ofAdd (if (deletedBranch (emptyPartial L (Vertex L0))).survivingRoot.isSome then (1:ℤ) else 0)=
      Multiplicative.ofAdd (if (deletedBranch (emptyPartial L (Vertex L1))).survivingRoot.isSome then (1:ℤ) else 0)
    rw [deletedBranch_empty_eta,deletedBranch_empty_eta]
  · apply Prod.ext
    · apply Units.ext
      exact h0
    · apply Prod.ext
      · apply Units.ext
        exact h1
      · change Multiplicative.ofAdd (branchB (deletedBranch (emptyPartial L (Vertex L0)))/branchF1 (deletedBranch (emptyPartial L (Vertex L0))))=
          Multiplicative.ofAdd (branchB (deletedBranch (emptyPartial L (Vertex L1)))/branchF1 (deletedBranch (emptyPartial L (Vertex L1))))
        rw [hB,h1]

#print axioms survives_empty
#print axioms noDelete_degree
#print axioms deletedPencil_noDelete
#print axioms deletedPencil_noDelete_det
#print axioms deletedBranch_empty_F0
#print axioms deletedBranch_empty_F1
#print axioms deletedBranch_empty_B
#print axioms deletedBranch_empty_eta
#print axioms arbitrary_base_pencils
#print axioms base_raw_unmarked_equal

end
end TreeNormalized
