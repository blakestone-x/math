import PrepaidQueue

#check PrepaidQueue.Trial
#print axioms PrepaidQueue.Trial
#check PrepaidQueue.Trial.prepay
#print axioms PrepaidQueue.Trial.prepay
#check PrepaidQueue.State
#print axioms PrepaidQueue.State
#check PrepaidQueue.activeMass
#print axioms PrepaidQueue.activeMass
#check PrepaidQueue.prepaidMass
#print axioms PrepaidQueue.prepaidMass
#check PrepaidQueue.potential
#print axioms PrepaidQueue.potential
#check PrepaidQueue.idle
#print axioms PrepaidQueue.idle
#check PrepaidQueue.processing
#print axioms PrepaidQueue.processing
#check PrepaidQueue.potential_idle
#print axioms PrepaidQueue.potential_idle
#check PrepaidQueue.potential_start
#print axioms PrepaidQueue.potential_start
#check PrepaidQueue.potential_yes
#print axioms PrepaidQueue.potential_yes
#check PrepaidQueue.potential_no
#print axioms PrepaidQueue.potential_no
#check PrepaidQueue.reveal_mean
#print axioms PrepaidQueue.reveal_mean
#check PrepaidQueue.StopReason
#print axioms PrepaidQueue.StopReason
#check PrepaidQueue.Run
#print axioms PrepaidQueue.Run
#check PrepaidQueue.Run.expect
#print axioms PrepaidQueue.Run.expect
#check PrepaidQueue.Run.charge
#print axioms PrepaidQueue.Run.charge
#check PrepaidQueue.Run.newMass
#print axioms PrepaidQueue.Run.newMass
#check PrepaidQueue.expected_prepay_drift
#print axioms PrepaidQueue.expected_prepay_drift
#check PrepaidQueue.activeMass_start
#print axioms PrepaidQueue.activeMass_start
#check PrepaidQueue.activeMass_yes
#print axioms PrepaidQueue.activeMass_yes
#check PrepaidQueue.activeMass_no
#print axioms PrepaidQueue.activeMass_no
#check PrepaidQueue.expected_discovered_accounting
#print axioms PrepaidQueue.expected_discovered_accounting
#check PrepaidQueue.Trial.good
#print axioms PrepaidQueue.Trial.good
#check PrepaidQueue.State.good
#print axioms PrepaidQueue.State.good
#check PrepaidQueue.activeMass_nonneg
#print axioms PrepaidQueue.activeMass_nonneg
#check PrepaidQueue.prepaidMass_nonneg
#print axioms PrepaidQueue.prepaidMass_nonneg
#check PrepaidQueue.potential_nonneg
#print axioms PrepaidQueue.potential_nonneg
#check PrepaidQueue.activeMass_le_potential
#print axioms PrepaidQueue.activeMass_le_potential
#check PrepaidQueue.Run.Valid
#print axioms PrepaidQueue.Run.Valid
#check PrepaidQueue.Run.AllLeaves
#print axioms PrepaidQueue.Run.AllLeaves
#check PrepaidQueue.allLeaves_imp
#print axioms PrepaidQueue.allLeaves_imp
#check PrepaidQueue.allLeaves_and
#print axioms PrepaidQueue.allLeaves_and
#check PrepaidQueue.expected_le_of_leaves
#print axioms PrepaidQueue.expected_le_of_leaves
#check PrepaidQueue.expect_const_mul
#print axioms PrepaidQueue.expect_const_mul
#check PrepaidQueue.expect_congr
#print axioms PrepaidQueue.expect_congr
#check PrepaidQueue.allLeaves_good
#print axioms PrepaidQueue.allLeaves_good
#check PrepaidQueue.allLeaves_valid_stop
#print axioms PrepaidQueue.allLeaves_valid_stop
#check PrepaidQueue.allLeaves_cap
#print axioms PrepaidQueue.allLeaves_cap
#check PrepaidQueue.allLeaves_prepay_cap
#print axioms PrepaidQueue.allLeaves_prepay_cap
#check PrepaidQueue.Run.liveProb
#print axioms PrepaidQueue.Run.liveProb
#check PrepaidQueue.Run.hitProb
#print axioms PrepaidQueue.Run.hitProb
#check PrepaidQueue.expected_potential_cap
#print axioms PrepaidQueue.expected_potential_cap
#check PrepaidQueue.expected_charge_cap
#print axioms PrepaidQueue.expected_charge_cap
#check PrepaidQueue.expected_discovered_cap
#print axioms PrepaidQueue.expected_discovered_cap
#check PrepaidQueue.complete_live_eq_hit
#print axioms PrepaidQueue.complete_live_eq_hit
#check PrepaidQueue.completed_discovered_cap
#print axioms PrepaidQueue.completed_discovered_cap
#check PrepaidQueue.hit_frontier_mass
#print axioms PrepaidQueue.hit_frontier_mass
#check PrepaidQueue.expect_constant
#print axioms PrepaidQueue.expect_constant
#check PrepaidQueue.allLeaves_true
#print axioms PrepaidQueue.allLeaves_true
#check PrepaidQueue.hitProb_bounds
#print axioms PrepaidQueue.hitProb_bounds
#check PrepaidQueue.binomialTrials
#print axioms PrepaidQueue.binomialTrials
#check PrepaidQueue.binomialTrials_prepay
#print axioms PrepaidQueue.binomialTrials_prepay
#check PrepaidQueue.binomialTrials_good
#print axioms PrepaidQueue.binomialTrials_good
#check PrepaidQueue.binomial_prepay_eigen
#print axioms PrepaidQueue.binomial_prepay_eigen
#check AdaptiveProbe.Run
#print axioms AdaptiveProbe.Run
#check AdaptiveProbe.Run.expectedHits
#print axioms AdaptiveProbe.Run.expectedHits
#check AdaptiveProbe.Run.expectedCost
#print axioms AdaptiveProbe.Run.expectedCost
#check AdaptiveProbe.Run.Valid
#print axioms AdaptiveProbe.Run.Valid
#check AdaptiveProbe.Run.within
#print axioms AdaptiveProbe.Run.within
#check AdaptiveProbe.adaptive_cost_le_hits
#print axioms AdaptiveProbe.adaptive_cost_le_hits
#check AdaptiveProbe.expected_hits_cap
#print axioms AdaptiveProbe.expected_hits_cap
#check AdaptiveProbe.adaptive_budget
#print axioms AdaptiveProbe.adaptive_budget
#check AdaptiveProbe.HitTree
#print axioms AdaptiveProbe.HitTree
#check AdaptiveProbe.HitTree.tail
#print axioms AdaptiveProbe.HitTree.tail
#check AdaptiveProbe.HitTree.Lower
#print axioms AdaptiveProbe.HitTree.Lower
#check AdaptiveProbe.iidTree
#print axioms AdaptiveProbe.iidTree
#check AdaptiveProbe.iidTree_lower
#print axioms AdaptiveProbe.iidTree_lower
#check AdaptiveProbe.tail_bounds
#print axioms AdaptiveProbe.tail_bounds
#check AdaptiveProbe.tail_decreasing
#print axioms AdaptiveProbe.tail_decreasing
#check AdaptiveProbe.iid_tail_domination
#print axioms AdaptiveProbe.iid_tail_domination
#check AdaptiveProbe.HitTree.mass
#print axioms AdaptiveProbe.HitTree.mass
#check AdaptiveProbe.mass_above_size
#print axioms AdaptiveProbe.mass_above_size
#check AdaptiveProbe.tail_above_size
#print axioms AdaptiveProbe.tail_above_size
#check AdaptiveProbe.tail_mass_difference
#print axioms AdaptiveProbe.tail_mass_difference
#check AdaptiveProbe.iid_mass_binomial
#print axioms AdaptiveProbe.iid_mass_binomial
#check AdaptiveProbe.tail_eq_mass_sum
#print axioms AdaptiveProbe.tail_eq_mass_sum
#check AdaptiveProbe.iid_tail_binomial_sum
#print axioms AdaptiveProbe.iid_tail_binomial_sum
#check AdaptiveProbe.conditional_binomial_tail
#print axioms AdaptiveProbe.conditional_binomial_tail
