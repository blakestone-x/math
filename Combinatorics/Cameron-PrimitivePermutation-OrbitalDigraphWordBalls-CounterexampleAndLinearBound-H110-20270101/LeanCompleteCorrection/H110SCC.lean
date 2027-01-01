import H110Point
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Order.Preorder.Finite
namespace CameronH110
open Relation
variable {α:Type*}
def strongSetoid (R:α→α→Prop):Setoid α where
  r u v:=Reach R u v∧Reach R v u
  iseqv:=⟨fun _=>⟨ReflTransGen.refl,ReflTransGen.refl⟩,fun h=>⟨h.2,h.1⟩,
    fun h k=>⟨h.1.trans k.1,k.2.trans h.2⟩⟩
abbrev SCC (R:α→α→Prop):=Quotient (strongSetoid R)
def compOf (R:α→α→Prop) (u:α):SCC R:=Quotient.mk _ u
theorem compOf_eq {R:α→α→Prop} {u v:α}:compOf R u=compOf R v ↔ Reach R u v∧Reach R v u :=
  Quotient.eq
theorem compOf_surj (R:α→α→Prop):Function.Surjective (compOf R) := by
  intro q
  refine Quotient.inductionOn q ?_
  intro x
  exact ⟨x,rfl⟩
instance (R:α→α→Prop) [Finite α]:Finite (SCC R):=Finite.of_surjective _ (compOf_surj R)
noncomputable def sccCount (R:α→α→Prop):ℕ:=Nat.card (SCC R)
theorem strong_of_count_le_one [Finite α] {R:α→α→Prop} (h:sccCount R≤1):Strong R := by
  letI:Fintype (SCC R):=Fintype.ofFinite _
  have hc:Fintype.card (SCC R)≤1:=by simpa [sccCount,Nat.card_eq_fintype_card] using h
  have hs:Subsingleton (SCC R):=Fintype.card_le_one_iff_subsingleton.mp hc
  intro u v
  exact (compOf_eq.mp (hs.elim (compOf R u) (compOf R v))).1
theorem count_le_one_of_strong [Finite α] {R:α→α→Prop} (h:Strong R):sccCount R≤1 := by
  letI:Fintype (SCC R):=Fintype.ofFinite _
  rw [sccCount,Nat.card_eq_fintype_card]
  apply Fintype.card_le_one_iff_subsingleton.mpr
  constructor
  intro p q
  obtain ⟨u,rfl⟩:=compOf_surj R p
  obtain ⟨v,rfl⟩:=compOf_surj R q
  exact compOf_eq.mpr ⟨h _ _,h _ _⟩
def coarsen {R T:α→α→Prop} (h:∀u v,R u v→T u v):SCC R→SCC T :=
  Quotient.map id (fun _ _ huv=>⟨reach_mono h huv.1,reach_mono h huv.2⟩)
theorem coarsen_surj {R T:α→α→Prop} (h:∀u v,R u v→T u v):
    Function.Surjective (coarsen h) := by
  intro q
  obtain ⟨u,rfl⟩:=compOf_surj T q
  exact ⟨compOf R u,rfl⟩
theorem count_mono [Finite α] {R T:α→α→Prop} (h:∀u v,R u v→T u v):
    sccCount T≤sccCount R:=Nat.card_le_card_of_surjective _ (coarsen_surj h)
theorem equal_count_same_scc [Finite α] {R T:α→α→Prop} (h:∀u v,R u v→T u v)
    (hc:sccCount R=sccCount T) {u v:α} (he:Reach T u v∧Reach T v u) :
    Reach R u v∧Reach R v u := by
  have hi:Function.Injective (coarsen h):=
    ((Nat.bijective_iff_surjective_and_card _).mpr ⟨coarsen_surj h,hc⟩).1
  exact compOf_eq.mp (hi (show compOf T u=compOf T v from compOf_eq.mpr he))
