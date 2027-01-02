import Mathlib.Data.Nat.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace BapatGini
def L : ℕ := 1000000
def aVals : Fin 4→ℕ := ![1901,1374,628,101]
def k (i A : ℕ) : ℕ := Nat.sqrt (5*L*L*i*i/(5*i*i+2*A))
def b (i : ℕ) : ℕ := 4*L-∑ j : Fin 4,k i (aVals j)
def S : ℕ := ∑ i ∈ Finset.range 100,(b i)^2
def D : ℕ := 20*16*L*L
theorem aVals_pos (j : Fin 4) : 0<aVals j := by fin_cases j <;> decide
theorem k_le (i A : ℕ) : k i A≤L := by
  unfold k
  have H : 5*L*L*i*i ≤ (5*i*i+2*A)*L^2 := by
    calc
      _ = (5*i*i)*L^2 := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ (by omega)
  have Hd := Nat.div_le_of_le_mul H
  exact (Nat.sqrt_le_sqrt Hd).trans (by norm_num [L])
theorem k_square_mul (i A : ℕ) : (k i A)^2*(5*i*i+2*A)≤5*L*L*i*i := by
  have H := Nat.sqrt_le' (5*L*L*i*i/(5*i*i+2*A))
  have h1 := Nat.mul_le_mul_right (5*i*i+2*A) H
  exact h1.trans (Nat.div_mul_le_self _ _)
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem S_exact : S=120847802175966 := by
  norm_num [S,b,k,L,aVals,Fin.sum_univ_succ,Finset.sum_range_succ]
theorem strict_integer_certificate : (1500*S+D)*1000<379*1500*D := by
  rw [S_exact]
  norm_num [D,L]
end BapatGini
#print axioms BapatGini.L
#print axioms BapatGini.aVals
#print axioms BapatGini.k
#print axioms BapatGini.b
#print axioms BapatGini.S
#print axioms BapatGini.D
#print axioms BapatGini.aVals_pos
#print axioms BapatGini.k_le
#print axioms BapatGini.k_square_mul
#print axioms BapatGini.S_exact
#print axioms BapatGini.strict_integer_certificate
