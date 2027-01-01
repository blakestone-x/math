import DomBase
namespace Domination
open scoped BigOperators
variable {α κ W:Type*} [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ]
  [Fintype W] [DecidableEq W]
variable {R:Type*} [CommRing R]

abbrev GraftVertex (α κ W:Type*) := α ⊕ (α×κ×W)

def graftAdj (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop):
    GraftVertex α κ W→GraftVertex α κ W→Prop
  | Sum.inl i,Sum.inl j=>G.Adj i j
  | Sum.inl i,Sum.inr (j,_,w)=>i=j ∧ r w
  | Sum.inr (i,_,w),Sum.inl j=>i=j ∧ r w
  | Sum.inr (i,k,w),Sum.inr (j,l,v)=>i=j ∧ k=l ∧ H.Adj w v

def graft (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop):SimpleGraph (GraftVertex α κ W) where
  Adj:=graftAdj G H r
  symm:=by
    intro a b
    cases a with
    | inl i=>cases b with
      | inl j=>exact fun h=>G.symm h
      | inr p=>rintro ⟨h,h'⟩; exact ⟨h.symm,h'⟩
    | inr p=>cases b with
      | inl j=>rintro ⟨h,h'⟩; exact ⟨h.symm,h'⟩
      | inr q=>rintro ⟨h1,h2,h3⟩; exact ⟨h1.symm,h2.symm,H.symm h3⟩
  loopless:=⟨by
    intro a
    cases a with
    | inl i=>exact G.irrefl
    | inr p=>rintro ⟨_,_,h⟩; exact H.irrefl h⟩

def graftSel (s:Selection α) (t:α→κ→Selection W):Selection (GraftVertex α κ W)
  | Sum.inl i=>s i
  | Sum.inr (i,k,w)=>t i k w

def graftSelEquiv : (Selection α × (α→κ→Selection W))≃Selection (GraftVertex α κ W) where
  toFun p:=graftSel p.1 p.2
  invFun s:=(fun i=>s (Sum.inl i),fun i k w=>s (Sum.inr (i,k,w)))
  left_inv p:=by cases p; rfl
  right_inv s:=by funext v; cases v <;> rfl

def privateOK (H:SimpleGraph W) (r:W→Prop) (b:Bool) (t:Selection W):Prop:=
  ∀w,domAt H t w ∨ (b=true ∧ r w)

def rootFree (r:W→Prop) (t:Selection W):Prop:=¬∃w,t w=true ∧ r w

def localOK (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop)
    (s:Selection α) (i:α) (t:κ→Selection W):Prop:=
  (∀k,privateOK H r (s i) (t k)) ∧ (domAt G s i ∨ ∃k,¬rootFree r (t k))

omit [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ] [Fintype W] [DecidableEq W] in
theorem graft_domAt_old (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop)
    (s:Selection α) (t:α→κ→Selection W) (i:α):
    domAt (graft G H r) (graftSel s t) (Sum.inl i) ↔
      domAt G s i ∨ ∃k,¬rootFree r (t i k):=by
  classical
  unfold domAt rootFree
  push Not
  constructor
  · intro h
    rcases h with h|⟨u,hu,hAdj⟩
    · exact Or.inl (Or.inl h)
    · cases u with
      | inl j=>exact Or.inl (Or.inr ⟨j,hu,hAdj⟩)
      | inr p=>
        rcases p with ⟨j,k,w⟩
        change i=j ∧ r w at hAdj
        obtain ⟨rfl,hr⟩:=hAdj
        exact Or.inr ⟨k,w,hu,hr⟩
  · intro h
    rcases h with (h|⟨j,hj,hadj⟩)|⟨k,w,hw,hr⟩
    · exact Or.inl h
    · exact Or.inr ⟨Sum.inl j,hj,hadj⟩
    · exact Or.inr ⟨Sum.inr (i,k,w),hw,rfl,hr⟩

omit [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ] [Fintype W] [DecidableEq W] in
theorem graft_domAt_private (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop)
    (s:Selection α) (t:α→κ→Selection W) (i:α) (k:κ) (w:W):
    domAt (graft G H r) (graftSel s t) (Sum.inr (i,k,w)) ↔
      domAt H (t i k) w ∨ (s i=true ∧ r w):=by
  unfold domAt
  constructor
  · intro h
    rcases h with h|⟨u,hu,hAdj⟩
    · exact Or.inl (Or.inl h)
    · cases u with
      | inl j=>
        change i=j ∧ r w at hAdj
        obtain ⟨rfl,hr⟩:=hAdj
        exact Or.inr ⟨hu,hr⟩
      | inr p=>
        rcases p with ⟨j,l,v⟩
        change i=j ∧ k=l ∧ H.Adj w v at hAdj
        obtain ⟨rfl,rfl,h⟩:=hAdj
        exact Or.inl (Or.inr ⟨v,hu,h⟩)
  · intro h
    rcases h with (h|⟨v,hv,hadj⟩)|⟨hi,hr⟩
    · exact Or.inl h
    · exact Or.inr ⟨Sum.inr (i,k,v),hv,rfl,rfl,hadj⟩
    · exact Or.inr ⟨Sum.inl i,hi,rfl,hr⟩

omit [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ] [Fintype W] [DecidableEq W] in
theorem graft_dominating (G:SimpleGraph α) (H:SimpleGraph W) (r:W→Prop)
    (s:Selection α) (t:α→κ→Selection W):
    dominating (graft G H r) (graftSel s t)↔∀i,localOK G H r s i (t i):=by
  constructor
  · intro h i
    exact ⟨fun k w=>(graft_domAt_private G H r s t i k w).1 (h _),
      (graft_domAt_old G H r s t i).1 (h _)⟩
  · intro h v
    cases v with
    | inl i=>exact (graft_domAt_old G H r s t i).2 (h i).2
    | inr p=>rcases p with ⟨i,k,w⟩
             exact (graft_domAt_private G H r s t i k w).2 ((h i).1 k w)

omit [DecidableEq α] [DecidableEq κ] [DecidableEq W] in
theorem graft_weight (x:R) (s:Selection α) (t:α→κ→Selection W):
    weight x (graftSel s t)=weight x s * ∏i,∏k,weight x (t i k):=by
  unfold weight
  rw [Fintype.prod_sum_type,Fintype.prod_prod_type]
  congr 1
  apply Finset.prod_congr rfl
  intro a _
  rw [Fintype.prod_prod_type]
  rfl
end Domination
#print axioms Domination.graft_domAt_old
#print axioms Domination.graft_domAt_private
#print axioms Domination.graft_dominating
#print axioms Domination.graft_weight
