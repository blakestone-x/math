import Context
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def markedImage {L V:Type*} [Fintype V] (f:Partial L V) : Finset V :=
  univ.filter (fun v=>∃l,f.1 l=some v)

theorem live_iff_notMem_image {L V:Type*} [Fintype V] (f:Partial L V) (v:V) :
    live f v ↔ v∉markedImage f := by simp [live,markedImage]

def canonicalPartial {V:Type*} (S:Finset V) : Partial S V :=
  ⟨fun a=>some a.1,by
    intro i j v hi hj
    exact Subtype.ext ((Option.some.inj hi).trans (Option.some.inj hj).symm)⟩

theorem canonical_image {V:Type*} [Fintype V] (S:Finset V) :
    markedImage (canonicalPartial S)=S := by
  ext v
  simp only [markedImage,mem_filter,mem_univ,true_and]
  constructor
  · rintro ⟨i,hi⟩
    change some i.1=some v at hi
    exact Option.some.inj hi ▸ i.2
  · intro h
    exact ⟨⟨v,h⟩,rfl⟩

def liveImageEquiv {L K V:Type*} [Fintype V] (f:Partial L V) (q:Partial K V)
    (h:markedImage f=markedImage q) : Live f ≃ Live q :=
  {toFun:=fun v=>⟨v.1,(live_iff_notMem_image q v.1).2 (h ▸ (live_iff_notMem_image f v.1).1 v.2)⟩,
   invFun:=fun v=>⟨v.1,(live_iff_notMem_image f v.1).2 (h.symm ▸ (live_iff_notMem_image q v.1).1 v.2)⟩,
   left_inv:=fun _=>Subtype.ext rfl,right_inv:=fun _=>Subtype.ext rfl}

theorem image_degree {L K V:Type*} [Fintype V] (A:V→V→Prop) (f:Partial L V) (q:Partial K V)
    (h:markedImage f=markedImage q) (v:Live f) :
    degree A f v=degree A q (liveImageEquiv f q h v) := by
  unfold degree
  let e:=liveImageEquiv f q h
  exact Fintype.card_congr
    {toFun:=fun w=>⟨e w.1,w.2⟩,invFun:=fun w=>⟨e.symm w.1,w.2⟩,
      left_inv:=fun w=>Subtype.ext (e.symm_apply_apply _),
      right_inv:=fun w=>Subtype.ext (e.apply_symm_apply _)}

theorem image_pencil {L K V R:Type*} [Fintype V] [CommRing R] (A:V→V→Prop) (r:V→Prop)
    (x:ℕ→R) (z:R) (f:Partial L V) (q:Partial K V)
    (h:markedImage f=markedImage q) (p:Bool) :
    Matrix.reindex (liveImageEquiv f q h) (liveImageEquiv f q h) (pencil A r x z f p)=pencil A r x z q p := by
  ext i j
  let e:=liveImageEquiv f q h
  change pencil A r x z f p (e.symm i) (e.symm j)=_
  unfold pencil
  have he:e.symm i=e.symm j↔i=j:=e.symm.injective.eq_iff
  rw [image_degree A f q h, e.apply_symm_apply,he]
  rfl

theorem graphPolyOutput_image {L K V:Type*} [Fintype V] (g:RootedGraph V)
    (f:Partial L V) (q:Partial K V) (h:markedImage f=markedImage q) :
    graphPolyOutput g f=graphPolyOutput g q := by
  let e:=liveImageEquiv f q h
  have h0:=image_pencil g.adj g.rootPred degreeVar edgeVar f q h false
  have h1:=image_pencil g.adj g.rootPred degreeVar edgeVar f q h true
  have hd0:=congrArg Matrix.det h0
  have hd1:=congrArg Matrix.det h1
  rw [Matrix.det_reindex_self] at hd0 hd1
  have hl:live f g.root ↔ live q g.root := by
    rw [live_iff_notMem_image,live_iff_notMem_image,h]
  unfold graphPolyOutput
  dsimp
  rw [hd0,hd1]
  by_cases hf:live f g.root
  · have hq:=hl.1 hf
    simp only [if_pos hf,if_pos hq,dif_pos hf,dif_pos hq]
    have hh:=congrArg (fun A:Matrix (Live q) (Live q) DegreePoly=>A.adjugate ⟨g.root,hq⟩ ⟨g.root,hq⟩) h1
    change (Matrix.reindex e e _).adjugate ⟨g.root,hq⟩ ⟨g.root,hq⟩=_ at hh
    rw [Matrix.adjugate_reindex,Matrix.reindex_apply,Matrix.submatrix_apply] at hh
    exact Prod.ext rfl (Prod.ext rfl (Prod.ext rfl hh))
  · have hq:¬live q g.root:=fun hq=>hf (hl.2 hq)
    simp [hf,hq]

def graphSetOutput {V:Type*} [Fintype V] (g:RootedGraph V) (S:Finset V) :
    ℤ×DegreePoly×DegreePoly×DegreePoly :=
  graphPolyOutput g (canonicalPartial S)

theorem graphSetOutput_eq {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    graphPolyOutput g f=graphSetOutput g (markedImage f) :=
  graphPolyOutput_image g f _ (canonical_image _).symm

#print axioms live_iff_notMem_image
#print axioms canonical_image
#print axioms liveImageEquiv
#print axioms image_degree
#print axioms image_pencil
#print axioms graphPolyOutput_image
#print axioms graphSetOutput_eq

end
end TreeGraphBridge
