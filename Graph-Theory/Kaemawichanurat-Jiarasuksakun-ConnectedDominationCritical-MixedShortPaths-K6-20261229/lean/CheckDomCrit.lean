import Theorem
open DomCrit SimpleGraph

example (r:ℕ) (hr:4≤r):critical (base r) (3*r)∧Fintype.card (V r)=5*r∧
      Fintype.card (V r)-gammaC (base r)/2+1<(base r).indepNum+(base r).cliqueNum:=
  full_counterexample r hr

example (r:ℕ) (hr:2≤r) (u v:V r) (hne:u≠v) (hn:¬(base r).Adj u v):
    ∃ D:Finset (V r), CD (addEdge (base r) u v) D∧D.card<3*r:=
  every_nonedge_decreases hr u v hne hn

#check DomCrit.full_counterexample
#check DomCrit.unbounded_gap
#check DomCrit.base_gammaC
#check DomCrit.base_critical

#print axioms DomCrit.induced_adj_reach
#print axioms DomCrit.conn_from_root
#print axioms DomCrit.walk_preserve
#print axioms DomCrit.conn_cross
#print axioms DomCrit.conn_neighbor
#print axioms DomCrit.base_clique
#print axioms DomCrit.base_I_indep
#print axioms DomCrit.base_between
#print axioms DomCrit.base_x_neighbors
#print axioms DomCrit.base_a_neighbors
#print axioms DomCrit.base_b_neighbors
#print axioms DomCrit.CD_mono
#print axioms DomCrit.member_group_dom
#print axioms DomCrit.group_has_endpoint
#print axioms DomCrit.card_three
#print axioms DomCrit.group_card_lower
#print axioms DomCrit.base_CD_lower
#print axioms DomCrit.C_endpoint
#print axioms DomCrit.I_arm
#print axioms DomCrit.endpoint_ne_arm
#print axioms DomCrit.endpoint_ne_x
#print axioms DomCrit.arm_ne_x
#print axioms DomCrit.endpoint_flip_ne
#print axioms DomCrit.arm_flip_ne
#print axioms DomCrit.kind_cases
#print axioms DomCrit.base_end_arm
#print axioms DomCrit.base_arm_x
#print axioms DomCrit.end_mem
#print axioms DomCrit.arm_mem
#print axioms DomCrit.mid_mem
#print axioms DomCrit.selected_cases
#print axioms DomCrit.ends_card
#print axioms DomCrit.arms_card
#print axioms DomCrit.mids_card
#print axioms DomCrit.ends_arms_disj
#print axioms DomCrit.ends_mids_disj
#print axioms DomCrit.arms_mids_disj
#print axioms DomCrit.selected_card
#print axioms DomCrit.selected_connected
#print axioms DomCrit.selected_CD
#print axioms DomCrit.base_CD_upper
#print axioms DomCrit.le_addEdge
#print axioms DomCrit.add_adj
#print axioms DomCrit.reg_end
#print axioms DomCrit.reg_arm
#print axioms DomCrit.reg_mid
#print axioms DomCrit.reg_cases
#print axioms DomCrit.reg_card_le
#print axioms DomCrit.reg_dominates
#print axioms DomCrit.reg_reach
#print axioms DomCrit.choose_orientation
#print axioms DomCrit.reg_allows_kind
#print axioms DomCrit.regular_plus_CD
#print axioms DomCrit.regular_plus_small
#print axioms DomCrit.base_local_iff
#print axioms DomCrit.localPlus_transfer
#print axioms DomCrit.local_pair
#print axioms DomCrit.cross_pair
#print axioms DomCrit.same_group_edge_decrease
#print axioms DomCrit.cross_group_edge_decrease
#print axioms DomCrit.addEdge_comm
#print axioms DomCrit.every_nonedge_decreases
#print axioms DomCrit.gammaC_le
#print axioms DomCrit.gammaC_attain
#print axioms DomCrit.base_gammaC
#print axioms DomCrit.CD_connected
#print axioms DomCrit.base_critical
#print axioms DomCrit.Cset_mem
#print axioms DomCrit.Iset_mem
#print axioms DomCrit.Cset_card
#print axioms DomCrit.Iset_card
#print axioms DomCrit.Cset_clique
#print axioms DomCrit.Iset_indep
#print axioms DomCrit.cardinal_kind
#print axioms DomCrit.cardinal_vertices
#print axioms DomCrit.independence_clique_lower
#print axioms DomCrit.unbounded_gap
#print axioms DomCrit.full_counterexample
