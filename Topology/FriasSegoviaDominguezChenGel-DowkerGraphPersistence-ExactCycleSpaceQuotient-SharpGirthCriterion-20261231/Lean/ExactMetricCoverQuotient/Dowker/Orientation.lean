import Dowker.Compose
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*}

noncomputable def orientedEdge [LinearOrder V] (u v : V) : Chain F V :=
  if u<v then edge u v else if v<u then -edge v u else 0

noncomputable def orient [LinearOrder V] : Chain F V→ₗ[F]Chain F V :=
  extend (fun p : V×V=>orientedEdge p.1 p.2)

theorem orient_apply [LinearOrder V] (u v : V) :
    orient (edge u v : Chain F V)=orientedEdge u v := extend_single _ _

theorem orientation_boundary [LinearOrder V] (u v : V) :
    boundary (orientedEdge u v : Chain F V)=boundary (edge u v) := by
  rcases lt_trichotomy u v with h|h|h
  · simp [orientedEdge,h]
  · subst v; simp [orientedEdge]
  · simp [orientedEdge,h,not_lt_of_gt h]

theorem orientation_span [LinearOrder V] {E : V→V→Prop}
    (hE : ∀ u v,E u v→E v u) (c : Chain F V) (hc : c∈spanEdges E) :
    orient c∈spanEdges (fun u v=>E u v∧u<v) := by
  apply span_rule orient _ _ c hc
  intro u v h
  rw [orient_apply]
  rcases lt_trichotomy u v with huv|huv|huv
  · rw [orientedEdge,if_pos huv]; exact edge_mem _ ⟨h,huv⟩
  · subst v; simp [orientedEdge]
  · rw [orientedEdge,if_neg (not_lt_of_gt huv),if_pos huv]; exact Submodule.neg_mem _ (edge_mem _ ⟨hE u v h,huv⟩)

theorem orientation_chain_boundary [LinearOrder V] {E : V→V→Prop}
    (c : Chain F V) (hc : c∈spanEdges E) :
    boundary (orient c)=boundary c := by
  apply span_equal (E:=E) (boundary.comp orient) boundary _ c hc
  intro u v _
  simp only [LinearMap.comp_apply,orient_apply,orientation_boundary]

theorem orientation_cycle [LinearOrder V] {E : V→V→Prop}
    (hE : ∀ u v,E u v→E v u) (c : Chain F V) (hc : c∈cycles E) :
    orient c∈cycles (fun u v=>E u v∧u<v) :=
  ⟨orientation_span hE c hc.1,by change boundary (orient c)=0; rw [orientation_chain_boundary c hc.1]; exact hc.2⟩

variable (C : Cover V I)
theorem nerve_orientation_rep [LinearOrder I] (c : Chain F I)
    (hc : c∈spanEdges (nerveEdge C)) : nQ C (orient c)=nQ C c := by
  apply span_equal (E:=nerveEdge C) ((nQ C).comp orient) (nQ C) _ c hc
  intro u v h
  simp only [LinearMap.comp_apply,orient_apply]
  rcases lt_trichotomy u v with huv|huv|huv
  · simp [orientedEdge,huv]
  · subst v; simp [orientedEdge,nQ_loop]
  · simp only [orientedEdge,not_lt_of_gt huv,if_false,huv,if_true,map_neg]
    exact neg_eq_of_add_eq_zero_left (nQ_rev (F:=F) C h)

theorem graph_orientation_rep [LinearOrder V] (hE : ∀ u v,C.E u v→C.E v u)
    (c : Chain F V) (hc : c∈spanEdges (unionEdge C)) : gQ C (orient c)=gQ C c := by
  apply span_equal (E:=unionEdge C) ((gQ C).comp orient) (gQ C) _ c hc
  intro u v h
  simp only [LinearMap.comp_apply,orient_apply]
  obtain ⟨i,hi⟩:=h
  rcases lt_trichotomy u v with huv|huv|huv
  · simp [orientedEdge,huv]
  · subst v
    have hl : (edge u u : Chain F V)∈cycles (internal C i) := ⟨edge_mem _ hi,by change boundary (edge u u : Chain F V)=0; simp⟩
    have hk := (Submodule.Quotient.mk_eq_zero _).mpr (internal_cycle_mem C i hl)
    change gQ C (edge u u)=0 at hk
    simp [orientedEdge,hk]
  · have hv : internal C i v u := ⟨hE u v hi.1,hi.2.2,hi.2.1⟩
    have hl : (edge u v+edge v u : Chain F V)∈cycles (internal C i) :=
      ⟨Submodule.add_mem _ (edge_mem _ hi) (edge_mem _ hv),by change boundary (edge u v+edge v u : Chain F V)=0; simp only [map_add,boundary_edge]; abel⟩
    have hk := (Submodule.Quotient.mk_eq_zero _).mpr (internal_cycle_mem C i hl)
    change gQ C (edge u v+edge v u)=0 at hk
    simp only [map_add] at hk
    simp only [orientedEdge,not_lt_of_gt huv,if_false,huv,if_true,map_neg]
    exact neg_eq_of_add_eq_zero_left hk

end Dowker

#print axioms Dowker.orientedEdge
#print axioms Dowker.orient
#print axioms Dowker.orient_apply
#print axioms Dowker.orientation_boundary
#print axioms Dowker.orientation_span
#print axioms Dowker.orientation_chain_boundary
#print axioms Dowker.orientation_cycle
#print axioms Dowker.nerve_orientation_rep
#print axioms Dowker.graph_orientation_rep
