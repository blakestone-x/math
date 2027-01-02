import Tree

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
noncomputable section
attribute [local instance] Classical.propDecidable

structure RootGraphIso {V W:Type*} (g:RootedGraph V) (h:RootedGraph W) where
  e : V ≃ W
  adj_iff : ∀ u v, h.adj (e u) (e v) ↔ g.adj u v
  root_eq : e g.root=h.root

def RootGraphIso.refl {V:Type*} (g:RootedGraph V) : RootGraphIso g g :=
  ⟨Equiv.refl V,fun _ _=>Iff.rfl,rfl⟩

def RootGraphIso.symm {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) :
    RootGraphIso h g :=
  ⟨E.e.symm,fun u v=>by simpa using (E.adj_iff (E.e.symm u) (E.e.symm v)).symm,
    by rw [←E.root_eq,Equiv.symm_apply_apply]⟩

def RootGraphIso.trans {U V W:Type*} {g:RootedGraph U} {h:RootedGraph V} {q:RootedGraph W}
    (E:RootGraphIso g h) (F:RootGraphIso h q) : RootGraphIso g q :=
  ⟨E.e.trans F.e,fun u v=>(F.adj_iff _ _).trans (E.adj_iff _ _),
    by change F.e (E.e g.root)=q.root; rw [E.root_eq,F.root_eq]⟩

def Away {V:Type*} (g:RootedGraph V) := {v:V // v≠g.root}

def awayAdj {V:Type*} (g:RootedGraph V) (u v:Away g) : Prop := g.adj u.1 v.1

def RootNeighbors {V:Type*} (g:RootedGraph V) :=
  {v:Away g // g.adj g.root v.1}

instance {V:Type*} [Fintype V] (g:RootedGraph V) : Fintype (Away g) := by unfold Away; infer_instance
instance {V:Type*} [Fintype V] (g:RootedGraph V) : Fintype (RootNeighbors g) := by unfold RootNeighbors; infer_instance

def branchAt {V:Type*} (g:RootedGraph V) (u:RootNeighbors g) :
    RootedGraph {v:Away g // ReflTransGen (awayAdj g) u.1 v} :=
  ⟨fun v w=>awayAdj g v.1 w.1,⟨u.1,ReflTransGen.refl⟩⟩

def awayIso {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) :
    Away g ≃ Away h :=
  {toFun:=fun v=>⟨E.e v.1,by intro he; exact v.2 (E.e.injective (he.trans E.root_eq.symm))⟩,
    invFun:=fun w=>⟨E.e.symm w.1,by intro he; exact w.2 ((E.e.apply_symm_apply w.1).symm.trans ((congrArg E.e he).trans E.root_eq))⟩,
    left_inv:=fun v=>Subtype.ext (E.e.symm_apply_apply _),
    right_inv:=fun w=>Subtype.ext (E.e.apply_symm_apply _)}

theorem awayIso_adj {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h)
    (u v:Away g) : awayAdj h (awayIso E u) (awayIso E v) ↔ awayAdj g u v :=
  E.adj_iff _ _

def neighborIso {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) :
    RootNeighbors g ≃ RootNeighbors h :=
  {toFun:=fun u=>⟨awayIso E u.1,by
      change h.adj h.root (E.e u.1.1)
      rw [←E.root_eq,E.adj_iff]; exact u.2⟩,
    invFun:=fun v=>⟨(awayIso E).symm v.1,by
      change g.adj g.root (E.e.symm v.1.1)
      rw [←E.adj_iff,Equiv.apply_symm_apply,E.root_eq]; exact v.2⟩,
    left_inv:=fun u=>Subtype.ext ((awayIso E).symm_apply_apply _),
    right_inv:=fun v=>Subtype.ext ((awayIso E).apply_symm_apply _)}

theorem awayIso_reach {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h)
    (u v:Away g) :
    ReflTransGen (awayAdj h) (awayIso E u) (awayIso E v) ↔ ReflTransGen (awayAdj g) u v := by
  constructor
  · intro hh
    have he := ReflTransGen.lift (awayIso E).symm (p:=awayAdj g)
      (fun a b hab=>by rw [←awayIso_adj E,Equiv.apply_symm_apply,Equiv.apply_symm_apply]; exact hab) hh
    simpa using he
  · exact ReflTransGen.lift (awayIso E) (fun a b hab=>(awayIso_adj E a b).2 hab)

def branchIso {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h)
    (u:RootNeighbors g) : RootGraphIso (branchAt g u) (branchAt h (neighborIso E u)) :=
  {e:=
    {toFun:=fun v=>⟨awayIso E v.1,(awayIso_reach E u.1 v.1).2 v.2⟩,
      invFun:=fun w=>⟨(awayIso E).symm w.1,(awayIso_reach E u.1 ((awayIso E).symm w.1)).1 (by simpa using w.2)⟩,
      left_inv:=fun v=>Subtype.ext ((awayIso E).symm_apply_apply _),
      right_inv:=fun w=>Subtype.ext ((awayIso E).apply_symm_apply _)},
   adj_iff:=fun _ _=>awayIso_adj E _ _,
   root_eq:=rfl}

theorem branchType_invariant {U V W:Type*} {q:RootedGraph U} {g:RootedGraph V} {h:RootedGraph W}
    (E:RootGraphIso g h) (u:RootNeighbors g) :
    Nonempty (RootGraphIso (branchAt g u) q) ↔ Nonempty (RootGraphIso (branchAt h (neighborIso E u)) q) := by
  constructor
  · rintro ⟨F⟩; exact ⟨(branchIso E u).symm.trans F⟩
  · rintro ⟨F⟩; exact ⟨(branchIso E u).trans F⟩

def branchTypeCount {U V:Type*} [Fintype V] (g:RootedGraph V) (q:RootedGraph U) : ℕ :=
  Fintype.card {u:RootNeighbors g // Nonempty (RootGraphIso (branchAt g u) q)}

theorem branchTypeCount_invariant {U V W:Type*} [Fintype V] [Fintype W]
    {q:RootedGraph U} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) :
    branchTypeCount g q=branchTypeCount h q := by
  unfold branchTypeCount
  let e:=neighborIso E
  exact Fintype.card_congr
    {toFun:=fun u=>⟨e u.1,(branchType_invariant E u.1).1 u.2⟩,
      invFun:=fun v=>⟨e.symm v.1,(branchType_invariant E (e.symm v.1)).2 (by
        change Nonempty (RootGraphIso (branchAt h (e (e.symm v.1))) q)
        rw [e.apply_symm_apply]
        exact v.2)⟩,
      left_inv:=fun u=>Subtype.ext (e.symm_apply_apply _),
      right_inv:=fun v=>Subtype.ext (e.apply_symm_apply _)}

#print axioms RootGraphIso.symm
#print axioms RootGraphIso.trans
#print axioms awayIso_adj
#print axioms neighborIso
#print axioms awayIso_reach
#print axioms branchIso
#print axioms branchType_invariant
#print axioms branchTypeCount_invariant

end
end TreeGraphBridge
