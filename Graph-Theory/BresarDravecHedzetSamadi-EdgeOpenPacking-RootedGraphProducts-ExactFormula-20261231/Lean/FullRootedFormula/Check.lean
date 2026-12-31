import EOP.Forest
import EOP.Pullback
import EOP.Upper
import EOP.Lower
import EOP.Optimum
import EOP.Cases
import EOP.Thin
import EOP.Formula
import EOP.RootFactor
import EOP.BaseProfiles
import EOP.Matching
import EOP.StarCondition

#print axioms EOP.Forest.parent_adj
#print axioms EOP.Forest.leaf_unique_neighbor
#print axioms EOP.Forest.edge_iff_parent
#print axioms EOP.Forest.mem_leaves
#print axioms EOP.Forest.score_sum
#print axioms EOP.Forest.leaf_not_hasLeaf
#print axioms EOP.Forest.singleton_no_neighbor
#print axioms EOP.Forest.adjoin_score
#print axioms EOP.Forest.pulled_eq
#print axioms EOP.Forest.pulled_ne_iff
#print axioms EOP.Forest.pullback_mem
#print axioms EOP.Forest.pullback_parent
#print axioms EOP.Forest.pullback_leaf_iff
#print axioms EOP.copy_adj
#print axioms EOP.root_adj
#print axioms EOP.copy_mem
#print axioms EOP.base_mem
#print axioms EOP.copy_leaf
#print axioms EOP.base_leaf
#print axioms EOP.cross_parent_root
#print axioms EOP.weight_decomp
#print axioms EOP.score_decomp
#print axioms EOP.erase_isolated
#print axioms EOP.copy_leaf_root_isolated
#print axioms EOP.copy_centered
#print axioms EOP.local_upper
#print axioms EOP.product_upper
#print axioms EOP.hasLeaf_center
#print axioms EOP.product_same_parent_iff
#print axioms EOP.product_cross_parent_iff
#print axioms EOP.local_root_forces_base
#print axioms EOP.productForest_weight
#print axioms EOP.productForest_score
#print axioms EOP.product_realizes
#print axioms EOP.Forest.extensional
#print axioms EOP.optimum_best
#print axioms EOP.rho_best
#print axioms EOP.A_best
#print axioms EOP.B_best
#print axioms EOP.D_best
#print axioms EOP.profileMax_bound
#print axioms EOP.profileMax_attained
#print axioms EOP.exact_rooted_profile
#print axioms EOP.local_inequalities
#print axioms EOP.erase_leaf_score
#print axioms EOP.large_root_gain
#print axioms EOP.alpha_bound
#print axioms EOP.alpha_attained
#print axioms EOP.mem_centers
#print axioms EOP.mem_isolated
#print axioms EOP.centers_independent
#print axioms EOP.leaves_independent
#print axioms EOP.leaves_isolated_independent
#print axioms EOP.independent_profile
#print axioms EOP.profile_case_AgtB
#print axioms EOP.profile_case_zero
#print axioms EOP.profile_case_one_zero
#print axioms EOP.profile_case_one_one
#print axioms EOP.mem_childSet
#print axioms EOP.mem_bigCenters
#print axioms EOP.mem_bigLeaves
#print axioms EOP.center_leaf_disjoint
#print axioms EOP.sel_eq_centers_leaves
#print axioms EOP.sel_card
#print axioms EOP.bigLeaves_card
#print axioms EOP.trim_sel
#print axioms EOP.trim_leaves
#print axioms EOP.trim_parent_of_leaf
#print axioms EOP.trim_thin
#print axioms EOP.weight_trim
#print axioms EOP.profile_large_expr
#print axioms EOP.Wc_bound
#print axioms EOP.Wc_attained
#print axioms EOP.profile_case_large
#print axioms EOP.source_rooted_formula
#print axioms EOP.rootChoice_disjoint
#print axioms EOP.rootChoice_root_not
#print axioms EOP.rootMerge_centered
#print axioms EOP.rootMerge_score
#print axioms EOP.centered_decomp
#print axioms EOP.D_factor_formula
#print axioms EOP.forest_choice
#print axioms EOP.chosenParent_mem
#print axioms EOP.chosenParent_adj
#print axioms EOP.chosenParent_unique
#print axioms EOP.choiceForest_centers
#print axioms EOP.choiceForest_leaves
#print axioms EOP.sigma_factor_profile
#print axioms EOP.matchingCenters_card
#print axioms EOP.thin_weight_matching_singles
#print axioms EOP.nonisolated_sel
#print axioms EOP.leaf_not_isolated
#print axioms EOP.parent_not_isolated
#print axioms EOP.nonisolated_parent
#print axioms EOP.nonisolated_leaves
#print axioms EOP.nonisolated_childSet
#print axioms EOP.nonisolated_matching
#print axioms EOP.thin_matching_choice
#print axioms EOP.matchingMerge_leaves
#print axioms EOP.matchingMerge_childSet
#print axioms EOP.matchingMerge_thin
#print axioms EOP.matchingMerge_iso
#print axioms EOP.Wc_factor_profile
#print axioms EOP.low_unique
#print axioms EOP.forest_starCondition
#print axioms EOP.centerParent_high
#print axioms EOP.centerParent_low_adj
#print axioms EOP.centerParent_ne_spec
#print axioms EOP.starCondition_iff_forest
#print axioms EOP.forest_ordered_edge_card
#print axioms EOP.rho_eq_starEdgeOpt
