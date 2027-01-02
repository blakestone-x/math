import CographSimilarity
open scoped Matrix
namespace RegularCograph
def J : Matrix V V ℚ := Matrix.vecMulVec (fun _ => 1) (fun _ => 1)
theorem K_J : K * J = 0 := by
  unfold K J
  rw [Matrix.vecMulVec_mul_vecMulVec]
  have h : dotProduct v (fun _ : V => (1:ℚ)) = 0 := by simpa [dotProduct] using v_sum
  rw [h]
  ext x y
  simp [Matrix.vecMulVec_apply]
theorem J_K : J * K = 0 := by
  unfold K J
  rw [Matrix.vecMulVec_mul_vecMulVec]
  have h : dotProduct (fun _ : V => (1:ℚ)) v = 0 := by simpa [dotProduct] using v_sum
  rw [h]
  ext x y
  simp [Matrix.vecMulVec_apply]
theorem UJ : U * J = J := by simp [U, Matrix.sub_mul, K_J]
theorem JU : J * U = J := by simp [U, Matrix.mul_sub, J_K]
def AC (r : Bool) : Matrix V V ℚ := (graph r)ᶜ.adjMatrix ℚ
theorem AC_eq (r : Bool) : AC r = J - 1 - A r := by
  ext x y
  by_cases h : x = y
  · subst y
    simp [AC, A_apply, J, Matrix.vecMulVec_apply, SimpleGraph.adjMatrix_apply, adj_loop]
  · have h' : (graph r)ᶜ.Adj x y ↔ ¬ adj r x y = true := by
      rw [SimpleGraph.compl_adj]; simp [h,graph]
    cases hb : adj r x y <;>
      simp [AC,A_apply,J,Matrix.vecMulVec_apply,SimpleGraph.adjMatrix_apply,h',h,hb]
theorem conj_AC : U * AC false * U = AC true := by
  rw [AC_eq,AC_eq]
  simp only [Matrix.mul_sub, Matrix.sub_mul, UJ,JU,Matrix.mul_one,U_sq,conjugate_PR]
theorem lap_eq (r : Bool) : (graph r)ᶜ.lapMatrix ℚ = (33:ℚ) • (1 : Matrix V V ℚ) - AC r := by
  rw [SimpleGraph.lapMatrix]
  congr 1
  ext x y
  simp [SimpleGraph.degMatrix,Matrix.diagonal_apply,Matrix.one_apply]
  rw [degree_complement r x]
  norm_num
theorem conj_lap :
    U * (graph false)ᶜ.lapMatrix ℚ * U = (graph true)ᶜ.lapMatrix ℚ := by
  rw [lap_eq,lap_eq]
  simp [Matrix.mul_sub, Matrix.sub_mul,U_sq,conj_AC]
theorem charpoly_conj (M N : Matrix V V ℚ) (h : U * M * U = N) :
    M.charpoly = N.charpoly := by
  rw [←h, Matrix.charpoly_mul_comm, ← mul_assoc,U_sq,one_mul]
theorem simultaneous_three_matrix_span (a b c : ℚ) :
    U * (a • (1 : Matrix V V ℚ) + b • J + c • AC false) * U =
      a • (1 : Matrix V V ℚ) + b • J + c • AC true := by
  simp [Matrix.mul_add, Matrix.add_mul, U_sq, UJ, JU, conj_AC]
theorem exact_orthogonal_similarity :
    Uᵀ * U = 1 ∧
    Uᵀ * (graph false)ᶜ.adjMatrix ℚ * U = (graph true)ᶜ.adjMatrix ℚ ∧
    Uᵀ * (graph false)ᶜ.lapMatrix ℚ * U = (graph true)ᶜ.lapMatrix ℚ := by
  rw [U_sym]
  exact ⟨U_sq,conj_AC,conj_lap⟩
theorem counterexample :
    Fintype.card V = 48 ∧ P4Free (graph false)ᶜ ∧ P4Free (graph true)ᶜ ∧
    (graph false)ᶜ.Connected ∧ (graph true)ᶜ.Connected ∧
    (∀ x : V, (graph false)ᶜ.degree x = 33 ∧ (graph true)ᶜ.degree x = 33) ∧
    ¬ Nonempty ((graph false)ᶜ ≃g (graph true)ᶜ) ∧
    ((graph false)ᶜ.adjMatrix ℚ).charpoly = ((graph true)ᶜ.adjMatrix ℚ).charpoly ∧
    ((graph false)ᶜ.lapMatrix ℚ).charpoly = ((graph true)ᶜ.lapMatrix ℚ).charpoly := by
  exact ⟨by decide,p4free_compl (graph_p4free false),p4free_compl (graph_p4free true),
    connected_complement false,connected_complement true,
    fun x => ⟨degree_complement false x,degree_complement true x⟩,
    no_iso_complements,charpoly_conj _ _ conj_AC,charpoly_conj _ _ conj_lap⟩
end RegularCograph
#print axioms RegularCograph.K_J
#print axioms RegularCograph.J_K
#print axioms RegularCograph.UJ
#print axioms RegularCograph.JU
#print axioms RegularCograph.AC_eq
#print axioms RegularCograph.conj_AC
#print axioms RegularCograph.lap_eq
#print axioms RegularCograph.conj_lap
#print axioms RegularCograph.charpoly_conj
#print axioms RegularCograph.simultaneous_three_matrix_span
#print axioms RegularCograph.exact_orthogonal_similarity
#print axioms RegularCograph.counterexample
