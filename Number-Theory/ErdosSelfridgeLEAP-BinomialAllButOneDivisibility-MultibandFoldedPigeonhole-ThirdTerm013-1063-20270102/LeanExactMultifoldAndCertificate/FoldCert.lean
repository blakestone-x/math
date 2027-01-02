import Mathlib.Data.Nat.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Lemmas

namespace FoldCert
open Finset
def S : ℕ := 10^12
def inner (m : ℕ) : ℕ := ∑ j∈range 1000, S/((j+2)*(m*(j+2)-1))
def ell (m : ℕ) : ℕ := ∑ a∈range 8, (2*S)/((2*a+1)*(2*m-1)^(2*a+1))
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem scaled_total : (∑ i∈range 99, inner (i+2)*ell (i+2)) = 565862609313227949940757 := by decide
#print axioms scaled_total

def exactEll (m : ℕ) : ℚ :=
  ∑ a∈range 8, 2/(((2*a+1)*(2*m-1)^(2*a+1):ℕ):ℚ)

def exactInner (m : ℕ) : ℚ := (inner m : ℚ)/S
def upperLogTwo : ℚ := exactEll 2 + 2/(17*3^17*(1-(1/3:ℚ)^2))

theorem ell_lower (m : ℕ) (hm:2≤m) : (ell m:ℚ)/S≤exactEll m := by
  unfold ell exactEll
  simp only [Nat.cast_sum]
  rw [div_eq_mul_inv,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro a ha
  let d := (2*a+1)*(2*m-1)^(2*a+1)
  have hd : 0<d := by
    dsimp [d]
    have hbase : 0<2*m-1 := by omega
    exact Nat.mul_pos (by omega) (pow_pos hbase _)
  change (((2*S)/d:ℕ):ℚ)/S≤2/(d:ℚ)
  have h := Nat.div_mul_le_self (2*S) d
  have hq : (((2*S)/d:ℕ):ℚ)*(d:ℚ)≤2*(S:ℚ) := by exact_mod_cast h
  have hS : (0:ℚ)<S := by norm_num [S]
  have hdq : (0:ℚ)<d := by exact_mod_cast hd
  apply (div_le_div_iff₀ hS hdq).2
  exact hq

theorem exactInner_nonneg (m : ℕ) : 0≤exactInner m := by
  unfold exactInner
  exact div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)

theorem total_lower :
    (565862609313227949940757:ℚ)/S^2 ≤ ∑ i∈range 99, exactInner (i+2)*exactEll (i+2) := by
  have ht := congrArg (fun n : ℕ => (n:ℚ)) scaled_total
  push_cast at ht
  rw [←ht]
  rw [div_eq_mul_inv,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i hi
  have h := mul_le_mul_of_nonneg_left (ell_lower (i+2) (by omega)) (exactInner_nonneg (i+2))
  unfold exactInner at h
  convert h using 1; unfold S; norm_num; ring

theorem explicit_rational_certificate :
    upperLogTwo - (∑ i∈range 99, exactInner (i+2)*exactEll (i+2)) < (13:ℚ)/100 := by
  have h := total_lower
  suffices ht : upperLogTwo-(565862609313227949940757:ℚ)/S^2 < 13/100 by linarith
  norm_num [upperLogTwo,exactEll,S,Finset.sum_range_succ]

#print axioms ell_lower
#print axioms exactInner_nonneg
#print axioms total_lower
#print axioms explicit_rational_certificate

end FoldCert
