import RootMatrix
namespace Paone
open Matrix
def zeroPair (b:ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![0,b;b,0]
def markedPair (b:ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![2,b;b,0]
def markedPairInv (b:ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![0,b;b,-2]
theorem zeroPair_inverse (b:ℚ) (hb:b^2=1) : zeroPair b*zeroPair b=1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [zeroPair,Matrix.mul_apply,Fin.sum_univ_two,pow_two] at * <;> assumption
theorem markedPair_inverse (b:ℚ) (hb:b^2=1) : markedPair b*markedPairInv b=1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [markedPair,markedPairInv,Matrix.mul_apply,Fin.sum_univ_two,pow_two] at * <;> linarith
def incidence (a d:ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![a,0;0,d]
theorem incidence_transpose (a d:ℚ) : (incidence a d).transpose=incidence a d := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl
theorem zeroPair_schur (a b d:ℚ) :
    -(incidence a d * zeroPair b * (incidence a d).transpose)=!![0,-a*b*d;-a*b*d,0] := by
  rw [incidence_transpose]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [incidence,zeroPair,mul_comm,mul_left_comm]
theorem markedPair_schur (a b d:ℚ) (hd:d^2=1) :
    -(incidence a d * markedPairInv b * (incidence a d).transpose)=!![0,-a*b*d;-a*b*d,2] := by
  rw [incidence_transpose]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [incidence,markedPairInv,mul_comm,mul_left_comm]
  all_goals nlinarith
end Paone

#print axioms Paone.zeroPair
#print axioms Paone.markedPair
#print axioms Paone.markedPairInv
#print axioms Paone.zeroPair_inverse
#print axioms Paone.markedPair_inverse
#print axioms Paone.incidence
#print axioms Paone.incidence_transpose
#print axioms Paone.zeroPair_schur
#print axioms Paone.markedPair_schur
