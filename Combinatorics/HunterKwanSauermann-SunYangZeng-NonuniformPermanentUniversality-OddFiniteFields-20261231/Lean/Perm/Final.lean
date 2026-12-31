import Perm.ZeroCount
import Perm.Recurrence
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

theorem distinct_columns_bound [Fintype F] [DecidableEq F] (g : Coeff F I) (S : Finset I)
    (i j : I) (hi : i ∉ S) (hj : j ∉ S) (hij : i ≠ j) (hg : g S ≠ 0) (h2 : (2:F) ≠ 0) :
    ((Finset.univ.image (imageColumn g)).card) * Fintype.card F ≤
      2 * Fintype.card F ^ Module.finrank F (multiplication g).range := by
  classical
  obtain ⟨hz,hn⟩ := range_nonzero_quadratic g S i j hi hj hij hg h2
  have H := rangeQuadratic_density g (insert i (insert j S)) _ hn
  rw [Module.card_eq_pow_finrank (K:=F) (V:=(multiplication g).range)] at H
  refine le_trans (Nat.mul_le_mul_right _ (Finset.card_le_card ?_)) H
  intro x hx
  obtain ⟨k,_,rfl⟩ := Finset.mem_image.mp hx
  simp [hz]

def Hessian (g : Coeff F I) (i j : I) : F := if i = j then 0 else g ((Finset.univ.erase i).erase j)

theorem Hessian_symmetric (g : Coeff F I) (i j : I) : Hessian g i j = Hessian g j i := by
  simp [Hessian,eq_comm,erase_comm]

theorem Hessian_coefficient (g : Coeff F I) (i j : I) :
    mulX i (mulX j g) Finset.univ = Hessian g i j := by
  by_cases h : i = j
  · subst j; simp [Hessian,mulX_square]
  · simp [Hessian,mulX,h,Ne.symm h]

theorem two_rows_bilinear (g : Coeff F I) (u v : I → F) :
    row u (row v g) Finset.univ = ∑ i, ∑ j, u i * Hessian g i j * v j := by
  change ∑ i, u i * mulX i (row v g) Finset.univ = _
  simp only [← row_mulX, row, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [mulX_comm j i,Hessian_coefficient]
  ring

theorem square_permanent_bilinear (as : List (I → F)) (u v : I → F) :
    minor (u :: v :: as) Finset.univ = ∑ i, ∑ j, u i * Hessian (product as) i j * v j := by
  rw [← expansion]
  exact two_rows_bilinear _ _ _

theorem Hessian_column (g : Coeff F I) (i j : I) : mulX i g (Finset.univ.erase j) = Hessian g i j := by
  by_cases h : i = j
  · subst j; simp [Hessian,mulX]
  · simp [Hessian,mulX,h,erase_comm]

end Perm

#print axioms Perm.distinct_columns_bound
#print axioms Perm.Hessian
#print axioms Perm.Hessian_symmetric
#print axioms Perm.Hessian_coefficient
#print axioms Perm.two_rows_bilinear
#print axioms Perm.square_permanent_bilinear
#print axioms Perm.Hessian_column
