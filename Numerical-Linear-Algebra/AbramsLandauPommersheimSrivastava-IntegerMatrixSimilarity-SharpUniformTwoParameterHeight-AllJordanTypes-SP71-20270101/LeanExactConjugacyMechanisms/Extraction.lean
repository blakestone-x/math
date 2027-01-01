import Pencil
namespace SP71
open Matrix Polynomial
variable {I F:Type*} [Fintype I] [DecidableEq I] [Field F]
theorem pencil_factor_extract (N:Matrix I I F) (w:I→F[X]) (b l:ℕ) (hl:0<l)
    (hw:∀ i,Polynomial.X^b∣w i)
    (hres:∀ i,Polynomial.X^(b+l)∣(pencil N).mulVec w i) :
    ∃ v:I→F[X], (∀ i,w i=Polynomial.X^b*v i) ∧
      N.mulVec (coefficientVector v 0)=0 ∧
      ∀ k,k+1<l→N.mulVec (coefficientVector v (k+1))=coefficientVector v k := by
  classical
  choose v hv using hw
  have he : ∀ i,(pencil N).mulVec w i=Polynomial.X^b*(pencil N).mulVec v i := by
    intro i
    simp only [Matrix.mulVec,dotProduct]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hv j]
    ring
  have h : ∀ i,Polynomial.X^l∣(pencil N).mulVec v i := by
    intro i
    have hh:=hres i
    rw [he i,pow_add] at hh
    exact (mul_dvd_mul_iff_left (pow_ne_zero b Polynomial.X_ne_zero)).mp hh
  exact ⟨v,hv,pencil_divisible_chain N v l hl h⟩
end SP71

#print axioms SP71.pencil_factor_extract
