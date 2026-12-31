import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic
namespace Pauli
open scoped BigOperators
variable {α : Type*} [DecidableEq α]

def parity (W : Finset α) : ℤ := if W.card%2=1 then 1 else 0

def coefficient (T : Finset α) : ℤ := if T=∅ then 0 else (-2)^(T.card-1)

theorem sum_power (W : Finset α) :
    (∑ T∈W.powerset,(-2:ℤ)^T.card)=(-1:ℤ)^W.card := by
  induction W using Finset.induction_on with
  | empty => simp
  | insert a W ha ih =>
    rw [Finset.sum_powerset_insert ha,Finset.card_insert_of_notMem ha,pow_succ,ih]
    have H : (∑ T∈W.powerset,(-2:ℤ)^(insert a T).card)=(-2)*(∑ T∈W.powerset,(-2:ℤ)^T.card) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro T hT
      rw [Finset.card_insert_of_notMem (fun h=>ha (Finset.mem_powerset.mp hT h)),pow_succ]
      ring
    rw [H,ih]
    ring

theorem coefficient_twice (T : Finset α) :
    2*coefficient T=(if T=∅ then 0 else -((-2:ℤ)^T.card)) := by
  by_cases h : T=∅
  · simp [coefficient,h]
  · rw [coefficient,if_neg h,if_neg h]
    have ht : 0<T.card := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr h)
    have H : T.card=T.card-1+1:=by omega
    conv_rhs => rw [H,pow_succ]
    ring

theorem sum_coefficient (W : Finset α) :
    ∑ T∈W.powerset,coefficient T=parity W := by
  have H : 2*(∑ T∈W.powerset,coefficient T)=1-(-1:ℤ)^W.card := by
    rw [Finset.mul_sum]
    simp only [coefficient_twice]
    have H : ∑ T∈W.powerset,(if T=∅ then 0 else -((-2:ℤ)^T.card)) =
        -(∑ T∈W.powerset.erase ∅,(-2:ℤ)^T.card) := by
      have J := Finset.sum_erase_add W.powerset
        (fun T=> if T=∅ then 0 else -((-2:ℤ)^T.card)) (Finset.empty_mem_powerset W)
      rw [← J]
      simp only [if_true,add_zero]
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro T hT
      exact if_neg (Finset.mem_erase.mp hT).1
    rw [H]
    have J := Finset.sum_erase_add W.powerset (fun T=> (-2:ℤ)^T.card) (Finset.empty_mem_powerset W)
    rw [sum_power] at J
    simp only [Finset.card_empty,pow_zero] at J
    omega
  unfold parity
  have hpow : (-1:ℤ)^W.card=(-1:ℤ)^(W.card%2) := by rw [Int.neg_pow]; simp
  rw [hpow] at H
  have h : W.card%2=0 ∨ W.card%2=1 := by omega
  rcases h with h|h <;> simp [h] at H ⊢ <;> omega

variable {ι : Type*} (S : ι→Finset α)

def B (U : Finset α) : ι→ℤ := fun i=>parity (U∩S i)

def indicator (T : Finset α) : ι→ℤ := fun i=>if T⊆S i then 1 else 0

def row (T : Finset α) : ι→ℤ := coefficient T • indicator S T

theorem row_apply (T : Finset α) (i : ι) : row S T i=if T⊆S i then coefficient T else 0 := by
  by_cases h : T⊆S i <;> simp [row,indicator,h]

theorem parity_expansion (U : Finset α) : B S U=∑ T∈U.powerset,row S T := by
  funext i
  simp only [B,Finset.sum_apply,row_apply]
  rw [← sum_coefficient (U∩S i)]
  calc
    _ = ∑ T∈(U∩S i).powerset, (if T⊆S i then coefficient T else 0) := by
      apply Finset.sum_congr rfl
      intro T hT
      rw [if_pos ((Finset.mem_powerset.mp hT).trans Finset.inter_subset_right)]
    _ = _ := by
      apply Finset.sum_subset
      · intro T hT
        exact Finset.mem_powerset.mpr ((Finset.mem_powerset.mp hT).trans Finset.inter_subset_left)
      · intro T hT hn
        have H : ¬T⊆S i := by
          intro hh
          exact hn (Finset.mem_powerset.mpr (Finset.subset_inter (Finset.mem_powerset.mp hT) hh))
        simp [H]

end Pauli

#print axioms Pauli.sum_power
#print axioms Pauli.coefficient_twice
#print axioms Pauli.sum_coefficient
#print axioms Pauli.row_apply
#print axioms Pauli.parity_expansion
