import Preprocess
import Mathlib.NumberTheory.Bertrand
namespace Roommates
open scoped BigOperators
variable {W : Type*} [Fintype W] [DecidableEq W]
variable (H : SimpleGraph W) [DecidableRel H.Adj]

omit [DecidableEq W] in theorem augmentation_card : Fintype.card (AugVertex W)=4*Fintype.card W := by
  rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  omega

theorem polynomial_prime (s : ℕ) :
    ∃ R : ℕ,Nat.Prime R ∧ s<R ∧ 1<R ∧ (∀ w,(augment H).degree w<R) ∧
      R≤2*(s+4*Fintype.card W+2) := by
  obtain ⟨R,hprime,hl,hu⟩:=Nat.exists_prime_lt_and_le_two_mul (s+4*Fintype.card W+2) (by omega)
  refine ⟨R,hprime,by omega,by omega,?_,hu⟩
  intro w
  have h:=(augment H).degree_lt_card_verts w
  rw [augmentation_card] at h
  omega

theorem gadget_agents_bound (R : ℕ) [NeZero R] :
    Fintype.card (Incidence (augment H)×ZMod R)≤ (4*Fintype.card W)^2*R := by
  rw [Fintype.card_prod,Fintype.card_sigma,ZMod.card]
  have h : ∑ x:AugVertex W,Fintype.card ((augment H).neighborSet x) ≤
      ∑ _x:AugVertex W,Fintype.card (AugVertex W) := by
    apply Finset.sum_le_sum
    intro x _
    rw [SimpleGraph.card_neighborSet_eq_degree]
    exact le_of_lt ((augment H).degree_lt_card_verts x)
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,augmentation_card] at h
  rw [pow_two]
  exact Nat.mul_le_mul_right R h

end Roommates
#print axioms Roommates.augmentation_card
#print axioms Roommates.polynomial_prime
#print axioms Roommates.gadget_agents_bound
