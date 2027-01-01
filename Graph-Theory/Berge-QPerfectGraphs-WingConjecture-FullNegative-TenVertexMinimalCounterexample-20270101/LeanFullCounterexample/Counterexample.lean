import ExactGap

namespace BergeWing
theorem exact_counterexample :
    finitePerfect ∧ IsGreatest (bipartiteCards Finset.univ) 7 ∧ IsLeast (cliqueCosts Finset.univ) 8 ∧
    (∀ s : Finset V, s ≠ Finset.univ → ∃ k, IsGreatest (bipartiteCards s) k ∧ IsLeast (cliqueCosts s) k) ∧
    (∀ n : Nat, 3 ≤ n → Odd n → ∀ f : Fin n → V, cycle f → fullyWinged f → crossing f) :=
  ⟨graph_perfect,full_alpha,full_theta,proper_equal,fun _ hn ho f hf hw => no_allowed_winged_cycle hn ho f hf hw⟩
end BergeWing

#print axioms BergeWing.exact_counterexample
#check BergeWing.exact_counterexample
