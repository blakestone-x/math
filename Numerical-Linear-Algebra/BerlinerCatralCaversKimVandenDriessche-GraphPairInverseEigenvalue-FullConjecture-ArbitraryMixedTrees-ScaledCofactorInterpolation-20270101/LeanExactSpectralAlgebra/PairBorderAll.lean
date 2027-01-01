import PairBorder
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [Field K]
theorem border_leaf_cofactor (Q : Matrix ι ι K) (v : ι) (w q : K) :
    (border Q v w q).adjugate (Sum.inr ()) (Sum.inr ()) = Q.det := by
  classical
  rw [adjugate_apply]
  have he : (border Q v w q).updateRow (Sum.inr ()) (Pi.single (Sum.inr ()) 1) =
      fromBlocks Q (edgeCol v w) (0 : Matrix Unit ι K) (1 : Matrix Unit Unit K) := by
    ext i j
    rcases i with i|i <;> rcases j with j|j
    · simp [border,Matrix.updateRow]
    · simp [border,Matrix.updateRow]
    · cases i; simp [Matrix.updateRow]
    · cases i; cases j; simp [Matrix.updateRow]
  rw [he,det_fromBlocks_zero₂₁,det_one,mul_one]
omit [Fintype ι] in
theorem border_shift (Q : Matrix ι ι K) (v : ι) (w q r : K) :
    border Q v w (q+r) = border Q v w q + single (Sum.inr ()) (Sum.inr ()) r := by
  ext i j
  rcases i with i|i <;> rcases j with j|j <;>
    simp [border,scalarBlock]
theorem border_det (Q : Matrix ι ι K) (v : ι) (w q : K) :
    (border Q v w q).det = q*Q.det-w^2*Q.adjugate v v := by
  by_cases hq : q=0
  · subst q
    have h := border_det_nonzero Q v w 1 one_ne_zero
    have he := border_shift Q v w 0 1
    rw [zero_add] at he
    rw [he,diagonal_update_det,border_leaf_cofactor] at h
    linear_combination h
  · exact border_det_nonzero Q v w q hq
end GraphPair

#print axioms GraphPair.border_leaf_cofactor
#print axioms GraphPair.border_shift
#print axioms GraphPair.border_det
