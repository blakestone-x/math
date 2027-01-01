import JordanPattern
open Matrix
open scoped BigOperators

namespace JordanPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [Field K]
theorem incidence_invariance (S U : Matrix ι ι K) (h : U*S=1) (p l : ι→K) :
    (Uᵀ *ᵥ l) ⬝ᵥ (S *ᵥ p) = l ⬝ᵥ p := by
  rw [← vecMul_transpose, dotProduct_mulVec, vecMul_vecMul,transpose_transpose,h,vecMul_one]
theorem transformed_nonzero (S U : Matrix ι ι K) (h : U*S=1) {p : ι→K} (hp : p≠0) :
    S *ᵥ p ≠ 0 := by
  intro he
  have h' := congrArg (fun x => U *ᵥ x) he
  change U *ᵥ (S *ᵥ p) = U *ᵥ 0 at h'
  rw [mulVec_mulVec,h,Matrix.one_mulVec,Matrix.mulVec_zero] at h'
  exact hp h'
omit [DecidableEq ι] in
theorem nonparallel_from_incidence (p q l : ι→K)
    (hp : l ⬝ᵥ p=0) (hq : l ⬝ᵥ q≠0) :
    ∀ c : K, q ≠ c • p := by
  intro c he
  apply hq
  rw [he,dotProduct_smul,hp,smul_zero]
end JordanPair

#print axioms JordanPair.incidence_invariance
#print axioms JordanPair.transformed_nonzero
#print axioms JordanPair.nonparallel_from_incidence
