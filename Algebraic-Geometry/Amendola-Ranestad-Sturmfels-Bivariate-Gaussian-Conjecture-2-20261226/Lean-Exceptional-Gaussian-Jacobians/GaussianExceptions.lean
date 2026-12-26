import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
open scoped Matrix BigOperators
namespace GaussianExceptions
abbrev F := ZMod 101
structure Component where
  x : ℤ
  y : ℤ
  a : ℤ
  b : ℤ
  c : ℤ
deriving DecidableEq
def components : List Component :=
  [⟨0,0,1,0,2⟩, ⟨1,2,3,1,1⟩, ⟨-2,1,2,-1,3⟩, ⟨3,-1,4,1,2⟩, ⟨-1,-3,1,0,5⟩]

/- Structural recursion on a sufficient total-degree budget. -/
def moment (p : Component) : Nat → Nat → Nat → ℤ
  | 0, 0, 0 => 1
  | 0, _, _ => 0
  | _+1, 0, 0 => 1
  | f+1, 0, j+1 => p.y*moment p f 0 j +
      if j=0 then 0 else (j:ℤ)*p.c*moment p f 0 (j-1)
  | f+1, i+1,j => p.x*moment p f i j +
      (if i=0 then 0 else (i:ℤ)*p.a*moment p f (i-1) j) +
      (if j=0 then 0 else (j:ℤ)*p.b*moment p f i (j-1))

theorem moment_stable (p : Component) (f i j : Nat) (h : i+j ≤ f) :
    moment p f i j = moment p (f+1) i j := by
  induction f generalizing i j with
  | zero =>
    have hi : i=0 := by omega
    have hj : j=0 := by omega
    subst i; subst j
    rfl
  | succ f ih =>
    cases i with
    | zero =>
      cases j with
      | zero => rfl
      | succ j =>
        simp only [moment]
        rw [ih 0 j (by omega), ih 0 (j-1) (by omega)]
    | succ i =>
      simp only [moment]
      rw [ih i j (by omega), ih (i-1) j (by omega), ih i (j-1) (by omega)]

theorem moment_fuel_irrelevant (p : Component) (f g i j : Nat)
    (hf : i+j ≤ f) (hg : f ≤ g) : moment p f i j = moment p g i j := by
  induction g, hg using Nat.le_induction with
  | base => rfl
  | succ g hg ih =>
    rw [← moment_stable p g i j (by omega), ih]

def cols (d : Nat) : List (Nat×Nat) :=
  (List.range (d+1)).flatMap (fun h => (List.range (h+1)).map (fun i => (i,h-i)))
def lowerMoment (p : Component) (f i j u v : Nat) : ℤ :=
  if u ≤ i ∧ v ≤ j then moment p f (i-u) (j-v) else 0
def derivative (p : Component) (f i j row : Nat) : ℤ :=
  match row with
  | 0 => moment p f i j
  | 1 => (i:ℤ)*lowerMoment p f i j 1 0
  | 2 => (j:ℤ)*lowerMoment p f i j 0 1
  | 3 => (i*(i-1)/2 : Nat)*lowerMoment p f i j 2 0
  | 4 => (i:ℤ)*(j:ℤ)*lowerMoment p f i j 1 1
  | _ => (j*(j-1)/2 : Nat)*lowerMoment p f i j 0 2
def minorInt (d n : Nat) : Matrix (Fin n) (Fin n) ℤ :=
  fun r s =>
    let p := components[r.val / 6]?.getD ⟨0,0,0,0,0⟩
    let ij := (cols d)[s.val]?.getD (0,0)
    derivative p d ij.1 ij.2 (r.val%6)
def minor (d n : Nat) : Matrix (Fin n) (Fin n) F :=
    fun i j => (minorInt d n i j:F)

theorem det_ne_zero_of_right_inverse {n : Nat}
    (A B : Matrix (Fin n) (Fin n) F) (h : A*B=1) : A.det ≠ 0 := by
  intro hz
  have hd := congrArg Matrix.det h
  rw [Matrix.det_mul,hz,zero_mul,Matrix.det_one] at hd
  exact (by decide : (0:F) ≠ 1) hd

