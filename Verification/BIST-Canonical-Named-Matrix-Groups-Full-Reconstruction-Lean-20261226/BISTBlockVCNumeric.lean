import BISTBlockVC
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace BISTBlockVC
theorem choose_weight_bound (n k : ℕ) (hk : k ≤ n) :
    (n.choose k : ℚ) ≤ 16^k * (17/16 : ℚ)^n := by
  have h : (1/16 : ℚ)^k * 1^(n-k) * (n.choose k : ℚ) ≤
      ∑ j ∈ Finset.range (n+1), (1/16 : ℚ)^j * 1^(n-j) * (n.choose j : ℚ) := by
    refine Finset.single_le_sum (f := fun j : ℕ => (1/16:ℚ)^j * 1^(n-j) * (n.choose j : ℚ)) ?_ ?_
    · intro j hj
      positivity
    · exact Finset.mem_range.mpr (by omega)
  rw [← add_pow] at h
  norm_num only [one_pow, mul_one] at h
  have hm := mul_le_mul_of_nonneg_left h (show (0 : ℚ) ≤ 16^k by positivity)
  rw [← mul_assoc, ← mul_pow] at hm
  norm_num at hm ⊢
  exact hm

theorem numerical_vc_six (V t : ℕ) (hV : 0 < V) (h : 2^t ≤ (V+3*t).choose V) :
    t < 6*V := by
  by_contra! ht
  have hq : (2:ℚ)^t ≤ ((V+3*t).choose V : ℚ) := by exact_mod_cast h
  have hchoose := choose_weight_bound (V+3*t) V (by omega)
  have hbase : (2:ℚ)^t ≤ 16^V * (17/16 : ℚ)^(V+3*t) := hq.trans hchoose
  have h6 := pow_le_pow_left₀ (show (0:ℚ) ≤ 2^t by positivity) hbase 6
  rw [← pow_mul, mul_pow, ← pow_mul, ← pow_mul] at h6
  have he1 : V*6 ≤ t := by omega
  have he2 : (V+3*t)*6 ≤ 19*t := by omega
  have hab : (16:ℚ)^(V*6) * (17/16:ℚ)^((V+3*t)*6) ≤
      16^t * (17/16:ℚ)^(19*t) := by
    exact mul_le_mul (pow_le_pow_right₀ (by norm_num) he1) (pow_le_pow_right₀ (by norm_num) he2)
      (by positivity) (by positivity)
  have hstrict : (16:ℚ)^t * (17/16:ℚ)^(19*t) < (2:ℚ)^(t*6) := by
    rw [pow_mul _ 19 t, ← mul_pow, Nat.mul_comm t 6, pow_mul]
    apply pow_lt_pow_left₀
    · norm_num
    · positivity
    · omega
  exact (not_lt_of_ge (h6.trans hab)) hstrict

theorem numerical_vc (V t : ℕ) (hV : 0 < V) (h : 2^t ≤ (V+3*t).choose V) :
    t < 8*V := by
  have h6 := numerical_vc_six V t hV h
  omega

theorem shattering_vc_degree_three_six {F σ I : Type*} [Field F] [Fintype σ] [Fintype I]
    [DecidableEq I] {J : I → Type*} (P : (i : I) → J i → MvPolynomial σ F)
    (X : Set (σ → F)) (hV : 0 < Fintype.card σ)
    (hD : ∀ i j, (P i j).totalDegree ≤ 3)
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i, i ∈ S ↔ ∃ j, MvPolynomial.eval z (P i j) ≠ 0) :
    Fintype.card I < 6 * Fintype.card σ :=
  numerical_vc_six _ _ hV (shattering_bound P X 3 hD hs)

theorem shattering_vc_degree_three {F σ I : Type*} [Field F] [Fintype σ] [Fintype I]
    [DecidableEq I] {J : I → Type*} (P : (i : I) → J i → MvPolynomial σ F)
    (X : Set (σ → F)) (hV : 0 < Fintype.card σ)
    (hD : ∀ i j, (P i j).totalDegree ≤ 3)
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i, i ∈ S ↔ ∃ j, MvPolynomial.eval z (P i j) ≠ 0) :
    Fintype.card I < 8 * Fintype.card σ :=
  numerical_vc _ _ hV (shattering_bound P X 3 hD hs)
#print axioms choose_weight_bound
#print axioms numerical_vc_six
#print axioms numerical_vc
#print axioms shattering_vc_degree_three_six
#print axioms shattering_vc_degree_three
end BISTBlockVC
