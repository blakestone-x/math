import Dowker.Cover
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*} (C : Cover V I)

noncomputable def nQ : Chain F I→ₗ[F] (Chain F I ⧸ B (F:=F) C) := (B (F:=F) C).mkQ
noncomputable def gQ : Chain F V→ₗ[F] (Chain F V ⧸ K (F:=F) C) := (K (F:=F) C).mkQ

theorem nQ_tri {i j k : I} (h : nerveTriangle C i j k) :
    nQ (F:=F) C (edge i j)+nQ C (edge j k)=nQ C (edge i k) := by
  apply sub_eq_zero.mp
  have ht := (Submodule.Quotient.mk_eq_zero (B C)).mpr (tri_mem (F:=F) C h)
  simpa [←map_add,←map_sub,nQ] using ht

theorem nQ_loop (i : I) : nQ (F:=F) C (edge i i)=0 :=
  (Submodule.Quotient.mk_eq_zero _).mpr (loop_mem C i)

theorem nQ_rev {i j : I} (h : nerveEdge C i j) :
    nQ (F:=F) C (edge i j) + nQ C (edge j i)=0 := by
  have he := (Submodule.Quotient.mk_eq_zero _).mpr (reversal_mem (F:=F) C h)
  simpa [←map_add,nQ] using he

noncomputable def qEdge (u v : V) : Chain F I := by
  classical
  exact if h : unionEdge C u v then
    edge (label C u) (edgeLabel C h)+edge (edgeLabel C h) (label C v)
    else 0

noncomputable def q : Chain F V→ₗ[F]Chain F I :=
  extend (fun p : V×V=>qEdge C p.1 p.2)

theorem q_on_edge {u v : V} (h : unionEdge C u v) :
    q (F:=F) C (edge u v)=edge (label C u) (edgeLabel C h)+edge (edgeLabel C h) (label C v) := by
  classical
  rw [q,edge,extend_single]
  simp [qEdge,h]

noncomputable def labelMap : Vertex F V→ₗ[F]Vertex F I := extend (fun v=>vertex (label C v))

theorem q_boundary (c : Chain F V) (hc : c∈spanEdges (unionEdge C)) :
    boundary (q C c)=labelMap C (boundary c) := by
  apply span_equal (E:=unionEdge C) (boundary.comp (q C)) ((labelMap C).comp boundary) _ c hc
  intro u v h
  simp only [LinearMap.comp_apply,q_on_edge C h,map_add,boundary_edge,map_sub,labelMap,vertex,extend_single]
  abel

theorem q_span (c : Chain F V) (hc : c∈spanEdges (unionEdge C)) :
    q C c∈spanEdges (nerveEdge C) := by
  apply span_rule (q C) _ _ c hc
  intro u v h
  rw [q_on_edge C h]
  have hm := edgeLabel_mem C h
  exact Submodule.add_mem _ (edge_mem _ ⟨u,label_mem C u,hm.2.1⟩)
    (edge_mem _ ⟨v,hm.2.2,label_mem C v⟩)

theorem q_cycles (c : Chain F V) (hc : c∈cycles (unionEdge C)) :
    q C c∈cycles (nerveEdge C) := by
  refine ⟨q_span C c hc.1,?_⟩
  change boundary (q C c)=0
  rw [q_boundary C c hc.1,show boundary c=0 from hc.2,map_zero]

noncomputable def attach (i : I) : Vertex F V→ₗ[F]Chain F I :=
  extend (fun v=>edge i (label C v))

