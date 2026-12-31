import Perm.Reduced
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

def basis (i : I) : I → F := fun j => if j = i then 1 else 0

theorem row_basis (i : I) (g : Coeff F I) : row (basis i) g = mulX i g := by
  funext S
  simp [row,basis,Finset.sum_ite_eq']

theorem row_left_add (u v : I → F) (g : Coeff F I) : row (u+v) g = row u g + row v g := by
  funext S; simp [row,Pi.add_apply,add_mul,Finset.sum_add_distrib]

theorem row_right_add (u : I → F) (g h : Coeff F I) : row u (g+h) = row u g + row u h := by
  funext S
  simp only [row,Pi.add_apply,← Finset.sum_add_distrib,← mul_add]
  apply Finset.sum_congr rfl
  intro i _
  unfold mulX; split <;> simp

theorem row_comm (u v : I → F) (g : Coeff F I) : row u (row v g) = row v (row u g) := by
  funext S
  -- Commutation comes from the individual square-zero coordinate maps.
  change ∑ i, u i * mulX i (row v g) S = ∑ j, v j * mulX j (row u g) S
  simp only [← row_mulX, row, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  rw [mulX_comm i j]
  ring

def quadratic (g : Coeff F I) (T : Finset I) (u : I → F) : F := row u (row u g) T

theorem quadratic_wellDefined (g : Coeff F I) (T : Finset I) (u v : I → F) (h : row u g = row v g) :
    quadratic g T u = quadratic g T v := by
  unfold quadratic
  rw [h,row_comm u v,h]

theorem quadratic_basis_zero (g : Coeff F I) (T : Finset I) (i : I) : quadratic g T (basis i) = 0 := by
  simp [quadratic,row_basis,mulX_square]

theorem quadratic_cross (g : Coeff F I) (S : Finset I) (i j : I) (hi : i ∉ S) (hj : j ∉ S) (hij : i ≠ j) :
    quadratic g (insert i (insert j S)) (basis i + basis j) = 2 * g S := by
  have H : mulX i (mulX j g) (insert i (insert j S)) = g S := by simp [mulX,hi,hj,hij,Ne.symm hij]
  simp only [quadratic,row_left_add,row_right_add,row_basis,mulX_square,Pi.add_apply,Pi.zero_apply,zero_add,add_zero]
  rw [mulX_comm j i,H]
  ring

theorem nonzero_quadratic (g : Coeff F I) (S : Finset I) (i j : I) (hi : i ∉ S) (hj : j ∉ S) (hij : i ≠ j)
    (hg : g S ≠ 0) (h2 : (2:F) ≠ 0) :
    (∀ k, quadratic g (insert i (insert j S)) (basis k) = 0) ∧
    quadratic g (insert i (insert j S)) (basis i + basis j) ≠ 0 := by
  refine ⟨quadratic_basis_zero g _,?_⟩
  rw [quadratic_cross g S i j hi hj hij]
  exact mul_ne_zero h2 hg

end Perm

#print axioms Perm.basis
#print axioms Perm.row_basis
#print axioms Perm.row_left_add
#print axioms Perm.row_right_add
#print axioms Perm.row_comm
#print axioms Perm.quadratic
#print axioms Perm.quadratic_wellDefined
#print axioms Perm.quadratic_basis_zero
#print axioms Perm.quadratic_cross
#print axioms Perm.nonzero_quadratic
