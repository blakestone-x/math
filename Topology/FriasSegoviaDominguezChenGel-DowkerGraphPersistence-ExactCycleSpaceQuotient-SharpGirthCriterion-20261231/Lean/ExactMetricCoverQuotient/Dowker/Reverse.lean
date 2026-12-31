import Dowker.Forward
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*} (C : Cover V I)

noncomputable def lEdge (i j : I) : Chain F V := by
  classical
  exact if h : nerveEdge C i j then
    path C i (witness C h) (witness_mem C h).1-path C j (witness C h) (witness_mem C h).2
    else 0

noncomputable def lift : Chain F I→ₗ[F]Chain F V :=
    extend (fun p : I×I=>lEdge C p.1 p.2)

theorem lift_on_edge {i j : I} (h : nerveEdge C i j) :
    lift (F:=F) C (edge i j)=path C i (witness C h) (witness_mem C h).1-
       path C j (witness C h) (witness_mem C h).2 := by
  classical
  rw [lift,edge,extend_single]
  simp [lEdge,h]

noncomputable def baseMap : Vertex F I→ₗ[F]Vertex F V := extend (fun i=>vertex (base C i))

theorem lift_boundary (c : Chain F I) (hc : c∈spanEdges (nerveEdge C)) :
    boundary (lift C c)=baseMap C (boundary c) := by
  apply span_equal (E:=nerveEdge C) (boundary.comp (lift C)) ((baseMap C).comp boundary) _ c hc
  intro i j h
  simp only [LinearMap.comp_apply,lift_on_edge C h,map_sub,path_boundary,boundary_edge,baseMap,vertex,extend_single]
  abel

theorem lift_span (c : Chain F I) (hc : c∈spanEdges (nerveEdge C)) :
    lift C c∈spanEdges (unionEdge C) := by
  apply span_rule (lift C) _ _ c hc
  intro i j h
  rw [lift_on_edge C h]
  exact Submodule.sub_mem _ (internal_union C i (path_mem _ _ _ _))
    (internal_union C j (path_mem _ _ _ _))

theorem lift_cycles (c : Chain F I) (hc : c∈cycles (nerveEdge C)) :
    lift C c∈cycles (unionEdge C) := by
  refine ⟨lift_span C c hc.1,?_⟩
  change boundary (lift C c)=0
  rw [lift_boundary C c hc.1,show boundary c=0 from hc.2,map_zero]

theorem witness_change (i j : I) (x y : V)
    (hix : C.member i x) (hjx : C.member j x) (hiy : C.member i y) (hjy : C.member j y) :
    gQ (F:=F) C (path C i x hix-path C j x hjx) =
    gQ C (path C i y hiy-path C j y hjy) := by
  have hp : path C i x hix-path C i y hiy∈(spanEdges (internal C i):Submodule F (Chain F V)) :=
    Submodule.sub_mem _ (path_mem _ _ _ _) (path_mem _ _ _ _)
  have hq : path C j x hjx-path C j y hjy∈(spanEdges (internal C j):Submodule F (Chain F V)) :=
    Submodule.sub_mem _ (path_mem _ _ _ _) (path_mem _ _ _ _)
  have hpb : boundary (path C i x hix-path C i y hiy : Chain F V)=vertex x-vertex y := by
    simp only [map_sub,path_boundary]; abel
  have hqb : boundary (path C j x hjx-path C j y hjy : Chain F V)=vertex x-vertex y := by
    simp only [map_sub,path_boundary]; abel
  have hk := pair_mem C i j y x _ _ hiy hjy hix hjx hp hq hpb hqb
  have he := (Submodule.Quotient.mk_eq_zero _).mpr hk
  change gQ C ((path C i x hix-path C i y hiy)-(path C j x hjx-path C j y hjy))=0 at he
  simp only [map_sub] at he ⊢
  exact sub_eq_zero.mp (calc _ =
      (gQ C (path C i x hix)-gQ C (path C i y hiy))-
      (gQ C (path C j x hjx)-gQ C (path C j y hjy)) := by abel
    _=0:=he)

theorem lift_any_witness (i j : I) (x : V) (hi : C.member i x) (hj : C.member j x) :
    gQ (F:=F) C (lift C (edge i j)) =
      gQ C (path C i x hi-path C j x hj) := by
  let h : nerveEdge C i j := ⟨x,hi,hj⟩
  rw [lift_on_edge C h]
  exact witness_change C i j _ x (witness_mem C h).1 (witness_mem C h).2 hi hj

theorem lift_B (c : Chain F I) (hc : c∈B C) : gQ C (lift C c)=0 := by
  have hle : B (F:=F) C ≤ LinearMap.ker ((gQ C).comp (lift C)) := by
    apply Submodule.span_le.mpr
    rintro c ⟨i,j,k,⟨v,hi,hj,hk⟩,rfl⟩
    change gQ C (lift C (edge i j+edge j k-edge i k))=0
    simp only [map_sub,map_add]
    rw [lift_any_witness C i j v hi hj,lift_any_witness C j k v hj hk,lift_any_witness C i k v hi hk]
    simp only [map_sub]; abel
  exact hle hc

end Dowker

#print axioms Dowker.lEdge
#print axioms Dowker.lift
#print axioms Dowker.lift_on_edge
#print axioms Dowker.baseMap
#print axioms Dowker.lift_boundary
#print axioms Dowker.lift_span
#print axioms Dowker.lift_cycles
#print axioms Dowker.witness_change
#print axioms Dowker.lift_any_witness
#print axioms Dowker.lift_B
