import Pauli.Span
namespace Pauli
open scoped BigOperators
variable {α : Type*} [DecidableEq α]
variable {M : Type*} [AddCommGroup M] [Module ℤ M]

omit [Module ℤ M] in theorem boolean_mobius (T : Finset α) (f : Finset α→M) :
    (∑ U∈T.powerset,(-1:ℤ)^(T.card-U.card) • ∑ V∈U.powerset,f V)=f T := by
  induction T using Finset.induction_on generalizing f with
  | empty => simp
  | insert a T ha ih =>
    rw [Finset.sum_powerset_insert ha]
    have hleft : (∑ U∈T.powerset,(-1:ℤ)^((insert a T).card-U.card) • ∑ V∈U.powerset,f V)=
        -(∑ U∈T.powerset,(-1:ℤ)^(T.card-U.card) • ∑ V∈U.powerset,f V) := by
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro U hU
      have hcard := Finset.card_le_card (Finset.mem_powerset.mp hU)
      rw [Finset.card_insert_of_notMem ha,show T.card+1-U.card=T.card-U.card+1 by omega,pow_succ]
      simp
    have hright : (∑ U∈T.powerset,(-1:ℤ)^((insert a T).card-(insert a U).card) • ∑ V∈(insert a U).powerset,f V)=
      (∑ U∈T.powerset,(-1:ℤ)^(T.card-U.card) • ∑ V∈U.powerset,f V)+
      (∑ U∈T.powerset,(-1:ℤ)^(T.card-U.card) • ∑ V∈U.powerset,f (insert a V)) := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro U hU
      have haU : a∉U := fun h=>ha (Finset.mem_powerset.mp hU h)
      rw [Finset.card_insert_of_notMem ha,Finset.card_insert_of_notMem haU,
        show T.card+1-(U.card+1)=T.card-U.card by omega,Finset.sum_powerset_insert haU]
      exact zsmul_add _ _ _
    rw [hleft,hright,ih f,ih (fun V=>f (insert a V))]
    abel

variable {ι : Type*} (S : ι→Finset α)

theorem exact_mobius_generator (T : Finset α) :
    (∑ U∈T.powerset,(-1:ℤ)^(T.card-U.card) • B S U)=row S T := by
  simp_rw [parity_expansion]
  exact boolean_mobius T (row S)

end Pauli

#print axioms Pauli.boolean_mobius
#print axioms Pauli.exact_mobius_generator
