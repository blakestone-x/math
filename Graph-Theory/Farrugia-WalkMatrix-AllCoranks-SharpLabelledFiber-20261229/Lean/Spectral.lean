import Cyclic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Matrix.Hermitian
namespace WalkFiber
open Finset
open scoped BigOperators InnerProductSpace
open WithLp

noncomputable def scale {k:ℕ} (i:Cell k):ℝ:=Real.sqrt (cellWeight i)
theorem scale_pos {k:ℕ} (i:Cell k):0<scale i:=by cases i <;> norm_num [scale,cellWeight]
theorem scale_sq {k:ℕ} (i:Cell k):(scale i)^2=cellWeight i:=by
  unfold scale
  apply Real.sq_sqrt
  cases i <;> norm_num [cellWeight]

noncomputable def transformed (k:ℕ):Matrix (Cell k) (Cell k) ℝ:=
  fun i j=>scale i*quotient k (chosenFlag k-1) i j/scale j

theorem transformed_symmetric (k:ℕ) (i j:Cell k):transformed k i j=transformed k j i:=by
  unfold transformed
  have hi:scale i≠0:=(scale_pos i).ne'
  have hj:scale j≠0:=(scale_pos j).ne'
  field_simp [hi,hj]
  have h:=quotient_weighted_symmetric k (chosenFlag k-1) i j
  rw [←scale_sq i,←scale_sq j] at h
  linear_combination h

theorem transformed_hermitian (k:ℕ):(transformed k).IsHermitian:=by
  unfold Matrix.IsHermitian
  ext i j
  simp [Matrix.conjTranspose_apply,transformed_symmetric]

theorem transformed_lin_symmetric (k:ℕ):(transformed k).toEuclideanLin.IsSymmetric:=
  Matrix.isSymmetric_toEuclideanLin_iff.mpr (transformed_hermitian k)

noncomputable def startVec (k:ℕ):EuclideanSpace ℝ (Cell k):=toLp 2 (fun i=>scale i)

theorem transformed_no_eigen (k:ℕ) (hk:0<k) (lam:ℝ) (z:EuclideanSpace ℝ (Cell k))
    (he:(transformed k).toEuclideanLin z=lam • z) (ho:⟪startVec k,z⟫_ℝ=0):z=0:=by
  let x (i:Cell k):ℝ:=z i/scale i
  have he' (i:Cell k):mulVec (quotient k (chosenFlag k-1)) x i=lam*x i:=by
    have hh:=congrArg (fun y:EuclideanSpace ℝ (Cell k)=>y i) he
    rw [Matrix.toLpLin_apply] at hh
    change (∑ j,transformed k i j* z j)=lam*z i at hh
    unfold transformed at hh
    have heq:(∑ j,scale i*quotient k (chosenFlag k-1) i j/scale j*z j)=
        scale i*(∑ j,quotient k (chosenFlag k-1) i j*x j):=by
      rw [Finset.mul_sum]
      apply sum_congr rfl
      intro j hj
      unfold x
      ring
    rw [heq] at hh
    unfold mulVec
    have hi:scale i≠0:=(scale_pos i).ne'
    calc
      _=lam*z i/scale i:=(eq_div_iff hi).2 (by rw [mul_comm]; exact hh)
      _=lam*x i:=by unfold x; ring
  have ho':∑ i,cellWeight i*x i=0:=by
    have hh:∑ i,scale i*z i=0:=by
      have heq:⟪startVec k,z⟫_ℝ=∑ i,scale i*z i:=by
        rw [PiLp.inner_apply]
        apply sum_congr rfl
        intro i hi
        change z i*scale i=scale i*z i
        ring
      rw [←heq]
      exact ho
    have heq:(∑ i,cellWeight i*x i)=∑ i,scale i*z i:=by
      apply sum_congr rfl
      intro i hi
      unfold x
      rw [←scale_sq]
      have hn:scale i≠0:=(scale_pos i).ne'
      field_simp [hn]
    rw [heq,hh]
  have hx:=family_quotient_no_eigenvector k hk lam x he' ho'
  ext i
  have hh:=congrFun hx i
  change z i/scale i=0 at hh
  exact (div_eq_zero_iff.mp hh).resolve_right (scale_pos i).ne'

theorem transformed_quotient_cyclic (k:ℕ) (hk:0<k):
    krylovSpan (transformed k).toEuclideanLin (startVec k)=⊤:=
  symmetric_cyclic (transformed k).toEuclideanLin (startVec k) (transformed_lin_symmetric k) (transformed_no_eigen k hk)

end WalkFiber

#print axioms WalkFiber.scale_pos
#print axioms WalkFiber.scale_sq
#print axioms WalkFiber.transformed_symmetric
#print axioms WalkFiber.transformed_hermitian
#print axioms WalkFiber.transformed_lin_symmetric
#print axioms WalkFiber.transformed_no_eigen
#print axioms WalkFiber.transformed_quotient_cyclic