theorem strong_components_drop [Fintype α] {S:Set (Equiv.Perm α)} (hp:PrimitiveGenerators S)
    (x y:α) (l:ℕ) (hn:¬Strong (Edge S x y l))
    (hnon:∃ u v,u≠v∧Reach (Edge S x y l) u v∧Reach (Edge S x y l) v u):
    sccCount (Edge S x y (l+1))<sccCount (Edge S x y l) := by
  have hm:∀u v,Edge S x y l u v→Edge S x y (l+1) u v:=fun _ _=>edge_mono (Nat.le_succ _)
  have hc:=count_mono hm
  by_contra! h
  have he:sccCount (Edge S x y l)=sccCount (Edge S x y (l+1)):=by omega
  have hgen:∀ g∈S,∀ u v,(strongSetoid (Edge S x y l)).r u v→
      (strongSetoid (Edge S x y l)).r (g u) (g v) := by
    intro g hg u v huv
    exact equal_count_same_scc hm he
      ⟨reach_map g (fun _ _=>edge_image hg) huv.1,reach_map g (fun _ _=>edge_image hg) huv.2⟩
  have hgrp:∀ g∈Subgroup.closure S,∀ u v,(strongSetoid (Edge S x y l)).r u v→
      (strongSetoid (Edge S x y l)).r (g u) (g v) := by
    intro g hg u v huv
    obtain ⟨w,hw,rfl⟩:=closure_positive hg
    rw [wordPerm_act,wordPerm_act]
    clear hg
    induction w generalizing u v with
    | nil=>exact huv
    | cons g w ih=>
      exact ih _ _ (hgen g (hw g (by simp)) _ _ huv) (fun t ht=>hw t (by simp [ht]))
  rcases hp.2 (strongSetoid (Edge S x y l)) hgrp with hd|hu
  · obtain ⟨u,v,huv,h1,h2⟩:=hnon
    exact huv (hd u v ⟨h1,h2⟩)
  · exact hn (fun u v=>(hu u v).1)
theorem nontrivial_persists {S:Set (Equiv.Perm α)} {x y:α} {l m:ℕ}
    (h:l≤m) (hn:∃ u v,u≠v∧Reach (Edge S x y l) u v∧Reach (Edge S x y l) v u):
    ∃ u v,u≠v∧Reach (Edge S x y m) u v∧Reach (Edge S x y m) v u := by
  obtain ⟨u,v,hne,h1,h2⟩:=hn
  exact ⟨u,v,hne,reach_mono (fun _ _=>edge_mono h) h1,reach_mono (fun _ _=>edge_mono h) h2⟩
theorem strong_persists {S:Set (Equiv.Perm α)} {x y:α} {l m:ℕ} (h:l≤m)
    (hs:Strong (Edge S x y l)):Strong (Edge S x y m) :=
  fun u v=>reach_mono (fun _ _=>edge_mono h) (hs u v)
theorem count_drop_iteration [Fintype α] {S:Set (Equiv.Perm α)} (hp:PrimitiveGenerators S)
    (x y:α) (l:ℕ)
    (hnon:∃ u v,u≠v∧Reach (Edge S x y l) u v∧Reach (Edge S x y l) v u)
    (k:ℕ) (hbound:sccCount (Edge S x y l)≤k+1):
    Strong (Edge S x y (l+k)) := by
  induction k generalizing l with
  | zero=>simpa using strong_of_count_le_one (show sccCount (Edge S x y l)≤1 by omega)
  | succ k ih=>
    by_cases hs:Strong (Edge S x y l)
    · exact strong_persists (by omega) hs
    · have hd:=strong_components_drop hp x y l hs hnon
      have hn':=nontrivial_persists (Nat.le_succ l) hnon
      have H:=ih (l+1) hn' (by omega)
      simpa [Nat.add_assoc,Nat.add_comm k] using H
end CameronH110

#print axioms CameronH110.strongSetoid
#print axioms CameronH110.SCC
#print axioms CameronH110.compOf
#print axioms CameronH110.compOf_eq
#print axioms CameronH110.compOf_surj
#print axioms CameronH110.sccCount
#print axioms CameronH110.strong_of_count_le_one
#print axioms CameronH110.count_le_one_of_strong
#print axioms CameronH110.coarsen
#print axioms CameronH110.coarsen_surj
#print axioms CameronH110.count_mono
#print axioms CameronH110.equal_count_same_scc
#print axioms CameronH110.strong_components_drop
#print axioms CameronH110.nontrivial_persists
#print axioms CameronH110.strong_persists
#print axioms CameronH110.count_drop_iteration
