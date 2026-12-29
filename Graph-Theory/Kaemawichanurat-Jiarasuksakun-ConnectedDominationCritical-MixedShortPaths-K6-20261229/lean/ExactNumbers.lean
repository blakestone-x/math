import MixedTheorem
namespace DomCrit.Mixed
open Finset SimpleGraph

def C:Finset W:={0,1,2,3,4,5}
def U0:Finset W:={6}
def U1:Finset W:={7,8}
def U2:Finset W:={9,10,11}

theorem endpoint_C : ∀ v:W,endpoint v↔v∈C := by decide
theorem cover4 : ∀ v:W,v∈C∨v∈U0∨v∈U1∨v∈U2 := by decide
theorem U1_clique : graph.IsClique (U1:Set W):=by decide
theorem adj10_9 : graph.Adj 10 9:=by decide
theorem adj10_11 : graph.Adj 10 11:=by decide
theorem C_card:C.card=6:=by decide
theorem U0_card:U0.card=1:=by decide

theorem indep_inter_clique_card {D Q:Finset W}
    (hD:graph.IsIndepSet (D:Set W)) (hQ:graph.IsClique (Q:Set W)):
    (D∩Q).card≤1:=by
  apply card_le_one_iff.mpr
  intro u v hu hv
  by_contra he
  exact (hD (mem_inter.mp hu).1 (mem_inter.mp hv).1 he)
    (hQ (mem_inter.mp hu).2 (mem_inter.mp hv).2 he)

theorem indep_U2_card {D:Finset W} (h:graph.IsIndepSet (D:Set W)):
    (D∩U2).card≤2:=by
  by_cases hx:(10:W)∈D
  · have h9:¬(9:W)∈D:=fun h9=>h hx h9 (by decide) adj10_9
    have h11:¬(11:W)∈D:=fun h11=>h hx h11 (by decide) adj10_11
    have hs:D∩U2⊆({10}:Finset W):=by
      intro v hv
      obtain ⟨hd,hu⟩:=mem_inter.mp hv
      simp [U2] at hu
      rcases hu with rfl|rfl|rfl <;> simp_all
    have hc:=card_le_card hs
    simp at hc
    omega
  · have hs:D∩U2⊆({9,11}:Finset W):=by
      intro v hv
      obtain ⟨hd,hu⟩:=mem_inter.mp hv
      simp [U2] at hu
      rcases hu with rfl|rfl|rfl <;> simp_all
    have hc:=card_le_card hs
    exact hc.trans (by decide)

theorem mixed_indep_upper {D:Finset W} (h:graph.IsIndepSet (D:Set W)):D.card≤5:=by
  have hsub:D⊆(D∩C)∪(D∩U0)∪(D∩U1)∪(D∩U2):=by
    intro v hv
    rcases cover4 v with hC|h0|h1|h2 <;> simp_all
  have hcard:=card_le_card hsub
  have hsum1:=card_union_le (D∩C) (D∩U0)
  have hsum2:=card_union_le ((D∩C)∪(D∩U0)) (D∩U1)
  have hsum3:=card_union_le ((D∩C)∪(D∩U0)∪(D∩U1)) (D∩U2)
  have hC:=indep_inter_clique_card h mixed_clique
  change (D∩C).card≤1 at hC
  have h1:=indep_inter_clique_card h U1_clique
  have h0:(D∩U0).card≤1:=(card_le_card inter_subset_right).trans (by rw [U0_card])
  have h2:=indep_U2_card h
  omega

theorem mixed_indep_exact:graph.indepNum=5:=by
  obtain ⟨D,hD⟩:=graph.exists_isNIndepSet_indepNum
  have hupper:=mixed_indep_upper hD.1
  rw [hD.2] at hupper
  have hlower:({2,6,8,9,11}:Finset W).card≤graph.indepNum:=mixed_indep.card_le_indepNum
  have hc:({2,6,8,9,11}:Finset W).card=5:=by decide
  rw [hc] at hlower
  exact le_antisymm hupper hlower

theorem internal_neighbors_pair : ∀ v:W,¬endpoint v → ∃ p q:W,∀ w:W,graph.Adj v w → w=p∨w=q := by decide

theorem mixed_clique_upper {S:Finset W} (h:graph.IsClique (S:Set W)):S.card≤6:=by
  by_cases hs:S⊆C
  · exact (card_le_card hs).trans (by rw [C_card])
  · obtain ⟨v,hv,hvn⟩:=not_subset.mp hs
    obtain ⟨p,q,hn⟩:=internal_neighbors_pair v (fun he=>hvn ((endpoint_C v).1 he))
    have hsub:S⊆({v,p,q}:Finset W):=by
      intro w hw
      by_cases he:w=v
      · simp [he]
      · rcases hn w (h hv hw (Ne.symm he)) with he|he <;> simp [he]
    exact (card_le_card hsub).trans (card_le_three.trans (by decide))

theorem mixed_clique_exact:graph.cliqueNum=6:=by
  obtain ⟨S,hS⟩:=graph.exists_isNClique_cliqueNum
  have hupper:=mixed_clique_upper hS.1
  rw [hS.2] at hupper
  have hlower:({0,1,2,3,4,5}:Finset W).card≤graph.cliqueNum:=mixed_clique.card_le_cliqueNum
  change C.card≤graph.cliqueNum at hlower
  rw [C_card] at hlower
  exact le_antisymm hupper hlower

theorem mixed_exact_parameters : critical graph 6 ∧ Fintype.card W=12 ∧ gammaC graph=6 ∧ graph.indepNum=5 ∧ graph.cliqueNum=6:=
  ⟨mixed_critical,by decide,mixed_gammaC,mixed_indep_exact,mixed_clique_exact⟩

end DomCrit.Mixed

#print axioms DomCrit.Mixed.endpoint_C
#print axioms DomCrit.Mixed.cover4
#print axioms DomCrit.Mixed.U1_clique
#print axioms DomCrit.Mixed.adj10_9
#print axioms DomCrit.Mixed.adj10_11
#print axioms DomCrit.Mixed.C_card
#print axioms DomCrit.Mixed.U0_card
#print axioms DomCrit.Mixed.indep_inter_clique_card
#print axioms DomCrit.Mixed.indep_U2_card
#print axioms DomCrit.Mixed.mixed_indep_upper
#print axioms DomCrit.Mixed.mixed_indep_exact
#print axioms DomCrit.Mixed.internal_neighbors_pair
#print axioms DomCrit.Mixed.mixed_clique_upper
#print axioms DomCrit.Mixed.mixed_clique_exact
#print axioms DomCrit.Mixed.mixed_exact_parameters
