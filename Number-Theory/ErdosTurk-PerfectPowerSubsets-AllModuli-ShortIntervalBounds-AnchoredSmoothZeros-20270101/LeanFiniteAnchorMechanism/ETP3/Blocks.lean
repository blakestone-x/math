import ETP3.Bound
open scoped BigOperators
namespace ETP3
noncomputable section
open Classical
/-- Summing all local good-anchor counts; the statement counts anchors, not just good blocks. -/
theorem block_count {B : Type*} (I : Finset B) (P : Finset ℕ) (S : B → Finset ℕ)
    (M : ℕ) (hM : 2≤M) (D : ℕ → ℕ)
    (hD : ∀ m ∈ Finset.Icc 2 M, DavenportBound (P → ZMod m) (D m))
    (hAGP : ∀ m ∈ Finset.Icc 2 M, (D m:ℝ) ≤ m*(1+P.card*Real.log m))
    (hS : ∀ b ∈ I, ∀ i ∈ S b, i≠0 ∧ Smooth P i ∧ ∀ m ∈ Finset.Icc 2 M, ¬IsPower m i)
    (hdisj : (I : Set B).PairwiseDisjoint S) :
    (∑ b ∈ I, ((S b).card:ℝ)) ≤
      ((I.biUnion (fun b => commonAnchors (Finset.Icc 2 M) (S b) (PowerAnchor (S b)))).card:ℝ)
      + I.card*((M:ℝ)^2*(1+P.card*Real.log M)) := by
  classical
  have H : ∀ b ∈ I, (S b).card ≤
      ((commonAnchors (Finset.Icc 2 M) (S b) (PowerAnchor (S b))).card:ℝ) +
      (M:ℝ)^2*(1+P.card*Real.log M) := fun b hb => simultaneous_explicit_bound hM D hD hAGP (hS b hb)
  have hsum := Finset.sum_le_sum H
  have hdisj' : (I : Set B).PairwiseDisjoint
      (fun b => commonAnchors (Finset.Icc 2 M) (S b) (PowerAnchor (S b))) := by
    intro b hb c hc hne
    exact (hdisj hb hc hne).mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
  simp only [Finset.sum_add_distrib, ← Nat.cast_sum] at hsum ⊢
  rw [← Finset.card_biUnion hdisj', Finset.sum_const, nsmul_eq_mul] at hsum
  exact hsum
end
end ETP3

#print axioms ETP3.block_count
