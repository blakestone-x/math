import Component

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
noncomputable section
attribute [local instance] Classical.propDecidable

theorem iso_type_iff {U V W:Type*} {g:RootedGraph V} {h:RootedGraph W} {q:RootedGraph U}
    (E:RootGraphIso g h) :
    Nonempty (RootGraphIso g q) ↔ Nonempty (RootGraphIso h q) := by
  constructor
  · rintro ⟨F⟩; exact ⟨E.symm.trans F⟩
  · rintro ⟨F⟩; exact ⟨E.trans F⟩

theorem componentTypeCount_sum {U V W:Type*} [Fintype V] [Fintype W]
    (A:V→V→Prop) (B:W→W→Prop) (r:V→Prop) (s:W→Prop) (q:RootedGraph U) :
    componentTypeCount (sumAdj A B) (sumRoot r s) q =
      componentTypeCount A r q + componentTypeCount B s q := by
  unfold componentTypeCount
  let e:{u:Roots (sumRoot r s) // Nonempty (RootGraphIso (componentGraph (sumAdj A B) u.1) q)} ≃
      ({u:Roots r // Nonempty (RootGraphIso (componentGraph A u.1) q)} ⊕
       {u:Roots s // Nonempty (RootGraphIso (componentGraph B u.1) q)}) :=
    {toFun:=fun u=>by
      rcases u with ⟨⟨u,hu⟩,ht⟩
      cases u with
      | inl u=>exact .inl ⟨⟨u,hu⟩,(iso_type_iff (componentSumLeft A B u)).2 ht⟩
      | inr u=>exact .inr ⟨⟨u,hu⟩,(iso_type_iff (componentSumRight A B u)).2 ht⟩,
      invFun:=fun u=>match u with
      | .inl ⟨⟨u,hu⟩,ht⟩=>⟨⟨.inl u,hu⟩,(iso_type_iff (componentSumLeft A B u)).1 ht⟩
      | .inr ⟨⟨u,hu⟩,ht⟩=>⟨⟨.inr u,hu⟩,(iso_type_iff (componentSumRight A B u)).1 ht⟩,
      left_inv:=fun u=>by rcases u with ⟨⟨u,hu⟩,ht⟩; cases u <;> rfl,
      right_inv:=fun u=>by rcases u with ⟨⟨u,hu⟩,ht⟩|⟨⟨u,hu⟩,ht⟩ <;> rfl}
  rw [Fintype.card_congr e,Fintype.card_sum]

theorem componentTypeCount_single {U V:Type*} [Fintype V] (g:RootedGraph V) (q:RootedGraph U)
    (hs:Symmetric g.adj) (hc:RootConnected g) :
    componentTypeCount g.adj g.rootPred q=if Nonempty (RootGraphIso g q) then 1 else 0 := by
  unfold componentTypeCount
  have he:=iso_type_iff (q:=q) (componentConnected g hs hc)
  by_cases h:Nonempty (RootGraphIso g q)
  · rw [if_pos h]
    let e:{u:Roots g.rootPred // Nonempty (RootGraphIso (componentGraph g.adj u.1) q)} ≃ Unit :=
      {toFun:=fun _=>(),invFun:=fun _=>⟨⟨g.root,rfl⟩,he.1 h⟩,
        left_inv:=fun u=>Subtype.ext (Subtype.ext u.1.2.symm),right_inv:=fun _=>rfl}
    exact (Fintype.card_congr e).trans Fintype.card_unit
  · rw [if_neg h]
    letI:IsEmpty {u:Roots g.rootPred // Nonempty (RootGraphIso (componentGraph g.adj u.1) q)} :=
      ⟨fun u=>h (he.2 (u.1.2 ▸ u.2))⟩
    exact Fintype.card_eq_zero

theorem componentTypeCount_forest {U:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (q:RootedGraph U)
    (hs:∀i,Symmetric (g i).adj) (hc:∀i,RootConnected (g i)) (n:ℕ) :
    componentTypeCount (forestAdj g n) (forestRoots g n) q =
      ∑i∈range n, if Nonempty (RootGraphIso (g i) q) then 1 else 0 := by
  induction n with
  | zero=>
    unfold componentTypeCount
    letI:IsEmpty {u:Roots (forestRoots g 0) // Nonempty (RootGraphIso (componentGraph (forestAdj g 0) u.1) q)} :=
      ⟨fun u=>PEmpty.elim u.1.1⟩
    rw [Fintype.card_eq_zero]
    simp
  | succ n ih=>
    change componentTypeCount (sumAdj (forestAdj g n) (g n).adj) (sumRoot (forestRoots g n) (g n).rootPred) q=_
    rw [componentTypeCount_sum,ih,componentTypeCount_single _ _ (hs n) (hc n),Finset.sum_range_succ]

theorem branchTypeCount_forest {U:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (q:RootedGraph U)
    (hs:∀i,Symmetric (g i).adj) (hc:∀i,RootConnected (g i)) (n:ℕ) :
    branchTypeCount (forestRooted g n) q =
      ∑i∈range n, if Nonempty (RootGraphIso (g i) q) then 1 else 0 := by
  change branchTypeCount (rootGraph (forestAdj g n) (forestRoots g n)) q=_
  rw [root_branchCount,componentTypeCount_forest g q hs hc]

def pullGraphIso {V W:Type*} (e:V≃W) (g:RootedGraph W) :
    RootGraphIso (pullGraph e g) g :=
  ⟨e,fun _ _=>Iff.rfl,e.apply_symm_apply _⟩

def shapeNodeIso (l r:Shape) :
    RootGraphIso (shapeGraph (.node l r))
      (rootGraph (sumAdj (Adj l) (Adj r)) (sumRoot (shapeGraph l).rootPred (shapeGraph r).rootPred)) :=
  ⟨Equiv.refl _,by
    intro u v
    cases u with
    | inl a=>cases v with | inl b=>rfl | inr v=>cases v <;> rfl
    | inr u=>cases u <;> cases v with | inl b=>rfl | inr v=>cases v <;> rfl,
   rfl⟩

theorem node_branchCount (l r:Shape) {U:Type*} (q:RootedGraph U) :
    branchTypeCount (shapeGraph (.node l r)) q =
      (if Nonempty (RootGraphIso (shapeGraph l) q) then 1 else 0)+
      (if Nonempty (RootGraphIso (shapeGraph r) q) then 1 else 0) := by
  rw [branchTypeCount_invariant (q:=q) (shapeNodeIso l r),root_branchCount,componentTypeCount_sum]
  change componentTypeCount (shapeGraph l).adj (shapeGraph l).rootPred q +
    componentTypeCount (shapeGraph r).adj (shapeGraph r).rootPred q=_
  rw [componentTypeCount_single _ _ (adj_symm l) (shape_connected l),
    componentTypeCount_single _ _ (adj_symm r) (shape_connected r)]

theorem rootIso_size {V W:Type*} [Fintype V] [Fintype W] {g:RootedGraph V} {h:RootedGraph W}
    (E:RootGraphIso g h) : Fintype.card V=Fintype.card W := Fintype.card_congr E.e

theorem shapeNodeIso_sizes {l r a b:Shape} (E:RootGraphIso (shapeGraph (.node l r)) (shapeGraph (.node a b))) :
    l.vertices=a.vertices ∨ l.vertices=b.vertices := by
  have h:=branchTypeCount_invariant (q:=shapeGraph l) E
  rw [node_branchCount,node_branchCount] at h
  have hi:Nonempty (RootGraphIso (shapeGraph l) (shapeGraph l)) := ⟨RootGraphIso.refl _⟩
  by_cases ha:Nonempty (RootGraphIso (shapeGraph a) (shapeGraph l))
  · obtain ⟨F⟩:=ha
    have he:=rootIso_size F
    rw [vertex_card,vertex_card] at he
    exact Or.inl he.symm
  · by_cases hb:Nonempty (RootGraphIso (shapeGraph b) (shapeGraph l))
    · obtain ⟨F⟩:=hb
      have he:=rootIso_size F
      rw [vertex_card,vertex_card] at he
      exact Or.inr he.symm
    · simp [hi,ha,hb] at h

theorem baseGraph_noniso : ¬Nonempty (RootGraphIso (shapeGraph L0) (shapeGraph L1)) := by
  rintro ⟨E⟩
  unfold L0 L1 at E
  have h:=shapeNodeIso_sizes E
  norm_num [Shape.vertices] at h

theorem mixedGraph_type (M s i:ℕ) :
    Nonempty (RootGraphIso (mixedGraph M s i) (shapeGraph L1)) ↔ ¬i<M-s := by
  unfold mixedGraph
  split
  · rename_i h; simp [h,baseGraph_noniso]
  · rename_i h; exact iff_of_true ⟨pullGraphIso baseVertexEquiv (shapeGraph L1)⟩ h

theorem interval_count (M k:ℕ) :
    (∑i∈range M, if ¬i<k then 1 else 0)=M-k := by
  induction M with
  | zero=>simp
  | succ M ih=>
    rw [Finset.sum_range_succ,ih]
    by_cases h:M<k <;> simp [h] <;> omega

theorem firstGraph_count (M s:ℕ) (hs:s≤M) :
    branchTypeCount (firstGraph M s) (shapeGraph L1)=s := by
  unfold firstGraph
  rw [branchTypeCount_forest (mixedGraph M s) (shapeGraph L1)
    (fun i=>(mixedGraph_wellFormed M s i).1) (mixedGraph_connected M s)]
  simp only [mixedGraph_type]
  rw [interval_count]
  omega

theorem firstGraph_iso_type {M s t:ℕ} (hs:s≤M) (ht:t≤M)
    (E:RootGraphIso (firstGraph M s) (firstGraph M t)) : s=t := by
  rw [←firstGraph_count M s hs,←firstGraph_count M t ht]
  exact branchTypeCount_invariant E

#print axioms iso_type_iff
#print axioms componentTypeCount_sum
#print axioms componentTypeCount_single
#print axioms componentTypeCount_forest
#print axioms branchTypeCount_forest
#print axioms pullGraphIso
#print axioms shapeNodeIso
#print axioms node_branchCount
#print axioms rootIso_size
#print axioms shapeNodeIso_sizes
#print axioms baseGraph_noniso
#print axioms mixedGraph_type
#print axioms interval_count
#print axioms firstGraph_count
#print axioms firstGraph_iso_type

end
end TreeGraphBridge
