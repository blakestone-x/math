import Drift
import Mathlib.Data.Complex.Basic
namespace HGM
open Matrix
open scoped ComplexOrder
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def Bilin (A : Mat (ι:=ι)) (x y : ι → ℝ) : ℝ := x ⬝ᵥ (A *ᵥ y)

noncomputable def PhysMat (C J : Mat (ι:=ι)) : Matrix ι ι ℂ :=
  C.map Complex.ofReal + (Complex.I/2) • J.map Complex.ofReal

noncomputable def Cvec (x y : ι → ℝ) : ι → ℂ := fun k => ⟨x k,y k⟩

omit [Fintype ι] [DecidableEq ι] in
theorem physical_entry_re (C J : Mat (ι:=ι)) (x y : ι → ℝ) (i j : ι) :
    (star (Cvec x y i) * PhysMat C J i j * Cvec x y j).re =
      x i * (C i j*x j) + y i*(C i j*y j) +
        (y i*(J i j*x j)-x i*(J i j*y j))/2 := by
  simp [Cvec,PhysMat,Complex.mul_re,Complex.mul_im]
  ring

omit [DecidableEq ι] in
theorem physical_expect_re (C J : Mat (ι:=ι)) (x y : ι → ℝ) :
    (star (Cvec x y) ⬝ᵥ (PhysMat C J *ᵥ Cvec x y)).re =
      Bilin C x x+Bilin C y y+(Bilin J y x-Bilin J x y)/2 := by
  unfold Bilin
  simp only [dotProduct,Matrix.mulVec,Pi.star_apply]
  simp_rw [Finset.mul_sum,Complex.re_sum,←mul_assoc,physical_entry_re]
  simp only [sub_div,Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_div]
  ring_nf

omit [DecidableEq ι] in
theorem bilin_transpose (A : Mat (ι:=ι)) (x y : ι → ℝ) :
    Bilin Aᵀ x y = Bilin A y x := by
  unfold Bilin
  rw [← Matrix.vecMul_transpose,transpose_transpose,dotProduct_comm]
  exact Matrix.dotProduct_mulVec _ _ _ |>.symm

end HGM

#print axioms HGM.physical_entry_re
#print axioms HGM.physical_expect_re
#print axioms HGM.bilin_transpose
