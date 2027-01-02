import RootNoniso

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
noncomputable section
attribute [local instance] Classical.propDecidable

def vdeg {V:Type*} [Fintype V] (A:V→V→Prop) (v:V) : ℕ := Fintype.card {w:V // A v w}

theorem vdeg_iso {V W:Type*} [Fintype V] [Fintype W] {g:RootedGraph V} {h:RootedGraph W}
    (e:V≃W) (he:∀u v,h.adj (e u) (e v)↔g.adj u v) (v:V) :
    vdeg h.adj (e v)=vdeg g.adj v := by
  unfold vdeg
  symm
  exact Fintype.card_congr
    {toFun:=fun w=>⟨e w.1,(he v w.1).2 w.2⟩,
      invFun:=fun w=>⟨e.symm w.1,(he v (e.symm w.1)).1 (by simpa using w.2)⟩,
      left_inv:=fun w=>Subtype.ext (e.symm_apply_apply _),
      right_inv:=fun w=>Subtype.ext (e.apply_symm_apply _)}

theorem vdeg_shape (t:Shape) (v:Vertex t) : vdeg (Adj t) v=TreeProfile.degree t v := by
  unfold vdeg TreeProfile.degree
  rw [Fintype.card_subtype]
  congr 1
  ext w
  simp [mem_neighbors]

theorem vdeg_base_bound (t:Shape) (v:Vertex t) : vdeg (Adj t) v≤3 := by
  rw [vdeg_shape]
  have h:=degreePlus_exact t v
  unfold degreePlus at h
  have hh : (if leafVertex t v then 1 else 3)≤(3:ℕ) := by split <;> omega
  omega

theorem vdeg_base_root (t:Shape) : vdeg (Adj t) (root t)≤2 := by
  cases t with
  | leaf=>rw [vdeg_shape]; simp [TreeProfile.degree,neighbors]
  | node l r=>rw [vdeg_shape,degree_node_root]

theorem vdeg_sum_left {V W:Type*} [Fintype V] [Fintype W] (A:V→V→Prop) (B:W→W→Prop) (v:V) :
    vdeg (sumAdj A B) (.inl v)=vdeg A v := by
  unfold vdeg
  exact Fintype.card_congr
    {toFun:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact ⟨w,h⟩ | inr w=>exact False.elim h,
      invFun:=fun w=>⟨.inl w.1,w.2⟩,
      left_inv:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>rfl | inr w=>exact False.elim h,
      right_inv:=fun _=>rfl}

theorem vdeg_sum_right {V W:Type*} [Fintype V] [Fintype W] (A:V→V→Prop) (B:W→W→Prop) (v:W) :
    vdeg (sumAdj A B) (.inr v)=vdeg B v := by
  unfold vdeg
  exact Fintype.card_congr
    {toFun:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact False.elim h | inr w=>exact ⟨w,h⟩,
      invFun:=fun w=>⟨.inr w.1,w.2⟩,
      left_inv:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact False.elim h | inr w=>rfl,
      right_inv:=fun _=>rfl}

theorem vdeg_root_center {V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) :
    vdeg (rootAdj A r) (.inl PUnit.unit)=Fintype.card (Roots r) := by
  unfold vdeg
  exact Fintype.card_congr
    {toFun:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact False.elim h | inr w=>exact ⟨w,h⟩,
      invFun:=fun w=>⟨.inr w.1,w.2⟩,
      left_inv:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact False.elim h | inr w=>rfl,
      right_inv:=fun _=>rfl}

theorem vdeg_root_child {V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (v:V) :
    vdeg (rootAdj A r) (.inr v)=vdeg A v+(if r v then 1 else 0) := by
  unfold vdeg
  let e:{w:PUnit.{1}⊕V // rootAdj A r (.inr v) w} ≃ ({w:V // A v w}⊕{u:Unit // r v}) :=
    {toFun:=fun w=>by rcases w with ⟨w,h⟩; cases w with | inl w=>exact .inr ⟨(),h⟩ | inr w=>exact .inl ⟨w,h⟩,
     invFun:=fun w=>match w with | .inl w=>⟨.inr w.1,w.2⟩ | .inr w=>⟨.inl PUnit.unit,w.2⟩,
     left_inv:=fun w=>by rcases w with ⟨w,h⟩; cases w <;> rfl,
     right_inv:=fun w=>by rcases w with ⟨w,h⟩|⟨w,h⟩ <;> rfl}
  rw [Fintype.card_congr e,Fintype.card_sum]
  congr 1
  by_cases h:r v
  · rw [if_pos h]
    exact (Fintype.card_congr (⟨fun _=>(),fun _=>⟨(),h⟩,fun _=>rfl,fun _=>rfl⟩ : {u:Unit // r v} ≃ Unit)).trans Fintype.card_unit
  · rw [if_neg h]
    letI:IsEmpty {u:Unit // r v}:=⟨fun w=>h w.2⟩
    exact Fintype.card_eq_zero

theorem vdeg_forest_bound {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (D:ℕ) (h:∀i v,vdeg (g i).adj v≤D) (n:ℕ) (v:vertexUnion V n) :
    vdeg (forestAdj g n) v≤D := by
  induction n with
  | zero=>exact PEmpty.elim v
  | succ n ih=>
    cases v with
    | inl v=>change vdeg (sumAdj (forestAdj g n) (g n).adj) (.inl v)≤D; rw [vdeg_sum_left]; exact ih v
    | inr v=>change vdeg (sumAdj (forestAdj g n) (g n).adj) (.inr v)≤D; rw [vdeg_sum_right]; exact h n v

theorem vdeg_forest_root (V:ℕ→Type*) [∀i,Fintype (V i)] (g:∀i,RootedGraph (V i)) (n:ℕ) :
    vdeg (forestRooted g n).adj (forestRooted g n).root=n := by
  change vdeg (rootAdj (forestAdj g n) (forestRoots g n)) (.inl PUnit.unit)=n
  rw [vdeg_root_center,roots_forest]

theorem vdeg_mixed_bound (M s i:ℕ) (v:Vertex L0) : vdeg (mixedGraph M s i).adj v≤3 := by
  unfold mixedGraph
  split
  · exact vdeg_base_bound _ _
  · have he:=vdeg_iso (g:=pullGraph baseVertexEquiv (shapeGraph L1)) (h:=shapeGraph L1)
      baseVertexEquiv (fun _ _=>Iff.rfl) v
    rw [←he]
    exact vdeg_base_bound _ _

theorem vdeg_first_bound (M s:ℕ) (v:PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) :
    vdeg (firstGraph M s).adj v≤max M 4 := by
  cases v with
  | inl u=>
    cases u
    change vdeg (forestRooted (mixedGraph M s) M).adj (forestRooted (mixedGraph M s) M).root≤_
    rw [vdeg_forest_root]
    exact le_max_left _ _
  | inr v=>
    change vdeg (rootAdj (forestAdj (mixedGraph M s) M) (forestRoots (mixedGraph M s) M)) (.inr v)≤_
    rw [vdeg_root_child]
    have h:=vdeg_forest_bound (mixedGraph M s) 3 (vdeg_mixed_bound M s) M v
    have hh:(if forestRoots (mixedGraph M s) M v then (1:ℕ) else 0)≤1 := by split <;> omega
    omega

theorem vdeg_parity_nonroot (M:ℕ) (ε:Bool) (v:fullVertexType (Vertex L0) M ε)
    (hv:v≠(parityGraph M ε).root) :
    vdeg (parityGraph M ε).adj v≤max M 4+1 := by
  cases v with
  | inl u=>cases u; exact False.elim (hv rfl)
  | inr v=>
    change vdeg (rootAdj (forestAdj (parityGraphChild M ε) (paritySize M ε))
      (forestRoots (parityGraphChild M ε) (paritySize M ε))) (.inr v)≤_
    rw [vdeg_root_child]
    have h:=vdeg_forest_bound (parityGraphChild M ε) (max M 4)
      (fun i v=>vdeg_first_bound M _ v) (paritySize M ε) v
    split <;> omega

theorem vdeg_parity_root (M:ℕ) (ε:Bool) :
    vdeg (parityGraph M ε).adj (parityGraph M ε).root=paritySize M ε :=
  vdeg_forest_root _ _ _

theorem parity_unrooted_noniso_of_large (M:ℕ) (hm:max M 4+1<paritySize M true) :
    ¬∃e:fullVertexType (Vertex L0) M true≃fullVertexType (Vertex L0) M false,
      ∀u v,(parityGraph M false).adj (e u) (e v)↔(parityGraph M true).adj u v := by
  rintro ⟨e,he⟩
  have hr:e (parityGraph M true).root=(parityGraph M false).root := by
    by_contra hn
    have h:=vdeg_parity_nonroot M false _ hn
    rw [vdeg_iso e he,vdeg_parity_root] at h
    omega
  exact parity_rooted_noniso M ⟨⟨e,he,hr⟩⟩

theorem parity_true_size_large (M:ℕ) (hM:4≤M) : max M 4+1<paritySize M true := by
  have hmem:M-2∈paritySet M true := by
    unfold paritySet
    apply mem_filter.mpr
    refine ⟨mem_range.mpr (by omega),?_⟩
    change Even (M-(M-2))
    have he:M-(M-2)=2:=by omega
    rw [he]
    exact ⟨1,rfl⟩
  rw [paritySize_sum]
  have hle : M.choose (M-2)≤∑i∈paritySet M true,M.choose i :=
    Finset.single_le_sum (fun _ _=>Nat.zero_le _) hmem
  rw [Nat.choose_symm (by omega : 2≤M),Nat.choose_two_right] at hle
  have hmul:=Nat.mul_le_mul_left M (show 3≤M-1 by omega)
  rw [max_eq_left hM]
  omega

theorem parity_unrooted_noniso (M:ℕ) (hM:4≤M) :
    ¬∃e:fullVertexType (Vertex L0) M true≃fullVertexType (Vertex L0) M false,
      ∀u v,(parityGraph M false).adj (e u) (e v)↔(parityGraph M true).adj u v :=
  parity_unrooted_noniso_of_large M (parity_true_size_large M hM)

theorem parity_simple_noniso (M:ℕ) (hM:4≤M) :
    ¬Nonempty (actualParitySimpleGraph M true ≃g actualParitySimpleGraph M false) := by
  rintro ⟨E⟩
  apply parity_unrooted_noniso M hM
  exact ⟨E.toEquiv,fun _ _=>E.map_rel_iff⟩

#print axioms parity_true_size_large
#print axioms parity_unrooted_noniso
#print axioms parity_simple_noniso
#print axioms vdeg_iso
#print axioms vdeg_shape
#print axioms vdeg_base_bound
#print axioms vdeg_sum_left
#print axioms vdeg_sum_right
#print axioms vdeg_root_center
#print axioms vdeg_root_child
#print axioms vdeg_forest_bound
#print axioms vdeg_forest_root
#print axioms vdeg_mixed_bound
#print axioms vdeg_first_bound
#print axioms vdeg_parity_nonroot
#print axioms vdeg_parity_root
#print axioms parity_unrooted_noniso_of_large

end
end TreeGraphBridge
