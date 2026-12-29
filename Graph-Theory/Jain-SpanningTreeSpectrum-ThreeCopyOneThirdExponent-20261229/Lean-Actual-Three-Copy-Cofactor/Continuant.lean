import ThreeCopy
namespace Jain
open Matrix
open scoped BigOperators

def tri {n:ℕ} (w:Fin n→ℤ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j=> if i=j then w i else if i.val+1=j.val ∨ j.val+1=i.val then -1 else 0

def tail {n:ℕ} (w:Fin (n+1)→ℤ) : Fin n→ℤ:=fun j=>w j.succ

def K : (n:ℕ)→(Fin n→ℤ)→ℤ
| 0,_=>1
| 1,w=>w 0
| n+2,w=>w 0*K (n+1) (tail w)-K n (tail (tail w))

theorem tri_tail {n:ℕ} (w:Fin (n+1)→ℤ) :
    (tri w).submatrix Fin.succ Fin.succ = tri (tail w) := by
  ext i j
  simp [tri,tail,Fin.ext_iff]

theorem tri_row_zero {n:ℕ} (w:Fin (n+2)→ℤ) (j:Fin n) :
    tri w 0 j.succ.succ=0 := by
  simp [tri,Fin.ext_iff]

theorem tri_zero_one {n:ℕ} (w:Fin (n+2)→ℤ) :
    tri w 0 (Fin.succ (0:Fin (n+1)))=-1 := by
  simp [tri]

def secondMinor {n:ℕ} (w:Fin (n+2)→ℤ) :=
  (tri w).submatrix Fin.succ ((Fin.succ (0:Fin (n+1))).succAbove)

theorem second_column_first {n:ℕ} (w:Fin (n+2)→ℤ) :
    secondMinor w 0 0=-1 := by
  simp [secondMinor,tri]

theorem second_column_rest {n:ℕ} (w:Fin (n+2)→ℤ) (i:Fin n) :
    secondMinor w i.succ 0=0 := by
  simp [secondMinor,tri,Fin.ext_iff]

theorem second_minor_tail {n:ℕ} (w:Fin (n+2)→ℤ) :
    (secondMinor w).submatrix Fin.succ Fin.succ = tri (tail (tail w)) := by
  ext i j
  have h : (Fin.succ (0:Fin (n+1))).succAbove j.succ=j.succ.succ :=
    Fin.succAbove_succ_of_lt _ _ (by simp)
  simp only [secondMinor,submatrix_apply,h]
  change tri w i.succ.succ j.succ.succ=tri (tail (tail w)) i j
  simp [tri,tail,Fin.ext_iff]

theorem secondMinor_det {n:ℕ} (w:Fin (n+2)→ℤ) :
    (secondMinor w).det=-(tri (tail (tail w))).det := by
  rw [det_succ_column_zero,Fin.sum_univ_succ]
  simp only [Fin.val_zero,pow_zero,one_mul,second_column_first,Fin.succAbove_zero,second_minor_tail]
  have hz : (∑ i:Fin n,(-1:ℤ)^(i.succ.val) * secondMinor w i.succ 0 *
      ((secondMinor w).submatrix i.succ.succAbove Fin.succ).det)=0 := by
    simp [second_column_rest]
  rw [hz]
  ring

theorem tri_det_recurrence {n:ℕ} (w:Fin (n+2)→ℤ) :
    (tri w).det=w 0*(tri (tail w)).det-(tri (tail (tail w))).det := by
  rw [det_succ_row_zero,Fin.sum_univ_succ,Fin.sum_univ_succ]
  have h00:tri w 0 0=w 0 := by simp [tri]
  simp only [Fin.val_zero,pow_zero,one_mul,h00,Fin.succAbove_zero,tri_tail,tri_zero_one]
  change w 0*(tri (tail w)).det+(((-1:ℤ)^1 * -1 * (secondMinor w).det)+_)=_
  rw [secondMinor_det]
  simp [tri_row_zero]
  ring
end Jain

#print axioms Jain.tri
#print axioms Jain.tail
#print axioms Jain.K
#print axioms Jain.tri_tail
#print axioms Jain.tri_row_zero
#print axioms Jain.tri_zero_one
#print axioms Jain.secondMinor
#print axioms Jain.second_column_first
#print axioms Jain.second_column_rest
#print axioms Jain.second_minor_tail
#print axioms Jain.secondMinor_det
#print axioms Jain.tri_det_recurrence
