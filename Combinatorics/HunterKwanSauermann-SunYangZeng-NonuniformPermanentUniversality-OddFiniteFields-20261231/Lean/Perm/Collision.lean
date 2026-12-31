import Perm.Core
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedVariables false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

def merge (i j : I) (g : Coeff F I) : Coeff F I := fun S =>
  if j ∈ S then 0 else if i ∈ S then g S - g (insert j (S.erase i)) else g S

theorem merge_collision (i j : I) (hij : i ≠ j) (g : Coeff F I) :
    mulX i g = mulX j g ↔ merge i j g = 0 := by
  constructor
  · intro h
    funext S
    by_cases hj : j ∈ S
    · simp [merge,hj]
    by_cases hi : i ∈ S
    · have H := congrFun h (insert j S)
      have hh : (insert j S).erase i = insert j (S.erase i) := by
        ext x; simp [Finset.mem_erase]; by_cases hx : x = j <;> simp_all <;> exact fun h => by apply ‹_ ≠ _›; exact h.symm
      simpa [merge,hj,hi,mulX,hij,hh,sub_eq_zero,eq_comm] using H
    · have H := congrFun h (insert i S)
      simpa [merge,hj,hi,mulX,Ne.symm hij] using H
  · intro h
    funext S
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S
    · have H := congrFun h (S.erase j)
      have hh : insert j ((S.erase j).erase i) = S.erase i := by
        ext x; simp [Finset.mem_erase]; by_cases hx : x = j <;> simp_all <;> exact fun h => by apply ‹_ ≠ _›; exact h.symm
      simpa [merge,mulX,hi,hj,hij,hh,sub_eq_zero,eq_comm] using H
    · have H := congrFun h (S.erase i)
      simpa [merge,mulX,hi,hj,hij,Ne.symm hij] using H
    · have H := congrFun h (S.erase j)
      simpa [merge,mulX,hi,hj,hij,Ne.symm hij,eq_comm] using H
    · simp [mulX,hi,hj]

theorem merge_mulX_same (i j : I) (hij : i ≠ j) (g : Coeff F I) :
    merge i j (mulX i g) = mulX i (merge i j g) := by
  funext S
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [merge,mulX,hi,hj,hij,Ne.symm hij]

theorem merge_mulX_other (i j : I) (hij : i ≠ j) (g : Coeff F I) :
    merge i j (mulX j g) = -mulX i (merge i j g) := by
  funext S
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [merge,mulX,hi,hj,hij,Ne.symm hij]

theorem merge_mulX_rest (i j k : I) (hij : i ≠ j) (hki : k ≠ i) (hkj : k ≠ j)
    (g : Coeff F I) : merge i j (mulX k g) = mulX k (merge i j g) := by
  funext S
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> by_cases hk : k ∈ S <;>
    simp [merge,mulX,hi,hj,hk,hij,hki,hkj,Ne.symm hij,Ne.symm hki,Ne.symm hkj,erase_comm]
  congr 1
  ext x; simp [Finset.mem_erase]; by_cases hx : x = j <;> simp_all <;> exact fun h => by apply ‹_ ≠ _›; exact h.symm

def mergedRow (i j : I) (a : I → F) : I → F := fun k => if k = j then 0 else if k = i then a i - a j else a k

theorem merge_row (i j : I) (hij : i ≠ j) (a : I → F) (g : Coeff F I) :
    merge i j (row a g) = row (mergedRow i j a) (merge i j g) := by
  funext S
  have H : merge i j (row a g) S = ∑ k, a k * merge i j (mulX k g) S := by
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;>
      simp [merge,row,hi,hj,Finset.sum_sub_distrib,mul_sub]
  rw [H]
  let b := (Finset.univ : Finset I).erase i |>.erase j
  have splitSum (f : I → F) : ∑ k, f k = (∑ k ∈ b, f k) + f j + f i := by
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i), ← Finset.sum_erase_add _ _ (by simp [Ne.symm hij] : j ∈ (Finset.univ : Finset I).erase i)]
  rw [row,splitSum,splitSum]
  rw [merge_mulX_same i j hij,merge_mulX_other i j hij]
  have Hrest : ∑ k ∈ b, a k * merge i j (mulX k g) S = ∑ k ∈ b, mergedRow i j a k * mulX k (merge i j g) S := by
    apply Finset.sum_congr rfl
    intro k hk
    have hk' : k ≠ i ∧ k ≠ j := by simpa [b, and_comm] using hk
    rw [merge_mulX_rest i j k hij hk'.1 hk'.2]
    simp [mergedRow,hk'.1,hk'.2]
  rw [Hrest]
  simp [mergedRow,hij]
  ring

theorem merge_unit (i j : I) (hij : i ≠ j) : merge i j (unit : Coeff F I) = unit := by
  funext S
  by_cases hs : S = ∅
  · subst S; simp [merge,unit]
  · by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [merge,unit,hs,hi,hj]

theorem merge_product (i j : I) (hij : i ≠ j) (as : List (I → F)) :
    merge i j (product as) = product (as.map (mergedRow i j)) := by
  induction as with
  | nil => exact merge_unit i j hij
  | cons a as ih => simp [product,merge_row i j hij,ih]

theorem exact_collision (i j : I) (hij : i ≠ j) (as : List (I → F)) :
    mulX i (product as) = mulX j (product as) ↔ product (as.map (mergedRow i j)) = 0 := by
  rw [merge_collision i j hij,merge_product i j hij]

end Perm

#print axioms Perm.merge
#print axioms Perm.merge_collision
#print axioms Perm.merge_mulX_same
#print axioms Perm.merge_mulX_other
#print axioms Perm.merge_mulX_rest
#print axioms Perm.mergedRow
#print axioms Perm.merge_row
#print axioms Perm.merge_unit
#print axioms Perm.merge_product
#print axioms Perm.exact_collision
