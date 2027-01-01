import LocalUnitary
import Variational
import NegativeDimension
open Matrix BigOperators Complex
open scoped ComplexOrder InnerProductSpace
namespace OwnChoi
noncomputable section
theorem rankOne_hermitian (v : QPair→ℂ) : (rankOne v).IsHermitian := by
  ext p q
  simp [rankOne,StarMul.star_mul]
theorem rankOne_psd (v : QPair→ℂ) : (rankOne v).PosSemidef := by
  let C : Matrix QPair Unit ℂ := fun p _ => v p
  have he : C*Cᴴ=rankOne v := by ext p q; simp [C,rankOne,Matrix.mul_apply]
  rw [←he]
  exact Matrix.posSemidef_self_mul_conjTranspose C
theorem rankOne_idempotent (v : QPair→ℂ) (hv : star v ⬝ᵥ v=1) :
    rankOne v*rankOne v=rankOne v := by
  ext p q
  change ∑ i, v p*star (v i)*(v i*star (v q)) = _
  calc
    _ = v p*(star v ⬝ᵥ v)*star (v q) := by
      simp only [dotProduct,Pi.star_apply,Finset.mul_sum,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi; ring
    _ = _ := by simp [rankOne,hv]
theorem rankOne_complement_psd (v : QPair→ℂ) (hv : star v ⬝ᵥ v=1) :
    (1-rankOne v).PosSemidef := by
  have he : (1-rankOne v)ᴴ*(1-rankOne v)=1-rankOne v := by
    simp only [Matrix.conjTranspose_sub,Matrix.conjTranspose_one,(rankOne_hermitian v).eq,Matrix.sub_mul,Matrix.mul_sub,Matrix.one_mul,Matrix.mul_one,rankOne_idempotent v hv,sub_self,sub_zero]
  rw [←he]
  exact Matrix.posSemidef_conjTranspose_mul_self _
theorem rankOne_trace (v : QPair→ℂ) (hv : star v ⬝ᵥ v=1) :
    (rankOne v).trace=1 := by
  have he : (rankOne v).trace=star v ⬝ᵥ v := by
    simp [Matrix.trace,Matrix.diag,rankOne,dotProduct,mul_comm]
  exact he.trans hv
theorem rankOne_eigen_multiplication (K : Matrix QPair QPair ℂ) (v : QPair→ℂ) (l : ℝ)
    (hK : K.IsHermitian) (hKv : K.mulVec v=(l:ℂ) • v) :
    K*rankOne v=(l:ℂ) • rankOne v ∧ rankOne v*K=(l:ℂ) • rankOne v := by
  have he : K*rankOne v=(l:ℂ) • rankOne v := by
    ext p q
    change ∑ i,K p i*(v i*star (v q)) = _
    calc
      _ = (K.mulVec v p)*star (v q) := by simp [Matrix.mulVec,dotProduct,Finset.sum_mul,mul_assoc]
      _ = _ := by rw [hKv]; simp only [Pi.smul_apply,Matrix.smul_apply,smul_eq_mul,rankOne]; ring
  refine ⟨he,?_⟩
  have h := congrArg Matrix.conjTranspose he
  have hs : star (l:ℂ)=(l:ℂ) := Complex.conj_ofReal _
  simpa only [Matrix.conjTranspose_mul,(rankOne_hermitian v).eq,hK.eq,Matrix.conjTranspose_smul,hs] using h
theorem negative_projector_marginal_implies_unital (J : Matrix QPair QPair ℂ) (v : QPair→ℂ) (l : ℝ)
    (hJ : J.PosSemidef) (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hl : l<0) (hv : star v ⬝ᵥ v=1)
    (hKv : (partialTranspose J).mulVec v=(l:ℂ) • v)
    (hfilter : ∀ H : Matrix Qubit Qubit ℂ,H.IsHermitian → H.trace=0 →
      ∀ s : ℝ,∃ U V : Matrix QPair QPair ℂ,
      U.PosSemidef ∧ V.PosSemidef ∧
      linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s=U-V ∧
      V.trace.re ≤ (-l)*(1+s^2*(H*H).trace.re/2)) :
    partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  let P := rankOne v
  let M := (-l:ℂ) • P
  have hM : M.PosSemidef := by
    apply (rankOne_psd v).smul
    exact RCLike.nonneg_iff.mpr ⟨by change 0≤-l; linarith,by simp⟩
  obtain ⟨hKP,hPK⟩ := rankOne_eigen_multiplication (partialTranspose J) v l (partialTranspose_hermitian J hJ.isHermitian) hKv
  have hPK' : P*partialTranspose J = -M := by
    change rankOne v*partialTranspose J= -((-(l:ℂ)) • rankOne v)
    rw [hPK,neg_smul,neg_neg]
  have hKP' : partialTranspose J*P = -M := by
    change partialTranspose J*rankOne v= -((-(l:ℂ)) • rankOne v)
    rw [hKP,neg_smul,neg_neg]
  have htM : M.trace=(-l:ℂ) := by
    change ((-(l:ℂ)) • rankOne v).trace=-(l:ℂ)
    rw [Matrix.trace_smul,rankOne_trace v hv,smul_eq_mul,mul_one]
  have h := negative_marginal_from_filtered_decompositions (partialTranspose J) P M hM
    (rankOne_psd v) (rankOne_complement_psd v hv) hPK' hKP' (by simpa [htM] using hfilter)
  have hSM : partialTrace M=(-l:ℂ) • partialTrace P := by
    ext i j
    simp only [M,partialTrace,Matrix.smul_apply,smul_eq_mul,Finset.mul_sum]
  rw [hSM,htM] at h
  have h' : partialTrace P=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
    have hz : (-l:ℂ)≠0 := by exact_mod_cast (neg_ne_zero.mpr hl.ne)
    have he : (-l:ℂ) • ((1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ)) = ((-l:ℂ)/(Fintype.card Qubit:ℂ)) • (1:Matrix Qubit Qubit ℂ) := by
      simp [smul_smul,div_eq_mul_inv]
    rw [←he] at h
    exact (smul_right_injective _ hz) h
  exact maxEntangled_eigenvector_unital J v l hJ.isHermitian hA h' hKv
def negativeMass (K : Matrix QPair QPair ℂ) (hK : K.IsHermitian) : ℝ :=
    ∑ i, max 0 (-(hK.eigenvalues i))
theorem negativeMass_eq_unique_eigenvalue (J : Matrix QPair QPair ℂ) (hJ : J.PosSemidef)
    (hK : (partialTranspose J).IsHermitian) (i : QPair) (hi : hK.eigenvalues i<0) :
    negativeMass (partialTranspose J) hK = -(hK.eigenvalues i) := by
  unfold negativeMass
  rw [Finset.sum_eq_single i]
  · exact max_eq_right (by linarith)
  · intro j hj hji
    apply max_eq_left
    have h := partialTranspose_at_most_one_negative J hJ hK i j hi
    by_contra! H
    exact hji (h (by linarith)).symm
  · simp
theorem qubit_NPT_filtered_negative_mass_implies_unital
    (J : Matrix QPair QPair ℂ) (hJ : J.PosSemidef)
    (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hK : (partialTranspose J).IsHermitian) (i : QPair) (hi : hK.eigenvalues i<0)
    (hfilter : ∀ H : Matrix Qubit Qubit ℂ,H.IsHermitian → H.trace=0 →
      ∀ s : ℝ,∃ U V : Matrix QPair QPair ℂ,
      U.PosSemidef ∧ V.PosSemidef ∧
      linearFilter (liftLeft H) s*partialTranspose J*linearFilter (liftLeft H) s=U-V ∧
      V.trace.re ≤ negativeMass (partialTranspose J) hK*(1+s^2*(H*H).trace.re/2)) :
    partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  let v : QPair→ℂ := ⇑(hK.eigenvectorBasis i)
  have hv : star v ⬝ᵥ v=1 := by
    rw [dotProduct_comm,←EuclideanSpace.inner_eq_star_dotProduct]
    simp
  apply negative_projector_marginal_implies_unital J v (hK.eigenvalues i) hJ hA hi hv
  · exact hK.mulVec_eigenvectorBasis i
  · rw [negativeMass_eq_unique_eigenvalue J hJ hK i hi] at hfilter
    exact hfilter
end
end OwnChoi

#print axioms OwnChoi.rankOne_hermitian
#print axioms OwnChoi.rankOne_psd
#print axioms OwnChoi.rankOne_idempotent
#print axioms OwnChoi.rankOne_complement_psd
#print axioms OwnChoi.rankOne_trace
#print axioms OwnChoi.rankOne_eigen_multiplication
#print axioms OwnChoi.negative_projector_marginal_implies_unital
#print axioms OwnChoi.negativeMass
#print axioms OwnChoi.negativeMass_eq_unique_eigenvalue
#print axioms OwnChoi.qubit_NPT_filtered_negative_mass_implies_unital
