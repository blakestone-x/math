import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
namespace Perm
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open scoped BigOperators
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

abbrev Coeff (F I : Type*) := Finset I → F

def mulX (i : I) (g : Coeff F I) : Coeff F I := fun S => if i ∈ S then g (S.erase i) else 0

def row (a : I → F) (g : Coeff F I) : Coeff F I := fun S => ∑ i, a i * mulX i g S

def unit : Coeff F I := fun S => if S = ∅ then 1 else 0

def product : List (I → F) → Coeff F I
  | [] => unit
  | a :: as => row a (product as)

theorem mulX_square (i : I) (g : Coeff F I) : mulX i (mulX i g) = 0 := by
  funext S
  by_cases h : i ∈ S <;> simp [mulX, h]

theorem erase_comm (S : Finset I) (i j : I) : (S.erase i).erase j = (S.erase j).erase i := by
  ext x; simp only [Finset.mem_erase]; tauto
theorem mulX_comm (i j : I) (g : Coeff F I) : mulX i (mulX j g) = mulX j (mulX i g) := by
  by_cases h : i = j
  · subst j; rfl
  funext S
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [mulX, hi, hj, h, Ne.symm h, erase_comm]

theorem row_zero (a : I → F) : row a (0 : Coeff F I) = 0 := by
  funext S; simp [row, mulX]

theorem row_mulX (a : I → F) (i : I) (g : Coeff F I) : row a (mulX i g) = mulX i (row a g) := by
  funext S
  by_cases hi : i ∈ S
  · simp only [row, mulX, hi, if_true]
    apply Finset.sum_congr rfl
    intro j _
    by_cases h : i = j
    · subst j; simp
    · by_cases hj : j ∈ S <;> simp [hj, hi, h, Ne.symm h, erase_comm]
  · simp [row, mulX, hi]

def homogeneous (d : ℕ) (g : Coeff F I) : Prop := ∀ S, S.card ≠ d → g S = 0

theorem product_homogeneous (as : List (I → F)) : homogeneous as.length (product as) := by
  induction as with
  | nil => intro S h; simpa [product,unit] using h
  | cons a as ih =>
    intro S h
    simp only [product,row,List.length_cons] at *
    apply Finset.sum_eq_zero
    intro i _
    by_cases hi : i ∈ S
    · simp only [mulX,hi,if_true]
      rw [ih (S.erase i) (by rw [Finset.card_erase_of_mem hi]; have := Finset.card_pos.mpr ⟨i,hi⟩; omega),mul_zero]
    · simp [mulX,hi]

-- Evaluate the product at an enlarged support: distinct outside columns give independent pivots.
theorem coefficient_pivot (g : Coeff F I) (S : Finset I) (i j : I) (hi : i ∉ S) (hj : j ∉ S) :
    mulX j g (insert i S) = if j = i then g S else 0 := by
  by_cases h : j = i
  · subst j; simp [mulX, hi]
  · simp [mulX, hi, hj, h]

theorem independent_pivots (g : Coeff F I) (S : Finset I) (hg : g S ≠ 0)
    (c : I → F) (hs : ∀ i ∈ S, c i = 0) (hz : row c g = 0) : c = 0 := by
  funext i
  by_cases hi : i ∈ S
  · exact hs i hi
  · have H := congrFun hz (insert i S)
    change (∑ j, c j * mulX j g (insert i S)) = 0 at H
    have he : ∀ j ∈ (Finset.univ : Finset I), j ≠ i → c j * mulX j g (insert i S) = 0 := by
      intro j _ hji
      by_cases hj : j ∈ S
      · rw [hs j hj, zero_mul]
      · rw [coefficient_pivot g S i j hi hj, if_neg hji, mul_zero]
    rw [Finset.sum_eq_single i (fun j hj hji => he j hj hji) (by simp)] at H
    rw [coefficient_pivot g S i i hi hi, if_pos rfl] at H
    exact (mul_eq_zero.mp H).resolve_right hg

end Perm

#print axioms Perm.Coeff
#print axioms Perm.mulX
#print axioms Perm.row
#print axioms Perm.unit
#print axioms Perm.product
#print axioms Perm.mulX_square
#print axioms Perm.erase_comm
#print axioms Perm.mulX_comm
#print axioms Perm.row_zero
#print axioms Perm.row_mulX
#print axioms Perm.homogeneous
#print axioms Perm.product_homogeneous
#print axioms Perm.coefficient_pivot
#print axioms Perm.independent_pivots
