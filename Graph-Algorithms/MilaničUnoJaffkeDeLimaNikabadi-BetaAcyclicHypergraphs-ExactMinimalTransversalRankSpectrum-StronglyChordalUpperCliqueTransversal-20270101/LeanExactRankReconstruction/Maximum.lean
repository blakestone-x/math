import Witness
open scoped BigOperators
namespace TransversalRanks
open Polynomial
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [DecidableEq V] in
theorem rankPoly_coeff_pos_iff (H : Finset (Finset V)) (k : ℕ) :
    0<(rankPoly H).coeff k ↔ ∃ T, Minimal H T ∧ T.card=k := by
  classical
  rw [rankPoly_coeff,Finset.card_pos]
  simp [Finset.Nonempty]
omit [DecidableEq V] in
theorem rankPoly_nonzero_iff (H : Finset (Finset V)) :
    rankPoly H≠0 ↔ (minFamily H).Nonempty := by
  classical
  constructor
  · intro h
    by_contra! he
    simp [rankPoly,he] at h
  · rintro ⟨T,hT⟩ h
    have hp := (rankPoly_coeff_pos_iff H T.card).mpr ⟨T,(mem_minFamily H T).mp hT,rfl⟩
    simp [h] at hp
omit [DecidableEq V] in
theorem rankPoly_max (H : Finset (Finset V)) (hH : (minFamily H).Nonempty) :
    (∃ T,Minimal H T ∧ T.card=(rankPoly H).natDegree) ∧
    (∀ T,Minimal H T→T.card≤(rankPoly H).natDegree) := by
  have hn : rankPoly H≠0 := (rankPoly_nonzero_iff H).mpr hH
  refine ⟨?_,?_⟩
  · apply (rankPoly_coeff_pos_iff H _).mp
    exact Nat.pos_of_ne_zero (Polynomial.leadingCoeff_ne_zero.mpr hn)
  · intro T hT
    by_contra! ht
    have hzero := Polynomial.coeff_eq_zero_of_natDegree_lt ht
    have hp := (rankPoly_coeff_pos_iff H T.card).mpr ⟨T,hT,rfl⟩
    omega
theorem maximum_witness (H : Finset (Finset V)) (hH : (minFamily H).Nonempty)
    (l : List V) (hl : l.toFinset=Finset.univ) :
    let W := (witnessRun H (rankPoly H).natDegree (∅,∅) l).1
    Minimal H W ∧ ∀ T,Minimal H T→T.card≤W.card := by
  obtain ⟨⟨T,hT,hk⟩,hmax⟩ := rankPoly_max H hH
  have he : (feasible H ∅ ∅ (rankPoly H).natDegree).Nonempty := by
    exact ⟨T,(mem_feasible H ∅ ∅ T _).mpr ⟨hT,Finset.empty_subset _,hk,Finset.disjoint_empty_right _⟩⟩
  obtain ⟨hW,hWk⟩ := witnessRun_exact H _ l hl he
  refine ⟨hW,?_⟩
  intro U hU
  rw [hWk]; exact hmax U hU
end TransversalRanks
#print axioms TransversalRanks.rankPoly_coeff_pos_iff
#print axioms TransversalRanks.rankPoly_nonzero_iff
#print axioms TransversalRanks.rankPoly_max
#print axioms TransversalRanks.maximum_witness
