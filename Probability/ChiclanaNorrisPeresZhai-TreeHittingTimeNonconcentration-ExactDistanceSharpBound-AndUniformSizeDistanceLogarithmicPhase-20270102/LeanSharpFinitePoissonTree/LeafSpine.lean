import SharpArithmetic
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph

abbrev LeafSpineVertex (n : Nat) (b : Fin n→Nat) := Fin (n+1) ⊕ (Σ j:Fin n,Fin (b j))

def leafSpineAdj {n : Nat} {b : Fin n→Nat} : LeafSpineVertex n b→LeafSpineVertex n b→Prop
  | Sum.inl i,Sum.inl j=>i.val+1=j.val ∨ j.val+1=i.val
  | Sum.inl i,Sum.inr j=>i.val=j.1.val+1
  | Sum.inr j,Sum.inl i=>i.val=j.1.val+1
  | _,_=>False

def leafSpineGraph (n : Nat) (b : Fin n→Nat) : SimpleGraph (LeafSpineVertex n b) where
  Adj:=leafSpineAdj
  symm:=by intro a c h; cases a <;> cases c <;> simp_all [leafSpineAdj,or_comm]
  loopless:=⟨by intro a; cases a <;> simp [leafSpineAdj]⟩

def level {n : Nat} {b : Fin n→Nat} : LeafSpineVertex n b→Nat
  | Sum.inl i=>i.val
  | Sum.inr j=>j.1.val+1

theorem reachability_invariant {V : Type*} (G : SimpleGraph V) (P : V→Prop)
    (hP:∀ a b,G.Adj a b→(P a↔P b)) {a b : V} (h:G.Reachable a b) : P a↔P b := by
  obtain ⟨p⟩:=h
  induction p with
  | nil=>rfl
  | cons hab p ih=>exact (hP _ _ hab).trans ih

theorem leafSpine_reachable_spine (n : Nat) (b : Fin n→Nat) (j : Nat) (hj:j≤n) :
    (leafSpineGraph n b).Reachable (Sum.inl 0) (Sum.inl ⟨j,by omega⟩) := by
  induction j with
  | zero=>exact Reachable.refl _
  | succ j ih=>
      apply (ih (by omega)).trans
      apply Adj.reachable
      change j+1=j+1 ∨ j+1+1=j
      exact Or.inl rfl

theorem leafSpine_connected (n : Nat) (b : Fin n→Nat) : (leafSpineGraph n b).Connected := by
  let root : LeafSpineVertex n b:=Sum.inl 0
  have h (v : LeafSpineVertex n b) : (leafSpineGraph n b).Reachable root v := by
    cases v with
    | inl j=>exact leafSpine_reachable_spine n b j.val (by omega)
    | inr j=>
        apply (leafSpine_reachable_spine n b (j.1.val+1) (by omega)).trans
        exact Adj.reachable (by change j.1.val+1=j.1.val+1; rfl)
  exact (connected_iff_exists_forall_reachable (G:=leafSpineGraph n b)).mpr ⟨root,h⟩

theorem leafSpine_backbone_bridge (n : Nat) (b : Fin n→Nat) (i j : Fin (n+1))
    (hij:i.val+1=j.val) :
    (leafSpineGraph n b).IsBridge s(Sum.inl i,Sum.inl j) := by
  classical
  let G := leafSpineGraph n b
  let a : LeafSpineVertex n b:=Sum.inl i
  let c : LeafSpineVertex n b:=Sum.inl j
  let H := G.deleteEdges {s(a,c)}
  refine isBridge_iff.mpr ⟨Or.inl hij,?_⟩
  intro hr
  have hp : ∀ u v,H.Adj u v→(level u ≤ i.val ↔ level v ≤ i.val) := by
    intro u v huv
    obtain ⟨hadj,hne⟩:=deleteEdges_adj.mp huv
    cases u with
    | inl u=>
        cases v with
        | inl v=>
            change u.val+1=v.val ∨ v.val+1=u.val at hadj
            change u.val ≤ i.val ↔ v.val ≤ i.val
            by_cases hcross:u.val ≤ i.val ∧ i.val<v.val
            · have hu:u=i := Fin.ext (by omega)
              have hv:v=j := Fin.ext (by omega)
              subst u; subst v
              exact False.elim (hne (by simp [a,c]))
            · by_cases hcross':v.val ≤ i.val ∧ i.val<u.val
              · have hu:u=j := Fin.ext (by omega)
                have hv:v=i := Fin.ext (by omega)
                subst u; subst v
                exact False.elim (hne (by simp [a,c]))
              · omega
        | inr v=>
            change u.val=v.1.val+1 at hadj
            simp [level,hadj]
    | inr u=>
        cases v with
        | inl v=>
            change v.val=u.1.val+1 at hadj
            simp [level,hadj]
        | inr v=>exact False.elim hadj
  have h := reachability_invariant H (fun v=>level v ≤ i.val) hp hr
  change i.val ≤ i.val ↔ j.val ≤ i.val at h
  omega

theorem leafSpine_leaf_bridge (n : Nat) (b : Fin n→Nat) (i : Fin (n+1))
    (j : Σ k:Fin n,Fin (b k)) (hij:i.val=j.1.val+1) :
    (leafSpineGraph n b).IsBridge s(Sum.inr j,Sum.inl i) := by
  classical
  let G := leafSpineGraph n b
  let a : LeafSpineVertex n b:=Sum.inr j
  let c : LeafSpineVertex n b:=Sum.inl i
  let H := G.deleteEdges {s(a,c)}
  refine isBridge_iff.mpr ⟨hij,?_⟩
  intro hr
  have hz : ∀ v,¬H.Adj a v := by
    intro v h
    obtain ⟨h1,h2⟩:=deleteEdges_adj.mp h
    cases v with
    | inl v=>
        change v.val=j.1.val+1 at h1
        have he:v=i := Fin.ext (h1.trans hij.symm)
        subst v
        exact h2 (by simp [a,c])
    | inr v=>exact h1
  have hp : ∀ u v,H.Adj u v→(u=a↔v=a) := by
    intro u v huv
    constructor
    · intro he; subst u; exact False.elim (hz _ huv)
    · intro he; subst v; exact False.elim (hz _ huv.symm)
  have h := reachability_invariant H (fun v=>v=a) hp hr
  exact Sum.inl_ne_inr (h.mp rfl)

theorem leafSpine_isTree (n : Nat) (b : Fin n→Nat) : (leafSpineGraph n b).IsTree := by
  refine ⟨leafSpine_connected n b,isAcyclic_iff_forall_adj_isBridge.mpr ?_⟩
  intro a c h
  cases a with
  | inl a=>
      cases c with
      | inl c=>
          rcases h with h|h
          · exact leafSpine_backbone_bridge n b a c h
          · rw [Sym2.eq_swap]; exact leafSpine_backbone_bridge n b c a h
      | inr c=>rw [Sym2.eq_swap]; exact leafSpine_leaf_bridge n b a c h
  | inr a=>
      cases c with
      | inl c=>exact leafSpine_leaf_bridge n b c a h
      | inr c=>exact False.elim h

end TreeHit

#print axioms TreeHit.LeafSpineVertex
#print axioms TreeHit.leafSpineAdj
#print axioms TreeHit.leafSpineGraph
#print axioms TreeHit.level
#print axioms TreeHit.reachability_invariant
#print axioms TreeHit.leafSpine_reachable_spine
#print axioms TreeHit.leafSpine_connected
#print axioms TreeHit.leafSpine_backbone_bridge
#print axioms TreeHit.leafSpine_leaf_bridge
#print axioms TreeHit.leafSpine_isTree
