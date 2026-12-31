import Dowker.ImageQuotient
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*}

inductive WalkChain (E : V→V→Prop) : V→V→Chain F V→Prop
  | nil (u : V) : WalkChain E u u 0
  | step {u v w : V} {p : Chain F V} : WalkChain E u v p→E v w→WalkChain E u w (p+edge v w)

theorem walk_chain_properties {E : V→V→Prop} {u v : V} {p : Chain F V}
    (h : WalkChain E u v p) : p∈spanEdges E ∧ boundary p=vertex v-vertex u := by
  induction h with
  | nil => simp
  | @step v w p hwalk hedge ih =>
    refine ⟨Submodule.add_mem _ ih.1 (edge_mem _ hedge),?_⟩
    rw [map_add,ih.2,boundary_edge]; abel

theorem exists_walk_chain {E : V→V→Prop} {u v : V} (h : Relation.ReflTransGen E u v) :
    ∃ p : Chain F V,WalkChain E u v p := by
  induction h with
  | refl => exact ⟨0,WalkChain.nil _⟩
  | tail hpath hlast ih =>
    obtain ⟨p,hp⟩ := ih
    exact ⟨p+edge _ _,WalkChain.step hp hlast⟩

variable (C : Cover V I)
noncomputable def walkK : Submodule F (Chain F V) :=
  Submodule.span F ({c | ∃ i,c∈cycles (internal C i)} ∪
    {c | ∃ i j x y p q, C.member i x ∧ C.member j x ∧ C.member i y ∧ C.member j y ∧
      WalkChain (internal C i) x y p ∧ WalkChain (internal C j) x y q ∧ c=p-q})

theorem walkK_eq_K : walkK (F:=F) C = K C := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro c (⟨i,h⟩|⟨i,j,x,y,p,q,hix,hjx,hiy,hjy,hp,hq,rfl⟩)
    · exact internal_cycle_mem C i h
    · obtain ⟨hpm,hpb⟩:=walk_chain_properties hp
      obtain ⟨hqm,hqb⟩:=walk_chain_properties hq
      exact pair_mem C i j x y p q hix hjx hiy hjy hpm hqm hpb hqb
  · apply Submodule.span_le.mpr
    rintro c (⟨i,h⟩|⟨i,j,x,y,p,q,hix,hjx,hiy,hjy,hpm,hqm,hpb,hqb,rfl⟩)
    · exact Submodule.subset_span (Or.inl ⟨i,h⟩)
    · obtain ⟨r,hr⟩:=exists_walk_chain (F:=F) (C.connected i x y hix hiy)
      obtain ⟨s,hs⟩:=exists_walk_chain (F:=F) (C.connected j x y hjx hjy)
      obtain ⟨hrm,hrb⟩:=walk_chain_properties hr
      obtain ⟨hsm,hsb⟩:=walk_chain_properties hs
      have hpr : p-r∈cycles (internal C i):=diff_chain p r hpm hrm (hpb.trans hrb.symm)
      have hqs : q-s∈cycles (internal C j):=diff_chain q s hqm hsm (hqb.trans hsb.symm)
      have h1 : p-r∈walkK C:=Submodule.subset_span (Or.inl ⟨i,hpr⟩)
      have h2 : q-s∈walkK C:=Submodule.subset_span (Or.inl ⟨j,hqs⟩)
      have h3 : r-s∈walkK C:=Submodule.subset_span (Or.inr ⟨i,j,x,y,r,s,hix,hjx,hiy,hjy,hr,hs,rfl⟩)
      have he : p-q=(p-r)-(q-s)+(r-s) := by abel
      rw [he]
      exact Submodule.add_mem _ (Submodule.sub_mem _ h1 h2) h3

end Dowker

#print axioms Dowker.walk_chain_properties
#print axioms Dowker.exists_walk_chain
#print axioms Dowker.walkK
#print axioms Dowker.walkK_eq_K
