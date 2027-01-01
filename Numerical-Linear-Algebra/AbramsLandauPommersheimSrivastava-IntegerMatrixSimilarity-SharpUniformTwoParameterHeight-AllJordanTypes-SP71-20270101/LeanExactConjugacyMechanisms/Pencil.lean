import AntiInteger

namespace SP71
open Matrix Polynomial
variable {I F:Type*} [Fintype I] [DecidableEq I] [Field F]
noncomputable def pencil (N:Matrix I I F) : Matrix I I F[X] :=
    (Polynomial.X:F[X]) • (1:Matrix I I F[X]) - N.map Polynomial.C
def coefficientVector (v:I→F[X]) (k:ℕ) : I→F := fun i=>(v i).coeff k
theorem pencil_mulVec (N:Matrix I I F) (v:I→F[X]) (i:I) :
    (pencil N).mulVec v i=Polynomial.X*v i-∑ j,Polynomial.C (N i j)*v j := by
  simp only [pencil,Matrix.mulVec, dotProduct,Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,Matrix.map_apply,sub_mul,Finset.sum_sub_distrib,Matrix.one_apply]
  congr 1
  simp [mul_ite]
theorem pencil_coeff_zero (N:Matrix I I F) (v:I→F[X]) (i:I) :
    ((pencil N).mulVec v i).coeff 0=-(N.mulVec (coefficientVector v 0) i) := by
  rw [pencil_mulVec,Polynomial.coeff_sub,Polynomial.coeff_X_mul_zero,Polynomial.finset_sum_coeff]
  simp [Matrix.mulVec,dotProduct,coefficientVector]
theorem pencil_coeff_succ (N:Matrix I I F) (v:I→F[X]) (i:I) (k:ℕ) :
    ((pencil N).mulVec v i).coeff (k+1)=coefficientVector v k i-N.mulVec (coefficientVector v (k+1)) i := by
  rw [pencil_mulVec,Polynomial.coeff_sub,Polynomial.coeff_X_mul,Polynomial.finset_sum_coeff]
  simp [Matrix.mulVec,dotProduct,coefficientVector]
theorem pencil_divisible_chain (N:Matrix I I F) (v:I→F[X]) (l:ℕ) (hl:0<l)
    (h:∀ i,Polynomial.X^l ∣ (pencil N).mulVec v i) :
    N.mulVec (coefficientVector v 0)=0 ∧
    ∀ k, k+1<l→N.mulVec (coefficientVector v (k+1))=coefficientVector v k := by
  have hz : ∀ i k,k<l→((pencil N).mulVec v i).coeff k=0 := by
    intro i k hk
    exact (Polynomial.X_pow_dvd_iff.mp (h i)) k hk
  constructor
  · funext i
    have h0:=hz i 0 hl
    rw [pencil_coeff_zero] at h0
    exact neg_eq_zero.mp h0
  · intro k hk
    funext i
    have h1:=hz i (k+1) hk
    rw [pencil_coeff_succ] at h1
    exact (sub_eq_zero.mp h1).symm
end SP71

#print axioms SP71.pencil
#print axioms SP71.coefficientVector
#print axioms SP71.pencil_mulVec
#print axioms SP71.pencil_coeff_zero
#print axioms SP71.pencil_coeff_succ
#print axioms SP71.pencil_divisible_chain
