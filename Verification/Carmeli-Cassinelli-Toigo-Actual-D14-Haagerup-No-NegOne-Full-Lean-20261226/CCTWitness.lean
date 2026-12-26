import CCTActual
import CCTHadamard
open BigOperators Matrix
namespace CCTExact
noncomputable def UMat : Matrix (Fin 14) (Fin 14) ℂ := U
theorem UMat_unitary : UMat * star UMat = 1 ∧ star UMat * UMat = 1 := by
  have h : UMat * star UMat = 1 := by
    ext i j
    rw [Matrix.mul_apply, Matrix.one_apply]
    change (∑ k : Fin 14, U i k * star (U j k)) = _
    exact U_row_orthogonal i j
  exact ⟨h, mul_eq_one_comm.mp h⟩
-- Exact Eq. (13) in Carmeli-Cassinelli-Toigo, with Hxy=<phi_x|psi_y>.
noncomputable def sourceHaagerup (H : Matrix (Fin 14) (Fin 14) ℂ) :
    Matrix (Fin 196) (Fin 196) ℝ := fun i j => 14 *
  (star (H (rowIndex j) (colIndex i)) * H (rowIndex j) (colIndex j) *
    (star (H (rowIndex i) (colIndex j)) * H (rowIndex i) (colIndex i))).re
theorem sourceHaagerup_eq_Lambda : sourceHaagerup UMat = Lambda := by
  ext i j
  unfold sourceHaagerup UMat
  rw [Lambda_normalized_cross]
  have hc :
    star (U (rowIndex j) (colIndex i)) * U (rowIndex j) (colIndex j) *
      (star (U (rowIndex i) (colIndex j)) * U (rowIndex i) (colIndex i)) =
      star (U (rowIndex j) (colIndex i) * star (U (rowIndex j) (colIndex j)) *
        (U (rowIndex i) (colIndex j) * star (U (rowIndex i) (colIndex i)))) := by
    simp only [StarMul.star_mul, star_star]
    ring
  rw [hc]
  simp <;> ring
theorem sourceHaagerup_plus_one_det_nonzero : ((1 : Matrix (Fin 196) (Fin 196) ℝ)+sourceHaagerup UMat).det ≠ 0 := by
  have hd := actual_real_nonsingular
  rw [Kreal_eq_source, ← sourceHaagerup_eq_Lambda, Matrix.det_smul] at hd
  intro h
  rw [h, mul_zero] at hd
  exact hd rfl
theorem actual_even_dimension_witness :
    ∃ H : Matrix (Fin 14) (Fin 14) ℂ,
      H * star H = 1 ∧ star H * H = 1 ∧
      (∀ i j : Fin 14, Complex.normSq (H i j) = 1/14) ∧
      ((1 : Matrix (Fin 196) (Fin 196) ℝ)+sourceHaagerup H).det ≠ 0 ∧
      (∀ v : Fin 196 → ℝ, (sourceHaagerup H).mulVec v = -v → v=0) := by
  refine ⟨UMat, UMat_unitary.1, UMat_unitary.2, U_flat, sourceHaagerup_plus_one_det_nonzero, ?_⟩
  intro v hv
  rw [sourceHaagerup_eq_Lambda] at hv
  exact actual_Haagerup_no_neg_one v hv
#print axioms UMat_unitary
#print axioms sourceHaagerup_eq_Lambda
#print axioms sourceHaagerup_plus_one_det_nonzero
#print axioms actual_even_dimension_witness
end CCTExact
