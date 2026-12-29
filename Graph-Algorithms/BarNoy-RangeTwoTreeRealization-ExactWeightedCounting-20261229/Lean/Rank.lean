import ClauseGraph
namespace Grouped
open Relation Finset
variable {O I:Type*}

theorem quotient_path_lift (q:O→I) (s:O→Bool) (E:Literal O→Literal O→Prop)
    (hclass:∀ a b:Literal O,literalMap q s a=literalMap q s b→ReflTransGen E a b)
    (a:Literal O) {b:Literal I} (hp:ReflTransGen (QuotEdge q s E) (literalMap q s a) b):
    ∀ v:Literal O,literalMap q s v=b→ReflTransGen E a v:=by
  induction hp with
  | refl =>
    intro v hv
    exact hclass a v hv.symm
  | tail h he ih =>
    intro z hz
    obtain ⟨u,v,hu,hv,he⟩:=he
    exact ((ih u hu).tail he).trans (hclass v z (hv.trans hz.symm))

theorem quotient_no_return (q:O→I) (s:O→Bool) (E:Literal O→Literal O→Prop)
    (hclass:∀ a b:Literal O,literalMap q s a=literalMap q s b↔
      ReflTransGen E a b ∧ ReflTransGen E b a)
    (a b:Literal I) (he:QuotEdge q s E a b) (hne:a≠b):
    ¬ReflTransGen (QuotEdge q s E) b a:=by
  intro hp
  obtain ⟨u,v,hu,hv,he⟩:=he
  rw [←hv,←hu] at hp
  have hback:=quotient_path_lift q s E (fun a b h=>((hclass a b).1 h).1) v hp u rfl
  exact hne (hu.symm.trans (((hclass u v).2 ⟨ReflTransGen.single he,hback⟩).trans hv))

variable [Fintype I]
noncomputable def predSet (E:Literal I→Literal I→Prop) (b:Literal I):Finset (Literal I):=by
  classical
  exact univ.filter (fun a=>ReflTransGen E a b)
noncomputable def dagRank (E:Literal I→Literal I→Prop) (b:Literal I):ℕ:=(predSet E b).card

theorem mem_predSet (E:Literal I→Literal I→Prop) (a b:Literal I):
    a∈predSet E b↔ReflTransGen E a b:=by
  classical
  simp [predSet]

theorem dagRank_strict (E:Literal I→Literal I→Prop)
    (h:∀ a b,E a b→a≠b→ ¬ReflTransGen E b a) (a b:Literal I) (he:E a b) (hne:a≠b):
    dagRank E a<dagRank E b:=by
  classical
  unfold dagRank
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  constructor
  · intro i hi
    exact (mem_predSet E i b).2 (((mem_predSet E i a).1 hi).tail he)
  · intro heq
    have hb:b∈predSet E b:=(mem_predSet E b b).2 ReflTransGen.refl
    rw [←heq] at hb
    exact h a b he hne ((mem_predSet E b a).1 hb)

theorem quotient_rank (q:O→I) (s:O→Bool) (E:Literal O→Literal O→Prop)
    (hclass:∀ a b:Literal O,literalMap q s a=literalMap q s b↔
      ReflTransGen E a b ∧ ReflTransGen E b a):
    ∃ rank:Literal I→ℕ,∀ a b,QuotEdge q s E a b→a≠b→ rank a<rank b:=by
  exact ⟨dagRank (QuotEdge q s E),dagRank_strict _ (quotient_no_return q s E hclass)⟩

end Grouped

#print axioms Grouped.quotient_path_lift
#print axioms Grouped.quotient_no_return
#print axioms Grouped.mem_predSet
#print axioms Grouped.dagRank_strict
#print axioms Grouped.quotient_rank
