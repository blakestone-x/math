import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.GeomSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

open Finset
open scoped BigOperators
namespace KalaiBoundary

/-- Finite strictly decreasing transient kernel indexed 0,..,N-1;
the absorbing state's label is excluded. Its expectation recurrence
is E_i=1+∑_{j<i} p(i,j)E_j. -/
def IsMean (N : ℕ) (p : ℕ → ℕ → ℝ) (E : ℕ → ℝ) : Prop :=
  ∀ i < N, E i = 1 + ∑ j ∈ range i, p i j * E j

theorem two_state_cut_bound {n a q : ℝ}
    (hn : 0 < n) (ha : 0 ≤ a) (_hq : q ≤ 2)
    (hcut : 2*(n-2) ≤ (n+a)*(2-q)) :
    q ≤ (2*a+4)/n := by
  apply (le_div_iff₀ hn).mpr
  have hna : 0 < n+a := by linarith
  have h1 : (n+a)*q ≤ 2*a+4 := by nlinarith
  by_cases hq0 : 0 ≤ q
  · nlinarith [mul_nonneg ha hq0]
  · nlinarith [mul_nonpos_of_nonneg_of_nonpos (le_of_lt hn) (le_of_not_ge hq0)]

theorem geometric_sum_identity (c : ℝ) (i : ℕ) :
    1 + ∑ j ∈ range i, c * (1+c)^j = (1+c)^i := by
  induction i with
  | zero => simp
  | succ i ih =>
      rw [sum_range_succ, ← add_assoc, ih, pow_succ]
      ring

