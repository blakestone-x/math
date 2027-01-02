import CographFinal
open scoped Matrix
namespace RegularCograph
theorem U_ones : U *ᵥ (fun _ : V => (1:ℚ)) = fun _ => 1 := by
  rw [U,Matrix.sub_mulVec,Matrix.one_mulVec,Matrix.smul_mulVec,K,Matrix.vecMulVec_mulVec]
  have h : dotProduct v (fun _ : V => (1:ℚ)) = 0 := by simpa [dotProduct] using v_sum
  rw [h]
  simp
theorem deg_eq (r : Bool) : (graph r).degMatrix ℚ = (14:ℚ) • (1 : Matrix V V ℚ) := by
  ext x y
  simp [SimpleGraph.degMatrix,Matrix.diagonal_apply,Matrix.one_apply,degree_graph]
theorem deg_compl_eq (r : Bool) : (graph r)ᶜ.degMatrix ℚ = (33:ℚ) • (1 : Matrix V V ℚ) := by
  ext x y
  simp [SimpleGraph.degMatrix,Matrix.diagonal_apply,Matrix.one_apply,degree_complement]
theorem conj_deg : Uᵀ * (graph false).degMatrix ℚ * U = (graph true).degMatrix ℚ := by
  rw [U_sym,deg_eq,deg_eq]
  simp [U_sq]
theorem conj_compl_deg : Uᵀ * (graph false)ᶜ.degMatrix ℚ * U = (graph true)ᶜ.degMatrix ℚ := by
  rw [U_sym,deg_compl_eq,deg_compl_eq]
  simp [U_sq]
theorem reach_same_component (r : Bool) (x y : V) (h : (graph r).Reachable x y) :
    compLabel r x.1 = compLabel r y.1 := by
  rw [SimpleGraph.reachable_iff_reflTransGen] at h
  induction h with
  | refl => rfl
  | tail _ h ih => exact ih.trans (comp_of_adj r _ _ h)
theorem disconnected_original (r : Bool) : ¬ (graph r).Connected := by
  intro h
  cases r
  · have hh := reach_same_component false (0,0) (2,0) (h.preconnected _ _)
    exact (by decide : compLabel false (0:Fin 4) ≠ compLabel false 2) hh
  · have hh := reach_same_component true (0,0) (1,0) (h.preconnected _ _)
    exact (by decide : compLabel true (0:Fin 4) ≠ compLabel true 1) hh
theorem joint_equivalence_both :
    Uᵀ * U = 1 ∧ U *ᵥ (fun _ : V => (1:ℚ)) = (fun _ => 1) ∧
    Uᵀ * (graph false).adjMatrix ℚ * U = (graph true).adjMatrix ℚ ∧
    Uᵀ * (graph false).degMatrix ℚ * U = (graph true).degMatrix ℚ ∧
    Uᵀ * (graph false)ᶜ.adjMatrix ℚ * U = (graph true)ᶜ.adjMatrix ℚ ∧
    Uᵀ * (graph false)ᶜ.degMatrix ℚ * U = (graph true)ᶜ.degMatrix ℚ := by
  exact ⟨exact_orthogonal_similarity.1,U_ones,by rw [U_sym]; exact conjugate_PR,
    conj_deg,exact_orthogonal_similarity.2.1,conj_compl_deg⟩
end RegularCograph
#print axioms RegularCograph.U_ones
#print axioms RegularCograph.deg_eq
#print axioms RegularCograph.deg_compl_eq
#print axioms RegularCograph.conj_deg
#print axioms RegularCograph.conj_compl_deg
#print axioms RegularCograph.reach_same_component
#print axioms RegularCograph.disconnected_original
#print axioms RegularCograph.joint_equivalence_both
