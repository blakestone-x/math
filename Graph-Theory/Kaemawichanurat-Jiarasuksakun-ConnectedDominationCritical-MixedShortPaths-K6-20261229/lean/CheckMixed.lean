import ExactNumbers
open DomCrit DomCrit.Mixed SimpleGraph

example : critical graph 6 ∧ Fintype.card W=12 ∧ gammaC graph=6 ∧ graph.indepNum=5 ∧ graph.cliqueNum=6 :=
  mixed_exact_parameters

example : critical graph 6∧Fintype.card W=12∧
      Fintype.card W-gammaC graph/2+1<graph.indepNum+graph.cliqueNum :=
  mixed_counterexample

#check DomCrit.Mixed.witness_check
#check DomCrit.Mixed.mixed_exact_parameters
#check DomCrit.Mixed.mixed_counterexample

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
#print axioms DomCrit.Mixed.exact_upper_CD
#print axioms DomCrit.Mixed.mixed_gammaC
#print axioms DomCrit.Mixed.witness_check
#print axioms DomCrit.Mixed.mixed_critical
#print axioms DomCrit.Mixed.mixed_clique
#print axioms DomCrit.Mixed.mixed_indep
#print axioms DomCrit.Mixed.mixed_counterexample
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
