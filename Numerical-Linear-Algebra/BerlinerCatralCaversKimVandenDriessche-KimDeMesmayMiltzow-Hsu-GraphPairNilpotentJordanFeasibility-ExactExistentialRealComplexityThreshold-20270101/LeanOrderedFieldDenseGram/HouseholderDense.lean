import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
open Matrix
open scoped BigOperators
namespace JordanPair
open MvPolynomial
variable {L V : Type*} [Fintype L] [Fintype V] [DecidableEq L]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Infinite K]
noncomputable def hPoly (i : L) (x : L→K) : MvPolynomial L K :=
    C (x i)*(∑ j : L, X j^2) - C 2*X i*(∑ j : L, C (x j)*X j)
omit [DecidableEq L] [LinearOrder K] [IsStrictOrderedRing K] [Infinite K] in
theorem hPoly_eval (i : L) (x v : L→K) :
    eval v (hPoly i x) = x i*(v ⬝ᵥ v)-2*v i*(v ⬝ᵥ x) := by
  simp [hPoly,map_sum,dotProduct,pow_two,mul_comm]
omit [Infinite K] in
theorem hPoly_ne_zero (i : L) (x : L→K) (hx : x≠0) : hPoly i x ≠ 0 := by
  classical
  intro h
  by_cases hi : x i=0
  · obtain ⟨j,hj⟩ : ∃ j, x j≠0 := by
      by_contra! hh
      exact hx (funext hh)
    have hij : i≠j := fun he => hj (he ▸ hi)
    let v : L→K := Pi.single i 1 + Pi.single j 1
    have hv := hPoly_eval i x v
    rw [h,map_zero,hi,zero_mul,zero_sub] at hv
    have hvi : v i=1 := by simp [v,hij]
    have hvx : v ⬝ᵥ x = x j := by simp [v,add_dotProduct,hi]
    rw [hvi,hvx] at hv
    apply hj
    linarith
  · let v : L→K := Pi.single i 1
    have hv := hPoly_eval i x v
    rw [h,map_zero] at hv
    simp [v] at hv
    exact hi (by linarith)
noncomputable def householder (v : L→K) : Matrix L L K :=
  1-(2/(v ⬝ᵥ v)) • vecMulVec v v
omit [LinearOrder K] [IsStrictOrderedRing K] [Infinite K] in
theorem householder_symm (v : L→K) : (householder v)ᵀ=householder v := by
  simp [householder,transpose_sub,transpose_smul,transpose_vecMulVec]
omit [Infinite K] in
theorem householder_orthogonal (v : L→K) (hv : v≠0) :
    (householder v)ᵀ*householder v=1 := by
  rw [householder_symm]
  unfold householder
  have hd : v ⬝ᵥ v ≠ 0 := fun h => hv (dotProduct_self_eq_zero.mp h)
  have hr : vecMulVec v v * vecMulVec v v = (v ⬝ᵥ v) • vecMulVec v v := by
    rw [vecMulVec_mul_vecMulVec]
    ext i j; simp [vecMulVec_apply]; ring
  simp only [Matrix.sub_mul,Matrix.mul_sub,Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,Matrix.mul_one,hr,smul_smul]
  have hh : (2/(v ⬝ᵥ v))*(v ⬝ᵥ v)=2 := by field_simp
  rw [hh,smul_sub,smul_smul,mul_comm (2/(v ⬝ᵥ v)) 2,SemigroupAction.mul_smul,two_smul]
  abel
omit [Fintype V] [Infinite K] in
theorem householder_entry (X : Matrix L V K) (v : L→K) (hv : v≠0) (i : L) (j : V) :
    (v ⬝ᵥ v)*(householder v*X) i j = eval v (hPoly i (fun k => X k j)) := by
  rw [hPoly_eval,householder,Matrix.sub_mul,Matrix.one_mul,Matrix.smul_mul]
  have hd : v ⬝ᵥ v ≠ 0 := fun h => hv (dotProduct_self_eq_zero.mp h)
  simp only [Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul]
  rw [Matrix.mul_apply]
  simp only [vecMulVec_apply,mul_assoc,← Finset.mul_sum]
  field_simp
  simp only [dotProduct]
theorem dense_gram_factor [Nonempty L] (X : Matrix L V K) (hX : ∀ j, (fun i => X i j) ≠ 0) :
    ∃ U : Matrix L L K, Uᵀ*U=1 ∧ (U*X)ᵀ*(U*X)=Xᵀ*X ∧ ∀ i j, (U*X) i j ≠ 0 := by
  classical
  let Q : MvPolynomial L K := ∑ i : L, MvPolynomial.X i^2
  have hQ : Q≠0 := by
    intro h
    let i := Classical.choice (inferInstance : Nonempty L)
    have he := congrArg (eval (Pi.single i (1:K))) h
    simp [Q,map_sum,Pi.single_apply] at he
  let P : MvPolynomial L K := Q * ∏ ij : L×V, hPoly ij.1 (fun i => X i ij.2)
  have hP : P≠0 := mul_ne_zero hQ (Finset.prod_ne_zero_iff.mpr (fun ij _ => hPoly_ne_zero ij.1 _ (hX ij.2)))
  obtain ⟨v,hv⟩ : ∃ v : L→K, eval v P≠0 := by
    by_contra! h
    exact hP (MvPolynomial.funext (by intro v; simpa using h v))
  have hv0 : v≠0 := by
    intro he
    apply hv
    simp [P,Q,he,map_sum]
  have hU := householder_orthogonal v hv0
  refine ⟨householder v,hU,?_,?_⟩
  · rw [transpose_mul,Matrix.mul_assoc,← Matrix.mul_assoc (householder v)ᵀ (householder v) X,hU,Matrix.one_mul]
  · intro i j hzero
    have hh := householder_entry X v hv0 i j
    rw [hzero,mul_zero] at hh
    apply hv
    simp only [P,map_mul,MvPolynomial.eval_prod]
    rw [Finset.prod_eq_zero (Finset.mem_univ (i,j)) hh.symm,mul_zero]
end JordanPair

#print axioms JordanPair.hPoly
#print axioms JordanPair.hPoly_eval
#print axioms JordanPair.hPoly_ne_zero
#print axioms JordanPair.householder
#print axioms JordanPair.householder_symm
#print axioms JordanPair.householder_orthogonal
#print axioms JordanPair.householder_entry
#print axioms JordanPair.dense_gram_factor
#check JordanPair.dense_gram_factor
