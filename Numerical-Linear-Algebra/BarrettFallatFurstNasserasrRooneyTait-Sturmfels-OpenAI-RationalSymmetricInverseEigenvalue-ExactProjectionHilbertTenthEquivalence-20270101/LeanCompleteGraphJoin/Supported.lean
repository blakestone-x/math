import Scale
import Compression
import JointRotation
import Residual
import Support
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem supported_projection_from_psd (M : Matrix ι ι ℚ) (hM : M.PosSemidef) (hM0 : ∀ i, M.col i≠0)
    (hr : 0<M.rank) :
    ∃ (c : ℕ) (P : Matrix (ι⊕Fin (4*M.rank)) (ι⊕Fin (4*M.rank)) ℚ),
      0<c ∧ Pᵀ=P ∧ P*P=P ∧ P.rank=M.rank ∧
      (∀ i j, P (Sum.inl i) (Sum.inl j)=(c:ℚ)⁻¹*M i j) ∧
      (∀ i j, P (Sum.inl i) (Sum.inr j)≠0) ∧
      (∀ i j, i≠j → P (Sum.inr i) (Sum.inr j)≠0) := by
  obtain ⟨a,ha,hK,hMZ⟩ := arbitrary_psd_principal_compression M hM
  let K := M.submatrix a a
  let Z : Matrix (Fin M.rank) ι ℚ := M.submatrix a id
  change K.PosDef at hK
  change M=Zᵀ*K⁻¹*Z at hMZ
  have hZ : ∀ i, Z.col i≠0 := by
    intro i hz
    have he : M.col i = (Zᵀ*K⁻¹)*ᵥ Z.col i := by
      exact congrArg (fun A : Matrix ι ι ℚ => A.col i) hMZ
    rw [hz,Matrix.mulVec_zero] at he
    exact hM0 i he
  obtain ⟨c,hc,hD⟩ := rational_large_scale K hK Z
  let D := (c:ℚ)•K-Z*Zᵀ
  change D.PosDef at hD
  obtain ⟨Y',hYY⟩ := rational_PD_gram_fin M.rank D hD
  let C0 := Y'ᵀ*K⁻¹*Y'
  let X := Y'ᵀ*K⁻¹*Z
  have hX : ∀ i, (fun j => X j i)≠0 := residual_cross_nonzero D K⁻¹ hD.isUnit hK.inv.isUnit Y' hYY Z hZ
  have hC0 : C0.rank=M.rank := by simpa using residual_metric_rank D K⁻¹ hD.isUnit hK.inv.isUnit Y' hYY
  have hsym : (K⁻¹)ᵀ=K⁻¹ := by simpa using hK.inv.isHermitian.eq
  have hCs : C0ᵀ=C0 := by simp [C0,transpose_mul,hsym,Matrix.mul_assoc]
  have hC : ¬∃ b:ℚ,C0=b•1 := nonscalar_of_rank_between C0 (by omega) (by simp; omega)
  letI : Nonempty (Fin (4*M.rank)) := ⟨⟨0,by omega⟩⟩
  obtain ⟨U,hU,hUs,hUX,hUC⟩ := joint_dense_rotation X hX C0 hCs hC
  let YR := Y'*U
  have hYR : YR*YRᵀ=D := by
    have he : U*Uᵀ=1 := by simpa only [hUs] using hU
    calc
      _=Y'*(U*Uᵀ)*Y'ᵀ := by simp [YR,transpose_mul,Matrix.mul_assoc]
      _=_ := by rw [he,Matrix.mul_one,hYY]
  have hM' : ∀ i j, (Zᵀ*K⁻¹*YR) i j≠0 := by
    intro i j
    have he : (Zᵀ*K⁻¹*YR)ᵀ=U*X := by simp [YR,X,transpose_mul,hsym,hUs,Matrix.mul_assoc]
    have hh := congrFun (congrFun he j) i
    change (Zᵀ*K⁻¹*YR) i j=(U*X) j i at hh
    rw [hh]; exact hUX j i
  have hR' : ∀ i j, i≠j → (YRᵀ*K⁻¹*YR) i j≠0 := by
    have he : YRᵀ*K⁻¹*YR=U*C0*U := by simp [YR,C0,transpose_mul,hUs,Matrix.mul_assoc]
    rwa [he]
  have hW : completed Z YR*(completed Z YR)ᵀ=(c:ℚ)•K := by rw [completed_gram,hYR]; dsimp [D]; abel
  let P := projection (completed Z YR) K⁻¹ (c:ℚ)
  have hct : (c:ℚ)≠0 := by exact_mod_cast hc.ne'
  have hu := (Matrix.isUnit_iff_isUnit_det K).mp hK.isUnit
  have hSupp := completed_support Z YR K⁻¹ (c:ℚ) hct hsym hM' hR'
  refine ⟨c,P,hc,projection_symm _ _ _ hsym,projection_idempotent _ _ K _ hct (Matrix.mul_nonsing_inv K hu) (Matrix.nonsing_inv_mul K hu) hW,?_,?_,hSupp.2.1,hSupp.2.2.2⟩
  · simpa using projection_rank (completed Z YR) K⁻¹ K _ hct (Matrix.mul_nonsing_inv K hu) hW
  · intro i j
    change projection (completed Z YR) K⁻¹ (c:ℚ) (Sum.inl i) (Sum.inl j)=_
    rw [projection_block]
    change (c:ℚ)⁻¹*(Zᵀ*K⁻¹*Z) i j=(c:ℚ)⁻¹*M i j
    rw [← congrFun (congrFun hMZ i) j]
end RationalProjection
#print axioms RationalProjection.supported_projection_from_psd
