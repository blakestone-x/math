import States
namespace MSVC
variable {V : Type*} [DecidableEq V]

theorem join_state (B F G : Finset V) (E H : Finset (Edge V)) (a : Assignment V)
    (hEH : Disjoint E H) (hFG : Disjoint F G)
    (hF : ∀ v∈F, noIncident H v) (hG : ∀ v∈G, noIncident E v) :
    state B (F∪G) (E∪H) a=joinState (state B F E a) (state B G H a) := by
  apply State.ext'
  · funext v
    by_cases hv : v∈B <;> simp [state,joinState,hv,load_union E H hEH]
  · change histogram (F∪G) (E∪H) a=histogram F E a+histogram G H a
    rw [hist_union F G hFG]
    congr 1
    · apply hist_congr
      intro v hv
      simp [load_union E H hEH,load_zero (hF v hv) a]
    · apply hist_congr
      intro v hv
      simp [load_union E H hEH,load_zero (hG v hv) a]

theorem join_exact (B F G : Finset V) (E H : Finset (Edge V))
    (hEH : Disjoint E H) (hFG : Disjoint F G)
    (hF : ∀ v∈F, noIncident H v) (hG : ∀ v∈G, noIncident E v) (s : State V) :
    Realizable B (F∪G) (E∪H) s ↔ ∃ t u,Realizable B F E t ∧ Realizable B G H u ∧ s=joinState t u := by
  constructor
  · rintro ⟨a,ha⟩
    exact ⟨state B F E a,state B G H a,⟨a,rfl⟩,⟨a,rfl⟩,ha.symm.trans (join_state B F G E H a hEH hFG hF hG)⟩
  · rintro ⟨t,u,⟨a,ha⟩,⟨b,hb⟩,rfl⟩
    let c : Assignment V := fun e => if e∈E then a e else b e
    have hc1 : state B F E c=state B F E a := state_congr (fun e he => by simp [c,he])
    have hc2 : state B G H c=state B G H b := state_congr (fun e he => by have hne : e∉E := fun h => Finset.disjoint_left.mp hEH h he; exact if_neg hne)
    exact ⟨c,by rw [join_state B F G E H c hEH hFG hF hG,hc1,hc2,ha,hb]⟩

-- A certified nice-tree computation carrying exact bag, forgotten vertices, and introduced edges.
inductive Trace : Finset V → Finset V → Finset (Edge V) → Type _
  | leaf : Trace ∅ ∅ ∅
  | vertex {B F E} (v : V) (hn : noIncident E v) (t : Trace B F E) : Trace (insert v B) F E
  | edge {B F E} (e : Edge V) (he : e∉E) (h1 : e.1∈B) (h2 : e.2∈B) (hBF : Disjoint B F) (t : Trace B F E) : Trace B F (insert e E)
  | forget {B F E} (v : V) (hv : v∈B) (hn : v∉F) (t : Trace B F E) : Trace (B.erase v) (insert v F) E
  | join {B F G E H} (hEH : Disjoint E H) (hFG : Disjoint F G) (hF : ∀ v∈F,noIncident H v) (hG : ∀ v∈G,noIncident E v)
    (t : Trace B F E) (u : Trace B G H) : Trace B (F∪G) (E∪H)

def table : {B F : Finset V} → {E : Finset (Edge V)} → Trace B F E → State V → Prop
  | _,_,_,.leaf,s => s=zeroState
  | _,_,_,.vertex _ _ t,s => table t s
  | _,_,_,.edge e _ _ _ _ t,s => ∃ u,table t u ∧ (s=incState u e.1 ∨ s=incState u e.2)
  | _,_,_,.forget v _ _ t,s => ∃ u,table t u ∧ s=forgetState u v
  | _,_,_,.join _ _ _ _ t u,s => ∃ p q,table t p ∧ table u q ∧ s=joinState p q

theorem table_exact {B F : Finset V} {E : Finset (Edge V)} (t : Trace B F E) (s : State V) : table t s ↔ Realizable B F E s := by
  induction t generalizing s with
  | leaf => exact (leaf_exact s).symm
  | vertex v hn t ih => simpa only [table,ih] using (introduce_vertex_exact _ _ _ v hn s).symm
  | edge e he h1 h2 hBF t ih => simpa only [table,ih] using (introduce_edge_exact _ _ _ e he h1 h2 hBF s).symm
  | forget v hv hn t ih => simpa only [table,ih] using (forget_exact _ _ _ v hv hn s).symm
  | join hEH hFG hF hG t u iht ihu => simpa only [table,iht,ihu] using (join_exact _ _ _ _ _ hEH hFG hF hG s).symm
end MSVC

#print axioms MSVC.join_state
#print axioms MSVC.join_exact
#print axioms MSVC.Trace
#print axioms MSVC.table
#print axioms MSVC.table_exact
#print axioms MSVC.Trace.leaf
#print axioms MSVC.Trace.vertex
#print axioms MSVC.Trace.edge
#print axioms MSVC.Trace.forget
#print axioms MSVC.Trace.join
