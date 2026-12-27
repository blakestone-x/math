import Mathlib.Data.Real.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Finset.NatAntidiagonal
import Mathlib.Tactic
open Finset
namespace ZetaFiveJacobi
noncomputable section

def a (n : ℕ) : ℝ := 256*(n:ℝ)^5
def b (n : ℕ) : ℝ := 32*(2*(n:ℝ)+1)*(8*(n:ℝ)^4+16*(n:ℝ)^3+20*(n:ℝ)^2+12*(n:ℝ)+3)
def h (n : ℕ) : ℝ := ((n:ℝ)+1)⁻¹ ^ 2
def V (n : ℕ) : ℝ :=
  (128+896*(n:ℝ)+2656*(n:ℝ)^2+3392*(n:ℝ)^3+1664*(n:ℝ)^4+256*(n:ℝ)^5)/((n:ℝ)+2)^2

theorem h_pos (n : ℕ) : 0 < h n := by unfold h; positivity
theorem a_nonneg (n : ℕ) : 0 ≤ a n := by unfold a; positivity
theorem a_zero : a 0 = 0 := by norm_num [a]

theorem b_expanded (n : ℕ) :
    b n = 512*(n:ℝ)^5+1280*(n:ℝ)^4+1792*(n:ℝ)^3+1408*(n:ℝ)^2+576*(n:ℝ)+96 := by
  unfold b; ring

theorem diagonal_deficit (n : ℕ) :
    b n-a n-a (n+1) = -768*(n:ℝ)^3-1152*(n:ℝ)^2-704*(n:ℝ)-160 := by
  simp only [b,a,Nat.cast_add,Nat.cast_one]
  ring

theorem V_lower (n : ℕ) : 32 ≤ V n := by
  unfold V
  apply (le_div_iff₀ (by positivity)).mpr
  have x : 0 ≤ (n:ℝ) := by positivity
  nlinarith [sq_nonneg (n:ℝ), pow_nonneg x 3, pow_nonneg x 4, pow_nonneg x 5]


theorem V_cubic_lower (n : ℕ) : 32*((n:ℝ)+1)^3 ≤ V n := by
  unfold V
  apply (le_div_iff₀ (by positivity)).mpr
  have x : 0 ≤ (n:ℝ) := by positivity
  nlinarith [sq_nonneg (n:ℝ), pow_nonneg x 3, pow_nonneg x 4, pow_nonneg x 5]

theorem supersolution (n : ℕ) :
    b n - a n * h (n-1) / h n - a (n+1) * h (n+1) / h n = V n := by
  cases n with
  | zero => norm_num [a,b,h,V]
  | succ n =>
    simp only [a,b,h,V,Nat.succ_sub_one,Nat.cast_succ]
    have h1 : (n:ℝ)+1 ≠ 0 := by positivity
    have h2 : (n:ℝ)+1+1 ≠ 0 := by positivity
    have h3 : (n:ℝ)+1+2 ≠ 0 := by positivity
    have h4 : (n:ℝ)+1+1+1 ≠ 0 := by positivity
    field_simp
    ring

def edgeEnergy (u : ℕ → ℝ) (n : ℕ) :=
  a (n+1)*h n*h (n+1)*(u (n+1)/h (n+1)-u n/h n)^2

theorem edge_expand (u : ℕ → ℝ) (n : ℕ) :
    edgeEnergy u n =
      a (n+1)*h n/h (n+1)*(u (n+1))^2 +
      a (n+1)*h (n+1)/h n*(u n)^2 -
      2*a (n+1)*u n*u (n+1) := by
  unfold edgeEnergy
  field_simp [(h_pos n).ne', (h_pos (n+1)).ne']
  ring

theorem edge_nonneg (u : ℕ → ℝ) (n : ℕ) : 0 ≤ edgeEnergy u n := by
  unfold edgeEnergy
  exact mul_nonneg (mul_nonneg (mul_nonneg (a_nonneg _) (h_pos _).le) (h_pos _).le) (sq_nonneg _)

def expr (u : ℕ → ℝ) (n : ℕ) : ℝ := -a n*u (n-1)+b n*u n-a (n+1)*u (n+1)
def quadratic (N : ℕ) (u : ℕ → ℝ) : ℝ := ∑ n ∈ range (N+1), u n*expr u n

