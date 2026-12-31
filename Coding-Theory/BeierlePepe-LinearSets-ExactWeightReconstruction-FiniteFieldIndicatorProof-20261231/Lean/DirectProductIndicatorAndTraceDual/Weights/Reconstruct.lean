import Weights.Linear
import Mathlib.Algebra.Polynomial.BigOperators
open scoped BigOperators Polynomial
open Polynomial
namespace Weights
noncomputable section
universe u
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]

def delta (a : K) : K[X] := 1-(X-C a)^(Fintype.card K-1)

def interpolate (S : Finset K) : K[X] := ∑ a∈Finset.univ.filter (fun x=>x∉S),delta K a

theorem delta_eval (a x : K) : (delta K a).eval x=if x=a then 1 else 0 := by
  unfold delta
  simp only [eval_sub,eval_one,eval_pow,eval_X,eval_C]
  by_cases hx : x=a
  · subst x
    have hq : 1<Fintype.card K := Fintype.one_lt_card
    rw [if_pos rfl,sub_self,zero_pow (by omega : Fintype.card K-1≠0),sub_zero]
  · rw [if_neg hx,FiniteField.pow_card_sub_one_eq_one _ (sub_ne_zero.mpr hx),sub_self]

omit [DecidableEq K] in
theorem delta_degree (a : K) : (delta K a).natDegree≤Fintype.card K-1 := by
  unfold delta
  apply (natDegree_sub_le _ _).trans
  simp [natDegree_pow]

theorem interpolate_degree (S : Finset K) : (interpolate K S).natDegree≤Fintype.card K-1 :=
  natDegree_sum_le_of_forall_le _ _ (fun a _=>delta_degree K a)

theorem interpolate_eval (S : Finset K) (x : K) :
    (interpolate K S).eval x=if x∈S then 0 else 1 := by
  unfold interpolate
  simp_rw [eval_finset_sum,delta_eval]
  by_cases h : x∈S
  · rw [if_pos h]
    apply Finset.sum_eq_zero
    intro a ha
    have hn : a∉S := (Finset.mem_filter.mp ha).2
    exact if_neg (show x≠a from fun he=>hn (he ▸ h))
  · rw [if_neg h]
    simp [h]

theorem indicator_reconstruction (L : K→+K) : indicator K L=interpolate K (slopeSet K L) := by
  apply eq_of_natDegree_lt_card_of_eval_eq _ _ Function.injective_id
  · intro x; simp [indicator_eval,interpolate_eval]
  · have hq : 0<Fintype.card K := Fintype.card_pos
    exact (max_le (indicator_degree K L).le (interpolate_degree K _)).trans_lt (by omega)

theorem exact_weight_reconstruction (L : K→+K) (a : K) :
    slopeWeight K L a=(interpolate K (slopeSet K L)).roots.count a := by
  rw [←indicator_reconstruction,root_weight]

end
end Weights

#print axioms Weights.delta
#print axioms Weights.interpolate
#print axioms Weights.delta_eval
#print axioms Weights.delta_degree
#print axioms Weights.interpolate_degree
#print axioms Weights.interpolate_eval
#print axioms Weights.indicator_reconstruction
#print axioms Weights.exact_weight_reconstruction
