import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
namespace AldousSemigroup
variable {V : Type*} [Fintype V] [DecidableEq V]

def entryNonneg (A : Matrix V V ℝ) : Prop := ∀i j,0≤A i j

def entryLE (A B : Matrix V V ℝ) : Prop := ∀i j,A i j≤B i j

def rowMass (A : Matrix V V ℝ) (i : V) : ℝ := ∑j,A i j

def stochastic (A : Matrix V V ℝ) : Prop := entryNonneg A ∧ ∀i,rowMass A i=1

omit [DecidableEq V] in
theorem matrix_mul_nonneg {A B : Matrix V V ℝ} (ha : entryNonneg A) (hb : entryNonneg B) :
    entryNonneg (A*B) := by
  intro i j
  rw [Matrix.mul_apply]
  exact Finset.sum_nonneg (fun k _=>mul_nonneg (ha i k) (hb k j))

theorem matrix_pow_nonneg (A : Matrix V V ℝ) (ha : entryNonneg A) (n : ℕ) :
    entryNonneg (A^n) := by
  induction n with
  | zero =>
    intro i j
    rw [pow_zero,Matrix.one_apply]
    split_ifs <;> norm_num
  | succ n ih =>
    rw [pow_succ]
    exact matrix_mul_nonneg ih ha

omit [DecidableEq V] in
theorem matrix_mul_mono {A B C D : Matrix V V ℝ} (ha : entryNonneg A) (hc : entryNonneg C)
    (hab : entryLE A B) (hcd : entryLE C D) :
    entryLE (A*C) (B*D) := by
  intro i j
  rw [Matrix.mul_apply,Matrix.mul_apply]
  apply Finset.sum_le_sum
  intro k _
  exact mul_le_mul (hab i k) (hcd k j) (hc k j) ((ha i k).trans (hab i k))

theorem matrix_pow_mono (A B : Matrix V V ℝ) (ha : entryNonneg A) (hab : entryLE A B) (n : ℕ) :
    entryLE (A^n) (B^n) := by
  induction n with
  | zero => intro i j; simp
  | succ n ih =>
    rw [pow_succ,pow_succ]
    exact matrix_mul_mono (matrix_pow_nonneg A ha n) ha ih hab

theorem exp_series_summable (A : Matrix V V ℝ) :
    Summable (fun n : ℕ=>((Nat.factorial n:ℝ)⁻¹) • A^n) := by
  simpa only [NormedSpace.expSeries_apply_eq] using NormedSpace.expSeries_summable (𝕂:=ℝ) A

theorem exp_entries (A : Matrix V V ℝ) (i j : V) :
    exp A i j=∑' n : ℕ,((Nat.factorial n:ℝ)⁻¹)*(A^n) i j := by
  rw [NormedSpace.exp_eq_tsum ℝ]
  let F : ℕ→V→V→ℝ := fun n i j=>((Nat.factorial n:ℝ)⁻¹)*(A^n) i j
  change (∑' n : ℕ,F n) i j=∑' n : ℕ,F n i j
  have hs : Summable F:=exp_series_summable A
  rw [tsum_apply hs,tsum_apply (Pi.summable.mp hs i)]

theorem matrix_exp_nonneg (A : Matrix V V ℝ) (ha : entryNonneg A) :
    entryNonneg (exp A) := by
  intro i j
  rw [exp_entries]
  exact tsum_nonneg (fun n=>mul_nonneg (by positivity) (matrix_pow_nonneg A ha n i j))

theorem matrix_exp_mono (A B : Matrix V V ℝ) (ha : entryNonneg A) (hab : entryLE A B) :
    entryLE (exp A) (exp B) := by
  intro i j
  rw [exp_entries,exp_entries]
  apply Summable.tsum_le_tsum
  · intro n
    exact mul_le_mul_of_nonneg_left (matrix_pow_mono A B ha hab n i j) (by positivity)
  · exact Pi.summable.mp (Pi.summable.mp (exp_series_summable A) i) j
  · exact Pi.summable.mp (Pi.summable.mp (exp_series_summable B) i) j

omit [DecidableEq V] in
theorem rowMass_mul (A B : Matrix V V ℝ) (i : V) :
    rowMass (A*B) i=∑k,A i k*rowMass B k := by
  unfold rowMass
  simp_rw [Matrix.mul_apply]
  rw [Finset.sum_comm]
  simp_rw [Finset.mul_sum]

theorem stochastic_pow (A : Matrix V V ℝ) (h : stochastic A) (n : ℕ) :
    stochastic (A^n) := by
  refine ⟨matrix_pow_nonneg A h.1 n,?_⟩
  induction n with
  | zero =>
    intro i; simp [rowMass,Matrix.one_apply]
  | succ n ih =>
    intro i
    rw [pow_succ,rowMass_mul]
    simp_rw [h.2,mul_one]
    exact ih i

end AldousSemigroup

#print axioms AldousSemigroup.matrix_mul_nonneg
#print axioms AldousSemigroup.matrix_pow_nonneg
#print axioms AldousSemigroup.matrix_mul_mono
#print axioms AldousSemigroup.matrix_pow_mono
#print axioms AldousSemigroup.exp_series_summable
#print axioms AldousSemigroup.exp_entries
#print axioms AldousSemigroup.matrix_exp_nonneg
#print axioms AldousSemigroup.matrix_exp_mono
#print axioms AldousSemigroup.rowMass_mul
#print axioms AldousSemigroup.stochastic_pow
