import Clique
namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
def arcCarrier (F:Finset (Finset (Arc V))) (e:Arc V) : Finset (Finset (Arc V)) :=
  F.filter (fun T=>e∈T)
def maximalClique (F C:Finset (Finset (Arc V))) : Prop :=
  C⊆F ∧ intersectClique C ∧ ∀ D⊆F,intersectClique D→C⊆D→D=C
theorem arcCarrier_clique (F:Finset (Finset (Arc V))) (e:Arc V) : intersectClique (arcCarrier F e) := by
  intro T hT U hU _
  exact ⟨e,(mem_filter.mp hT).2,(mem_filter.mp hU).2⟩
theorem arcCarrier_maximal (F:Finset (Finset (Arc V))) (hF:∀ T∈F,cyclic T)
    (e:Arc V) (hsize:2≤(arcCarrier F e).card) : maximalClique F (arcCarrier F e) := by
  refine ⟨filter_subset _ _,arcCarrier_clique F e,?_⟩
  intro D hD hd hsub
  have hsize':2≤D.card:=hsize.trans (card_le_card hsub)
  obtain ⟨f,hf⟩:=clique_common_arc D hd (fun T hT=>hF T (hD hT)) hsize'
  obtain ⟨T,hT,U,hU,hne⟩:=Finset.one_lt_card.mp (show 1<(arcCarrier F e).card by omega)
  have heq:=two_cycles_share_unique T U (hF T (mem_filter.mp hT).1) (hF U (mem_filter.mp hU).1)
    hne e f (mem_filter.mp hT).2 (mem_filter.mp hU).2 (hf T (hsub hT)) (hf U (hsub hU))
  apply Subset.antisymm _ hsub
  intro W hW
  exact mem_filter.mpr ⟨hD hW,heq.symm ▸ hf W hW⟩
theorem maximalClique_shared_arc (F C:Finset (Finset (Arc V))) (hF:∀ T∈F,cyclic T)
    (hC:maximalClique F C) (hsize:2≤C.card) :
    ∃! e,C=arcCarrier F e := by
  obtain ⟨e,he⟩:=clique_common_arc C hC.2.1 (fun T hT=>hF T (hC.1 hT)) hsize
  have hc:C=arcCarrier F e :=
    (hC.2.2 _ (filter_subset _ _) (arcCarrier_clique F e) (fun T hT=>mem_filter.mpr ⟨hC.1 hT,he T hT⟩)).symm
  refine ⟨e,hc,?_⟩
  intro f hf
  obtain ⟨T,hT,U,hU,hne⟩:=Finset.one_lt_card.mp (show 1<C.card by omega)
  have hTf:T∈arcCarrier F f:=hf▸hT
  have hUf:U∈arcCarrier F f:=hf▸hU
  exact two_cycles_share_unique T U (hF T (hC.1 hT)) (hF U (hC.1 hU)) hne f e
    (mem_filter.mp hTf).2 (mem_filter.mp hUf).2 (he T hT) (he U hU)
noncomputable def incidentMaxCliques (F:Finset (Finset (Arc V))) (T:Finset (Arc V)) : Finset (Finset (Finset (Arc V))) := by
  classical
  exact F.powerset.filter (fun C=>maximalClique F C∧2≤C.card∧T∈C)
theorem incidentMaxCliques_card (F:Finset (Finset (Arc V))) (hF:∀ T∈F,cyclic T) (T:Finset (Arc V)) (hT:T∈F) :
    (incidentMaxCliques F T).card≤3 := by
  classical
  let C:=incidentMaxCliques F T
  have h : ∀ D∈C,∃ e,D=arcCarrier F e ∧ e∈T := by
    intro D hD
    have hD':maximalClique F D∧2≤D.card∧T∈D:=(mem_filter.mp hD).2
    obtain ⟨e,he,huniq⟩:=maximalClique_shared_arc F D hF hD'.1 hD'.2.1
    have hh:T∈arcCarrier F e:=he▸hD'.2.2
    exact ⟨e,he,(mem_filter.mp hh).2⟩
  choose e he using h
  let f : ↥C→↥T:=fun D=>⟨e D.val D.prop,(he D.val D.prop).2⟩
  have hf:Function.Injective f := by
    intro D E hDE
    apply Subtype.ext
    rw [(he D.val D.prop).1,(he E.val E.prop).1]
    exact congrArg (arcCarrier F) (congrArg Subtype.val hDE)
  have hh:=Fintype.card_le_of_injective f hf
  simpa [C,cyclic_card T (hF T hT)] using hh
end TuzaCyclic

#print axioms TuzaCyclic.arcCarrier
#print axioms TuzaCyclic.maximalClique
#print axioms TuzaCyclic.arcCarrier_clique
#print axioms TuzaCyclic.arcCarrier_maximal
#print axioms TuzaCyclic.maximalClique_shared_arc
#print axioms TuzaCyclic.incidentMaxCliques
#print axioms TuzaCyclic.incidentMaxCliques_card
