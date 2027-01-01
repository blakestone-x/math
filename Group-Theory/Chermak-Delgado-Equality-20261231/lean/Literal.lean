import Unrestricted

/- Direct statement check. The statements below use only Mathlib
   notions and explicitly compare cardinalities of finite sets. -/
namespace BurrellCockeMcCulloch
open Subgroup
universe u v

theorem question_one (G : Type u) [Group G] [Finite G] (h : Nat.card G ≠ 8) :
    (Nat.card G).divisors.card - 1 ≤
    Nat.card {H : Subgroup G // ∃ K : Subgroup G,
      Nat.card H * Nat.card (centralizer (H : Set G)) <
      Nat.card K * Nat.card (centralizer (K : Set G))} := by
  have eq : (fun H : Subgroup G => ¬ CD.Maximal H) =
      (fun H : Subgroup G => ∃ K : Subgroup G,
      Nat.card H * Nat.card (centralizer (H : Set G)) <
      Nat.card K * Nat.card (centralizer (K : Set G))) := by
    funext H
    simp only [CD.Maximal,CD.m,not_forall,not_le]
  have result := CD.question_one G h
  unfold CD.delta at result
  rw [eq] at result
  exact result

theorem cyclic_minimum (G : Type u) (A : Type v) [Group G] [Group A]
    [Finite G] [Finite A] [IsCyclic A] (ho : Nat.card G = Nat.card A)
    (h : Nat.card G ≠ 8) :
    Nat.card (Subgroup A) -
      Nat.card {H : Subgroup A // ∀ K : Subgroup A,
        Nat.card K * Nat.card (centralizer (K : Set A)) ≤
        Nat.card H * Nat.card (centralizer (H : Set A))} ≤
    Nat.card (Subgroup G) -
      Nat.card {H : Subgroup G // ∀ K : Subgroup G,
        Nat.card K * Nat.card (centralizer (K : Set G)) ≤
        Nat.card H * Nat.card (centralizer (H : Set G))} := by
  change CD.total A - CD.good A ≤ CD.total G - CD.good G
  rw [← CD.partition A,← CD.partition G,Nat.add_sub_cancel,Nat.add_sub_cancel]
  exact CD.cyclic_minimum G A ho h

#print axioms question_one
#print axioms cyclic_minimum
#print axioms CD.divisor_bound_iff
#print axioms CD.bound_complete
#print axioms CD.Envelope.lost_center
#print axioms CD.nilpotent_complete
end BurrellCockeMcCulloch
