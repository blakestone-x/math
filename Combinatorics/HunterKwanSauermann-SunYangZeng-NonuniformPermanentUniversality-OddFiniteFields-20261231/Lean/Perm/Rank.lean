import Perm.Expansion
import Mathlib.LinearAlgebra.Dimension.Finite
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

def multiplication (g : Coeff F I) : (I → F) →ₗ[F] Coeff F I where
  toFun a := row a g
  map_add' := fun a b => row_left_add a b g
  map_smul' c a := by
    funext S
    simp [row,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]

def imageColumn (g : Coeff F I) (i : I) : (multiplication g).range := ⟨mulX i g,⟨basis i,row_basis i g⟩⟩

theorem imageColumn_eq (g : Coeff F I) (i : I) : imageColumn g i = (multiplication g).rangeRestrict (basis i) := by
  apply Subtype.ext
  exact (row_basis i g).symm

theorem range_independent (g : Coeff F I) (S : Finset I) (hg : g S ≠ 0) :
    LinearIndependent F (fun i : {i : I // i ∉ S} => imageColumn g i) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc i
  have he := congrArg (fun x : (multiplication g).range => x.val (insert i.val S)) hc
  simp only [Submodule.coe_zero,Pi.zero_apply] at he
  change (↑(∑ j : {i : I // i ∉ S}, c j • imageColumn g j) : Coeff F I) (insert i.val S) = 0 at he
  change ((multiplication g).range.subtype (∑ j : {i : I // i ∉ S}, c j • imageColumn g j)) (insert i.val S) = 0 at he
  rw [map_sum] at he
  -- Evaluate the linear combination at the pivot coordinate.
  simp only [Submodule.subtype_apply,Submodule.coe_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,imageColumn] at he
  have he' : ∑ j : {i : I // i ∉ S}, c j * mulX j.val g (insert i.val S) = c i * g S := by
    rw [Finset.sum_eq_single i]
    · simp [coefficient_pivot g S _ _ i.property i.property]
    · intro j _ hji
      rw [coefficient_pivot g S _ _ i.property j.property,if_neg (fun h => hji (Subtype.ext h)),mul_zero]
    · simp
  rw [he'] at he
  exact (mul_eq_zero.mp he).resolve_right hg

theorem rank_lower (g : Coeff F I) (S : Finset I) (hg : g S ≠ 0) :
    Fintype.card I - S.card ≤ Module.finrank F (multiplication g).range := by
  classical
  have H := (range_independent g S hg).fintype_card_le_finrank
  rw [Fintype.card_subtype_compl, Fintype.card_coe] at H
  exact H

noncomputable def rangeQuadratic (g : Coeff F I) (T : Finset I) (u : (multiplication g).range) : F :=
  quadratic g T (Classical.choose u.property)

theorem rangeQuadratic_image (g : Coeff F I) (T : Finset I) (u : I → F) :
    rangeQuadratic g T ((multiplication g).rangeRestrict u) = quadratic g T u := by
  apply quadratic_wellDefined
  exact Classical.choose_spec ((multiplication g).rangeRestrict u).property

theorem range_nonzero_quadratic (g : Coeff F I) (S : Finset I) (i j : I) (hi : i ∉ S) (hj : j ∉ S)
    (hij : i ≠ j) (hg : g S ≠ 0) (h2 : (2:F) ≠ 0) :
    (∀ k, rangeQuadratic g (insert i (insert j S)) (imageColumn g k) = 0) ∧
    rangeQuadratic g (insert i (insert j S)) (imageColumn g i + imageColumn g j) ≠ 0 := by
  simp only [imageColumn_eq,← map_add,rangeQuadratic_image]
  exact nonzero_quadratic g S i j hi hj hij hg h2

theorem all_maximal_minors_zero_iff (as : List (I → F)) :
    product as = 0 ↔ ∀ S : Finset I, S.card = as.length → minor as S = 0 := by
  constructor
  · intro h S _; rw [← expansion,h]; rfl
  · intro h; funext S
    by_cases hs : S.card = as.length
    · rw [expansion,h S hs]; rfl
    · exact product_homogeneous as S hs

end Perm

#print axioms Perm.multiplication
#print axioms Perm.imageColumn
#print axioms Perm.imageColumn_eq
#print axioms Perm.range_independent
#print axioms Perm.rank_lower
#print axioms Perm.rangeQuadratic
#print axioms Perm.rangeQuadratic_image
#print axioms Perm.range_nonzero_quadratic
#print axioms Perm.all_maximal_minors_zero_iff
