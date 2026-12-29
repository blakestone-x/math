import WitnessData
namespace DomCrit.Mixed
open Finset SimpleGraph

instance addedAdjDec (u v:W):DecidableRel (addEdge graph u v).Adj:=fun a b=>
  decidable_of_iff (graph.Adj a b∨((a=u∧b=v∨a=v∧b=u)∧a≠b)) (by simp [addEdge,SimpleGraph.edge_adj])

instance cdDec (G:SimpleGraph W) [DecidableRel G.Adj] (D:Finset W):Decidable (CD G D):=by
  unfold CD
  infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem exact_upper_CD : CD graph ({0,2,7,4,9,10}:Finset W) := by decide

theorem mixed_gammaC:gammaC graph=6:=by
  have hupper:=gammaC_le exact_upper_CD
  have hc:({0,2,7,4,9,10}:Finset W).card=6:=by decide
  rw [hc] at hupper
  obtain ⟨D,hD,he⟩:=gammaC_attain ⟨_,exact_upper_CD⟩
  have hl:=mixed_lower hD
  rw [he] at hl
  exact le_antisymm hupper hl

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness_check : ∀ u v:W,u<v → ¬graph.Adj u v → 
    CD (addEdge graph u v) (witness u v) ∧ (witness u v).card<6:=by decide

theorem mixed_critical:critical graph 6:=by
  refine ⟨CD_connected exact_upper_CD,mixed_gammaC,?_⟩
  intro u v hne hn
  by_cases huv:u<v
  · obtain ⟨hD,hc⟩:=witness_check u v huv hn
    exact (gammaC_le hD).trans_lt hc
  · have hvu:v<u:=lt_of_le_of_ne (le_of_not_gt huv) (Ne.symm hne)
    obtain ⟨hD,hc⟩:=witness_check v u hvu (fun he=>hn he.symm)
    rw [addEdge_comm]
    exact (gammaC_le hD).trans_lt hc

theorem mixed_clique : graph.IsClique (({0,1,2,3,4,5}:Finset W):Set W):=by decide

theorem mixed_indep : graph.IsIndepSet (({2,6,8,9,11}:Finset W):Set W):=by decide

theorem mixed_counterexample:
    critical graph 6∧Fintype.card W=12∧
      Fintype.card W-gammaC graph/2+1<graph.indepNum+graph.cliqueNum:=by
  have hC:({0,1,2,3,4,5}:Finset W).card≤graph.cliqueNum:=mixed_clique.card_le_cliqueNum
  have hI:({2,6,8,9,11}:Finset W).card≤graph.indepNum:=mixed_indep.card_le_indepNum
  have hc:({0,1,2,3,4,5}:Finset W).card=6:=by decide
  have hi:({2,6,8,9,11}:Finset W).card=5:=by decide
  rw [hc] at hC
  rw [hi] at hI
  refine ⟨mixed_critical,by decide,?_⟩
  rw [mixed_gammaC,Fintype.card_fin]
  omega

end DomCrit.Mixed

#print axioms DomCrit.Mixed.exact_upper_CD
#print axioms DomCrit.Mixed.mixed_gammaC
#print axioms DomCrit.Mixed.witness_check
#print axioms DomCrit.Mixed.mixed_critical
#print axioms DomCrit.Mixed.mixed_clique
#print axioms DomCrit.Mixed.mixed_indep
#print axioms DomCrit.Mixed.mixed_counterexample
