import Dowker.Reverse
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*} (C : Cover V I)

noncomputable def nerveAttach : Vertex F I→ₗ[F]Chain F I :=
  extend (fun i=>edge i (label C (base C i)))

theorem q_lift_edge {i j : I} (h : nerveEdge C i j) :
    nQ (F:=F) C (q C (lift C (edge i j))) =
      nQ C (edge i j)+nQ C (nerveAttach C (boundary (edge i j))) := by
  let w:=witness C h
  have hi := (witness_mem C h).1
  have hj := (witness_mem C h).2
  rw [lift_on_edge C h,map_sub,map_sub,q_internal C i _ (path_mem C i w hi),
    q_internal C j _ (path_mem C j w hj),path_boundary,path_boundary]
  simp only [map_sub,attach,vertex,extend_single,boundary_edge,nerveAttach]
  have ht := nQ_tri (F:=F) C (i:=i) (j:=j) (k:=label C w) ⟨w,hi,hj,label_mem C w⟩
  change (nQ (F:=F) C (edge i (label C w))-nQ C (edge i (label C (base C i))))-
    (nQ C (edge j (label C w))-nQ C (edge j (label C (base C j))))=_
  rw [←ht]; abel

theorem q_lift_cycle (c : Chain F I) (hc : c∈cycles (nerveEdge C)) :
    nQ C (q C (lift C c))=nQ C c := by
  have h := span_equal (E:=nerveEdge C) ((nQ C).comp ((q C).comp (lift C)))
    (nQ C + (nQ C).comp ((nerveAttach C).comp boundary))
    (fun i j hij=>by simpa only [LinearMap.comp_apply,LinearMap.add_apply] using q_lift_edge (F:=F) C hij) c hc.1
  change nQ C (q C (lift C c))=nQ C c+nQ C (nerveAttach C (boundary c)) at h
  rw [show boundary c=0 from hc.2,map_zero,map_zero,add_zero] at h
  exact h

noncomputable def graphAttach : Vertex F V→ₗ[F]Chain F V :=
  extend (fun v=>path C (label C v) v (label_mem C v))

theorem path_diff_edge (i : I) {u v : V} (h : internal C i u v) :
    gQ (F:=F) C (path C i v h.2.2-path C i u h.2.1) = gQ C (edge u v) := by
  have hc : path C i v h.2.2-path C i u h.2.1-(edge u v : Chain F V)∈cycles (internal C i) :=
    diff_chain _ _ (Submodule.sub_mem _ (path_mem _ _ _ _) (path_mem _ _ _ _))
      (edge_mem _ h) (by simp only [map_sub,path_boundary,boundary_edge]; abel)
  have hzero := (Submodule.Quotient.mk_eq_zero _).mpr (internal_cycle_mem C i hc)
  change gQ C (path C i v h.2.2-path C i u h.2.1-edge u v)=0 at hzero
  exact sub_eq_zero.mp (by simpa only [map_sub] using hzero)

theorem lift_q_edge {u v : V} (h : unionEdge C u v) :
    gQ (F:=F) C (lift C (q C (edge u v))) =
      gQ C (edge u v)-gQ C (graphAttach C (boundary (edge u v))) := by
  let i := edgeLabel C h
  have hi := edgeLabel_mem C h
  rw [q_on_edge C h,map_add,map_add]
  change gQ C (lift C (edge (label C u) i))+gQ C (lift C (edge i (label C v)))=_
  rw [lift_any_witness C (label C u) i u (label_mem C u) hi.2.1,
    lift_any_witness C i (label C v) v hi.2.2 (label_mem C v)]
  simp only [map_sub,boundary_edge,graphAttach,vertex,extend_single]
  have he := path_diff_edge (F:=F) C i hi
  simp only [map_sub] at he
  rw [←he]
  abel

theorem lift_q_cycle (c : Chain F V) (hc : c∈cycles (unionEdge C)) :
    gQ C (lift C (q C c))=gQ C c := by
  have h := span_equal (E:=unionEdge C) ((gQ C).comp ((lift C).comp (q C)))
    (gQ C - (gQ C).comp ((graphAttach C).comp boundary))
    (fun u v huv=>by simpa only [LinearMap.comp_apply,LinearMap.sub_apply] using lift_q_edge (F:=F) C huv) c hc.1
  change gQ C (lift C (q C c))=gQ C c-gQ C (graphAttach C (boundary c)) at h
  rw [show boundary c=0 from hc.2,map_zero,map_zero,sub_zero] at h
  exact h

end Dowker

#print axioms Dowker.nerveAttach
#print axioms Dowker.q_lift_edge
#print axioms Dowker.q_lift_cycle
#print axioms Dowker.graphAttach
#print axioms Dowker.path_diff_edge
#print axioms Dowker.lift_q_edge
#print axioms Dowker.lift_q_cycle
