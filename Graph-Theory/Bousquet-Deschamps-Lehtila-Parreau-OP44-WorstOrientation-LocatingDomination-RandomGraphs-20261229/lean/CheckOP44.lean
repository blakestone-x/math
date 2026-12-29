import LogBound
open OP44 Finset SimpleGraph

universe u
variable {V:Type u} [DecidableEq V] [Fintype V]
variable {G:SimpleGraph V} [DecidableRel G.Adj] (D:Orientation G) [DecidableRel D.arc]
example (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0<β) (hβmax:β≤32)
    (hprop:PairConflictProperty (G:=G) L β):
    ∃ S:Finset V,locDom D S∧S.card≤largeCount β (Fintype.card V)+smallCount β L+3*L+1:=
  deterministic_log_bound D L hL β hβ hβmax hprop

example (S:Finset V) (h:locDom D S):
    Fintype.card V-S.card≤2^S.card-1:=coding_lower D S h

#check OP44.deterministic_log_bound
#check OP44.PairConflictProperty
#check OP44.coding_lower
#print axioms OP44.transpose_cross
#print axioms OP44.conflict_symm
#print axioms OP44.separate_from_arc
#print axioms OP44.conflict_yields_separator
#print axioms OP44.ind_pos
#print axioms OP44.conflict_score
#print axioms OP44.charge_lower
#print axioms OP44.charge_eq_scores
#print axioms OP44.exists_large_score
#print axioms OP44.hit_sum
#print axioms OP44.layer_card
#print axioms OP44.layer_card_sum
#print axioms OP44.Ccount_nonneg
#print axioms OP44.Ccount_layer
#print axioms OP44.weighted_layer_identity
#print axioms OP44.layer_partition
#print axioms OP44.bad_mass_le
#print axioms OP44.good_mass_lower
#print axioms OP44.good_conflict_lower
#print axioms OP44.weighted_dense_lower
#print axioms OP44.pick_good
#print axioms OP44.sepPairs_bound
#print axioms OP44.group_split_card
#print axioms OP44.scalar_half_drop
#print axioms OP44.class_drop
#print axioms OP44.score_eq_class_counts
#print axioms OP44.score_half_drop
#print axioms OP44.W_eq_class_counts
#print axioms OP44.pot_nonneg
#print axioms OP44.pair_weight_ge_pot
#print axioms OP44.W_ge_potential
#print axioms OP44.weight_ge_two
#print axioms OP44.weight_sq_le_four_potential
#print axioms OP44.large_step
#print axioms OP44.ent_nonneg
#print axioms OP44.ent_mono
#print axioms OP44.ent_le_pot
#print axioms OP44.ent_split_lower_left
#print axioms OP44.ent_split_lower
#print axioms OP44.scalar_entropy_drop
#print axioms OP44.entropy_le_twice_potential
#print axioms OP44.class_entropy_drop
#print axioms OP44.count_score_eq
#print axioms OP44.entropy_score_drop
#print axioms OP44.small_step
#print axioms OP44.doubleIndex_inj
#print axioms OP44.matching_in_U
#print axioms OP44.matching_label
#print axioms OP44.matching_same_label
#print axioms OP44.matching_inj
#print axioms OP44.matching_full
#print axioms OP44.refined_group
#print axioms OP44.refined_potential
#print axioms OP44.refined_entropy
#print axioms OP44.actual_large_step
#print axioms OP44.actual_small_step
#print axioms OP44.trace_erase
#print axioms OP44.trace_insert_eq_iff
#print axioms OP44.trace_refine_iff
#print axioms OP44.bad_fiber
#print axioms OP44.matchCount_sum
#print axioms OP44.bad_card_le
#print axioms OP44.bad_card_pairIndex
#print axioms OP44.trace_restrict
#print axioms OP44.trace_mono
#print axioms OP44.distinguishes_mono
#print axioms OP44.card_atLeastTwo
#print axioms OP44.cleanup_distinguishes
#print axioms OP44.finish_empty_trace
#print axioms OP44.actual_cleanup
#print axioms OP44.potential_vertex_sum
#print axioms OP44.entropy_vertex_sum
#print axioms OP44.group_equiv
#print axioms OP44.potential_equiv
#print axioms OP44.entropy_equiv
#print axioms OP44.pTrace_insert
#print axioms OP44.eTrace_insert
#print axioms OP44.trace_large_step
#print axioms OP44.trace_small_step
#print axioms OP44.trace_entropy_le
#print axioms OP44.trace_entropy_nonneg
#print axioms OP44.trace_potential_nonneg
#print axioms OP44.trace_initial_bound
#print axioms OP44.uniform_from_pairs
#print axioms OP44.large_loop
#print axioms OP44.small_loop
#print axioms OP44.finite_deterministic_bound
#print axioms OP44.graph_deterministic_bound
#print axioms OP44.largeCount_bound
#print axioms OP44.smallCount_bound
#print axioms OP44.deterministic_log_bound
#print axioms OP44.coding_lower