def castMat {n : Nat} (A : Matrix (Fin n) (Fin n) ℤ) : Matrix (Fin n) (Fin n) F := fun i j => (A i j:F)

theorem mod_certificate {n : Nat} (A B : Matrix (Fin n) (Fin n) ℤ)
    (h : ∀ i j, (∑ k : Fin n, A i k * B k j) % 101 = (if i=j then 1 else 0)) :
    castMat A * castMat B = 1 := by
  ext i j
  rw [Matrix.mul_apply,Matrix.one_apply]
  simp only [castMat]
  simp_rw [← Int.cast_mul, ← Int.cast_sum]
  rw [← ZMod.intCast_mod _ 101]
  have hh : (∑ k : Fin n, A i k*B k j) % ((101:Nat):ℤ) = (if i=j then 1 else 0) := h i j
  rw [hh]
  split_ifs <;> simp


def mat10Rows : List (List ℤ) := [[1,0,0,2,0,1,0,0,0,0],
[0,0,1,0,0,0,0,2,0,3],
[0,1,0,0,0,0,6,0,1,0],
[0,0,0,0,0,1,0,0,0,0],
[0,0,0,0,1,0,0,0,0,0],
[0,0,0,1,0,0,0,0,0,0],
[1,2,1,5,3,4,14,9,10,10],
[0,0,1,0,2,2,0,5,6,12],
[0,1,0,4,1,0,15,6,4,0],
[0,0,0,0,0,1,0,0,2,3]]
def mat10 : Matrix (Fin 10) (Fin 10) ℤ := fun i j => ((mat10Rows[i.val]?).getD [])[j.val]?.getD 0
def inv10Rows : List (List ℤ) := [[1,0,0,100,0,99,0,0,0,0],
[88,100,1,13,11,65,13,89,75,73],
[75,36,66,91,61,91,26,40,84,54],
[0,0,0,0,0,1,0,0,0,0],
[0,0,0,0,1,0,0,0,0,0],
[0,0,0,1,0,0,0,0,0,0],
[38,45,45,52,97,91,63,94,31,76],
[0,67,0,34,33,0,0,34,0,100],
[88,34,33,79,13,96,13,54,42,77],
[76,11,79,48,25,37,25,65,73,50]]
def inv10 : Matrix (Fin 10) (Fin 10) ℤ := fun i j => ((inv10Rows[i.val]?).getD [])[j.val]?.getD 0
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_0 : ∀ j : Fin 10, minorInt 3 10 0 j = mat10 0 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_0 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 0 k * inv10 k j) % 101 = (if (0:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_1 : ∀ j : Fin 10, minorInt 3 10 1 j = mat10 1 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_1 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 1 k * inv10 k j) % 101 = (if (1:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_2 : ∀ j : Fin 10, minorInt 3 10 2 j = mat10 2 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_2 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 2 k * inv10 k j) % 101 = (if (2:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_3 : ∀ j : Fin 10, minorInt 3 10 3 j = mat10 3 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_3 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 3 k * inv10 k j) % 101 = (if (3:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_4 : ∀ j : Fin 10, minorInt 3 10 4 j = mat10 4 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_4 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 4 k * inv10 k j) % 101 = (if (4:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_5 : ∀ j : Fin 10, minorInt 3 10 5 j = mat10 5 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_5 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 5 k * inv10 k j) % 101 = (if (5:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_6 : ∀ j : Fin 10, minorInt 3 10 6 j = mat10 6 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_6 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 6 k * inv10 k j) % 101 = (if (6:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_7 : ∀ j : Fin 10, minorInt 3 10 7 j = mat10 7 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_7 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 7 k * inv10 k j) % 101 = (if (7:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_8 : ∀ j : Fin 10, minorInt 3 10 8 j = mat10 8 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_8 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 8 k * inv10 k j) % 101 = (if (8:Fin 10)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat10_9 : ∀ j : Fin 10, minorInt 3 10 9 j = mat10 9 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv10_9 : ∀ j : Fin 10, (∑ k : Fin 10, mat10 9 k * inv10 k j) % 101 = (if (9:Fin 10)=j then 1 else 0) := by decide
theorem actual_mat10 : minorInt 3 10 = mat10 := by
  ext i j
  fin_cases i
  · exact mat10_0 j
  · exact mat10_1 j
  · exact mat10_2 j
  · exact mat10_3 j
  · exact mat10_4 j
  · exact mat10_5 j
  · exact mat10_6 j
  · exact mat10_7 j
  · exact mat10_8 j
  · exact mat10_9 j
theorem mod_inv10 : castMat mat10 * castMat inv10 = 1 := by
  apply mod_certificate
  intro i j
  fin_cases i
  · exact inv10_0 j
  · exact inv10_1 j
  · exact inv10_2 j
  · exact inv10_3 j
  · exact inv10_4 j
  · exact inv10_5 j
  · exact inv10_6 j
  · exact inv10_7 j
  · exact inv10_8 j
  · exact inv10_9 j
theorem minor10_mod_nonzero : (minor 3 10).det ≠ 0 := by
  change (castMat (minorInt 3 10)).det ≠ 0
  rw [actual_mat10]
  exact det_ne_zero_of_right_inverse _ _ mod_inv10
theorem minor10_int_nonzero : (minorInt 3 10).det ≠ 0 := by
  intro hz
  have h := RingHom.map_det (Int.castRingHom F) (minorInt 3 10)
  rw [hz,map_zero] at h
  exact minor10_mod_nonzero h.symm

def mat12Rows : List (List ℤ) := [[1,0,0,2,0,1,0,0,0,0,12,0],
[0,0,1,0,0,0,0,2,0,3,0,0],
[0,1,0,0,0,0,6,0,1,0,0,0],
[0,0,0,0,0,1,0,0,0,0,0,0],
[0,0,0,0,1,0,0,0,0,0,0,6],
[0,0,0,1,0,0,0,0,0,0,12,0],
[1,2,1,5,3,4,14,9,10,10,43,29],
[0,0,1,0,2,2,0,5,6,12,0,14],
[0,1,0,4,1,0,15,6,4,0,56,27],
[0,0,0,0,0,1,0,0,2,3,0,0],
[0,0,0,0,1,0,0,4,2,0,0,15],
[0,0,0,1,0,0,6,1,0,0,30,9]]
def mat12 : Matrix (Fin 12) (Fin 12) ℤ := fun i j => ((mat12Rows[i.val]?).getD [])[j.val]?.getD 0
def inv12Rows : List (List ℤ) := [[8,93,85,86,28,9,94,15,30,5,34,92],
[1,56,14,13,39,48,100,46,90,100,85,100],
[70,74,41,11,30,57,31,98,99,3,87,60],
[94,8,16,14,73,91,7,86,71,96,67,9],
[84,65,29,75,94,28,17,19,38,38,83,72],
[0,0,0,1,0,0,0,0,0,0,0,0],
[71,33,21,18,96,55,30,38,20,18,21,78],
[43,63,93,76,77,48,58,81,94,93,99,8],
[78,49,63,81,92,26,23,29,93,95,92,38],
[49,1,59,13,6,50,52,48,39,38,6,42],
[9,33,66,83,36,43,92,77,53,93,87,75],
[87,6,12,38,35,29,14,81,61,61,3,89]]
def inv12 : Matrix (Fin 12) (Fin 12) ℤ := fun i j => ((inv12Rows[i.val]?).getD [])[j.val]?.getD 0
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_0 : ∀ j : Fin 12, minorInt 4 12 0 j = mat12 0 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_0 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 0 k * inv12 k j) % 101 = (if (0:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_1 : ∀ j : Fin 12, minorInt 4 12 1 j = mat12 1 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_1 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 1 k * inv12 k j) % 101 = (if (1:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_2 : ∀ j : Fin 12, minorInt 4 12 2 j = mat12 2 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_2 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 2 k * inv12 k j) % 101 = (if (2:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_3 : ∀ j : Fin 12, minorInt 4 12 3 j = mat12 3 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_3 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 3 k * inv12 k j) % 101 = (if (3:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_4 : ∀ j : Fin 12, minorInt 4 12 4 j = mat12 4 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_4 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 4 k * inv12 k j) % 101 = (if (4:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_5 : ∀ j : Fin 12, minorInt 4 12 5 j = mat12 5 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_5 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 5 k * inv12 k j) % 101 = (if (5:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_6 : ∀ j : Fin 12, minorInt 4 12 6 j = mat12 6 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_6 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 6 k * inv12 k j) % 101 = (if (6:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_7 : ∀ j : Fin 12, minorInt 4 12 7 j = mat12 7 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_7 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 7 k * inv12 k j) % 101 = (if (7:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_8 : ∀ j : Fin 12, minorInt 4 12 8 j = mat12 8 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_8 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 8 k * inv12 k j) % 101 = (if (8:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_9 : ∀ j : Fin 12, minorInt 4 12 9 j = mat12 9 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_9 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 9 k * inv12 k j) % 101 = (if (9:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_10 : ∀ j : Fin 12, minorInt 4 12 10 j = mat12 10 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_10 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 10 k * inv12 k j) % 101 = (if (10:Fin 12)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat12_11 : ∀ j : Fin 12, minorInt 4 12 11 j = mat12 11 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv12_11 : ∀ j : Fin 12, (∑ k : Fin 12, mat12 11 k * inv12 k j) % 101 = (if (11:Fin 12)=j then 1 else 0) := by decide
theorem actual_mat12 : minorInt 4 12 = mat12 := by
  ext i j
  fin_cases i
  · exact mat12_0 j
  · exact mat12_1 j
  · exact mat12_2 j
  · exact mat12_3 j
  · exact mat12_4 j
  · exact mat12_5 j
  · exact mat12_6 j
  · exact mat12_7 j
  · exact mat12_8 j
  · exact mat12_9 j
  · exact mat12_10 j
  · exact mat12_11 j
theorem mod_inv12 : castMat mat12 * castMat inv12 = 1 := by
  apply mod_certificate
  intro i j
  fin_cases i
  · exact inv12_0 j
  · exact inv12_1 j
  · exact inv12_2 j
  · exact inv12_3 j
  · exact inv12_4 j
  · exact inv12_5 j
  · exact inv12_6 j
  · exact inv12_7 j
  · exact inv12_8 j
  · exact inv12_9 j
  · exact inv12_10 j
  · exact inv12_11 j
theorem minor12_mod_nonzero : (minor 4 12).det ≠ 0 := by
  change (castMat (minorInt 4 12)).det ≠ 0
  rw [actual_mat12]
  exact det_ne_zero_of_right_inverse _ _ mod_inv12
theorem minor12_int_nonzero : (minorInt 4 12).det ≠ 0 := by
  intro hz
  have h := RingHom.map_det (Int.castRingHom F) (minorInt 4 12)
  rw [hz,map_zero] at h
  exact minor12_mod_nonzero h.symm

def mat28Rows : List (List ℤ) := [[1,0,0,2,0,1,0,0,0,0,12,0,2,0,3,0,0,0,0,0,0,120,0,12,0,6,0,15],
[0,0,1,0,0,0,0,2,0,3,0,0,0,0,0,0,12,0,6,0,15,0,0,0,0,0,0,0],
[0,1,0,0,0,0,6,0,1,0,0,0,0,0,0,60,0,6,0,3,0,0,0,0,0,0,0,0],
[0,0,0,0,0,1,0,0,0,0,0,0,2,0,6,0,0,0,0,0,0,0,0,12,0,12,0,45],
[0,0,0,0,1,0,0,0,0,0,0,6,0,3,0,0,0,0,0,0,0,0,60,0,18,0,15,0],
[0,0,0,1,0,0,0,0,0,0,12,0,1,0,0,0,0,0,0,0,0,180,0,12,0,3,0,0],
[1,2,1,5,3,4,14,9,10,10,43,29,30,32,46,142,99,98,104,132,166,499,357,344,362,438,562,856],
[0,0,1,0,2,2,0,5,6,12,0,14,18,30,40,0,43,58,90,128,230,0,142,198,294,416,660,996],
[0,1,0,4,1,0,15,6,4,0,56,27,20,10,0,215,116,90,64,46,0,852,495,392,312,264,166,0],
[0,0,0,0,0,1,0,0,2,3,0,0,5,9,24,0,0,14,27,60,100,0,0,43,87,180,320,690],
[0,0,0,0,1,0,0,4,2,0,0,15,12,12,0,0,56,54,60,40,0,0,215,232,270,256,230,0],
[0,0,0,1,0,0,6,1,0,0,30,9,4,0,0,140,54,30,10,0,0,645,290,180,96,46,0,0],
[1,1,-2,4,-3,6,10,-10,10,-20,46,-32,34,-38,76,166,-132,114,-128,156,-312,856,-562,484,-458,536,-692,1384],
[0,0,1,0,1,-4,0,4,-6,18,0,10,-20,30,-80,0,46,-64,102,-152,380,0,166,-264,342,-512,780,-1872],
[0,1,0,2,-2,0,12,-6,6,0,40,-30,20,-20,0,230,-128,102,-76,76,0,996,-660,456,-384,312,-312,0],
[0,0,0,0,0,1,0,0,1,-6,0,0,4,-9,36,0,0,10,-30,60,-200,0,0,46,-96,204,-380,1140],
[0,0,0,0,1,0,0,2,-4,0,0,12,-12,18,0,0,40,-60,60,-80,0,0,230,-256,306,-304,380,0],
[0,0,0,1,0,0,3,-2,0,0,24,-9,6,0,0,100,-60,30,-20,0,0,690,-320,204,-114,76,0,0],
[1,-1,3,3,-2,13,-7,7,-7,63,25,-12,29,-24,345,-81,47,-43,129,-93,2043,331,-118,193,-138,687,-318,13029],
[0,0,1,0,-1,6,0,3,-4,39,0,-7,14,-21,252,0,25,-24,87,-96,1725,0,-81,94,-129,516,-465,12258],
[0,1,0,-2,3,0,9,-4,13,0,-28,21,-14,63,0,125,-48,87,-48,345,0,-486,235,-172,387,-186,2043,0],
[0,0,0,0,0,1,0,0,-1,9,0,0,3,-6,78,0,0,-7,21,-42,630,0,0,25,-36,174,-240,5175],
[0,0,0,0,1,0,0,-2,6,0,0,9,-8,39,0,0,-28,42,-42,252,0,0,125,-96,261,-192,1725,0],
[0,0,0,1,0,0,-3,3,0,0,18,-6,13,0,0,-70,42,-21,63,0,0,375,-120,174,-72,345,0,0],
[1,-3,-1,14,3,2,-72,-14,-6,-4,426,72,28,12,10,-2718,-426,-144,-56,-30,-26,18804,2718,852,288,140,78,76],
[0,0,1,0,-3,-2,0,14,6,6,0,-72,-28,-18,-16,0,426,144,84,48,50,0,-2718,-852,-432,-224,-150,-156],
[0,1,0,-6,-1,0,42,6,2,0,-288,-42,-12,-4,0,2130,288,84,24,10,0,-16308,-2130,-576,-168,-60,-26,0],
[0,0,0,0,0,1,0,0,-3,-3,0,0,14,9,12,0,0,-72,-42,-36,-40,0,0,426,216,168,120,150]]
def mat28 : Matrix (Fin 28) (Fin 28) ℤ := fun i j => ((mat28Rows[i.val]?).getD [])[j.val]?.getD 0
def inv28Rows : List (List ℤ) := [[50,82,32,46,35,12,61,22,82,95,53,92,58,81,24,37,99,89,56,78,71,35,14,15,79,6,5,2],
[64,77,45,68,31,96,59,95,58,8,88,24,47,88,79,60,84,43,97,38,89,16,80,71,36,88,73,63],
[4,67,99,40,30,50,81,34,1,60,96,21,83,78,15,63,18,33,63,71,16,69,51,97,72,22,4,63],
[34,93,7,25,72,90,33,66,36,85,39,2,31,98,47,74,96,59,27,82,41,96,0,75,77,90,30,23],
[11,14,93,35,12,34,23,32,61,64,2,54,71,97,74,0,7,56,37,75,74,46,54,58,60,52,0,16],
[0,86,100,52,14,8,58,69,29,46,82,31,11,18,19,80,17,81,85,76,55,43,80,90,48,13,0,7],
[8,49,71,67,6,27,57,40,51,95,72,100,10,42,36,99,80,77,47,14,91,49,97,8,80,60,15,60],
[55,93,19,35,92,21,80,30,42,50,37,78,23,36,96,12,39,8,62,62,31,61,41,12,83,46,41,80],
[84,10,6,41,71,22,26,39,12,56,99,57,43,34,53,33,95,37,83,82,94,71,9,21,67,16,24,61],
[60,40,0,29,66,43,65,91,85,67,99,68,63,12,70,6,31,96,10,3,42,14,55,42,4,91,36,88],
[63,67,29,49,1,30,55,51,3,93,17,97,20,18,86,44,71,44,87,37,100,71,8,71,78,33,74,89],
[90,23,47,94,65,37,19,14,25,79,69,40,50,78,30,26,90,95,63,27,22,10,37,94,81,33,94,47],
[100,88,40,90,88,57,44,28,74,19,100,61,30,41,87,77,7,96,12,17,94,88,4,20,16,24,51,45],
[9,22,30,2,71,97,95,72,35,45,23,97,33,56,64,86,89,41,81,48,58,60,96,40,85,19,27,49],
[92,16,86,0,100,7,11,59,25,16,76,62,29,81,71,55,79,77,34,74,82,38,100,100,36,54,29,48],
[32,96,45,65,52,75,22,94,64,48,67,17,13,33,49,58,98,60,64,61,23,12,29,79,71,3,39,47],
[55,80,48,41,91,100,72,84,38,58,42,75,18,76,51,98,21,61,67,27,35,65,74,23,91,92,6,8],
[17,98,83,23,58,75,99,100,75,81,61,67,25,57,4,25,84,24,5,36,11,68,97,14,56,4,80,95],
[43,77,56,49,16,38,47,43,55,36,6,23,57,67,72,11,40,45,52,56,31,2,85,51,3,75,100,57],
[35,80,21,66,10,41,95,51,27,47,15,6,44,44,7,76,9,19,71,54,83,2,46,96,58,13,75,89],
[0,42,58,22,28,18,9,46,100,70,81,67,83,1,44,92,96,5,66,3,47,100,62,39,44,12,50,73],
[94,50,60,86,33,100,0,21,6,75,71,67,53,79,99,57,39,15,83,78,37,23,63,99,73,5,47,59],
[87,31,39,56,20,80,85,50,29,90,71,77,92,56,5,31,70,76,2,54,3,61,23,38,37,40,78,78],
[61,70,20,89,60,15,59,17,0,5,71,90,46,25,19,70,67,19,85,10,53,36,29,88,52,11,86,66],
[87,2,65,22,74,4,10,53,8,88,22,32,38,100,51,34,16,19,74,89,50,24,83,54,94,98,23,0],
[14,95,60,74,12,67,57,19,29,56,55,59,37,58,93,80,70,42,76,48,52,16,77,92,18,92,48,93],
[41,88,38,19,100,36,71,24,89,8,68,59,87,65,17,50,64,34,95,76,71,65,94,30,9,79,82,96],
[80,67,44,12,62,71,7,83,86,74,51,90,42,3,8,35,51,28,96,62,23,57,35,48,78,56,12,68]]
def inv28 : Matrix (Fin 28) (Fin 28) ℤ := fun i j => ((inv28Rows[i.val]?).getD [])[j.val]?.getD 0
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_0 : ∀ j : Fin 28, minorInt 6 28 0 j = mat28 0 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_0 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 0 k * inv28 k j) % 101 = (if (0:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_1 : ∀ j : Fin 28, minorInt 6 28 1 j = mat28 1 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_1 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 1 k * inv28 k j) % 101 = (if (1:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_2 : ∀ j : Fin 28, minorInt 6 28 2 j = mat28 2 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_2 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 2 k * inv28 k j) % 101 = (if (2:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_3 : ∀ j : Fin 28, minorInt 6 28 3 j = mat28 3 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_3 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 3 k * inv28 k j) % 101 = (if (3:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_4 : ∀ j : Fin 28, minorInt 6 28 4 j = mat28 4 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_4 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 4 k * inv28 k j) % 101 = (if (4:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_5 : ∀ j : Fin 28, minorInt 6 28 5 j = mat28 5 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_5 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 5 k * inv28 k j) % 101 = (if (5:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_6 : ∀ j : Fin 28, minorInt 6 28 6 j = mat28 6 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_6 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 6 k * inv28 k j) % 101 = (if (6:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_7 : ∀ j : Fin 28, minorInt 6 28 7 j = mat28 7 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_7 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 7 k * inv28 k j) % 101 = (if (7:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_8 : ∀ j : Fin 28, minorInt 6 28 8 j = mat28 8 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_8 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 8 k * inv28 k j) % 101 = (if (8:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_9 : ∀ j : Fin 28, minorInt 6 28 9 j = mat28 9 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_9 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 9 k * inv28 k j) % 101 = (if (9:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_10 : ∀ j : Fin 28, minorInt 6 28 10 j = mat28 10 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_10 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 10 k * inv28 k j) % 101 = (if (10:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_11 : ∀ j : Fin 28, minorInt 6 28 11 j = mat28 11 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_11 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 11 k * inv28 k j) % 101 = (if (11:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_12 : ∀ j : Fin 28, minorInt 6 28 12 j = mat28 12 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_12 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 12 k * inv28 k j) % 101 = (if (12:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_13 : ∀ j : Fin 28, minorInt 6 28 13 j = mat28 13 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_13 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 13 k * inv28 k j) % 101 = (if (13:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_14 : ∀ j : Fin 28, minorInt 6 28 14 j = mat28 14 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_14 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 14 k * inv28 k j) % 101 = (if (14:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_15 : ∀ j : Fin 28, minorInt 6 28 15 j = mat28 15 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_15 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 15 k * inv28 k j) % 101 = (if (15:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_16 : ∀ j : Fin 28, minorInt 6 28 16 j = mat28 16 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_16 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 16 k * inv28 k j) % 101 = (if (16:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_17 : ∀ j : Fin 28, minorInt 6 28 17 j = mat28 17 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_17 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 17 k * inv28 k j) % 101 = (if (17:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_18 : ∀ j : Fin 28, minorInt 6 28 18 j = mat28 18 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_18 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 18 k * inv28 k j) % 101 = (if (18:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_19 : ∀ j : Fin 28, minorInt 6 28 19 j = mat28 19 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_19 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 19 k * inv28 k j) % 101 = (if (19:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_20 : ∀ j : Fin 28, minorInt 6 28 20 j = mat28 20 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_20 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 20 k * inv28 k j) % 101 = (if (20:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_21 : ∀ j : Fin 28, minorInt 6 28 21 j = mat28 21 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_21 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 21 k * inv28 k j) % 101 = (if (21:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_22 : ∀ j : Fin 28, minorInt 6 28 22 j = mat28 22 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_22 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 22 k * inv28 k j) % 101 = (if (22:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_23 : ∀ j : Fin 28, minorInt 6 28 23 j = mat28 23 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_23 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 23 k * inv28 k j) % 101 = (if (23:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_24 : ∀ j : Fin 28, minorInt 6 28 24 j = mat28 24 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_24 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 24 k * inv28 k j) % 101 = (if (24:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_25 : ∀ j : Fin 28, minorInt 6 28 25 j = mat28 25 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_25 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 25 k * inv28 k j) % 101 = (if (25:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_26 : ∀ j : Fin 28, minorInt 6 28 26 j = mat28 26 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_26 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 26 k * inv28 k j) % 101 = (if (26:Fin 28)=j then 1 else 0) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem mat28_27 : ∀ j : Fin 28, minorInt 6 28 27 j = mat28 27 j := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem inv28_27 : ∀ j : Fin 28, (∑ k : Fin 28, mat28 27 k * inv28 k j) % 101 = (if (27:Fin 28)=j then 1 else 0) := by decide
theorem actual_mat28 : minorInt 6 28 = mat28 := by
  ext i j
  fin_cases i
  · exact mat28_0 j
  · exact mat28_1 j
  · exact mat28_2 j
  · exact mat28_3 j
  · exact mat28_4 j
  · exact mat28_5 j
  · exact mat28_6 j
  · exact mat28_7 j
  · exact mat28_8 j
  · exact mat28_9 j
  · exact mat28_10 j
  · exact mat28_11 j
  · exact mat28_12 j
  · exact mat28_13 j
  · exact mat28_14 j
  · exact mat28_15 j
  · exact mat28_16 j
  · exact mat28_17 j
  · exact mat28_18 j
  · exact mat28_19 j
  · exact mat28_20 j
  · exact mat28_21 j
  · exact mat28_22 j
  · exact mat28_23 j
  · exact mat28_24 j
  · exact mat28_25 j
  · exact mat28_26 j
  · exact mat28_27 j
theorem mod_inv28 : castMat mat28 * castMat inv28 = 1 := by
  apply mod_certificate
  intro i j
  fin_cases i
  · exact inv28_0 j
  · exact inv28_1 j
  · exact inv28_2 j
  · exact inv28_3 j
  · exact inv28_4 j
  · exact inv28_5 j
  · exact inv28_6 j
  · exact inv28_7 j
  · exact inv28_8 j
  · exact inv28_9 j
  · exact inv28_10 j
  · exact inv28_11 j
  · exact inv28_12 j
  · exact inv28_13 j
  · exact inv28_14 j
  · exact inv28_15 j
  · exact inv28_16 j
  · exact inv28_17 j
  · exact inv28_18 j
  · exact inv28_19 j
  · exact inv28_20 j
  · exact inv28_21 j
  · exact inv28_22 j
  · exact inv28_23 j
  · exact inv28_24 j
  · exact inv28_25 j
  · exact inv28_26 j
  · exact inv28_27 j
theorem minor28_mod_nonzero : (minor 6 28).det ≠ 0 := by
  change (castMat (minorInt 6 28)).det ≠ 0
  rw [actual_mat28]
  exact det_ne_zero_of_right_inverse _ _ mod_inv28
theorem minor28_int_nonzero : (minorInt 6 28).det ≠ 0 := by
  intro hz
  have h := RingHom.map_det (Int.castRingHom F) (minorInt 6 28)
  rw [hz,map_zero] at h
  exact minor28_mod_nonzero h.symm

theorem positive_covariances : ∀ p ∈ components, 0 < p.a ∧ 0 < p.a*p.c-p.b^2 := by decide
end GaussianExceptions
#print axioms GaussianExceptions.moment_stable
#print axioms GaussianExceptions.moment_fuel_irrelevant
#print axioms GaussianExceptions.positive_covariances
#print axioms GaussianExceptions.mod_certificate
#print axioms GaussianExceptions.actual_mat10
#print axioms GaussianExceptions.mod_inv10
#print axioms GaussianExceptions.minor10_mod_nonzero
#print axioms GaussianExceptions.minor10_int_nonzero
#print axioms GaussianExceptions.actual_mat12
#print axioms GaussianExceptions.mod_inv12
#print axioms GaussianExceptions.minor12_mod_nonzero
#print axioms GaussianExceptions.minor12_int_nonzero
#print axioms GaussianExceptions.actual_mat28
#print axioms GaussianExceptions.mod_inv28
#print axioms GaussianExceptions.minor28_mod_nonzero
#print axioms GaussianExceptions.minor28_int_nonzero

