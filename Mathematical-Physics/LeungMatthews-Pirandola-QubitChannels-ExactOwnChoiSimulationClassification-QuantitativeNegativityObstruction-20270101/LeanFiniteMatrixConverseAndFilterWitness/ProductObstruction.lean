import Bell
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
def pairMat (v : QPair → ℂ) : Matrix Qubit Qubit ℂ := fun i j => v (i,j)
def pairVec (M : Matrix Qubit Qubit ℂ) : QPair → ℂ := fun p => M p.1 p.2
def productVec (u v : Qubit → ℂ) : QPair → ℂ := fun p => u p.1*v p.2
theorem det_two_combination (A B : Matrix Qubit Qubit ℂ) (t : ℂ) :
    (A+t • B).det = B.det*t^2+
      (A 0 0*B 1 1+B 0 0*A 1 1-A 0 1*B 1 0-B 0 1*A 1 0)*t+A.det := by
  simp [Matrix.det_fin_two,Matrix.add_apply,Matrix.smul_apply,smul_eq_mul]
  ring
theorem independent_pair_has_singular_combination (A B : Matrix Qubit Qubit ℂ)
    (hInd : ∀ a b : ℂ,a • A+b • B=0 → a=0 ∧ b=0) :
    ∃ a b : ℂ,(a • A+b • B).det=0 ∧ a • A+b • B≠0 := by
  by_cases hb : B.det=0
  · refine ⟨0,1,by simpa using hb,?_⟩
    intro h
    have hh := hInd 0 1 h
    norm_num at hh
  · let c := A 0 0*B 1 1+B 0 0*A 1 1-A 0 1*B 1 0-B 0 1*A 1 0
    obtain ⟨z,hz⟩:=IsAlgClosed.exists_pow_nat_eq (discrim B.det c A.det) (n:=2) (by norm_num)
    obtain ⟨t,ht⟩:=exists_quadratic_eq_zero hb ⟨z,by simpa [pow_two] using hz.symm⟩
    refine ⟨1,t,?_,?_⟩
    · rw [one_smul,det_two_combination]
      simpa [pow_two,c] using ht
    · intro h
      have hh := hInd 1 t h
      norm_num at hh
theorem singular_two_by_two_rank_one (M : Matrix Qubit Qubit ℂ) (hd : M.det=0) (hn : M≠0) :
    ∃ u v : Qubit→ℂ,∀ i j,M i j=u i*v j := by
  obtain ⟨i,j,hij⟩ : ∃ i j,M i j≠0 := by
    by_contra! he
    apply hn
    ext i j
    exact he i j
  let u := fun a => M a j
  let v := fun b => M i b/M i j
  have hminor : ∀ a b,M a b*M i j=M a j*M i b := by
    intro a b
    have h := hd
    rw [Matrix.det_fin_two] at h
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      first | rfl | exact mul_comm _ _ | (change M 1 1*M 0 0=M 1 0*M 0 1; linear_combination h) | (change M 1 0*M 0 1=M 1 1*M 0 0; linear_combination -h) | (change M 0 1*M 1 0=M 0 0*M 1 1; linear_combination -h) | (change M 0 0*M 1 1=M 0 1*M 1 0; linear_combination h)
  refine ⟨u,v,?_⟩
  intro a b
  dsimp [u,v]
  rw [←mul_div_assoc,←hminor, mul_div_cancel_right₀ _ hij]
theorem pair_vector_independence_lifts (u v : QPair → ℂ)
    (hInd : ∀ a b : ℂ,a • u+b • v=0 → a=0 ∧ b=0) :
    ∀ a b : ℂ,a • pairMat u+b • pairMat v=0 → a=0 ∧ b=0 := by
  intro a b h
  apply hInd a b
  funext p
  exact congr_fun (congr_fun h p.1) p.2
theorem independent_pair_contains_product (u v : QPair → ℂ)
    (hInd : ∀ a b : ℂ,a • u+b • v=0 → a=0 ∧ b=0) :
    ∃ a b : ℂ,∃ x y : Qubit→ℂ,a • u+b • v = productVec x y ∧ productVec x y≠0 := by
  obtain ⟨a,b,hd,hn⟩:=independent_pair_has_singular_combination (pairMat u) (pairMat v) (pair_vector_independence_lifts u v hInd)
  obtain ⟨x,y,hxy⟩:=singular_two_by_two_rank_one _ hd hn
  refine ⟨a,b,x,y,?_ ,?_⟩
  · funext p; exact hxy p.1 p.2
  · intro h
    apply hn
    ext i j
    exact (hxy i j).trans (congr_fun h (i,j))
theorem product_partialTranspose_expectation (J : Matrix QPair QPair ℂ) (x y : Qubit → ℂ) :
    star (productVec x y) ⬝ᵥ ((partialTranspose J).mulVec (productVec x y)) =
    star (productVec x (star y)) ⬝ᵥ (J.mulVec (productVec x (star y))) := by
  simp only [dotProduct,Matrix.mulVec,Fintype.sum_prod_type,Fin.sum_univ_two,productVec,partialTranspose,Pi.star_apply,StarMul.star_mul,star_star]
  ring
open scoped ComplexOrder in
theorem block_positive_no_two_dim_negative (J : Matrix QPair QPair ℂ) (hJ : J.PosSemidef)
    (u v : QPair → ℂ)
    (hInd : ∀ a b : ℂ,a • u+b • v=0 → a=0 ∧ b=0)
    (hNeg : ∀ a b : ℂ,a • u+b • v≠0 →
      (star (a • u+b • v) ⬝ᵥ ((partialTranspose J).mulVec (a • u+b • v))).re<0) : False := by
  obtain ⟨a,b,x,y,he,hn⟩ := independent_pair_contains_product u v hInd
  have h := hNeg a b (he.symm ▸ hn)
  rw [he,product_partialTranspose_expectation] at h
  exact (not_lt_of_ge (RCLike.nonneg_iff.mp (hJ.dotProduct_mulVec_nonneg (productVec x (star y)))).1) h
end
end OwnChoi

#print axioms OwnChoi.pairMat
#print axioms OwnChoi.pairVec
#print axioms OwnChoi.productVec
#print axioms OwnChoi.det_two_combination
#print axioms OwnChoi.independent_pair_has_singular_combination
#print axioms OwnChoi.singular_two_by_two_rank_one
#print axioms OwnChoi.pair_vector_independence_lifts
#print axioms OwnChoi.independent_pair_contains_product
#print axioms OwnChoi.product_partialTranspose_expectation
#print axioms OwnChoi.block_positive_no_two_dim_negative
