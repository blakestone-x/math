import Dowker.Chain
namespace Dowker
set_option linter.unusedVariables false
variable {F : Type*} [Field F] {V I : Type*}
structure Cover (V I : Type*) where
  E : V→V→Prop
  member : I→V→Prop
  vertexCovered : ∀ v,∃ i, member i v
  nonempty : ∀ i,∃ v,member i v
  connected : ∀ i u v,member i u→member i v→
    Relation.ReflTransGen (fun x y=>E x y ∧ member i x ∧ member i y) u v

variable (C : Cover V I)

def internal (i : I) (u v : V) : Prop := C.E u v ∧ C.member i u ∧ C.member i v
def unionEdge (u v : V) : Prop := ∃ i,internal C i u v
def nerveEdge (i j : I) : Prop := ∃ v,C.member i v ∧ C.member j v
def nerveTriangle (i j k : I) : Prop := ∃ v,C.member i v ∧ C.member j v ∧ C.member k v

theorem internal_union (i : I) :
    (spanEdges (internal C i):Submodule F (Chain F V)) ≤ spanEdges (unionEdge C) :=
  span_mono (fun u v h=>⟨i,h⟩)

theorem path_chain {E : V→V→Prop} {u v : V} (p : Relation.ReflTransGen E u v) :
    ∃ c : Chain F V,c∈spanEdges E ∧ boundary c=vertex v-vertex u := by
  induction p with
  | refl => exact ⟨0,Submodule.zero_mem _,by simp⟩
  | @tail b c hwalk hedge ih =>
    obtain ⟨q,hq,hb⟩:=ih
    refine ⟨q+edge b c,Submodule.add_mem _ hq (edge_mem _ hedge),?_⟩
    rw [map_add,hb,boundary_edge]; abel

noncomputable def label (v : V) : I := Classical.choose (C.vertexCovered v)
theorem label_mem (v : V) : C.member (label C v) v := Classical.choose_spec (C.vertexCovered v)
noncomputable def base (i : I) : V := Classical.choose (C.nonempty i)
theorem base_mem (i : I) : C.member i (base C i) := Classical.choose_spec (C.nonempty i)
noncomputable def edgeLabel {u v : V} (h : unionEdge C u v) : I := Classical.choose h
theorem edgeLabel_mem {u v : V} (h : unionEdge C u v) : internal C (edgeLabel C h) u v :=
  Classical.choose_spec h
noncomputable def witness {i j : I} (h : nerveEdge C i j) : V := Classical.choose h
theorem witness_mem {i j : I} (h : nerveEdge C i j) :
    C.member i (witness C h) ∧ C.member j (witness C h) := Classical.choose_spec h

theorem path_exists (i : I) (v : V) (hv : C.member i v) :
    ∃ c : Chain F V,c∈spanEdges (internal C i) ∧ boundary c=vertex v-vertex (base C i) :=
  path_chain (C.connected i (base C i) v (base_mem C i) hv)

noncomputable def path (i : I) (v : V) (hv : C.member i v) : Chain F V :=
  Classical.choose (path_exists (F:=F) C i v hv)
theorem path_mem (i : I) (v : V) (hv : C.member i v) :
    (path C i v hv : Chain F V)∈spanEdges (internal C i) :=
  (Classical.choose_spec (path_exists C i v hv)).1
theorem path_boundary (i : I) (v : V) (hv : C.member i v) :
    boundary (path C i v hv : Chain F V)=vertex v-vertex (base C i) :=
  (Classical.choose_spec (path_exists C i v hv)).2

noncomputable def B : Submodule F (Chain F I) :=
  Submodule.span F {t | ∃ i j k,nerveTriangle C i j k ∧ t=edge i j+edge j k-edge i k}

theorem tri_mem {i j k : I} (h : nerveTriangle C i j k) :
    (edge i j+edge j k-edge i k : Chain F I) ∈ B C :=
  Submodule.subset_span ⟨i,j,k,h,rfl⟩

