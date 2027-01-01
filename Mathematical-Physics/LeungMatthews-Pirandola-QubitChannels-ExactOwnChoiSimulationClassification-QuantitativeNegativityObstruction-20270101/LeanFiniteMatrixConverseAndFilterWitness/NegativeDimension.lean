import ProductObstruction
import Mathlib.Analysis.Matrix.Spectrum
open Matrix BigOperators Complex
open scoped InnerProductSpace ComplexOrder
namespace OwnChoi
noncomputable section
theorem partialTranspose_hermitian (J : Matrix QPair QPair ℂ) (hJ : J.IsHermitian) :
    (partialTranspose J).IsHermitian := by
  ext p q
  exact congr_fun (congr_fun hJ (p.1,q.2)) (q.1,p.2)
theorem two_negative_eigenvectors_impossible (J : Matrix QPair QPair ℂ)
    (hJ : J.PosSemidef) (u v : QPair→ℂ) (l m : ℝ)
    (hl : l<0) (hm : m<0)
    (hu : (partialTranspose J).mulVec u=(l:ℂ) • u)
    (hv : (partialTranspose J).mulVec v=(m:ℂ) • v)
    (huu : star u ⬝ᵥ u=1) (hvv : star v ⬝ᵥ v=1)
    (huv : star u ⬝ᵥ v=0) (hvu : star v ⬝ᵥ u=0) : False := by
  have hInd : ∀ a b : ℂ,a • u+b • v=0 → a=0 ∧ b=0 := by
    intro a b h
    have h1 := congrArg (fun w => star u ⬝ᵥ w) h
    have h2 := congrArg (fun w => star v ⬝ᵥ w) h
    simpa [dotProduct_add,dotProduct_smul,huu,hvv,huv,hvu] using And.intro h1 h2
  apply block_positive_no_two_dim_negative J hJ u v hInd
  intro a b hne
  have h : (star (a • u+b • v) ⬝ᵥ (partialTranspose J).mulVec (a • u+b • v)).re =
      l*Complex.normSq a + m*Complex.normSq b := by
    rw [Matrix.mulVec_add,Matrix.mulVec_smul,Matrix.mulVec_smul,hu,hv]
    simp only [star_add,star_smul,dotProduct_add,add_dotProduct,dotProduct_smul,smul_dotProduct,smul_eq_mul,huu,hvv,huv,hvu,mul_zero,mul_one,add_zero,zero_add]
    rw [show a*((l:ℂ)*star a)=(l:ℂ)*(a*(starRingEnd ℂ) a) by change a*((l:ℂ)*(starRingEnd ℂ) a)=_; ring,
      show b*((m:ℂ)*star b)=(m:ℂ)*(b*(starRingEnd ℂ) b) by change b*((m:ℂ)*(starRingEnd ℂ) b)=_; ring,Complex.mul_conj,Complex.mul_conj]
    simp
  rw [h]
  by_cases ha : a=0
  · have hb : b≠0 := by intro he; exact hne (by simp [ha,he])
    simp [ha,mul_neg_of_neg_of_pos hm (Complex.normSq_pos.mpr hb)]
  · exact add_neg_of_neg_of_nonpos (mul_neg_of_neg_of_pos hl (Complex.normSq_pos.mpr ha)) (mul_nonpos_of_nonpos_of_nonneg hm.le (Complex.normSq_nonneg _))
theorem partialTranspose_at_most_one_negative (J : Matrix QPair QPair ℂ)
    (hJ : J.PosSemidef) (hK : (partialTranspose J).IsHermitian) :
    ∀ i j : QPair, hK.eigenvalues i<0 → hK.eigenvalues j<0 → i=j := by
  intro i j hi hj
  by_contra hij
  let u : QPair→ℂ := ⇑(hK.eigenvectorBasis i)
  let v : QPair→ℂ := ⇑(hK.eigenvectorBasis j)
  have hpair (a b : QPair) : star (⇑(hK.eigenvectorBasis a) : QPair→ℂ) ⬝ᵥ ⇑(hK.eigenvectorBasis b) =
      if a=b then 1 else 0 := by
    rw [dotProduct_comm,←EuclideanSpace.inner_eq_star_dotProduct]
    exact orthonormal_iff_ite.mp hK.eigenvectorBasis.orthonormal a b
  apply two_negative_eigenvectors_impossible J hJ u v (hK.eigenvalues i) (hK.eigenvalues j) hi hj
  · exact hK.mulVec_eigenvectorBasis i
  · exact hK.mulVec_eigenvectorBasis j
  · simpa [u] using hpair i i
  · simpa [v] using hpair j j
  · simpa [u,v,hij] using hpair i j
  · simpa [u,v,Ne.symm hij] using hpair j i
end
end OwnChoi

#print axioms OwnChoi.partialTranspose_hermitian
#print axioms OwnChoi.two_negative_eigenvectors_impossible
#print axioms OwnChoi.partialTranspose_at_most_one_negative