theorem q_internal_edge (i : I) {u v : V} (h : internal C i u v) :
    nQ (F:=F) C (q C (edge u v)) =
       nQ C (edge i (label C v))-nQ C (edge i (label C u)) := by
  let h' : unionEdge C u v := ⟨i,h⟩
  let j := edgeLabel C h'
  have hj := edgeLabel_mem C h'
  rw [q_on_edge C h',map_add]
  have hu := nQ_tri (F:=F) C (i:=label C u) (j:=j) (k:=i)
    ⟨u,label_mem C u,hj.2.1,h.2.1⟩
  have hv := nQ_tri (F:=F) C (i:=i) (j:=j) (k:=label C v)
    ⟨v,h.2.2,hj.2.2,label_mem C v⟩
  have hr := nQ_rev (F:=F) C (i:=j) (j:=i) ⟨u,hj.2.1,h.2.1⟩
  have hr' := nQ_rev (F:=F) C (i:=label C u) (j:=i) ⟨u,label_mem C u,h.2.1⟩
  calc nQ C (edge (label C u) j)+nQ C (edge j (label C v)) =
      (nQ C (edge (label C u) j)+nQ C (edge j i))+
        (nQ C (edge i j)+nQ C (edge j (label C v)))-
        (nQ C (edge j i)+nQ C (edge i j)) := by abel
    _=nQ C (edge (label C u) i)+nQ C (edge i (label C v)) := by rw [hu,hv,hr,sub_zero]
    _=nQ C (edge i (label C v))-nQ C (edge i (label C u)) := by
      calc _ = (nQ C (edge (label C u) i)+nQ C (edge i (label C u)))+
          nQ C (edge i (label C v))-nQ C (edge i (label C u)) := by abel
        _ = _ := by rw [hr',zero_add]

theorem q_internal (i : I) (c : Chain F V) (hc : c∈spanEdges (internal C i)) :
    nQ C (q C c)=nQ C (attach C i (boundary c)) := by
  apply span_equal (E:=internal C i) ((nQ C).comp (q C)) ((nQ C).comp ((attach C i).comp boundary)) _ c hc
  intro u v h
  simp only [LinearMap.comp_apply,boundary_edge,map_sub,attach,vertex,extend_single]
  exact q_internal_edge C i h

theorem attach_pair (i j : I) (x y : V)
    (hix : C.member i x) (hjx : C.member j x) (hiy : C.member i y) (hjy : C.member j y) :
    nQ (F:=F) C (attach C i (vertex y-vertex x)) =
    nQ C (attach C j (vertex y-vertex x)) := by
  simp only [map_sub,attach,vertex,extend_single]
  have hx := nQ_tri (F:=F) C (i:=i) (j:=j) (k:=label C x) ⟨x,hix,hjx,label_mem C x⟩
  have hy := nQ_tri (F:=F) C (i:=i) (j:=j) (k:=label C y) ⟨y,hiy,hjy,label_mem C y⟩
  rw [←hy,←hx]; abel

theorem q_K (c : Chain F V) (hc : c∈K C) : nQ C (q C c)=0 := by
  have hle : K (F:=F) C ≤ LinearMap.ker ((nQ C).comp (q C)) := by
    apply Submodule.span_le.mpr
    rintro c (⟨i,hi⟩|⟨i,j,x,y,p,r,hix,hjx,hiy,hjy,hp,hr,hpb,hrb,rfl⟩)
    · change nQ C (q C c)=0
      rw [q_internal C i c hi.1,show boundary c=0 from hi.2,map_zero,map_zero]
    · change nQ C (q C (p-r))=0
      rw [map_sub,map_sub,q_internal C i p hp,q_internal C j r hr,hpb,hrb,
        attach_pair C i j x y hix hjx hiy hjy,sub_self]
  exact hle hc

end Dowker

#print axioms Dowker.nQ
#print axioms Dowker.gQ
#print axioms Dowker.nQ_tri
#print axioms Dowker.nQ_loop
#print axioms Dowker.nQ_rev
#print axioms Dowker.qEdge
#print axioms Dowker.q
#print axioms Dowker.q_on_edge
#print axioms Dowker.labelMap
#print axioms Dowker.q_boundary
#print axioms Dowker.q_span
#print axioms Dowker.q_cycles
#print axioms Dowker.attach
#print axioms Dowker.q_internal_edge
#print axioms Dowker.q_internal
#print axioms Dowker.attach_pair
#print axioms Dowker.q_K
