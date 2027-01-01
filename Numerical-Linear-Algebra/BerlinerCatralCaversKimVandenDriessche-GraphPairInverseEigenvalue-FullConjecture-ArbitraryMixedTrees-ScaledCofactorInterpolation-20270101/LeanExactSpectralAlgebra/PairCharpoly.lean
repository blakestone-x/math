import PairRootCofactor
open Matrix
open scoped BigOperators

namespace GraphPair
open Polynomial
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R]
theorem companion_charpoly (A B : Matrix ι ι R) :
    (companion A B).charpoly =
      (pencil (A.map (C : R→+* R[X])) (B.map (C : R→+* R[X])) (X : R[X])).det := by
  unfold Matrix.charpoly
  have he : (companion A B).charmatrix =
      (X : R[X])•1 - companion (A.map (C : R→+* R[X])) (B.map (C : R→+* R[X])) := by
    ext i j
    rcases i with i|i <;> rcases j with j|j <;>
      simp [Matrix.charmatrix_apply,companion,Matrix.diagonal_apply,Matrix.one_apply]
  rw [he,companion_det]
end GraphPair

#print axioms GraphPair.companion_charpoly
