import Cast
namespace Werman4
open Matrix

theorem row_det_i_eq (G : Matrix (Fin 7) (Fin 3) ℤ) (i j k : Fin 7) :
    rowDeti G i j k = det (G.submatrix (![i,j,k]) id) := by
  rw [det_fin_three]
  simp [rowDeti,submatrix]
  ring

theorem row_det_cast (G : Matrix (Fin 7) (Fin 3) ℤ) (i j k : Fin 7) :
    (rowDeti G i j k : ℝ) = det ((castMat G).submatrix (![i,j,k]) id) := by
  rw [det_fin_three]
  simp [rowDeti,submatrix,castMat,Int.cast_add,Int.cast_sub,Int.cast_mul]
  ring

theorem real_gale_all_three_minors (i j k : Fin 7) (hi : i<j) (hj : j<k) :
    det (Ug.submatrix (![i,j,k]) id)≠0 ∧ det (VgReal.submatrix (![i,j,k]) id)≠0 := by
  obtain ⟨hU,hV⟩ := integer_gale_all_three_minors i j k hi hj
  have hU' : (rowDeti Ugi i j k : ℝ)≠0 := by exact_mod_cast hU
  have hV' : (rowDeti Vgi i j k : ℝ)≠0 := by exact_mod_cast hV
  rw [row_det_cast,gale_U_scale] at hU'
  rw [row_det_cast,gale_V_scale] at hV'
  change det ((1000 : ℝ) • Ug.submatrix (![i,j,k]) id) ≠ 0 at hU'
  change det ((500000 : ℝ) • VgReal.submatrix (![i,j,k]) id) ≠ 0 at hV'
  rw [Matrix.det_smul] at hU' hV'
  exact ⟨fun h => hU' (by rw [h,mul_zero]),fun h => hV' (by rw [h,mul_zero])⟩

end Werman4

#print axioms Werman4.row_det_i_eq
#print axioms Werman4.row_det_cast
#print axioms Werman4.real_gale_all_three_minors