theorem mean_nonnegative {N : ℕ} {p : ℕ → ℕ → ℝ} {E : ℕ → ℝ}
    (hE : IsMean N p E) (hp : ∀ i < N, ∀ j < i, 0 ≤ p i j) :
    ∀ i < N, 0 ≤ E i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    rw [hE i hi]
    have hsum : 0 ≤ ∑ j ∈ range i, p i j * E j := by
      apply sum_nonneg
      intro j hj
      have hj' := mem_range.mp hj
      exact mul_nonneg (hp i hi j hj') (ih j hj' (hj'.trans hi))
    linarith

theorem mean_geometric_bound {N : ℕ} {p : ℕ → ℕ → ℝ} {E : ℕ → ℝ} {c : ℝ}
    (hc : 0 ≤ c) (hE : IsMean N p E)
    (hp : ∀ i < N, ∀ j < i, 0 ≤ p i j ∧ p i j ≤ c) :
    ∀ i < N, E i ≤ (1+c)^i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    rw [hE i hi, ← geometric_sum_identity c i]
    apply add_le_add_left
    apply sum_le_sum
    intro j hj
    have hj' := mem_range.mp hj
    exact mul_le_mul (hp i hi j hj').2 (ih j hj' (hj'.trans hi))
      (mean_nonnegative hE (fun i hi j hj => (hp i hi j hj).1) j (hj'.trans hi)) hc

/-- Actual uniform mean bound for every finite transient recurrence satisfying
all two-state cut inequalities of AF 9.27. The chain has N+1 states. -/
theorem kalai_boundary {N : ℕ} {p : ℕ → ℕ → ℝ} {E : ℕ → ℝ} {a : ℝ}
    (ha : 0 ≤ a) (hE : IsMean N p E)
    (hp : ∀ i < N, ∀ j < i, 0 ≤ p i j ∧ p i j ≤ 1)
    (hcuts : ∀ i < N, ∀ j < i,
      2*((N:ℝ)+1-2) ≤ ((N:ℝ)+1+a)*(2-p i j)) :
    ∀ i < N, E i ≤ Real.exp (2*a+4) := by
  let n : ℝ := (N:ℝ)+1
  let c : ℝ := (2*a+4)/n
  have hn : 0 < n := by dsimp [n]; positivity
  have hc : 0 ≤ c := by dsimp [c]; positivity
  have hb : ∀ i < N, ∀ j < i, 0 ≤ p i j ∧ p i j ≤ c := by
    intro i hi j hj
    exact ⟨(hp i hi j hj).1, two_state_cut_bound hn ha (by linarith [(hp i hi j hj).2]) (hcuts i hi j hj)⟩
  intro i hi
  calc
    E i ≤ (1+c)^i := mean_geometric_bound hc hE hb i hi
    _ ≤ (Real.exp c)^i := pow_le_pow_left₀ (by linarith) (by simpa [add_comm] using Real.add_one_le_exp c) _
    _ = Real.exp (c*i) := by rw [← Real.exp_nat_mul]; ring_nf
    _ ≤ Real.exp (2*a+4) := by
      apply Real.exp_le_exp.mpr
      have hic : (i:ℝ) ≤ n := by
        dsimp [n]; exact_mod_cast Nat.le_succ_of_le (Nat.le_of_lt hi)
      calc
        c*i ≤ c*n := mul_le_mul_of_nonneg_left hic hc
        _ = 2*a+4 := by dsimp [c]; field_simp

/-- Recursively compute the finite absorption mean using the strictly lower
transient part of the stochastic matrix. -/
noncomputable def mean (p : ℕ → ℕ → ℝ) (i : ℕ) : ℝ :=
  1 + ∑ j : Fin i, p i j * mean p j
termination_by i
decreasing_by exact j.isLt

theorem mean_isMean (N : ℕ) (p : ℕ → ℕ → ℝ) : IsMean N p (mean p) := by
  intro i hi
  rw [mean]; exact congrArg (fun x : ℝ => 1+x) (Fin.sum_univ_eq_sum_range (fun j : ℕ => p i j * mean p j) i)

theorem mean_unique {N : ℕ} {p : ℕ → ℕ → ℝ} {E : ℕ → ℝ}
    (hE : IsMean N p E) : ∀ i < N, E i = mean p i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    rw [hE i hi, mean_isMean N p i hi]
    congr 1
    apply sum_congr rfl
    intro j hj
    rw [ih j (mem_range.mp hj) ((mem_range.mp hj).trans hi)]

/-- Actual two-state cut in full N+1 state kernel; absorbing state index N. -/
def cutMass (N : ℕ) (p : ℕ → ℕ → ℝ) (i j : ℕ) : ℝ :=
  (∑ v ∈ ((range (N+1)).erase i).filter (fun v => v ≠ j), p i v) +
  (∑ v ∈ ((range (N+1)).erase i).filter (fun v => v ≠ j), p j v)

theorem cutMass_eq {N i j : ℕ} {p : ℕ → ℕ → ℝ}
    (hi : i < N) (hj : j < i)
    (hrow : ∀ u < N, ∑ v ∈ range (N+1), p u v = 1)
    (hdown : ∀ u < N, ∀ v < N, u ≤ v → p u v = 0) :
    cutMass N p i j = 2-p i j := by
  have hjN := hj.trans hi
  have hiMem : i ∈ range (N+1) := mem_range.mpr (Nat.lt_succ_of_lt hi)
  have hjMem : j ∈ (range (N+1)).erase i :=
    mem_erase.mpr ⟨ne_of_lt hj, mem_range.mpr (Nat.lt_succ_of_lt hjN)⟩
  have hf : ((range (N+1)).erase i).filter (fun v => v ≠ j) =
      ((range (N+1)).erase i).erase j := by
    ext v
    simp [and_comm]
  have hsum (u : ℕ) (hu : u < N) :
      (∑ v ∈ ((range (N+1)).erase i).erase j, p u v) = 1-p u i-p u j := by
    have he1 := sum_erase_add _ (fun v => p u v) hiMem
    have he2 := sum_erase_add _ (fun v => p u v) hjMem
    rw [hrow u hu] at he1
    linarith
  unfold cutMass
  rw [hf, hsum i hi, hsum j hjN, hdown i hi i hi le_rfl,
    hdown j hjN i hi (le_of_lt hj), hdown j hjN j hjN le_rfl]
  ring

/-- Full matrix two-state cut assumption implies the actual computed
mean bound with the absorbing state at index N. -/
theorem kalai_full_kernel {N : ℕ} {p : ℕ → ℕ → ℝ} {a : ℝ}
    (ha : 0 ≤ a)
    (hprob : ∀ u < N, ∀ v < N+1, 0 ≤ p u v ∧ p u v ≤ 1)
    (hrow : ∀ u < N, ∑ v ∈ range (N+1), p u v = 1)
    (hdown : ∀ u < N, ∀ v < N, u ≤ v → p u v = 0)
    (hcuts : ∀ i < N, ∀ j < i,
      2*((N:ℝ)+1-2) ≤ ((N:ℝ)+1+a)*cutMass N p i j) :
    ∀ i < N, mean p i ≤ Real.exp (2*a+4) := by
  apply kalai_boundary ha (mean_isMean N p)
  · intro i hi j hj
    exact hprob i hi j (Nat.lt_succ_of_lt (hj.trans hi))
  · intro i hi j hj
    rw [← cutMass_eq hi hj hrow hdown]
    exact hcuts i hi j hj

/-- Probability of surviving k transitions in the strictly decreasing
transient kernel, as its standard finite path-sum recurrence. -/
noncomputable def survival (p : ℕ → ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, _ => 1
  | k+1, i => ∑ j ∈ range i, p i j * survival p k j

theorem survival_zero {p : ℕ → ℕ → ℝ} (k i : ℕ) (h : i < k) :
    survival p k i = 0 := by
  induction k generalizing i with
  | zero => omega
  | succ k ih =>
    simp only [survival]
    apply sum_eq_zero
    intro j hj
    rw [ih j (by have := mem_range.mp hj; omega), mul_zero]

/-- The exact finite tail sum equals the recursively computed mean. -/
theorem tail_sum_eq_mean (N : ℕ) (p : ℕ → ℕ → ℝ) :
    ∀ i < N, (∑ k ∈ range N, survival p k i) = mean p i := by
  cases N with
  | zero => intro i hi; omega
  | succ N =>
    apply mean_unique (N := N+1) (p := p)
    intro i hi
    change (∑ k ∈ range (N+1), survival p k i) = 1 + ∑ j ∈ range i, p i j * (∑ k ∈ range (N+1), survival p k j)
    rw [sum_range_succ']
    simp only [survival]
    rw [add_comm]
    congr 1
    rw [sum_comm]
    apply sum_congr rfl
    intro j hj
    rw [← mul_sum, sum_range_succ, survival_zero N j (by have := mem_range.mp hj; omega), add_zero]

/-- Ratio-form cut hypothesis matches the original AF problem. -/
theorem kalai_ratio_kernel {N : ℕ} {p : ℕ → ℕ → ℝ} {a : ℝ}
    (ha : 0 ≤ a)
    (hprob : ∀ u < N, ∀ v < N+1, 0 ≤ p u v ∧ p u v ≤ 1)
    (hrow : ∀ u < N, ∑ v ∈ range (N+1), p u v = 1)
    (hdown : ∀ u < N, ∀ v < N, u ≤ v → p u v = 0)
    (hκ : ∀ i < N, ∀ j < i,
      (2*((N:ℝ)+1-2))/(((N:ℝ)+1)*cutMass N p i j)
        ≤ 1+a/((N:ℝ)+1)) :
    ∀ i < N, (∑ k ∈ range N, survival p k i) ≤ Real.exp (2*a+4) := by
  have hcuts : ∀ i < N, ∀ j < i,
      2*((N:ℝ)+1-2) ≤ ((N:ℝ)+1+a)*cutMass N p i j := by
    intro i hi j hj
    have hpos : 0 < cutMass N p i j := by
      rw [cutMass_eq hi hj hrow hdown]
      linarith [(hprob i hi j (Nat.lt_succ_of_lt (hj.trans hi))).2]
    have hn : 0 < (N:ℝ)+1 := by positivity
    have h := (div_le_iff₀ (mul_pos hn hpos)).mp (hκ i hi j hj)
    calc
      _ ≤ (1+a/((N:ℝ)+1))*(((N:ℝ)+1)*cutMass N p i j) := h
      _ = _ := by field_simp; ring
  intro i hi
  rw [tail_sum_eq_mean N p i hi]
  exact kalai_full_kernel ha hprob hrow hdown hcuts i hi

#print axioms kalai_ratio_kernel
#print axioms tail_sum_eq_mean
#print axioms survival_zero
#print axioms kalai_full_kernel
#print axioms mean_unique
#print axioms cutMass_eq
#print axioms kalai_boundary
#print axioms mean_geometric_bound
end KalaiBoundary
