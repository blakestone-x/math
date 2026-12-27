import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Fin

/-!
The dual of the real three-dimensional cube in four evaluations.
Rows are the values on one vertex from each opposite pair, oriented
so that the four vertices sum to zero. Cap is the free norm sublevel
test, allowing nonnegative weights by positive homogeneity.
-/
noncomputable section
namespace CubeFBL
abbrev Row := {x : Fin 4 → ℝ // ∑ i, x i = 0}
def a (k : Fin 4) (u : Row) := |u.val k|
def tests (k : Fin 4) (u : Row) : ℝ := ((∑ i, a i u) - 2*a k u) / 3
def average (u : Row) : ℝ := (∑ i, a i u) / 4

def dilate (r : ℝ) (u : Row) : Row :=
  ⟨fun k => r * u.val k, by rw [← Finset.mul_sum, u.property, mul_zero]⟩

def Regular (g : Row → ℝ) : Prop :=
  Continuous g ∧ ∀ (r : ℝ), 0 ≤ r → ∀ u : Row, g (dilate r u) = r * g u

def Cap (g : Row → ℝ) (r : ℝ) : Prop :=
  ∀ (n : ℕ) (w : Fin n → ℝ) (U : Fin n → Row), (∀ i, 0 ≤ w i) →
    ∀ b : ℝ, (∀ k, ∑ i, w i * a k (U i) ≤ b) → ∑ i, w i * |g (U i)| ≤ r*b

def Exact (g : Row → ℝ) (r : ℝ) : Prop :=
  Cap g r ∧ ∀ s : ℝ, Cap g s → r ≤ s

def Octahedral : Prop :=
  ∀ (m : ℕ) (f : Fin m → Row → ℝ), (∀ i, Regular (f i) ∧ Exact (f i) 1) →
    ∀ ε : ℝ, 0 < ε → ∃ g : Row → ℝ, Regular g ∧ Exact g 1 ∧
      ∀ i, ¬ Cap (f i + g) (2 - ε)

theorem a_nonneg (k : Fin 4) (u : Row) : 0 ≤ a k u := abs_nonneg _

theorem test_nonneg (k : Fin 4) (u : Row) : 0 ≤ tests k u := by
  let s := Finset.univ.erase k
  have h : ∑ i ∈ s, u.val i = -(u.val k) := by
    have q := Finset.sum_erase_add _ u.val (Finset.mem_univ k)
    rw [u.property] at q
    exact eq_neg_of_add_eq_zero_left q
  have t := Finset.abs_sum_le_sum_abs u.val s
  rw [h, abs_neg] at t
  have hsum := Finset.sum_erase_add _ (fun i => a i u) (Finset.mem_univ k)
  change a k u ≤ ∑ i ∈ s, a i u at t
  unfold tests
  unfold s at t
  linarith

theorem regular_a (k : Fin 4) : Regular (a k) := by
  constructor
  · exact ((continuous_apply k).comp continuous_subtypeVal).abs
  · intro r hr u
    exact (abs_mul r (u.val k)).trans (by rw [abs_of_nonneg hr]; rfl)

theorem regular_tests (k : Fin 4) : Regular (tests k) := by
  constructor
  · exact ((continuous_finsetSum _ (fun i _ => (regular_a i).1)).sub
      (continuous_const.mul (regular_a k).1)).div_const _
  · intro r hr u
    unfold tests
    simp only [fun i => (regular_a i).2 r hr u, ← Finset.mul_sum]
    ring

theorem regular_average : Regular average := by
  constructor
  · exact (continuous_finsetSum _ (fun i _ => (regular_a i).1)).div_const _
  · intro r hr u
    unfold average
    simp only [fun i => (regular_a i).2 r hr u, ← Finset.mul_sum]
    ring

theorem cap_of_bound {g : Row → ℝ} (c : Fin 4 → ℝ)
    (hc : ∀ k, 0 ≤ c k)
    (h : ∀ u, |g u| ≤ ∑ k, c k * a k u) : Cap g (∑ k, c k) := by
  intro n w U hw b hb
  calc
    _ ≤ ∑ i, w i * ∑ k, c k * a k (U i) :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (h _) (hw i)
    _ = ∑ k, c k * ∑ i, w i * a k (U i) := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ ≤ ∑ k, c k * b :=
      Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hb _) (hc k)
    _ = _ := (Finset.sum_mul ..).symm

theorem test_cap (k : Fin 4) : Cap (tests k) 1 := by
  let c : Fin 4 → ℝ := fun i => 1/3 - if i = k then 1/3 else 0
  have he : ∑ i, c i = 1 := by
    simp [c, Finset.sum_sub_distrib]
    norm_num
  rw [← he]
  apply cap_of_bound
  · intro i
    unfold c
    split <;> norm_num
  · intro u
    rw [abs_of_nonneg (test_nonneg k u)]
    simp only [c, sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul,
      ← Finset.mul_sum, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    unfold tests
    linarith [a_nonneg k u]

theorem average_cap : Cap average 1 := by
  let c : Fin 4 → ℝ := fun _ => 1/4
  have he : ∑ i, c i = 1 := by norm_num [c]
  rw [← he]
  apply cap_of_bound _ (fun _ => by norm_num [c])
  intro u
  have h : 0 ≤ average u := div_nonneg (Finset.sum_nonneg fun i _ => a_nonneg i u) (by norm_num)
  rw [abs_of_nonneg h]
  simp only [c, ← Finset.mul_sum, average]
  exact le_of_eq (by ring)

end CubeFBL

#print axioms CubeFBL.a_nonneg
#print axioms CubeFBL.test_nonneg
#print axioms CubeFBL.regular_a
#print axioms CubeFBL.regular_tests
#print axioms CubeFBL.regular_average
#print axioms CubeFBL.cap_of_bound
#print axioms CubeFBL.test_cap
#print axioms CubeFBL.average_cap
