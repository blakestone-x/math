import Dowker.WalkGenerators
namespace Dowker
variable {F : Type*} [Field F] {V W I : Type*} (C : Cover V I) (D : Cover W I)
variable (f : V→W) (hE : ∀ u v,C.E u v→D.E (f u) (f v))
variable (hmem : ∀ i v,C.member i v→D.member i (f v))

noncomputable def vertexMap : Vertex F V→ₗ[F]Vertex F W := extend (fun v=>vertex (f v))
noncomputable def chainMap : Chain F V→ₗ[F]Chain F W := extend (fun p : V×V=>edge (f p.1) (f p.2))

theorem chainMap_edge (u v : V) : chainMap (F:=F) f (edge u v)=edge (f u) (f v) :=
  extend_single _ _

theorem vertexMap_vertex (v : V) : vertexMap (F:=F) f (vertex v)=vertex (f v) :=
  extend_single _ _

theorem chainMap_boundary {E : V→V→Prop} (c : Chain F V) (hc : c∈spanEdges E) :
    boundary (chainMap f c)=vertexMap f (boundary c) := by
  apply span_equal (E:=E) (boundary.comp (chainMap f)) ((vertexMap f).comp boundary) _ c hc
  intro u v _
  simp only [LinearMap.comp_apply,chainMap_edge,boundary_edge,map_sub,vertexMap_vertex]

theorem chainMap_span {E : V→V→Prop} {E' : W→W→Prop}
    (hm : ∀ u v,E u v→E' (f u) (f v)) (c : Chain F V) (hc : c∈spanEdges E) :
    chainMap f c∈spanEdges E' := by
  apply span_rule (chainMap f) _ _ c hc
  intro u v hu
  rw [chainMap_edge]
  exact edge_mem _ (hm u v hu)

theorem chainMap_cycles {E : V→V→Prop} {E' : W→W→Prop}
    (hm : ∀ u v,E u v→E' (f u) (f v)) (c : Chain F V) (hc : c∈cycles E) :
    chainMap f c∈cycles E' := by
  refine ⟨chainMap_span f hm c hc.1,?_⟩
  change boundary (chainMap f c)=0
  rw [chainMap_boundary f c hc.1,show boundary c=0 from hc.2,map_zero]

include hE hmem
set_option linter.unusedSectionVars false
theorem mapInternal (i : I) : ∀ u v,internal C i u v→ internal D i (f u) (f v) :=
  fun u v h=>⟨hE u v h.1,hmem i u h.2.1,hmem i v h.2.2⟩

theorem mapUnion : ∀ u v,unionEdge C u v→unionEdge D (f u) (f v) :=
  fun u v ⟨i,h⟩=>⟨i,mapInternal C D f hE hmem i u v h⟩

theorem mapK : (K (F:=F) C) ≤ (K D).comap (chainMap f) := by
  apply Submodule.span_le.mpr
  rintro c (⟨i,hi⟩|⟨i,j,x,y,p,q,hix,hjx,hiy,hjy,hp,hq,hpb,hqb,rfl⟩)
  · exact internal_cycle_mem D i (chainMap_cycles f (mapInternal C D f hE hmem i) c hi)
  · change chainMap f (p-q)∈K D
    rw [map_sub]
    apply pair_mem D i j (f x) (f y) _ _ (hmem i x hix) (hmem j x hjx) (hmem i y hiy) (hmem j y hjy)
      (chainMap_span f (mapInternal C D f hE hmem i) p hp)
      (chainMap_span f (mapInternal C D f hE hmem j) q hq)
    · rw [chainMap_boundary f p hp,hpb,map_sub,vertexMap_vertex,vertexMap_vertex]
    · rw [chainMap_boundary f q hq,hqb,map_sub,vertexMap_vertex,vertexMap_vertex]

theorem mapB : (B (F:=F) C) ≤ B D := by
  apply Submodule.span_le.mpr
  rintro c ⟨i,j,k,⟨v,hi,hj,hk⟩,rfl⟩
  exact tri_mem D ⟨f v,hmem i v hi,hmem j v hj,hmem k v hk⟩

noncomputable def changeAttach : Vertex F V→ₗ[F]Chain F I :=
  extend (fun v=>edge (label C v) (label D (f v)))

theorem q_natural_edge {u v : V} (h : unionEdge C u v) :
    nQ (F:=F) D (q D (chainMap f (edge u v))) =
      nQ D (q C (edge u v))+nQ D (changeAttach C D f (boundary (edge u v))) := by
  let i := edgeLabel C h
  have hi := edgeLabel_mem C h
  have hDi := mapInternal C D f hE hmem i u v hi
  rw [chainMap_edge,q_internal_edge D i hDi,q_on_edge C h,map_add]
  simp only [boundary_edge,map_sub,changeAttach,vertex,extend_single]
  have hu := nQ_tri (F:=F) D (i:=i) (j:=label C u) (k:=label D (f u))
    ⟨f u,hDi.2.1,hmem _ _ (label_mem C u),label_mem D (f u)⟩
  have hv := nQ_tri (F:=F) D (i:=i) (j:=label C v) (k:=label D (f v))
    ⟨f v,hDi.2.2,hmem _ _ (label_mem C v),label_mem D (f v)⟩
  have hr := nQ_rev (F:=F) D (i:=label C u) (j:=i)
    ⟨f u,hmem _ _ (label_mem C u),hDi.2.1⟩
  change nQ D (edge i (label D (f v)))-nQ D (edge i (label D (f u)))=
    nQ D (edge (label C u) i)+nQ D (edge i (label C v))+
      (nQ D (edge (label C v) (label D (f v)))-nQ D (edge (label C u) (label D (f u))))
  rw [←hu,←hv]
  calc _ = nQ D (edge (label C u) i)+nQ D (edge i (label C v))+
      (nQ D (edge (label C v) (label D (f v)))-nQ D (edge (label C u) (label D (f u))))-
      (nQ D (edge (label C u) i)+nQ D (edge i (label C u))) := by abel
    _=_:=by rw [hr,sub_zero]

theorem q_natural_cycle (c : Chain F V) (hc : c∈cycles (unionEdge C)) :
    nQ D (q D (chainMap f c)) = nQ D (q C c) := by
  have he := span_equal (E:=unionEdge C) ((nQ D).comp ((q D).comp (chainMap f)))
    ((nQ D).comp (q C)+(nQ D).comp ((changeAttach C D f).comp boundary))
    (fun u v h=>by simpa only [LinearMap.comp_apply,LinearMap.add_apply] using q_natural_edge (F:=F) C D f hE hmem h) c hc.1
  change nQ D (q D (chainMap f c))=nQ D (q C c)+nQ D (changeAttach C D f (boundary c)) at he
  rw [show boundary c=0 from hc.2,map_zero,map_zero,add_zero] at he
  exact he

end Dowker

#print axioms Dowker.vertexMap
#print axioms Dowker.chainMap
#print axioms Dowker.chainMap_edge
#print axioms Dowker.vertexMap_vertex
#print axioms Dowker.chainMap_boundary
#print axioms Dowker.chainMap_span
#print axioms Dowker.chainMap_cycles
#print axioms Dowker.mapInternal
#print axioms Dowker.mapUnion
#print axioms Dowker.mapK
#print axioms Dowker.mapB
#print axioms Dowker.changeAttach
#print axioms Dowker.q_natural_edge
#print axioms Dowker.q_natural_cycle
