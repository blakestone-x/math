import Theorem
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Data.Fintype.Powerset
namespace DomCrit.Mixed
open Finset SimpleGraph
open scoped BigOperators
abbrev W:=Fin 12

def special : Finset (W×W):={(0,6),(6,1),(2,7),(7,8),(8,3),(4,9),(9,10),(10,11),(11,5)}
def adj (u v:W):Prop:=u≠v ∧ ((u.val<6∧v.val<6)∨(u,v)∈special∨(v,u)∈special)
instance (u v:W):Decidable (adj u v):=by unfold adj; infer_instance

def graph : SimpleGraph W where
  Adj:=adj
  symm:=by intro u v h; exact ⟨h.1.symm,by rcases h.2 with h|h|h; exact Or.inl ⟨h.2,h.1⟩; exact Or.inr (Or.inr h); exact Or.inr (Or.inl h)⟩
  loopless:=⟨fun u h=>h.1 rfl⟩
instance : DecidableRel graph.Adj := inferInstanceAs (DecidableRel adj)

def grp (v:W):Fin 3:=
  if v.val=0∨v.val=1∨v.val=6 then 0 else if v.val=2∨v.val=3∨v.val=7∨v.val=8 then 1 else 2

def endpoint (v:W):Prop:=v.val<6
instance (v:W):Decidable (endpoint v):=by unfold endpoint; infer_instance

theorem cross_clique : ∀ u v:W,graph.Adj u v → grp u≠grp v → endpoint u := by decide

theorem pivots : ∀ i:Fin 3,∃ w:W,grp w=i∧∀ v:W,graph.Adj w v → grp v=i := by decide

def Nec (D:Finset W):Prop:=
  (∀ u:W,u∈D∨∃ v:W,v∈D∧graph.Adj u v)∧
  (∀ i:Fin 3,∃ v:W,v∈D∧grp v=i∧endpoint v)∧
  (∀ u:W,u∈D → ∃ v:W,v∈D∧graph.Adj u v)

instance (D:Finset W):Decidable (Nec D):=by unfold Nec; infer_instance

theorem CD_group_nonempty {D:Finset W} (h:CD graph D) (i:Fin 3):∃ v∈D,grp v=i:=by
  obtain ⟨w,hw,hl⟩:=pivots i
  rcases h.2 w with he|⟨v,hv,hav⟩
  · exact ⟨w,he,hw⟩
  · exact ⟨v,hv,hl v hav⟩

theorem CD_necessities {D:Finset W} (h:CD graph D):Nec D:=by
  refine ⟨h.2,?_,?_⟩
  · intro i
    obtain ⟨j,hj⟩:=exists_ne i
    obtain ⟨u,hu,hui⟩:=CD_group_nonempty h i
    obtain ⟨v,hv,hvj⟩:=CD_group_nonempty h j
    obtain ⟨x,hx,y,hy,hxi,hyne,he⟩:=conn_cross h.1 (fun w=>grp w=i) hu hv hui (by simpa [hvj] using hj)
    exact ⟨x,hx,hxi,cross_clique x y he (by simpa [hxi,eq_comm] using hyne)⟩
  · intro u hu
    obtain ⟨j,hj⟩:=exists_ne (grp u)
    obtain ⟨v,hv,hvj⟩:=CD_group_nonempty h j
    exact conn_neighbor h.1 hu hv (by intro he; exact hj (hvj.symm.trans (congrArg grp he).symm))

def fiber (D:Finset W) (i:Fin 3):Finset W:=D.filter (fun v=>grp v=i)

theorem end_grp1 : ∀ v:W,grp v=1 → endpoint v → v=2∨v=3 := by decide
theorem end_grp2 : ∀ v:W,grp v=2 → endpoint v → v=4∨v=5 := by decide
theorem nbr7 : ∀ v:W,graph.Adj 7 v → v=2∨v=8 := by decide
theorem nbr8 : ∀ v:W,graph.Adj 8 v → v=3∨v=7 := by decide
theorem nbr9 : ∀ v:W,graph.Adj 9 v → v=4∨v=10 := by decide
theorem nbr10 : ∀ v:W,graph.Adj 10 v → v=9∨v=11 := by decide
theorem nbr11 : ∀ v:W,graph.Adj 11 v → v=5∨v=10 := by decide

theorem card_two {S:Finset W} {u v:W} (hu:u∈S) (hv:v∈S) (hne:u≠v):2≤S.card:=by
  have hsub:({u,v}:Finset W)⊆S:=by intro z hz; simp at hz; rcases hz with rfl|rfl <;> assumption
  simpa [hne] using card_le_card hsub

theorem fiber0_lower {D:Finset W} (h:Nec D):1≤(fiber D 0).card:=by
  obtain ⟨v,hv,hgrp,_⟩:=h.2.1 0
  exact card_pos.mpr ⟨v,mem_filter.mpr ⟨hv,hgrp⟩⟩

