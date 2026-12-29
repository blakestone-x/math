import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace Frasser

open Finset
open scoped BigOperators
universe u
variable {V : Type u} (G : SimpleGraph V)

def Walks : ℕ → V → V → Type u
  | 0,u,v => ULift.{u} (PLift (u=v))
  | k+1,u,v => Σ w : {w // G.Adj u w}, Walks k w.val v

instance [Fintype V] [DecidableEq V] [DecidableRel G.Adj] (n : ℕ) (u v : V) :
    Fintype (Walks G n u v) := by
  induction n generalizing u with
  | zero => exact inferInstanceAs (Fintype (ULift.{u} (PLift (u=v))))
  | succ k ih =>
    letI (w : {w // G.Adj u w}) := ih w.val
    exact inferInstanceAs (Fintype (Σ w : {w // G.Adj u w}, Walks G k w.val v))

def walkTo : ∀ {n u v}, Walks G n u v → G.Walk u v
  | 0,_,_,⟨⟨h⟩⟩ => h ▸ SimpleGraph.Walk.nil
  | _+1,_,_,⟨w,p⟩ => SimpleGraph.Walk.cons w.property (walkTo p)

theorem walkTo_length : ∀ {n u v} (p : Walks G n u v), (walkTo G p).length=n
  | 0,u,v,⟨⟨h⟩⟩ => by subst v; rfl
  | k+1,u,v,⟨w,p⟩ => by simp [walkTo,walkTo_length p]

def walkFrom : ∀ {u v} (p : G.Walk u v), Walks G p.length u v
  | _,_, .nil => ⟨⟨rfl⟩⟩
  | _,_, .cons h p => ⟨⟨_,h⟩,walkFrom p⟩

theorem walkFrom_to : ∀ {u v} (p : G.Walk u v), walkTo G (walkFrom G p)=p
  | _,_,.nil => rfl
  | _,_,.cons h p => by simp [walkFrom,walkTo,walkFrom_to p]

theorem walks_nonempty_iff {n : ℕ} {u v : V} :
    Nonempty (Walks G n u v) ↔ ∃ p : G.Walk u v, p.length=n := by
  constructor
  · rintro ⟨p⟩
    exact ⟨walkTo G p,walkTo_length G p⟩
  · rintro ⟨p,hp⟩
    rw [←hp]
    exact ⟨walkFrom G p⟩

theorem walks_card_zero [Fintype V] [DecidableEq V] [DecidableRel G.Adj] (u v : V) :
    Fintype.card (Walks G 0 u v) = if u=v then 1 else 0 := by
  change Fintype.card (ULift.{u} (PLift (u=v))) = _
  by_cases h : u=v <;> simp [h]

theorem walks_card_succ [Fintype V] [DecidableEq V] [DecidableRel G.Adj] (k : ℕ) (u v : V) :
    Fintype.card (Walks G (k+1) u v) =
      ∑ w : V, if G.Adj u w then Fintype.card (Walks G k w v) else 0 := by
  change Fintype.card (Σ w : {w // G.Adj u w}, Walks G k w.val v) = _
  rw [Fintype.card_sigma]
  rw [← Finset.sum_filter]
  exact (Finset.sum_subtype (p:=G.Adj u) (univ.filter (G.Adj u)) (fun x => by simp) (fun x => Fintype.card (Walks G k x v))).symm

theorem card_nonzero_distance [Fintype V] [DecidableEq V] [DecidableRel G.Adj]
    {n : ℕ} {u v : V} (h : 0 < Fintype.card (Walks G n u v))
    (hmin : ∀ k<n, Fintype.card (Walks G k u v)=0) :
    G.dist u v=n := by
  obtain ⟨p,hp⟩ := (walks_nonempty_iff G).mp (Fintype.card_pos_iff.mp h)
  have hle := G.dist_le p
  rw [hp] at hle
  by_contra hn
  have hlt : G.dist u v<n := by omega
  obtain ⟨q,hq⟩ := p.reachable.exists_walk_length_eq_dist
  have hq' := (walks_nonempty_iff G).mpr ⟨q,hq⟩
  have hpos := Fintype.card_pos_iff.mpr hq'
  rw [hmin _ hlt] at hpos
  omega

end Frasser

#print axioms Frasser.walkTo_length
#print axioms Frasser.walkFrom_to
#print axioms Frasser.walks_nonempty_iff
#print axioms Frasser.walks_card_zero
#print axioms Frasser.walks_card_succ
#print axioms Frasser.card_nonzero_distance
