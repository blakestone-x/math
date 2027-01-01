import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Algebra.Star.BigOperators
open scoped Kronecker
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
variable {ι κ : Type*} [Fintype ι] [Fintype κ]
def partialTrace (M : Matrix (ι×κ) (ι×κ) ℂ) : Matrix ι ι ℂ :=
    fun i j => ∑ b, M (i,b) (j,b)
def liftLeft [DecidableEq κ] (H : Matrix ι ι ℂ) : Matrix (ι×κ) (ι×κ) ℂ :=
    H ⊗ₖ (1 : Matrix κ κ ℂ)
theorem trace_partialTrace (M : Matrix (ι×κ) (ι×κ) ℂ) :
    (partialTrace M).trace=M.trace := by
  simp [partialTrace,Matrix.trace, Fintype.sum_prod_type]
theorem trace_liftLeft_mul [DecidableEq κ] (H : Matrix ι ι ℂ) (M : Matrix (ι×κ) (ι×κ) ℂ) :
    (liftLeft H*M).trace=(H*partialTrace M).trace := by
  classical
  simp only [Matrix.trace,Matrix.diag,Matrix.mul_apply,liftLeft,Matrix.kronecker_apply,Fintype.sum_prod_type,Matrix.one_apply]
  simp only [mul_ite,mul_one,mul_zero,ite_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true,partialTrace,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_comm]
omit [Fintype ι] in
theorem partialTrace_hermitian (M : Matrix (ι×κ) (ι×κ) ℂ) (h : M.IsHermitian) :
    (partialTrace M).IsHermitian := by
  ext i j
  simp only [Matrix.conjTranspose_apply,partialTrace,star_sum]
  apply Finset.sum_congr rfl
  intro b hb
  exact congr_fun (congr_fun h (i,b)) (j,b)
theorem hermitian_trace_real (H : Matrix ι ι ℂ) (h : H.IsHermitian) :
    star H.trace=H.trace := by
  rw [←Matrix.trace_conjTranspose,h]
theorem hermitian_trace_square (H : Matrix ι ι ℂ) (h : H.IsHermitian) :
    (H*H).trace.re = ∑ i, ∑ j, Complex.normSq (H i j) := by
  simp only [Matrix.trace,Matrix.diag,Matrix.mul_apply,Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  have hj' := congr_fun (congr_fun h j) i
  change star (H i j)=H j i at hj'
  rw [←hj']
  change (H i j * (starRingEnd ℂ) (H i j)).re = _
  rw [Complex.mul_conj]
  simp
theorem trace_pairing_scalar [DecidableEq ι] [Nonempty ι]
    (M : Matrix ι ι ℂ) (hM : M.IsHermitian)
    (hzero : ∀ H : Matrix ι ι ℂ,H.IsHermitian → H.trace=0 → (H*M).trace.re=0) :
    M= (M.trace/(Fintype.card ι:ℂ)) • (1 : Matrix ι ι ℂ) := by
  let c := M.trace/(Fintype.card ι:ℂ)
  let H := M-c • (1 : Matrix ι ι ℂ)
  have hc : star c=c := by
    dsimp [c]
    simp
    exact hermitian_trace_real M hM
  have hH : H.IsHermitian := by
    change (M-c • (1 : Matrix ι ι ℂ))ᴴ=M-c • 1
    simp [hM.eq,hc]
  have hcard : (Fintype.card ι:ℂ)≠0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card ι≠0)
  have ht : H.trace=0 := by
    dsimp [H,c]
    rw [Matrix.trace_sub,Matrix.trace_smul,Matrix.trace_one,smul_eq_mul,div_mul_cancel₀ _ hcard,sub_self]
  have hHM := hzero H hH ht
  have he : H*H=H*M-c • H := by
    conv_lhs => rw [show H=M-c • (1 : Matrix ι ι ℂ) from rfl]
    rw [Matrix.mul_sub,Matrix.mul_smul,Matrix.mul_one]
  have hz : (H*H).trace.re=0 := by
    rw [he,Matrix.trace_sub,Matrix.trace_smul,smul_eq_mul,ht,mul_zero,sub_zero,hHM]
  rw [hermitian_trace_square H hH] at hz
  have hH0 : H=0 := by
    ext i j
    have hle : Complex.normSq (H i j) ≤ ∑ a, ∑ b, Complex.normSq (H a b) := by
      calc
        _ ≤ ∑ b, Complex.normSq (H i b) := Finset.single_le_sum (fun b _ => Complex.normSq_nonneg _) (Finset.mem_univ j)
        _ ≤ _ := Finset.single_le_sum (fun a _ => Finset.sum_nonneg (fun b _ => Complex.normSq_nonneg _)) (Finset.mem_univ i)
    rw [hz] at hle
    exact (Complex.normSq_eq_zero.mp (le_antisymm hle (Complex.normSq_nonneg _)))
  exact sub_eq_zero.mp hH0
end
end OwnChoi

#print axioms OwnChoi.partialTrace
#print axioms OwnChoi.liftLeft
#print axioms OwnChoi.trace_partialTrace
#print axioms OwnChoi.trace_liftLeft_mul
#print axioms OwnChoi.partialTrace_hermitian
#print axioms OwnChoi.hermitian_trace_real
#print axioms OwnChoi.hermitian_trace_square
#print axioms OwnChoi.trace_pairing_scalar
