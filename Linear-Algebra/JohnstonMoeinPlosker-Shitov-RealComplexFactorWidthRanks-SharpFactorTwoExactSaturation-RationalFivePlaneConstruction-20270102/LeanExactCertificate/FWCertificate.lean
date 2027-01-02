import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic

noncomputable section
namespace FactorWidth
open Matrix
open scoped Matrix

def X : Matrix (Fin 5) (Fin 5) ℤ :=
!![12500,-2025,2700,-2304,1728;
0,12500,0,0,0;
0,2700,10000,300,-9600;
0,0,-7500,6400,-4800;
0,-2880,6000,7680,4240]

def Y : Matrix (Fin 5) (Fin 5) ℤ :=
!![0,-2160,4500,5760,3180;
0,0,0,7500,-5625;
0,4500,3375,-2880,2160;
0,6000,0,5625,7500;
9375,2700,-3600,3072,-2304]

def D : ℤ := 15625

def B : Fin 5 → Matrix (Fin 3) (Fin 5) ℤ :=
![!![0,1,0,0,0;0,0,1,0,0;0,0,0,1,0],
!![12500,729,6000,0,0;500,81,0,180,0;12500,4329,0,0,10000],
!![0,1,0,0,0;-225,0,300,319,0;2500,0,-1632,0,1595],
!![3125,6816,24000,0,0;500,-519,0,180,0;6250,-5568,0,0,1875],
!![18750,11896,3375,0,0;375,392,0,135,0;-496875,-363844,0,0,202500]]

def upper : Fin 15 → Fin 5 × Fin 5 :=
![(0,0),(0,1),(0,2),(0,3),(0,4),(1,1),(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]

def coefficient (a b j : Fin 5) (k : Fin 3) : ℤ :=
  ![X a j * X b j,Y a j * Y b j,X a j * Y b j + Y a j * X b j] k

def M : Matrix (Fin 15) (Fin 15) ℤ := fun i j =>
  coefficient (upper i).1 (upper i).2 ((finProdFinEquiv : Fin 5 × Fin 3 ≃ Fin 15).symm j).1
    ((finProdFinEquiv : Fin 5 × Fin 3 ≃ Fin 15).symm j).2

def modInverse : Matrix (Fin 15) (Fin 15) (ZMod 101) :=
!![37,91,18,87,0,98,74,0,0,0,59,0,22,0,0;
0,0,0,0,0,77,33,95,93,71,20,70,33,44,77;
0,98,1,67,83,76,83,50,27,33,94,12,93,58,0;
0,30,0,0,0,56,66,1,24,0,0,0,0,0,0;
0,31,51,25,0,19,84,95,66,40,7,76,98,55,0;
0,98,0,6,0,1,74,47,76,33,29,12,67,16,0;
0,31,0,0,0,19,56,95,66,0,60,0,37,31,0;
0,13,7,43,0,89,0,7,13,0,51,0,68,0,0;
0,54,0,6,0,27,67,75,0,68,72,89,6,85,0;
0,57,66,100,0,19,1,95,63,0,18,32,37,35,0;
0,14,0,0,0,56,30,70,66,0,0,0,0,0,0;
0,33,0,95,0,100,67,55,13,68,72,89,34,85,0;
0,72,66,56,0,19,9,10,71,89,11,46,49,60,0;
0,14,0,0,0,56,21,19,26,0,0,0,0,0,0;
0,17,0,95,0,100,80,41,68,68,72,89,34,85,0]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem modInverse_correct : modInverse * M.map (Int.castRingHom (ZMod 101)) = 1 := by
  ext i j
  revert i j
  decide

theorem integer_det_nonzero : M.det≠0 := by
  intro h
  have hh := congrArg Matrix.det modInverse_correct
  rw [Matrix.det_mul,Matrix.det_one] at hh
  change modInverse.det * ((Int.castRingHom (ZMod 101)).mapMatrix M).det = 1 at hh
  rw [← RingHom.map_det, h, map_zero,mul_zero] at hh
  exact (by decide : (0:ZMod 101)≠1) hh

theorem gramX : X*Xᵀ+Y*Yᵀ=D^2 • (1 : Matrix (Fin 5) (Fin 5) ℤ) := by
  ext i j
  revert i j
  decide

theorem gramY : Y*Xᵀ=X*Yᵀ := by
  ext i j
  revert i j
  decide

theorem annihilateX (j : Fin 5) (i : Fin 3) : ∑ a : Fin 5,B j i a*X a j=0 := by
  revert j i
  decide

theorem annihilateY (j : Fin 5) (i : Fin 3) : ∑ a : Fin 5,B j i a*Y a j=0 := by
  revert j i
  decide

end FactorWidth

#print axioms FactorWidth.X
#print axioms FactorWidth.Y
#print axioms FactorWidth.D
#print axioms FactorWidth.B
#print axioms FactorWidth.upper
#print axioms FactorWidth.coefficient
#print axioms FactorWidth.M
#print axioms FactorWidth.modInverse
#print axioms FactorWidth.modInverse_correct
#print axioms FactorWidth.integer_det_nonzero
#print axioms FactorWidth.gramX
#print axioms FactorWidth.gramY
#print axioms FactorWidth.annihilateX
#print axioms FactorWidth.annihilateY
