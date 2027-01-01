import PairSeriesCofactor
open Matrix
open scoped BigOperators

namespace GraphPair
open Polynomial
variable {R : Type*} [CommRing R]
noncomputable def monicTarget (n : ℕ) (a : ℕ→R) : R[X] :=
  X^n + ∑ j ∈ Finset.range n, C (a j)*X^j
theorem coeff_scale_eval (n : ℕ) (a : ℕ→R) (r z : R) :
    eval (r*z) (monicTarget n (fun j => r^(n-j)*a j)) = r^n*eval z (monicTarget n a) := by
  simp only [monicTarget,eval_add,eval_pow,eval_X,eval_finset_sum,eval_mul,eval_C,mul_pow,mul_add,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  have h : r^(n-j)*r^j=r^n := by
    rw [← pow_add,Nat.sub_add_cancel (Nat.le_of_lt (Finset.mem_range.mp hj))]
  calc
    _ = (r^(n-j)*r^j)*(a j*z^j) := by ring
    _ = _ := by rw [h]
end GraphPair

#print axioms GraphPair.monicTarget
#print axioms GraphPair.coeff_scale_eval
#check GraphPair.border_det
#check GraphPair.companion_charpoly
#check GraphPair.residue_jacobian_injective
#check GraphPair.leading_nonzero
#check GraphPair.actual_series_cofactor_factor
#check GraphPair.scaled_leaf_identity
#check GraphPair.weighted_similarity
#check GraphPair.coeff_scale_eval
