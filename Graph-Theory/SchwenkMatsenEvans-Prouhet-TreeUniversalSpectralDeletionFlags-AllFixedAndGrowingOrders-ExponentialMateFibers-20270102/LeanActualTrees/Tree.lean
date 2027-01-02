import Connected
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def Darts {V:Type*} (A:V→V→Prop) := {uv:V×V // A uv.1 uv.2}
def Roots {V:Type*} (r:V→Prop) := {v:V // r v}

instance {V:Type*} [Fintype V] (A:V→V→Prop) : Fintype (Darts A) := by
  unfold Darts
  infer_instance
instance {V:Type*} [Fintype V] (r:V→Prop) : Fintype (Roots r) := by
  unfold Roots
  infer_instance

def dartsSumEquiv {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) :
    Darts (sumAdj A B) ≃ Darts A ⊕ Darts B where
  toFun p:=by
    rcases p with ⟨⟨u,v⟩,h⟩
    cases u <;> cases v
    · rename_i u v; exact .inl ⟨(u,v),h⟩
    · exact False.elim h
    · exact False.elim h
    · rename_i u v; exact .inr ⟨(u,v),h⟩
  invFun p:=match p with
    | .inl ⟨⟨u,v⟩,h⟩=>⟨(.inl u,.inl v),h⟩
    | .inr ⟨⟨u,v⟩,h⟩=>⟨(.inr u,.inr v),h⟩
  left_inv p:=by
    rcases p with ⟨⟨u,v⟩,h⟩
    cases u <;> cases v
    · rfl
    · exact False.elim h
    · exact False.elim h
    · rfl
  right_inv p:=by rcases p with ⟨⟨u,v⟩,h⟩|⟨⟨u,v⟩,h⟩ <;> rfl

def dartsRootEquiv {V:Type*} (A:V→V→Prop) (r:V→Prop) :
    Darts (rootAdj A r) ≃ Roots r ⊕ Roots r ⊕ Darts A where
  toFun p:=by
    rcases p with ⟨⟨u,v⟩,h⟩
    cases u <;> cases v
    · exact False.elim h
    · exact .inl ⟨_,h⟩
    · exact .inr (.inl ⟨_,h⟩)
    · rename_i u v; exact .inr (.inr ⟨(u,v),h⟩)
  invFun p:=match p with
    | .inl ⟨v,h⟩=>⟨(.inl PUnit.unit,.inr v),h⟩
    | .inr (.inl ⟨v,h⟩)=>⟨(.inr v,.inl PUnit.unit),h⟩
    | .inr (.inr ⟨⟨u,v⟩,h⟩)=>⟨(.inr u,.inr v),h⟩
  left_inv p:=by
    rcases p with ⟨⟨u,v⟩,h⟩
    cases u <;> cases v
    · exact False.elim h
    · rfl
    · rfl
    · rfl
  right_inv p:=by rcases p with ⟨v,h⟩|⟨v,h⟩|⟨⟨u,v⟩,h⟩ <;> rfl

def rootsSumEquiv {V W:Type*} (r:V→Prop) (s:W→Prop) :
    Roots (sumRoot r s) ≃ Roots r ⊕ Roots s where
  toFun v:=by rcases v with ⟨v,h⟩; cases v with | inl x=>exact .inl ⟨x,h⟩ | inr y=>exact .inr ⟨y,h⟩
  invFun v:=match v with | .inl ⟨x,h⟩=>⟨.inl x,h⟩ | .inr ⟨y,h⟩=>⟨.inr y,h⟩
  left_inv v:=by rcases v with ⟨v,h⟩; cases v <;> rfl
  right_inv v:=by cases v <;> rfl

theorem roots_single {V:Type*} [Fintype V] (g:RootedGraph V) :
    Fintype.card (Roots g.rootPred)=1 := by
  let e:Roots g.rootPred ≃ Unit :=
    {toFun:=fun _=>(),invFun:=fun _=>⟨g.root,rfl⟩,left_inv:=fun x=>Subtype.ext x.2.symm,right_inv:=fun _=>rfl}
  exact (Fintype.card_congr e).trans Fintype.card_unit

theorem roots_forest {V:ℕ→Type*} [∀i,Fintype (V i)] (g:∀i,RootedGraph (V i)) (n:ℕ) :
    Fintype.card (Roots (forestRoots g n))=n := by
  induction n with
  | zero=>
    letI:IsEmpty (Roots (forestRoots g 0)):=⟨fun v=>PEmpty.elim v.1⟩
    exact Fintype.card_eq_zero
  | succ n ih=>
    change Fintype.card (Roots (sumRoot (forestRoots g n) (g n).rootPred))=n+1
    rw [Fintype.card_congr (rootsSumEquiv _ _),Fintype.card_sum,ih,roots_single]

theorem darts_sum {V W:Type*} [Fintype V] [Fintype W] (A:V→V→Prop) (B:W→W→Prop) :
    Fintype.card (Darts (sumAdj A B))=Fintype.card (Darts A)+Fintype.card (Darts B) := by
  rw [Fintype.card_congr (dartsSumEquiv A B),Fintype.card_sum]

theorem darts_root {V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) :
    Fintype.card (Darts (rootAdj A r))=2*Fintype.card (Roots r)+Fintype.card (Darts A) := by
  rw [Fintype.card_congr (dartsRootEquiv A r),Fintype.card_sum,Fintype.card_sum]
  omega

theorem darts_shape (t:Shape) :
    Fintype.card (Darts (Adj t))+2=2*Fintype.card (Vertex t) := by
  induction t with
  | leaf=>
    letI:IsEmpty (Darts (Adj .leaf)):=⟨fun x=>x.2⟩
    rw [Fintype.card_eq_zero]
    rfl
  | node l r hl hr=>
    have he : Adj (.node l r)=rootAdj (sumAdj (Adj l) (Adj r)) (sumRoot (shapeGraph l).rootPred (shapeGraph r).rootPred) := by
      funext u v
      cases u with
      | inl a=>cases v with | inl b=>rfl | inr v=>cases v <;> rfl
      | inr u=>cases u <;> cases v with | inl b=>rfl | inr v=>cases v <;> rfl
    change Fintype.card (Darts (Adj (.node l r)))+2=2*Fintype.card (PUnit.{1}⊕(Vertex l⊕Vertex r))
    rw [he,darts_root,darts_sum,Fintype.card_congr (rootsSumEquiv _ _),Fintype.card_sum,
      roots_single,roots_single,Fintype.card_sum,Fintype.card_sum,Fintype.card_punit]
    omega

theorem darts_pull {V W:Type*} [Fintype V] [Fintype W] (e:V≃W) (g:RootedGraph W) :
    Fintype.card (Darts (pullGraph e g).adj)=Fintype.card (Darts g.adj) := by
  let ee:Darts (pullGraph e g).adj ≃ Darts g.adj :=
    {toFun:=fun x=>⟨(e x.1.1,e x.1.2),x.2⟩,
      invFun:=fun x=>⟨(e.symm x.1.1,e.symm x.1.2),by simpa [pullGraph] using x.2⟩,
      left_inv:=fun x=>Subtype.ext (Prod.ext (e.symm_apply_apply _) (e.symm_apply_apply _)),
      right_inv:=fun x=>Subtype.ext (Prod.ext (e.apply_symm_apply _) (e.apply_symm_apply _))}
  exact Fintype.card_congr ee

theorem darts_forest {V:ℕ→Type*} [∀i,Fintype (V i)] (g:∀i,RootedGraph (V i))
    (h:∀i,Fintype.card (Darts (g i).adj)+2=2*Fintype.card (V i)) (n:ℕ) :
    Fintype.card (Darts (forestAdj g n))+2*n=2*Fintype.card (vertexUnion V n) := by
  induction n with
  | zero=>
    letI:IsEmpty (Darts (forestAdj g 0)):=⟨fun x=>PEmpty.elim x.1.1⟩
    rw [Fintype.card_eq_zero]
    rfl
  | succ n ih=>
    change Fintype.card (Darts (sumAdj (forestAdj g n) (g n).adj))+2*(n+1)=
      2*Fintype.card (vertexUnion V n⊕V n)
    rw [darts_sum,Fintype.card_sum]
    have hh:=h n
    omega

theorem darts_rootedForest {V:ℕ→Type*} [∀i,Fintype (V i)] (g:∀i,RootedGraph (V i))
    (h:∀i,Fintype.card (Darts (g i).adj)+2=2*Fintype.card (V i)) (n:ℕ) :
    Fintype.card (Darts (forestRooted g n).adj)+2=2*Fintype.card (PUnit.{1}⊕vertexUnion V n) := by
  change Fintype.card (Darts (rootAdj (forestAdj g n) (forestRoots g n)))+2=_
  rw [darts_root,roots_forest,Fintype.card_sum,Fintype.card_punit]
  have hh:=darts_forest g h n
  omega

theorem darts_mixed (M s i:ℕ) :
    Fintype.card (Darts (mixedGraph M s i).adj)+2=2*Fintype.card (Vertex L0) := by
  unfold mixedGraph
  split
  · exact darts_shape _
  · rw [darts_pull,Fintype.card_congr baseVertexEquiv]
    exact darts_shape _

theorem darts_parity (M:ℕ) (ε:Bool) :
    Fintype.card (Darts (parityGraph M ε).adj)+2=2*Fintype.card (fullVertexType (Vertex L0) M ε) := by
  apply darts_rootedForest
  intro i
  apply darts_rootedForest
  exact darts_mixed M _

theorem actualParitySimpleGraph_tree (M:ℕ) (ε:Bool) :
    (actualParitySimpleGraph M ε).IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨actualParitySimpleGraph_connected M ε,?_⟩
  let G:=actualParitySimpleGraph M ε
  let E:G.Dart ≃ Darts (parityGraph M ε).adj :=
    {toFun:=fun d=>⟨d.toProd,d.adj⟩,invFun:=fun d=>⟨d.1,d.2⟩,
      left_inv:=fun d=>by cases d; rfl,right_inv:=fun d=>by cases d; rfl}
  have h:=darts_parity M ε
  rw [←Fintype.card_congr E,G.dart_card_eq_twice_card_edges] at h
  rw [Nat.card_eq_fintype_card,←SimpleGraph.edgeFinset_card,Nat.card_eq_fintype_card]
  change 2*G.edgeFinset.card+2=2*Fintype.card (fullVertexType (Vertex L0) M ε) at h
  change G.edgeFinset.card+1=Fintype.card (fullVertexType (Vertex L0) M ε)
  omega

#print axioms roots_single
#print axioms roots_forest
#print axioms darts_sum
#print axioms darts_root
#print axioms darts_shape
#print axioms darts_pull
#print axioms darts_forest
#print axioms darts_rootedForest
#print axioms darts_mixed
#print axioms darts_parity
#print axioms actualParitySimpleGraph_tree

end
end TreeGraphBridge
