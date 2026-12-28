import EncodedGame

open scoped BigOperators
namespace FiniteGame
variable {I : Type*} [Fintype I] [DecidableEq I] (v : Finset I → ℚ)

def IsImputation (y : I → ℚ) : Prop :=
  efficient v y ∧ ∀ i, v {i} ≤ y i

def IsImputationNucleolus (y : I → ℚ) : Prop :=
  IsImputation v y ∧ ∀ z, IsImputation v z →
    ¬List.Lex (·<·) (orderedSlack v y) (orderedSlack v z)

theorem nonnegative_min_imputation (hI : 2≤Fintype.card I) (y : I → ℚ)
    (he : efficient v y) (h : 0≤minSlack v hI y) : IsImputation v y := by
  refine ⟨he,?_⟩
  intro i
  have hmin := minSlack_le v hI y {i} (singleton_proper hI i)
  simp [slack] at hmin
  linarith

theorem imputation_nucleolus_iff (hI : 2≤Fintype.card I) (core : I → ℚ)
    (he : efficient v core) (hc : ∀ S ∈ proper, 0≤slack v core S)
    (y : I → ℚ) :
    IsImputationNucleolus v y ↔ IsNucleolus v y := by
  have hcore_min := minSlack_lower v hI core 0 hc
  have hcore_imp := nonnegative_min_imputation v hI core he hcore_min
  constructor
  · intro hy
    have hmin : 0≤minSlack v hI y := by
      by_contra h
      exact hy.2 core hcore_imp (min_strict_lex v hI y core (by linarith))
    refine ⟨hy.1.1,?_⟩
    intro z hz
    by_cases hzimp : IsImputation v z
    · exact hy.2 z hzimp
    · have hneg : minSlack v hI z < 0 := by
        by_contra h
        exact hzimp (nonnegative_min_imputation v hI z hz (by linarith))
      exact min_strict_not_reverse_lex v hI z y (by linarith)
  · intro hy
    have hmin := (nucleolus_leastCore v hI y hy).2 core he
    refine ⟨nonnegative_min_imputation v hI y hy.1 (by linarith),?_⟩
    exact fun z hz => hy.2 z hz.1

end FiniteGame

namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))

theorem literal_imputation_iff (hm : 1≤m) (hsurj : Function.Surjective elem)
    (z : CloneChain.CloneOwner (@literalLen m) → ℚ) :
    FiniteGame.IsImputationNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z ↔
    FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z := by
  apply FiniteGame.imputation_nucleolus_iff _ (literal_players_ge_two hm)
    (corePay (CloneChain.sourceDen m) literalLen) (corePay_efficient elem _ _ hm hsurj)
  intro T _
  unfold FiniteGame.slack
  linarith [corePay_ge_value elem _ literalLen (source_den_pos hm).le T]

theorem exact_imputation_solver_decides_cover (hm : 1≤m) (hsurj : Function.Surjective elem)
    (z : CloneChain.CloneOwner (@literalLen m) → ℚ)
    (hz : FiniteGame.IsImputationNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z) :
    decisionFromPay z=true ↔ ExactCover elem :=
  exact_solver_decides_cover elem hm hsurj z ((literal_imputation_iff elem hm hsurj z).mp hz)

end X3CGraph

#print axioms FiniteGame.IsImputation
#print axioms FiniteGame.IsImputationNucleolus
#print axioms FiniteGame.nonnegative_min_imputation
#print axioms FiniteGame.imputation_nucleolus_iff
#print axioms X3CGraph.literal_imputation_iff
#print axioms X3CGraph.exact_imputation_solver_decides_cover
