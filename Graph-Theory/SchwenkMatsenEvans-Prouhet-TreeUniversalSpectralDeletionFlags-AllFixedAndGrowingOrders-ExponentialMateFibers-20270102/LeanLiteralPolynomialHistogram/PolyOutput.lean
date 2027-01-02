import GraphOutput
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def graphPolyOutput {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    ℤ×DegreePoly×DegreePoly×DegreePoly :=
  let A:=pencil g.adj g.rootPred degreeVar edgeVar f false
  let B:=pencil g.adj g.rootPred degreeVar edgeVar f true
  (if live f g.root then 1 else 0,A.det,B.det,
    if h:live f g.root then B.adjugate ⟨g.root,h⟩ ⟨g.root,h⟩ else 0)

def embedOutput (v:ℤ×DegreePoly×DegreePoly×DegreePoly) : RawOutput DegreeField :=
  (v.1,algebraMap DegreePoly DegreeField v.2.1,algebraMap DegreePoly DegreeField v.2.2.1,
    algebraMap DegreePoly DegreeField v.2.2.2)

theorem embedOutput_injective : Function.Injective embedOutput := by
  intro a b h
  have hi := IsFractionRing.injective DegreePoly DegreeField
  exact Prod.ext (congrArg (fun x:RawOutput DegreeField=>x.1) h) (Prod.ext (hi (congrArg (fun x:RawOutput DegreeField=>x.2.1) h))
    (Prod.ext (hi (congrArg (fun x:RawOutput DegreeField=>x.2.2.1) h))
      (hi (congrArg (fun x:RawOutput DegreeField=>x.2.2.2) h))))

theorem pencil_map {L V R S:Type*} [Fintype V] [CommRing R] [CommRing S]
    (A:V→V→Prop) (r:V→Prop) (x:ℕ→R) (z:R) (f:Partial L V) (p:Bool) (φ:R→+*S) :
    (pencil A r x z f p).map φ = pencil A r (φ ∘ x) (φ z) f p := by
  ext i j
  change φ (pencil A r x z f p i j)=_
  unfold pencil
  split <;> try rfl
  split <;> simp

theorem graphOutput_embed {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    graphOutput g f=embedOutput (graphPolyOutput g f) := by
  let φ:=algebraMap DegreePoly DegreeField
  have h0:(pencil g.adj g.rootPred degreeVar edgeVar f false).map φ=
      pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f false:=pencil_map _ _ _ _ _ _ _
  have h1:(pencil g.adj g.rootPred degreeVar edgeVar f true).map φ=
      pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f true:=pencil_map _ _ _ _ _ _ _
  have e0 : φ (pencil g.adj g.rootPred degreeVar edgeVar f false).det=
      (pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f false).det := by
    rw [RingHom.map_det]
    exact congrArg Matrix.det h0
  have e1 : φ (pencil g.adj g.rootPred degreeVar edgeVar f true).det=
      (pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f true).det := by
    rw [RingHom.map_det]
    exact congrArg Matrix.det h1
  by_cases h:live f g.root
  · have eB := congrArg (fun M:Matrix (Live f) (Live f) DegreeField=>M ⟨g.root,h⟩ ⟨g.root,h⟩)
      (φ.map_adjugate (pencil g.adj g.rootPred degreeVar edgeVar f true))
    change φ ((pencil g.adj g.rootPred degreeVar edgeVar f true).adjugate ⟨g.root,h⟩ ⟨g.root,h⟩)=_ at eB
    change _=((pencil g.adj g.rootPred degreeVar edgeVar f true).map φ).adjugate ⟨g.root,h⟩ ⟨g.root,h⟩ at eB
    rw [h1] at eB
    unfold graphOutput embedOutput graphPolyOutput
    dsimp
    simp only [if_pos h,dif_pos h]
    exact Prod.ext rfl (Prod.ext e0.symm (Prod.ext e1.symm eB.symm))
  · unfold graphOutput embedOutput graphPolyOutput
    dsimp
    simp only [if_neg h,dif_neg h,map_zero]
    exact Prod.ext rfl (Prod.ext e0.symm (Prod.ext e1.symm rfl))

def graphPolyCount {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (J:Finset L)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) : ℕ :=
  ((univ:Finset (Partial L (fullVertexType (Vertex L0) M ε))).filter
    (fun f=>TreeAllocation.support f=J ∧ graphPolyOutput (parityGraph M ε) f=z)).card

set_option maxHeartbeats 1000000 in
theorem graphPolyCount_eq {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (J:Finset L)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    graphPolyCount M ε J z=graphCount M ε J (embedOutput z) := by
  unfold graphPolyCount graphCount
  congr 1
  apply Finset.filter_congr
  intro f hf
  rw [graphOutput_embed,embedOutput_injective.eq_iff]

theorem actual_graph_polynomial_deletion_counts {L:Type*} [Fintype L] (M:ℕ) (J:Finset L) (hJ:J.card<M)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    graphPolyCount M true J z=graphPolyCount M false J z := by
  rw [graphPolyCount_eq,graphPolyCount_eq]
  exact actual_graph_deletion_counts M J hJ _

#print axioms embedOutput_injective
#print axioms pencil_map
#print axioms graphOutput_embed
#print axioms graphPolyCount_eq
#print axioms actual_graph_polynomial_deletion_counts

end
end TreeGraphBridge
