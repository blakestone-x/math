import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
open scoped BigOperators Matrix
open Matrix
namespace Oblique

variable {ι κ : Type*} [Fintype ι]
def normSq (x : ι→ℝ) := ∑ i,x i^2
def quad (A : Matrix ι ι ℝ) (x : ι→ℝ) := x ⬝ᵥ (A *ᵥ x)
def lowerBlock [LinearOrder κ] (block : ι→κ) (H : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  fun i j => if block j<block i then H i j else 0
def blockDiag [DecidableEq κ] (block : ι→κ) (H : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  fun i j => if block i=block j then H i j else 0
def gsMatrix [LinearOrder κ] (block : ι→κ) (H D : Matrix ι ι ℝ) :=
  D+lowerBlock block H
def compress (P B : Matrix ι ι ℝ) := P*B*P

theorem adjoint_dot [Fintype κ] (A : Matrix ι κ ℝ) (x : ι→ℝ) (y : κ→ℝ) :
    x ⬝ᵥ (A *ᵥ y) = (Aᵀ *ᵥ x) ⬝ᵥ y := by
  rw [dotProduct_mulVec,←vecMul_transpose,transpose_transpose]
theorem normSq_dot (x : ι→ℝ) : normSq x=x⬝ᵥx := by
  unfold normSq dotProduct
  apply Finset.sum_congr rfl; intro i _; ring
theorem normSq_nonneg (x : ι→ℝ) : 0 ≤ normSq x := by unfold normSq; positivity
theorem normSq_eq_zero (x : ι→ℝ) : normSq x=0 ↔ x=0 := by
  constructor
  · intro h
    funext i
    have hi : x i^2 ≤ normSq x := Finset.single_le_sum (fun j _ => sq_nonneg _) (Finset.mem_univ i)
    have H := sq_nonneg (x i)
    rw [h] at hi
    have H' : x i=0 := by nlinarith
    exact H'
  · rintro rfl; simp [normSq]
theorem quad_transpose (A : Matrix ι ι ℝ) (x : ι→ℝ) :
    quad Aᵀ x=quad A x := by
  unfold quad
  rw [adjoint_dot,transpose_transpose,dotProduct_comm]
theorem quad_add (A B : Matrix ι ι ℝ) (x : ι→ℝ) :
    quad (A+B) x=quad A x+quad B x := by
  simp [quad,add_mulVec,dotProduct_add]
theorem quad_sub (A B : Matrix ι ι ℝ) (x : ι→ℝ) :
    quad (A-B) x=quad A x-quad B x := by
  simp [quad,sub_mulVec,dotProduct_sub]
theorem quad_smul (a : ℝ) (A : Matrix ι ι ℝ) (x : ι→ℝ) :
    quad (a • A) x=a*quad A x := by
  simp [quad,smul_mulVec,dotProduct_smul]
theorem diag_quad [DecidableEq ι] (d x : ι→ℝ) :
    quad (Matrix.diagonal d) x=∑ i,d i*x i^2 := by
  have h (i : ι) : (diagonal d *ᵥ x) i=d i*x i := by simp [mulVec,dotProduct,diagonal_apply]
  unfold quad dotProduct
  apply Finset.sum_congr rfl
  intro i _
  rw [h]; ring

omit [Fintype ι] in
theorem gs_symmetry [LinearOrder κ] (block : ι→κ) (H D : Matrix ι ι ℝ)
    (hH : Hᵀ=H) (hD : Dᵀ=D) :
    gsMatrix block H D+(gsMatrix block H D)ᵀ =
      H+(2:ℝ) • D-blockDiag block H := by
  ext i j
  have hsH : H j i=H i j := congrArg (fun M : Matrix ι ι ℝ => M i j) hH
  have hsD : D j i=D i j := congrArg (fun M : Matrix ι ι ℝ => M i j) hD
  simp only [gsMatrix,lowerBlock,blockDiag,Matrix.add_apply,Matrix.sub_apply,Matrix.smul_apply,transpose_apply,hsH,hsD,smul_eq_mul]
  rcases lt_trichotomy (block j) (block i) with h|h|h
  · simp [h,not_lt_of_gt h,ne_of_gt h]; ring
  · simp [h]; ring
  · simp [h,not_lt_of_gt h,ne_of_lt h]; ring

theorem compressed_quad (P B : Matrix ι ι ℝ) (hP : Pᵀ=P)
    (x : ι→ℝ) (hx : P*ᵥx=x) :
    quad (compress P B) x=quad B x := by
  unfold compress quad
  rw [←mulVec_mulVec,hx,←mulVec_mulVec,adjoint_dot,hP,hx]

theorem compressed_gs_identity [LinearOrder κ] (block : ι→κ)
    (H D P : Matrix ι ι ℝ) (hH : Hᵀ=H) (hD : Dᵀ=D) (hP : Pᵀ=P)
    (x : ι→ℝ) (hx : P*ᵥx=x) (hker : H*ᵥx=0) :
    2*quad (compress P (gsMatrix block H D)) x =
      quad ((2:ℝ) • D-blockDiag block H) x := by
  rw [compressed_quad P _ hP x hx]
  have h := congrArg (fun A : Matrix ι ι ℝ => quad A x) (gs_symmetry block H D hH hD)
  change quad (gsMatrix block H D + (gsMatrix block H D)ᵀ) x = quad (H+(2:ℝ) • D-blockDiag block H) x at h
  rw [quad_add,quad_transpose,quad_sub,quad_add] at h
  have h0 : quad H x=0 := by simp [quad,hker]
  rw [h0,zero_add] at h
  rw [quad_sub]
  linarith

-- Exact tensor scaling diagonal-block specialization.
theorem scaling_compressed_identity [LinearOrder κ] (block : ι→κ)
    (H D P : Matrix ι ι ℝ) (hH : Hᵀ=H) (hD : Dᵀ=D) (hP : Pᵀ=P)
    (hDiag : blockDiag block H=D) (x : ι→ℝ) (hx : P*ᵥx=x) (hker : H*ᵥx=0) :
    2*quad (compress P (gsMatrix block H D)) x=quad D x := by
  rw [compressed_gs_identity block H D P hH hD hP x hx hker,hDiag,quad_sub,quad_smul]
  ring

theorem scaling_coercive [LinearOrder κ] [DecidableEq ι] (block : ι→κ)
    (H P : Matrix ι ι ℝ) (d : ι→ℝ) (hH : Hᵀ=H) (hP : Pᵀ=P)
    (hDiag : blockDiag block H=diagonal d)
    (x : ι→ℝ) (hx : P*ᵥx=x) (hker : H*ᵥx=0)
    {μ : ℝ} (_hμ : 0<μ) (hd : ∀i,μ ≤ d i) :
    μ/2*normSq x ≤ quad (compress P (gsMatrix block H (diagonal d))) x := by
  have h := scaling_compressed_identity block H (diagonal d) P hH (by simp) hP hDiag x hx hker
  rw [diag_quad] at h
  have hs : μ*normSq x ≤ ∑ i,d i*x i^2 := by
    rw [normSq,Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hd i) (sq_nonneg _)
  linarith

-- Logistic specialization: any lower bound on the block-safety remainder transfers directly.
theorem logistic_coercive [LinearOrder κ] (block : ι→κ)
    (H D P : Matrix ι ι ℝ) (hH : Hᵀ=H) (hD : Dᵀ=D) (hP : Pᵀ=P)
    (x : ι→ℝ) (hx : P*ᵥx=x) (hker : H*ᵥx=0)
    {μ : ℝ} (_hμ : 0<μ) (hsafe : μ*normSq x ≤ quad ((2:ℝ) • D-blockDiag block H) x) :
    μ/2*normSq x ≤ quad (compress P (gsMatrix block H D)) x := by
  have h := compressed_gs_identity block H D P hH hD hP x hx hker
  linarith

end Oblique

#print axioms Oblique.adjoint_dot
#print axioms Oblique.normSq_dot
#print axioms Oblique.normSq_nonneg
#print axioms Oblique.normSq_eq_zero
#print axioms Oblique.quad_transpose
#print axioms Oblique.quad_add
#print axioms Oblique.quad_sub
#print axioms Oblique.quad_smul
#print axioms Oblique.diag_quad
#print axioms Oblique.gs_symmetry
#print axioms Oblique.compressed_quad
#print axioms Oblique.compressed_gs_identity
#print axioms Oblique.scaling_compressed_identity
#print axioms Oblique.scaling_coercive
#print axioms Oblique.logistic_coercive