theorem fiber1_lower {D:Finset W} (h:Nec D):2≤(fiber D 1).card:=by
  obtain ⟨v,hv,hgrp,hend⟩:=h.2.1 1
  have memG (k:W) (hk:k∈D) (hg:grp k=1):k∈fiber D 1:=mem_filter.mpr ⟨hk,hg⟩
  rcases end_grp1 v hgrp hend with rfl|rfl
  · rcases h.1 8 with h8|⟨w,hw,he⟩
    · exact card_two (memG 2 hv (by decide)) (memG 8 h8 (by decide)) (by decide)
    · rcases nbr8 w he with rfl|rfl
      · exact card_two (memG 2 hv (by decide)) (memG 3 hw (by decide)) (by decide)
      · exact card_two (memG 2 hv (by decide)) (memG 7 hw (by decide)) (by decide)
  · rcases h.1 7 with h7|⟨w,hw,he⟩
    · exact card_two (memG 3 hv (by decide)) (memG 7 h7 (by decide)) (by decide)
    · rcases nbr7 w he with rfl|rfl
      · exact card_two (memG 3 hv (by decide)) (memG 2 hw (by decide)) (by decide)
      · exact card_two (memG 3 hv (by decide)) (memG 8 hw (by decide)) (by decide)

theorem fiber2_lower {D:Finset W} (h:Nec D):3≤(fiber D 2).card:=by
  have memG (k:W) (hk:k∈D) (hg:grp k=2):k∈fiber D 2:=mem_filter.mpr ⟨hk,hg⟩
  by_cases hx:(10:W)∈D
  · obtain ⟨v,hv,hvg,hve⟩:=h.2.1 2
    obtain ⟨w,hw,he⟩:=h.2.2 10 hx
    rcases end_grp2 v hvg hve with rfl|rfl <;> rcases nbr10 w he with rfl|rfl
    all_goals exact card_three (memG 10 hx (by decide)) (memG _ hv (by decide)) (memG _ hw (by decide)) (by decide) (by decide) (by decide)
  · rcases h.1 10 with h10|⟨v,hv,he⟩
    · contradiction
    rcases nbr10 v he with rfl|rfl
    · obtain ⟨w,hw,he⟩:=h.2.2 9 hv
      rcases nbr9 w he with rfl|rfl
      · rcases h.1 11 with hb|⟨u,hu,he⟩
        · exact card_three (memG 9 hv (by decide)) (memG 4 hw (by decide)) (memG 11 hb (by decide)) (by decide) (by decide) (by decide)
        · rcases nbr11 u he with rfl|rfl
          · exact card_three (memG 9 hv (by decide)) (memG 4 hw (by decide)) (memG 5 hu (by decide)) (by decide) (by decide) (by decide)
          · contradiction
      · contradiction
    · obtain ⟨w,hw,he⟩:=h.2.2 11 hv
      rcases nbr11 w he with rfl|rfl
      · rcases h.1 9 with ha|⟨u,hu,he⟩
        · exact card_three (memG 11 hv (by decide)) (memG 5 hw (by decide)) (memG 9 ha (by decide)) (by decide) (by decide) (by decide)
        · rcases nbr9 u he with rfl|rfl
          · exact card_three (memG 11 hv (by decide)) (memG 5 hw (by decide)) (memG 4 hu (by decide)) (by decide) (by decide) (by decide)
          · contradiction
      · contradiction

theorem mixed_lower {D:Finset W} (h:CD graph D):6≤D.card:=by
  have hn:=CD_necessities h
  have h0:=fiber0_lower hn
  have h1:=fiber1_lower hn
  have h2:=fiber2_lower hn
  have hc:D.card=∑ i:Fin 3,(fiber D i).card:=
    Finset.card_eq_sum_card_fiberwise (f:=grp) (t:=univ) (fun _ _=>Finset.mem_univ _)
  rw [Fin.sum_univ_three] at hc
  omega

end DomCrit.Mixed

#print axioms DomCrit.Mixed.cross_clique
#print axioms DomCrit.Mixed.pivots
#print axioms DomCrit.Mixed.CD_group_nonempty
#print axioms DomCrit.Mixed.CD_necessities
#print axioms DomCrit.Mixed.end_grp1
#print axioms DomCrit.Mixed.end_grp2
#print axioms DomCrit.Mixed.nbr7
#print axioms DomCrit.Mixed.nbr8
#print axioms DomCrit.Mixed.nbr9
#print axioms DomCrit.Mixed.nbr10
#print axioms DomCrit.Mixed.nbr11
#print axioms DomCrit.Mixed.card_two
#print axioms DomCrit.Mixed.fiber0_lower
#print axioms DomCrit.Mixed.fiber1_lower
#print axioms DomCrit.Mixed.fiber2_lower
#print axioms DomCrit.Mixed.mixed_lower
