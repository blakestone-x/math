import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Walk.Operations
import DirectedCycle
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
variable {V : Type*}
theorem odd_walk_from_no_color (G : SimpleGraph V)
  (H : ¬ ∃ c : V→Bool, ∀ i j, G.Adj i j → c i≠c j) :
  ∃ u : V, ∃ p : G.Walk u u, Odd p.length := by
  classical
  by_contra! hno
  let rep (c : G.ConnectedComponent) : V := Classical.choose c.nonempty_supp
  let root (i : V) : V := rep (G.connectedComponentMk i)
  have hroot : ∀ i, G.Reachable (root i) i := fun i => SimpleGraph.ConnectedComponent.exact
    ((G.connectedComponentMk i).mem_supp_iff _ |>.mp (Classical.choose_spec (G.connectedComponentMk i).nonempty_supp))
  let p (i : V) : G.Walk (root i) i := Classical.choice (hroot i)
  let c (i : V) : Bool := decide (Odd (p i).length)
  apply H
  refine ⟨c,?_⟩
  intro i j hij he
  have hr : root i=root j := congrArg rep (SimpleGraph.ConnectedComponent.sound hij.reachable)
  let w : G.Walk (root i) (root i) :=
    ((p i).append hij.toWalk).append ((p j).reverse.copy rfl hr.symm)
  have hlen : w.length=(p i).length+1+(p j).length := by simp [w]
  have hpar : Odd (p i).length ↔ Odd (p j).length := by simpa [c] using he
  have ho : Odd w.length := by rw [hlen]; simp only [Nat.odd_iff] at hpar ⊢; omega
  exact hno _ w ho
theorem minimal_odd_walk_injective (G : SimpleGraph V) {u : V} (p : G.Walk u u)
  (ho : Odd p.length) (hmin : ∀ v (q : G.Walk v v), Odd q.length → p.length≤q.length) :
  Function.Injective (fun i : Fin p.length => p.getVert i.val) := by
  intro i j he
  by_contra! hne
  wlog hlt : i.val<j.val generalizing i j
  · exact this he.symm hne.symm (by omega)
  have hi := i.isLt
  have hj := j.isLt
  have hij : i.val+(j.val-i.val)=j.val := by omega
  let q0 := (p.drop i.val).take (j.val-i.val)
  have hq0 : (p.drop i.val).getVert (j.val-i.val)=p.getVert i.val := by
    rw [SimpleGraph.Walk.drop_getVert,hij]
    exact he.symm
  let q : G.Walk (p.getVert i.val) (p.getVert i.val) := q0.copy rfl hq0
  let r : G.Walk u u := (p.take i.val).append ((p.drop j.val).copy he.symm rfl)
  have hq : q.length=j.val-i.val := by
    simp [q,q0]
  have hr : r.length=i.val+(p.length-j.val) := by
    simp [r]
  have hqsmall : q.length<p.length := by omega
  have hrsmall : r.length<p.length := by omega
  have Hodd : Odd q.length ∨ Odd r.length := by simp only [Nat.odd_iff] at ho ⊢; omega
  rcases Hodd with h|h
  · exact (not_le_of_gt hqsmall) (hmin _ q h)
  · exact (not_le_of_gt hrsmall) (hmin _ r h)
theorem odd_cycle_embedding (G : SimpleGraph V)
  (H : ¬ ∃ c : V→Bool, ∀ i j, G.Adj i j → c i≠c j) :
  ∃ n : ℕ, 3≤n ∧ Odd n ∧
    ∃ e : ZMod n ↪ V, ∀ i, G.Adj (e i) (e (i+1)) := by
  classical
  obtain ⟨u,p,ho⟩ := odd_walk_from_no_color G H
  let P (n : ℕ) := ∃ u : V, ∃ w : G.Walk u u, w.length=n ∧ Odd n
  have hex : ∃ n, P n := ⟨p.length,u,p,rfl,ho⟩
  obtain ⟨v,q,hq,hoq⟩ := Nat.find_spec hex
  have hmin : ∀ v (w : G.Walk v v), Odd w.length → q.length≤w.length := by
    intro v w hw
    rw [hq]
    exact Nat.find_min' hex ⟨v,w,rfl,hw⟩
  have ho' : Odd q.length := hq.symm ▸ hoq
  have hn : 3≤q.length := by
    by_contra! h
    have h1 : q.length=1 := by rw [Nat.odd_iff] at ho'; omega
    exact (q.adj_of_length_eq_one h1).ne rfl
  letI : NeZero q.length := ⟨by omega⟩
  let e : ZMod q.length ↪ V := ⟨fun i => q.getVert i.val,by
    intro i j h
    apply ZMod.val_injective q.length
    have he := minimal_odd_walk_injective G q ho' hmin
      (a₁:=⟨i.val,ZMod.val_lt i⟩) (a₂:=⟨j.val,ZMod.val_lt j⟩) h
    exact congrArg Fin.val he⟩
  refine ⟨q.length,hn,hq ▸ hoq,e,?_⟩
  intro i
  have ht := q.adj_getVert_succ (ZMod.val_lt i)
  change G.Adj (q.getVert i.val) (q.getVert (i+1).val)
  rw [successor_val hn i]
  by_cases hp : i.val+1<q.length
  · rwa [if_pos hp]
  · rw [if_neg hp]
    have he : i.val+1=q.length := by have := ZMod.val_lt i; omega
    rw [he,SimpleGraph.Walk.getVert_length] at ht
    simpa using ht
end
end HornPatterns
#print axioms HornPatterns.odd_walk_from_no_color
#print axioms HornPatterns.minimal_odd_walk_injective
#print axioms HornPatterns.odd_cycle_embedding
