import FullGram
import Mathlib.Tactic.Abel
open Matrix
open scoped BigOperators
namespace RationalProjection
theorem gram_quadratic {ι κ : Type*} [Fintype ι] [Fintype κ] (Y : Matrix ι κ ℚ) (x : ι→ℚ) :
    x ⬝ᵥ ((Y*Yᵀ)*ᵥ x) = ∑ i, ((Yᵀ*ᵥ x) i)^2 := by
  rw [← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,← Matrix.mulVec_transpose]
  simp [dotProduct,pow_two]
theorem matrix_sq_norm_bound {ι κ : Type*} [Fintype ι] [Fintype κ] (T : Matrix ι κ ℚ) (x : κ→ℚ) :
    (∑ i, ((T*ᵥ x) i)^2) ≤ (∑ i, ∑ j, (T i j)^2) * ∑ j, (x j)^2 := by
  rw [Finset.sum_mul]
  exact Finset.sum_le_sum fun i _ => Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (T i) x
theorem rational_large_scale {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    (K : Matrix ι ι ℚ) (hK : K.PosDef) (Z : Matrix ι κ ℚ) :
    ∃ c : ℕ, 0<c ∧ ((c:ℚ)•K-Z*Zᵀ).PosDef := by
  obtain ⟨Y,hY⟩ := rational_PD_gram K hK
  let T := Zᵀ*K⁻¹*Y
  have hT : T*Yᵀ=Zᵀ := by
    rw [show T=Zᵀ*K⁻¹*Y from rfl,Matrix.mul_assoc (Zᵀ*K⁻¹),hY,Matrix.mul_assoc,Matrix.nonsing_inv_mul K ((Matrix.isUnit_iff_isUnit_det K).mp hK.isUnit),Matrix.mul_one]
  let B := ∑ i, ∑ j, (T i j)^2
  obtain ⟨c,hc⟩ := exists_nat_gt (B+1)
  have hBn : 0≤B := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _=>sq_nonneg _
  have hcp : 0<c := by exact_mod_cast (show (0:ℚ)<c by linarith)
  refine ⟨c,hcp,Matrix.posDef_iff_dotProduct_mulVec.mpr ⟨?_,?_⟩⟩
  · have hsym : Kᵀ=K := by simpa using hK.isHermitian.eq
    show (((c:ℚ)•K-Z*Zᵀ)ᴴ)=_
    simp [hsym]
  · intro x hx
    have hpos := hK.dotProduct_mulVec_pos hx
    have hB := matrix_sq_norm_bound T (Yᵀ*ᵥ x)
    rw [Matrix.mulVec_mulVec,hT,← gram_quadratic,← gram_quadratic,hY] at hB
    have hp : 0 < x ⬝ᵥ (K*ᵥ x) := by simpa using hpos
    change _≤B*_ at hB
    have hh : 0<((c:ℚ)-B)*(x ⬝ᵥ (K*ᵥ x)) := mul_pos (by linarith) hp
    simp only [star_trivial]
    rw [Matrix.sub_mulVec,Matrix.smul_mulVec,dotProduct_sub,dotProduct_smul]
    change 0 < (c:ℚ)*(x ⬝ᵥ K*ᵥ x)-(x ⬝ᵥ (Z*Zᵀ)*ᵥ x)
    nlinarith
end RationalProjection
namespace RationalProjection
theorem rational_projection_completion {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    (K : Matrix ι ι ℚ) (hK : K.PosDef) (Z : Matrix ι κ ℚ) :
    ∃ (c : ℕ) (Y : Matrix ι (Fin (4*Fintype.card ι)) ℚ),
      0<c ∧ Y*Yᵀ=(c:ℚ)•K-Z*Zᵀ ∧
      let P := projection (completed Z Y) K⁻¹ (c:ℚ)
      Pᵀ=P ∧ P*P=P ∧ P.rank=Fintype.card ι ∧
      (∀ i j, P (Sum.inl i) (Sum.inl j) = (c:ℚ)⁻¹*(Zᵀ*K⁻¹*Z) i j) := by
  obtain ⟨c,hc,hD⟩ := rational_large_scale K hK Z
  obtain ⟨Y,hY⟩ := rational_PD_gram _ hD
  have hW : completed Z Y*(completed Z Y)ᵀ=(c:ℚ)•K := by
    rw [completed_gram,hY]
    abel
  have hct : (c:ℚ)≠0 := by exact_mod_cast hc.ne'
  have hu := (Matrix.isUnit_iff_isUnit_det K).mp hK.isUnit
  have hs : (K⁻¹)ᵀ=K⁻¹ := by simpa using hK.inv.isHermitian.eq
  refine ⟨c,Y,hc,hY,projection_symm _ _ _ hs,
    projection_idempotent _ _ K _ hct (Matrix.mul_nonsing_inv K hu) (Matrix.nonsing_inv_mul K hu) hW,
    projection_rank _ _ K _ hct (Matrix.mul_nonsing_inv K hu) hW,?_⟩
  intro i j
  rw [projection_block]
  rfl
end RationalProjection
#print axioms RationalProjection.gram_quadratic
#print axioms RationalProjection.matrix_sq_norm_bound
#print axioms RationalProjection.rational_large_scale
#print axioms RationalProjection.rational_projection_completion
