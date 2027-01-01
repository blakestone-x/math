import Filter
import Mathlib.Analysis.Matrix.Order
open Matrix BigOperators Complex
open scoped MatrixOrder ComplexOrder
namespace OwnChoi
noncomputable section
variable {n : Type*} [Fintype n] [DecidableEq n]
theorem trace_psd_mul_nonneg (A B : Matrix n n ℂ) (ha : A.PosSemidef) (hb : B.PosSemidef) :
    0 ≤ (A*B).trace.re := by
  let U : Matrix n n ℂ := ha.isHermitian.eigenvectorUnitary
  let D : Matrix n n ℂ := Matrix.diagonal (fun i => (Real.sqrt (ha.isHermitian.eigenvalues i):ℂ))
  let X := D*Uᴴ
  have hD : Dᴴ*D=Matrix.diagonal (fun i => (ha.isHermitian.eigenvalues i:ℂ)) := by
    simp only [D,Matrix.diagonal_conjTranspose,Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    change (starRingEnd ℂ) (↑(Real.sqrt (ha.isHermitian.eigenvalues i)):ℂ)*↑(Real.sqrt (ha.isHermitian.eigenvalues i)) = _
    rw [Complex.conj_ofReal,←Complex.ofReal_mul,Real.mul_self_sqrt (ha.eigenvalues_nonneg i)]
  have hX : Xᴴ*X=A := by
    dsimp [X]
    rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,Matrix.mul_assoc U Dᴴ,←Matrix.mul_assoc Dᴴ D,hD]
    simpa [U,Unitary.conjStarAlgAut_apply,Matrix.star_eq_conjTranspose,Matrix.mul_assoc] using ha.isHermitian.spectral_theorem.symm
  rw [←hX,←Matrix.trace_mul_cycle]
  have h := (hb.mul_mul_conjTranspose_same X).trace_nonneg
  exact (RCLike.nonneg_iff.mp h).1
theorem variational_negative_bound (P K U V : Matrix n n ℂ)
    (hP : P.PosSemidef) (hP₁ : (1-P).PosSemidef)
    (hU : U.PosSemidef) (hV : V.PosSemidef) (hK : K=U-V) :
    -(P*K).trace.re ≤ V.trace.re := by
  have h1 := trace_psd_mul_nonneg P U hP hU
  have h2 := trace_psd_mul_nonneg (1-P) V hP₁ hV
  rw [Matrix.sub_mul,Matrix.one_mul,Matrix.trace_sub,Complex.sub_re] at h2
  rw [hK,Matrix.mul_sub,Matrix.trace_sub,Complex.sub_re]
  linarith
variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] [Nonempty ι]
theorem negative_marginal_from_filtered_decompositions
    (K P M : Matrix (ι×κ) (ι×κ) ℂ)
    (hM : M.PosSemidef) (hP : P.PosSemidef) (hP₁ : (1-P).PosSemidef)
    (hPK : P*K = -M) (hKP : K*P = -M)
    (hfilter : ∀ H : Matrix ι ι ℂ,H.IsHermitian → H.trace=0 →
      ∀ s : ℝ,∃ U V : Matrix (ι×κ) (ι×κ) ℂ,
      U.PosSemidef ∧ V.PosSemidef ∧ linearFilter (liftLeft H) s*K*linearFilter (liftLeft H) s=U-V ∧
      V.trace.re ≤ M.trace.re*(1+s^2*(H*H).trace.re/(Fintype.card ι:ℝ))) :
    partialTrace M = (M.trace/(Fintype.card ι:ℂ)) • (1 : Matrix ι ι ℂ) := by
  apply negative_marginal_from_filter_bound K P M hM.isHermitian hPK hKP
  intro H hH ht s
  obtain ⟨U,V,hU,hV,he,hv⟩:=hfilter H hH ht s
  have hh := variational_negative_bound P _ U V hP hP₁ hU hV he
  simpa only [←Matrix.mul_assoc] using hh.trans hv
end
end OwnChoi

#print axioms OwnChoi.trace_psd_mul_nonneg
#print axioms OwnChoi.variational_negative_bound
#print axioms OwnChoi.negative_marginal_from_filtered_decompositions