theorem loop_mem (i : I) : (edge i i : Chain F I)∈B C := by
  have hh := tri_mem (F:=F) C (i:=i) (j:=i) (k:=i) ⟨base C i,base_mem C i,base_mem C i,base_mem C i⟩
  simpa using hh

theorem reversal_mem {i j : I} (h : nerveEdge C i j) :
    (edge i j+edge j i : Chain F I)∈B C := by
  obtain ⟨v,hi,hj⟩:=h
  have ht := tri_mem (F:=F) C (i:=i) (j:=j) (k:=i) ⟨v,hi,hj,hi⟩
  have hh := Submodule.add_mem (B C) ht (loop_mem (F:=F) C i)
  simpa using hh

theorem B_cycles : (B C : Submodule F (Chain F I)) ≤ cycles (nerveEdge C) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨i,j,k,⟨v,hi,hj,hk⟩,rfl⟩
  refine ⟨Submodule.sub_mem _ (Submodule.add_mem _ (edge_mem _ ⟨v,hi,hj⟩)
    (edge_mem _ ⟨v,hj,hk⟩)) (edge_mem _ ⟨v,hi,hk⟩),?_⟩
  change boundary (edge i j+edge j k-edge i k : Chain F I)=0
  simp only [map_add,map_sub,boundary_edge]; abel

noncomputable def K : Submodule F (Chain F V) :=
  Submodule.span F ({c | ∃ i,c∈cycles (internal C i)} ∪
    {c | ∃ i j x y p q, C.member i x ∧ C.member j x ∧ C.member i y ∧ C.member j y ∧
      p∈spanEdges (internal C i) ∧ q∈spanEdges (internal C j) ∧
      boundary p=vertex y-vertex x ∧ boundary q=vertex y-vertex x ∧ c=p-q})

theorem internal_cycle_mem (i : I) {c : Chain F V} (h : c∈cycles (internal C i)) :
    c∈K C := Submodule.subset_span (Or.inl ⟨i,h⟩)

theorem pair_mem (i j : I) (x y : V) (p q : Chain F V)
    (hix : C.member i x) (hjx : C.member j x) (hiy : C.member i y) (hjy : C.member j y)
    (hp : p∈spanEdges (internal C i)) (hq : q∈spanEdges (internal C j))
    (hpb : boundary p=vertex y-vertex x) (hqb : boundary q=vertex y-vertex x) :
    p-q∈K C := Submodule.subset_span (Or.inr ⟨i,j,x,y,p,q,hix,hjx,hiy,hjy,hp,hq,hpb,hqb,rfl⟩)

theorem K_cycles : (K C : Submodule F (Chain F V))≤cycles (unionEdge C) := by
  apply Submodule.span_le.mpr
  rintro c (⟨i,hi⟩|⟨i,j,x,y,p,q,_,_,_,_,hp,hq,hpb,hqb,rfl⟩)
  · exact ⟨internal_union C i hi.1,hi.2⟩
  · exact diff_chain p q (internal_union C i hp) (internal_union C j hq) (hpb.trans hqb.symm)

end Dowker

#print axioms Dowker.internal
#print axioms Dowker.unionEdge
#print axioms Dowker.nerveEdge
#print axioms Dowker.nerveTriangle
#print axioms Dowker.internal_union
#print axioms Dowker.path_chain
#print axioms Dowker.label
#print axioms Dowker.label_mem
#print axioms Dowker.base
#print axioms Dowker.base_mem
#print axioms Dowker.edgeLabel
#print axioms Dowker.edgeLabel_mem
#print axioms Dowker.witness
#print axioms Dowker.witness_mem
#print axioms Dowker.path_exists
#print axioms Dowker.path
#print axioms Dowker.path_mem
#print axioms Dowker.path_boundary
#print axioms Dowker.B
#print axioms Dowker.tri_mem
#print axioms Dowker.loop_mem
#print axioms Dowker.reversal_mem
#print axioms Dowker.B_cycles
#print axioms Dowker.K
#print axioms Dowker.internal_cycle_mem
#print axioms Dowker.pair_mem
#print axioms Dowker.K_cycles
