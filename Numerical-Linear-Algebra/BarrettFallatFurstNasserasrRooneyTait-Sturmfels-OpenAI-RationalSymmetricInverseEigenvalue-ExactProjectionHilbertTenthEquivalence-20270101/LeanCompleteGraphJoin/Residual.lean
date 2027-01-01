import Core
open Matrix
open scoped BigOperators
namespace RationalProjection
variable {L V J : Type*} [Fintype L] [DecidableEq L] [Fintype V] [Fintype J] [DecidableEq J]
omit [DecidableEq J] in
theorem residual_metric_rank (D E : Matrix L L ℚ) (hD : IsUnit D) (hE : IsUnit E)
    (Y : Matrix L J ℚ) (hY : Y*Yᵀ=D) :
    (Yᵀ*E*Y).rank=Fintype.card L := by
  let C0 := Yᵀ*E*Y
  have he : Y*C0*Yᵀ=D*E*D := by
    calc
      _=(Y*Yᵀ)*E*(Y*Yᵀ) := by simp [C0,Matrix.mul_assoc]
      _=_ := by rw [hY]
  have hlow : Fintype.card L≤C0.rank := by
    have h := Matrix.rank_of_isUnit (D*E*D) (hD.mul hE |>.mul hD)
    rw [← he] at h
    exact h ▸ (Matrix.rank_mul_le_left (Y*C0) Yᵀ).trans (Matrix.rank_mul_le_right Y C0)
  exact le_antisymm ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)) hlow
omit [Fintype V] [DecidableEq J] in
theorem residual_cross_nonzero (D E : Matrix L L ℚ) (hD : IsUnit D) (hE : IsUnit E)
    (Y : Matrix L J ℚ) (hY : Y*Yᵀ=D) (Z : Matrix L V ℚ)
    (hZ : ∀ i, Z.col i≠0) :
    ∀ i, (fun j => (Yᵀ*E*Z) j i)≠0 := by
  have hD' := Matrix.mulVec_injective_iff_isUnit.mpr hD
  have hE' := Matrix.mulVec_injective_iff_isUnit.mpr hE
  have hY' : Function.Injective Yᵀ.mulVec := by
    intro a b h
    apply hD'
    simp only [← hY,← Matrix.mulVec_mulVec,h]
  intro i hzero
  have he : (Yᵀ*E)*ᵥ Z.col i=0 := hzero
  rw [← Matrix.mulVec_mulVec] at he
  have h1 := hY' (he.trans (Matrix.mulVec_zero _).symm)
  exact hZ i (hE' (h1.trans (Matrix.mulVec_zero _).symm))
omit [Fintype V] in
theorem nonscalar_of_rank_between (C0 : Matrix J J ℚ) (h0 : 0<C0.rank) (h1 : C0.rank<Fintype.card J) :
    ¬∃ a : ℚ, C0=a•1 := by
  rintro ⟨a,rfl⟩
  by_cases ha : a=0
  · simp [ha,Matrix.rank_zero] at h0
  · have hu : IsUnit (a•(1 : Matrix J J ℚ)) :=
      IsUnit.of_mul_eq_one (a⁻¹•(1 : Matrix J J ℚ)) (by rw [Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,smul_smul,mul_inv_cancel₀ ha,one_smul])
    rw [Matrix.rank_of_isUnit _ hu] at h1
    exact (lt_irrefl _) h1
end RationalProjection
#print axioms RationalProjection.residual_metric_rank
#print axioms RationalProjection.residual_cross_nonzero
#print axioms RationalProjection.nonscalar_of_rank_between