theorem shift_sum (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    (∑ n ∈ range (N+1), a (n+1)*h n/h (n+1)*(u (n+1))^2) =
    ∑ n ∈ range (N+1), a n*h (n-1)/h n*(u n)^2 := by
  rw [Finset.sum_range_succ, hu]
  rw [Finset.sum_range_succ' (fun n => a n*h (n-1)/h n*(u n)^2)]
  simp [a_zero]

theorem shift_cross (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    (∑ n ∈ range (N+1), a n*u (n-1)*u n) =
    ∑ n ∈ range (N+1), a (n+1)*u n*u (n+1) := by
  rw [Finset.sum_range_succ', Finset.sum_range_succ (f := fun n => a (n+1)*u n*u (n+1))]
  simp [a_zero, hu]

theorem quadratic_eq (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    quadratic N u =
      (∑ n ∈ range (N+1), b n*(u n)^2) -
      2*(∑ n ∈ range (N+1), a (n+1)*u n*u (n+1)) := by
  unfold quadratic expr
  have hs : (∑ n ∈ range (N+1), u n*(-a n*u (n-1)+b n*u n-a (n+1)*u (n+1))) =
      (∑ n ∈ range (N+1), (b n*(u n)^2 - a n*u (n-1)*u n - a (n+1)*u n*u (n+1))) := by
    apply Finset.sum_congr rfl
    intro n _
    ring
  rw [hs, Finset.sum_sub_distrib, Finset.sum_sub_distrib, shift_cross N u hu]
  ring

theorem ground_state (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    quadratic N u = (∑ n ∈ range (N+1), edgeEnergy u n) +
      ∑ n ∈ range (N+1), V n*(u n)^2 := by
  rw [quadratic_eq N u hu]
  simp_rw [edge_expand]
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, shift_sum N u hu]
  simp_rw [show ∀ n, 2*a (n+1)*u n*u (n+1) = 2*(a (n+1)*u n*u (n+1)) by intro n; ring]
  rw [← Finset.mul_sum]
  have hsum : (∑ n ∈ range (N+1), a n*h (n-1)/h n*(u n)^2) +
      (∑ n ∈ range (N+1), a (n+1)*h (n+1)/h n*(u n)^2) +
      (∑ n ∈ range (N+1), V n*(u n)^2) =
      ∑ n ∈ range (N+1), b n*(u n)^2 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro n _
    rw [← supersolution]
    ring
  linarith

theorem finite_positive (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    32*(∑ n ∈ range (N+1), (u n)^2) ≤ quadratic N u := by
  rw [ground_state N u hu, Finset.mul_sum]
  have h1 : 0 ≤ ∑ n ∈ range (N+1), edgeEnergy u n := Finset.sum_nonneg fun n _ => edge_nonneg u n
  have h2 : (∑ n ∈ range (N+1), 32*(u n)^2) ≤ ∑ n ∈ range (N+1), V n*(u n)^2 :=
    Finset.sum_le_sum fun n _ => mul_le_mul_of_nonneg_right (V_lower n) (sq_nonneg _)
  linarith


theorem finite_weighted_lower (N : ℕ) (u : ℕ → ℝ) (hu : u (N+1) = 0) :
    (∑ n ∈ range (N+1), 32*((n:ℝ)+1)^3*(u n)^2) ≤ quadratic N u := by
  rw [ground_state N u hu]
  have h1 : 0 ≤ ∑ n ∈ range (N+1), edgeEnergy u n := Finset.sum_nonneg fun n _ => edge_nonneg u n
  have h2 : (∑ n ∈ range (N+1), 32*((n:ℝ)+1)^3*(u n)^2) ≤
      ∑ n ∈ range (N+1), V n*(u n)^2 :=
    Finset.sum_le_sum fun n _ => mul_le_mul_of_nonneg_right (V_cubic_lower n) (sq_nonneg _)
  linarith

/-- Actual complex finite-section expression; the boundary coordinate N+1
is zero. Positivity is obtained by separating its real and imaginary parts. -/
def exprC (u : ℕ → ℂ) (n : ℕ) : ℂ :=
  -(a n:ℂ)*u (n-1)+(b n:ℂ)*u n-(a (n+1):ℂ)*u (n+1)

def quadraticC (N : ℕ) (u : ℕ → ℂ) : ℝ :=
  ∑ n ∈ range (N+1), ((star (u n))*exprC u n).re

theorem complex_split (N : ℕ) (u : ℕ → ℂ) :
    quadraticC N u = quadratic N (fun n => (u n).re) + quadratic N (fun n => (u n).im) := by
  unfold quadraticC quadratic
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro n _
  simp [exprC, expr, Complex.mul_re, Complex.mul_im]

theorem finite_complex_positive (N : ℕ) (u : ℕ → ℂ) (hu : u (N+1) = 0) :
    (∑ n ∈ range (N+1), 32*Complex.normSq (u n)) ≤ quadraticC N u := by
  rw [complex_split]
  have hr := finite_positive N (fun n => (u n).re) (by simp [hu])
  have hi := finite_positive N (fun n => (u n).im) (by simp [hu])
  simp_rw [Complex.normSq_apply, ← sq, mul_add]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  linarith


def extend {N : ℕ} (u : Fin (N+1) → ℂ) (n : ℕ) : ℂ :=
  if hn : n < N+1 then u ⟨n,hn⟩ else 0

theorem extend_fin {N : ℕ} (u : Fin (N+1) → ℂ) (i : Fin (N+1)) :
    extend u i = u i := by simp [extend, i.isLt]

theorem extend_boundary {N : ℕ} (u : Fin (N+1) → ℂ) : extend u (N+1) = 0 := by
  simp [extend]

def principalApply {N : ℕ} (u : Fin (N+1) → ℂ) (i : Fin (N+1)) : ℂ :=
  exprC (extend u) i

theorem principal_positive (N : ℕ) (u : Fin (N+1) → ℂ) :
    (∑ i, 32*Complex.normSq (u i)) ≤ ∑ i, ((star (u i))*principalApply u i).re := by
  have hh := finite_complex_positive N (extend u) (extend_boundary u)
  unfold quadraticC at hh
  rw [← Fin.sum_univ_eq_sum_range, ← Fin.sum_univ_eq_sum_range] at hh
  simpa only [extend_fin, principalApply] using hh

end
end ZetaFiveJacobi
#print axioms ZetaFiveJacobi.a
#print axioms ZetaFiveJacobi.b
#print axioms ZetaFiveJacobi.h
#print axioms ZetaFiveJacobi.V
#print axioms ZetaFiveJacobi.h_pos
#print axioms ZetaFiveJacobi.a_nonneg
#print axioms ZetaFiveJacobi.a_zero
#print axioms ZetaFiveJacobi.b_expanded
#print axioms ZetaFiveJacobi.diagonal_deficit
#print axioms ZetaFiveJacobi.V_lower
#print axioms ZetaFiveJacobi.V_cubic_lower
#print axioms ZetaFiveJacobi.supersolution
#print axioms ZetaFiveJacobi.edgeEnergy
#print axioms ZetaFiveJacobi.edge_expand
#print axioms ZetaFiveJacobi.edge_nonneg
#print axioms ZetaFiveJacobi.expr
#print axioms ZetaFiveJacobi.quadratic
#print axioms ZetaFiveJacobi.shift_sum
#print axioms ZetaFiveJacobi.shift_cross
#print axioms ZetaFiveJacobi.quadratic_eq
#print axioms ZetaFiveJacobi.ground_state
#print axioms ZetaFiveJacobi.finite_positive
#print axioms ZetaFiveJacobi.finite_weighted_lower
#print axioms ZetaFiveJacobi.exprC
#print axioms ZetaFiveJacobi.quadraticC
#print axioms ZetaFiveJacobi.complex_split
#print axioms ZetaFiveJacobi.finite_complex_positive
#print axioms ZetaFiveJacobi.extend
#print axioms ZetaFiveJacobi.extend_fin
#print axioms ZetaFiveJacobi.extend_boundary
#print axioms ZetaFiveJacobi.principalApply
#print axioms ZetaFiveJacobi.principal_positive
