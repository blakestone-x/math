import Triangles
namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
def intersectClique (C:Finset (Finset (Arc V))) : Prop :=
  ∀ T∈C,∀ U∈C,T≠U→intersects T U
theorem clique_common_arc (C:Finset (Finset (Arc V))) (hC:intersectClique C)
    (hc:∀ T∈C,cyclic T) (hsize:2≤C.card) :
    ∃ e,∀ T∈C,e∈T := by
  have h2:1<C.card:=by omega
  obtain ⟨T,hT,U,hU,hne⟩:=Finset.one_lt_card.mp h2
  obtain ⟨e,heT,heU⟩:=hC T hT U hU hne
  refine ⟨e,?_⟩
  intro W hW
  by_cases hwt:W=T
  · simpa [hwt] using heT
  by_cases hwu:W=U
  · simpa [hwu] using heU
  obtain ⟨f,hfT,hfU,hfW⟩:=three_cycles_common_arc T U W (hc T hT) (hc U hU) (hc W hW)
    hne (hC T hT W hW (Ne.symm hwt)) (hC U hU W hW (Ne.symm hwu)) ⟨e,heT,heU⟩
  have h:=two_cycles_share_unique T U (hc T hT) (hc U hU) hne e f heT heU hfT hfU
  simpa [h] using hfW
theorem clique_common_arc_unique (C:Finset (Finset (Arc V))) (hC:intersectClique C)
    (hc:∀ T∈C,cyclic T) (hsize:2≤C.card) :
    ∃! e,∀ T∈C,e∈T := by
  obtain ⟨e,he⟩:=clique_common_arc C hC hc hsize
  refine ⟨e,he,?_⟩
  intro f hf
  obtain ⟨T,hT,U,hU,hne⟩:=Finset.one_lt_card.mp (show 1<C.card by omega)
  exact two_cycles_share_unique T U (hc T hT) (hc U hU) hne f e (hf T hT) (hf U hU) (he T hT) (he U hU)
def triangleGraph (F:Finset (Finset (Arc V))) : SimpleGraph ↥F where
  Adj x y := x≠y∧intersects x.val y.val
  symm := by
    rintro x y ⟨hn,e,hx,hy⟩
    exact ⟨Ne.symm hn,e,hy,hx⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩
theorem no_induced_diamond (F:Finset (Finset (Arc V))) (hF:∀ T∈F,cyclic T)
    (T U W Z:↥F) (hTU:(triangleGraph F).Adj T U)
    (hTW:(triangleGraph F).Adj T W) (hUW:(triangleGraph F).Adj U W)
    (hTZ:(triangleGraph F).Adj T Z) (hUZ:(triangleGraph F).Adj U Z) (hn:W≠Z) :
    (triangleGraph F).Adj W Z := by
  have hne:T.val≠U.val:=fun e=>hTU.1 (Subtype.ext e)
  obtain ⟨e,heT,heU,heW⟩:=three_cycles_common_arc T.val U.val W.val
    (hF _ T.prop) (hF _ U.prop) (hF _ W.prop) hne hTW.2 hUW.2 hTU.2
  obtain ⟨f,hfT,hfU,hfZ⟩:=three_cycles_common_arc T.val U.val Z.val
    (hF _ T.prop) (hF _ U.prop) (hF _ Z.prop) hne hTZ.2 hUZ.2 hTU.2
  have heq:=two_cycles_share_unique T.val U.val (hF _ T.prop) (hF _ U.prop) hne e f heT heU hfT hfU
  exact ⟨hn,e,heW,heq.symm ▸ hfZ⟩
end TuzaCyclic

#print axioms TuzaCyclic.intersectClique
#print axioms TuzaCyclic.clique_common_arc
#print axioms TuzaCyclic.clique_common_arc_unique
#print axioms TuzaCyclic.triangleGraph
#print axioms TuzaCyclic.no_induced_diamond
