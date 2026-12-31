import Perm.Collision
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

theorem row_support_sum (a : I → F) (g : Coeff F I) (S : Finset I) :
    row a g S = ∑ k ∈ S, a k * g (S.erase k) := by
  simp only [row,mulX,mul_ite,mul_zero]
  rw [← Finset.sum_filter]
  simp

def reduce (j : I) (g : Coeff F I) : Coeff F {k : I // k ≠ j} := fun S => g (S.map (Function.Embedding.subtype _))

theorem reduce_row (j : I) (a : I → F) (g : Coeff F I) :
    reduce j (row a g) = row (fun k : {k : I // k ≠ j} => a k) (reduce j g) := by
  funext S
  simp only [reduce,row_support_sum,Finset.sum_map,Function.Embedding.subtype_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.map_erase]; rfl

theorem reduce_unit (j : I) : reduce j (unit : Coeff F I) = unit := by
  funext S; simp [reduce,unit]

theorem reduce_product (j : I) (as : List (I → F)) :
    reduce j (product as) = product (as.map (fun a => fun k : {k : I // k ≠ j} => a k)) := by
  induction as with
  | nil => exact reduce_unit j
  | cons a as ih => simp [product,reduce_row,ih]

theorem zero_iff_reduce (j : I) (g : Coeff F I) (h : ∀ S, j ∈ S → g S = 0) :
    g = 0 ↔ reduce j g = 0 := by
  constructor
  · intro h0; subst g; rfl
  · intro h0; funext S
    by_cases hj : j ∈ S
    · exact h S hj
    · have H := congrFun h0 (S.subtype (fun k => k ≠ j))
      have hmap : (S.subtype (fun k => k ≠ j)).map (Function.Embedding.subtype _) = S := by
        ext x
        simp [Finset.mem_map,Finset.mem_subtype]
        intro hx h; subst x; contradiction
      simpa [reduce,hmap] using H

theorem reduced_collision (i j : I) (hij : i ≠ j) (as : List (I → F)) :
    mulX i (product as) = mulX j (product as) ↔
    product (as.map (fun a => fun k : {k : I // k ≠ j} => if k.val = i then a i - a j else a k)) = 0 := by
  rw [merge_collision i j hij,zero_iff_reduce j _ (by intro S h; simp [merge,h]),merge_product i j hij,reduce_product]
  rw [List.map_map]
  have he : ((fun (a : I → F) (k : {k : I // k ≠ j}) => a k) ∘ mergedRow i j) =
      (fun a k => if k.val = i then a i - a j else a k) := by
    funext a k
    simp [Function.comp_def, mergedRow,k.property]
  rw [he]

end Perm

#print axioms Perm.row_support_sum
#print axioms Perm.reduce
#print axioms Perm.reduce_row
#print axioms Perm.reduce_unit
#print axioms Perm.reduce_product
#print axioms Perm.zero_iff_reduce
#print axioms Perm.reduced_collision
