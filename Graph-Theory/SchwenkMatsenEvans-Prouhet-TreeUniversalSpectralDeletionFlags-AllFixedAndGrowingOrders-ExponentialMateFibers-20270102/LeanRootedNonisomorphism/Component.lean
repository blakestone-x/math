import Iso

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
noncomputable section
attribute [local instance] Classical.propDecidable

def Component {V:Type*} (A:V→V→Prop) (u:V) := {v:V // ReflTransGen A u v}

def componentGraph {V:Type*} (A:V→V→Prop) (u:V) : RootedGraph (Component A u) :=
  ⟨fun v w=>A v.1 w.1,⟨u,ReflTransGen.refl⟩⟩

theorem sumReach_left {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (u:V) (v:V⊕W) :
    ReflTransGen (sumAdj A B) (.inl u) v ↔ ∃w, v=.inl w ∧ ReflTransGen A u w := by
  constructor
  · intro h
    induction h with
    | refl=>exact ⟨u,rfl,ReflTransGen.refl⟩
    | tail hxy hyz ih=>
      rcases ih with ⟨w,rfl,hw⟩
      rename_i z
      cases z with
      | inl z=>exact ⟨z,rfl,hw.tail hyz⟩
      | inr z=>exact False.elim hyz
  · rintro ⟨w,rfl,hw⟩
    exact ReflTransGen.lift Sum.inl (fun _ _ h=>h) hw

theorem sumReach_right {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (u:W) (v:V⊕W) :
    ReflTransGen (sumAdj A B) (.inr u) v ↔ ∃w, v=.inr w ∧ ReflTransGen B u w := by
  constructor
  · intro h
    induction h with
    | refl=>exact ⟨u,rfl,ReflTransGen.refl⟩
    | tail hxy hyz ih=>
      rcases ih with ⟨w,rfl,hw⟩
      rename_i z
      cases z with
      | inl z=>exact False.elim hyz
      | inr z=>exact ⟨z,rfl,hw.tail hyz⟩
  · rintro ⟨w,rfl,hw⟩
    exact ReflTransGen.lift Sum.inr (fun _ _ h=>h) hw

def componentSumLeft {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (u:V) :
    RootGraphIso (componentGraph A u) (componentGraph (sumAdj A B) (.inl u)) where
  e:=
    {toFun:=fun v=>⟨.inl v.1,(sumReach_left A B u _).2 ⟨_,rfl,v.2⟩⟩,
     invFun:=fun v=>by
       rcases v with ⟨v,hv⟩
       cases v with
       | inl v=>exact ⟨v,by obtain ⟨w,hw,h⟩:=(sumReach_left A B u _).1 hv; cases hw; exact h⟩
       | inr v=>exact False.elim (by obtain ⟨w,hw,h⟩:=(sumReach_left A B u _).1 hv; cases hw),
     left_inv:=fun v=>Subtype.ext rfl,
     right_inv:=fun v=>by
       rcases v with ⟨v,hv⟩
       cases v with
       | inl v=>rfl
       | inr v=>exact False.elim (by obtain ⟨w,hw,h⟩:=(sumReach_left A B u _).1 hv; cases hw)}
  adj_iff _ _:=Iff.rfl
  root_eq:=rfl

def componentSumRight {V W:Type*} (A:V→V→Prop) (B:W→W→Prop) (u:W) :
    RootGraphIso (componentGraph B u) (componentGraph (sumAdj A B) (.inr u)) where
  e:=
    {toFun:=fun v=>⟨.inr v.1,(sumReach_right A B u _).2 ⟨_,rfl,v.2⟩⟩,
     invFun:=fun v=>by
       rcases v with ⟨v,hv⟩
       cases v with
       | inl v=>exact False.elim (by obtain ⟨w,hw,h⟩:=(sumReach_right A B u _).1 hv; cases hw)
       | inr v=>exact ⟨v,by obtain ⟨w,hw,h⟩:=(sumReach_right A B u _).1 hv; cases hw; exact h⟩,
     left_inv:=fun v=>Subtype.ext rfl,
     right_inv:=fun v=>by
       rcases v with ⟨v,hv⟩
       cases v with
       | inl v=>exact False.elim (by obtain ⟨w,hw,h⟩:=(sumReach_right A B u _).1 hv; cases hw)
       | inr v=>rfl}
  adj_iff _ _:=Iff.rfl
  root_eq:=rfl

def componentConnected {V:Type*} (g:RootedGraph V) (hs:Symmetric g.adj) (hc:RootConnected g) :
    RootGraphIso g (componentGraph g.adj g.root) :=
  ⟨{toFun:=fun v=>⟨v,ReflTransGen.symmetric hs (hc v)⟩,
     invFun:=Subtype.val,left_inv:=fun _=>rfl,right_inv:=fun _=>rfl},fun _ _=>Iff.rfl,rfl⟩

def rootGraph {V:Type*} (A:V→V→Prop) (r:V→Prop) : RootedGraph (PUnit.{1}⊕V) :=
  ⟨rootAdj A r,.inl PUnit.unit⟩

def rootAwayEquiv {V:Type*} (A:V→V→Prop) (r:V→Prop) : Away (rootGraph A r) ≃ V where
  toFun v:=by rcases v with ⟨v,hv⟩; cases v with | inl u=>cases u; exact False.elim (hv rfl) | inr v=>exact v
  invFun v:=⟨.inr v,by simp [rootGraph]⟩
  left_inv v:=by rcases v with ⟨v,hv⟩; cases v with | inl u=>cases u; exact False.elim (hv rfl) | inr v=>rfl
  right_inv _:=rfl

def rootNeighborEquiv {V:Type*} (A:V→V→Prop) (r:V→Prop) :
    RootNeighbors (rootGraph A r) ≃ Roots r where
  toFun v:=by
    rcases v with ⟨⟨v,hv⟩,ha⟩
    cases v with
    | inl u=>exact False.elim ha
    | inr v=>exact ⟨v,ha⟩
  invFun v:=⟨(rootAwayEquiv A r).symm v.1,v.2⟩
  left_inv v:=by
    rcases v with ⟨⟨v,hv⟩,ha⟩
    cases v with
    | inl u=>exact False.elim ha
    | inr v=>rfl
  right_inv _:=rfl

theorem rootAway_adj {V:Type*} (A:V→V→Prop) (r:V→Prop) (u v:Away (rootGraph A r)) :
    A (rootAwayEquiv A r u) (rootAwayEquiv A r v) ↔ awayAdj (rootGraph A r) u v := by
  rcases u with ⟨u,hu⟩; rcases v with ⟨v,hv⟩
  cases u with
  | inl u=>cases u; exact False.elim (hu rfl)
  | inr u=>cases v with | inl v=>cases v; exact False.elim (hv rfl) | inr v=>rfl

theorem rootAway_reach {V:Type*} (A:V→V→Prop) (r:V→Prop) (u v:Away (rootGraph A r)) :
    ReflTransGen A (rootAwayEquiv A r u) (rootAwayEquiv A r v) ↔ ReflTransGen (awayAdj (rootGraph A r)) u v := by
  constructor
  · intro h
    have hh:=ReflTransGen.lift (rootAwayEquiv A r).symm (p:=awayAdj (rootGraph A r))
      (fun a b ha=>by rw [←rootAway_adj A r,Equiv.apply_symm_apply,Equiv.apply_symm_apply]; exact ha) h
    simpa using hh
  · exact ReflTransGen.lift (rootAwayEquiv A r) (fun a b h=>(rootAway_adj A r a b).2 h)

def rootBranchIso {V:Type*} (A:V→V→Prop) (r:V→Prop) (u:Roots r) :
    RootGraphIso (componentGraph A u.1) (branchAt (rootGraph A r) ((rootNeighborEquiv A r).symm u)) where
  e:=
    {toFun:=fun v=>⟨(rootAwayEquiv A r).symm v.1,(rootAway_reach A r _ _).1 (by simpa using v.2)⟩,
     invFun:=fun v=>⟨rootAwayEquiv A r v.1,(rootAway_reach A r _ _).2 v.2⟩,
     left_inv:=fun v=>Subtype.ext ((rootAwayEquiv A r).apply_symm_apply _),
     right_inv:=fun v=>Subtype.ext ((rootAwayEquiv A r).symm_apply_apply _)}
  adj_iff:=fun v w=>by
    change awayAdj (rootGraph A r) ((rootAwayEquiv A r).symm v.1) ((rootAwayEquiv A r).symm w.1) ↔ A v.1 w.1
    rw [←rootAway_adj,Equiv.apply_symm_apply,Equiv.apply_symm_apply]
  root_eq:=rfl

def componentTypeCount {U V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (q:RootedGraph U) : ℕ :=
  Fintype.card {u:Roots r // Nonempty (RootGraphIso (componentGraph A u.1) q)}

theorem root_branchCount {U V:Type*} [Fintype V] (A:V→V→Prop) (r:V→Prop) (q:RootedGraph U) :
    branchTypeCount (rootGraph A r) q=componentTypeCount A r q := by
  unfold branchTypeCount componentTypeCount
  let e:=rootNeighborEquiv A r
  have he:∀u:Roots r, Nonempty (RootGraphIso (componentGraph A u.1) q) ↔
      Nonempty (RootGraphIso (branchAt (rootGraph A r) (e.symm u)) q) := by
    intro u
    constructor
    · rintro ⟨F⟩; exact ⟨(rootBranchIso A r u).symm.trans F⟩
    · rintro ⟨F⟩; exact ⟨(rootBranchIso A r u).trans F⟩
  exact Fintype.card_congr
    {toFun:=fun u=>⟨e u.1,(he (e u.1)).2 (by
        rw [e.symm_apply_apply]
        exact u.2)⟩,
      invFun:=fun u=>⟨e.symm u.1,(he u.1).1 u.2⟩,
      left_inv:=fun u=>Subtype.ext (e.symm_apply_apply _),
      right_inv:=fun u=>Subtype.ext (e.apply_symm_apply _)}

#print axioms sumReach_left
#print axioms sumReach_right
#print axioms componentSumLeft
#print axioms componentSumRight
#print axioms componentConnected
#print axioms rootNeighborEquiv
#print axioms rootAway_adj
#print axioms rootAway_reach
#print axioms rootBranchIso
#print axioms root_branchCount

end
end TreeGraphBridge
