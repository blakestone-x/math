import Collections
import Mathlib.Combinatorics.SimpleGraph.Basic
namespace Pak

variable {H V:Type*} (L:Layout H V)

def crossingGraph : SimpleGraph (H⊕V) where
  Adj
  | .inl h,.inr v=>Cross (L.hs h) (L.vs v)
  | .inr v,.inl h=>Cross (L.hs h) (L.vs v)
  | _,_=>False
  symm := by intro x y h; cases x <;> cases y <;> exact h
  loopless:=⟨by intro x; cases x <;> exact id⟩

def IndependentSet (S:Finset (H⊕V)):Prop :=
  ∀ x∈S,∀ y∈S,¬(crossingGraph L).Adj x y

variable [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V]
def selectionBool (S:Finset (H⊕V)) : (H→Bool)×(V→Bool) :=
  (fun h=>decide (Sum.inl h∈S),fun v=>decide (Sum.inr v∈S))

def selectionSet (st:(H→Bool)×(V→Bool)) : Finset (H⊕V) :=
  Finset.univ.filter (fun a=>Sum.elim st.1 st.2 a=true)

omit [DecidableEq H] [DecidableEq V] in theorem selectionSet_mem_h (st:(H→Bool)×(V→Bool)) (h:H):
    Sum.inl h∈selectionSet st ↔ st.1 h=true := by simp [selectionSet]
omit [DecidableEq H] [DecidableEq V] in theorem selectionSet_mem_v (st:(H→Bool)×(V→Bool)) (v:V):
    Sum.inr v∈selectionSet st ↔ st.2 v=true := by simp [selectionSet]

omit [DecidableEq H] [DecidableEq V] in theorem selectionSet_independent (st:(H→Bool)×(V→Bool)):
    Independent L st.1 st.2 ↔ IndependentSet L (selectionSet st) := by
  constructor
  · intro h x hx y hy
    cases x with
    | inl a =>
      cases y with
      | inl b=>exact id
      | inr b=>
        intro he
        exact h a b he ⟨(selectionSet_mem_h st a).1 hx,(selectionSet_mem_v st b).1 hy⟩
    | inr a =>
      cases y with
      | inl b=>
        intro he
        exact h b a he ⟨(selectionSet_mem_h st b).1 hy,(selectionSet_mem_v st a).1 hx⟩
      | inr b=>exact id
  · intro h a b he hh
    exact h (.inl a) ((selectionSet_mem_h st a).2 hh.1) (.inr b) ((selectionSet_mem_v st b).2 hh.2) he

theorem selectionBool_inverse (st:(H→Bool)×(V→Bool)): selectionBool (selectionSet st)=st := by
  apply Prod.ext
  · funext h
    have he:=selectionSet_mem_h st h
    cases hs:st.1 h <;> simp [selectionBool,he,hs]
  · funext v
    have he:=selectionSet_mem_v st v
    cases hs:st.2 v <;> simp [selectionBool,he,hs]

theorem selectionSet_inverse (S:Finset (H⊕V)): selectionSet (selectionBool S)=S := by
  ext x
  cases x <;> simp [selectionSet,selectionBool]

def independentEquiv :
    {S:Finset (H⊕V)//IndependentSet L S} ≃
      {st:(H→Bool)×(V→Bool)//Independent L st.1 st.2} where
  toFun S:=⟨selectionBool S.val,by
    apply (selectionSet_independent L _).2
    rw [selectionSet_inverse]
    exact S.property⟩
  invFun st:=⟨selectionSet st.val,(selectionSet_independent L _).1 st.property⟩
  left_inv S:=Subtype.ext (selectionSet_inverse S.val)
  right_inv st:=Subtype.ext (selectionBool_inverse st.val)

def actualCountEquiv :
    {S:Finset (H⊕V)//IndependentSet L S} ≃
      {c:PairId L→List Step//ValidCollection L c} :=
  (independentEquiv L).trans (exactBijection L)

theorem actualCountEquality :
    Nat.card {S:Finset (H⊕V)//IndependentSet L S}=
      Nat.card {c:PairId L→List Step//ValidCollection L c} :=
  Nat.card_congr (actualCountEquiv L)

instance finite_valid_collections:Finite {c:PairId L→List Step//ValidCollection L c}:=
  Finite.of_injective (actualCountEquiv L).symm (actualCountEquiv L).symm.injective

omit [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V] in
theorem pair_start_ne_finish (p:PairId L):start L p≠finish L p := by
  cases p <;> simp [start,finish,hStart,hEnd,vStart,vEnd,hBlockStart,hBlockEnd,vBlockStart,vBlockEnd]

def terminal (p:PairId L) (b:Bool):Point:=if b then finish L p else start L p

omit [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V] in
theorem terminal_mem (c:PairId L→List Step) (hc:ValidCollection L c) (p:PairId L) (b:Bool):
    terminal L p b∈vertices (start L p) (c p) := by
  cases b
  · exact mem_vertices_start _ _
  · unfold terminal
    simp only [if_true]
    rw [←(hc.1 p).1]
    exact endpoint_mem _ _

omit [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V] in
theorem all_terminals_distinct : Function.Injective (fun p:PairId L × Bool=>terminal L p.1 p.2) := by
  intro ⟨p,b⟩ ⟨q,b'⟩ he
  by_cases hp:p=q
  · subst q
    have hb:b=b':=by cases b <;> cases b' <;> simp [terminal] at he ⊢
                     · exact False.elim ((pair_start_ne_finish L p) he)
                     · exact False.elim ((pair_start_ne_finish L p) he.symm)
    exact Prod.ext rfl hb
  · let c:=assignmentPaths L (fun _=>false) (fun _=>false)
    have hc:ValidCollection L c:=assignment_valid L _ _ (by intro _ _ _; simp)
    have hm:=terminal_mem L c hc p b
    have hn:=terminal_mem L c hc q b'
    change terminal L p b=terminal L q b' at he
    rw [←he] at hn
    exact False.elim (hc.2 p q hp _ hm hn)

omit [Fintype H] [DecidableEq H] [Fintype V] [DecidableEq V] in
theorem endpoints_five_levels (p:PairId L):
    -2≤pz (start L p) ∧ pz (start L p)≤2 ∧ -2≤pz (finish L p) ∧ pz (finish L p)≤2 := by
  cases p <;> simp [start,finish,hStart,hEnd,vStart,vEnd,hBlockStart,hBlockEnd,vBlockStart,vBlockEnd,pz]

end Pak

#print axioms Pak.crossingGraph
#print axioms Pak.IndependentSet
#print axioms Pak.selectionBool
#print axioms Pak.selectionSet
#print axioms Pak.selectionSet_mem_h
#print axioms Pak.selectionSet_mem_v
#print axioms Pak.selectionSet_independent
#print axioms Pak.selectionBool_inverse
#print axioms Pak.selectionSet_inverse
#print axioms Pak.independentEquiv
#print axioms Pak.actualCountEquiv
#print axioms Pak.actualCountEquality
#print axioms Pak.pair_start_ne_finish
#print axioms Pak.terminal
#print axioms Pak.terminal_mem
#print axioms Pak.all_terminals_distinct
#print axioms Pak.endpoints_five_levels
