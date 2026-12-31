import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic
namespace VanWerde
open scoped Matrix BigOperators

def Sym (a b c : ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![a,b;b,c]
def Rot (r s : ℚ) : Matrix (Fin 2) (Fin 2) ℚ := !![r,-s;s,r]
def Xreal (a b c r s : ℚ) : ℚ := (r^2-s^2)*(a-c)+4*r*s*b
def Ximag (a b c r s : ℚ) : ℚ := (r^2-s^2)*2*b-2*r*s*(a-c)

theorem conjugation (a b c r s : ℚ) (h : r^2+s^2=1) :
    (Rot r s)ᵀ * Sym a b c * Rot r s =
    Sym ((a+c+Xreal a b c r s)/2) (Ximag a b c r s/2)
      ((a+c-Xreal a b c r s)/2) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Rot, Sym, Xreal, Ximag, Matrix.mul_apply, Fin.sum_univ_two] <;>
    ring_nf <;> nlinarith [congrArg (fun t : ℚ => a*t) h, congrArg (fun t : ℚ => c*t) h]

theorem rotation_orthogonal (r s : ℚ) (h : r^2+s^2=1) :
    (Rot r s)ᵀ * Rot r s = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Rot, Matrix.mul_apply, Fin.sum_univ_two] <;> nlinarith

def Primitive (R S L : ℤ) : Prop := ¬ (2∣R ∧ 2∣S ∧ 2∣L)

theorem square_mod_four (a : ℤ) : a^2%4 = if a%2=0 then 0 else 1 := by
  rcases Int.even_or_odd' a with ⟨k,h|h⟩
  · rw [h]
    have H : (2*k)^2=4*(k*k) := by ring
    rw [H]
    simp
  · rw [h]
    have H : (2*k+1)^2=4*(k*k+k)+1 := by ring
    rw [H]
    omega

theorem primitive_odd (R S L : ℤ) (norm : R^2+S^2=L^2) (pr : Primitive R S L) : L%2=1 := by
  have hn : (R^2+S^2)%4=L^2%4 := congrArg (fun t : ℤ => t%4) norm
  rw [Int.add_emod] at hn
  rw [square_mod_four, square_mod_four, square_mod_four] at hn
  by_contra hL
  have hLe : L%2=0 := by omega
  rw [hLe] at hn
  by_cases hR : R%2=0 <;> by_cases hS : S%2=0 <;> simp [hR,hS] at hn
  exact pr ⟨by omega,by omega,by omega⟩

theorem normalized_parities (R S L : ℤ) (norm : R^2+S^2=L^2) (hL : L%2=1) :
    (R^2-S^2)%2=1 ∧ (2*R*S)%2=0 ∧ L^2%2=1 := by
  have hl := square_mod_four L
  simp [show L%2≠0 by omega] at hl
  have hr := square_mod_four R
  have hs := square_mod_four S
  have hn : (R^2+S^2)%4=L^2%4 := congrArg (fun t : ℤ => t%4) norm
  rw [Int.add_emod, hr, hs, hl] at hn
  have H : (R^2-S^2)%2=(R^2%4-S^2%4)%2 := by omega
  rw [H,hr,hs]
  by_cases hR : R%2=0 <;> by_cases hS : S%2=0 <;> simp [hR,hS] at hn ⊢
  all_goals constructor
  all_goals first | omega | (rw [show 2*R*S=2*(R*S) by ring]; omega)

end VanWerde

#print axioms VanWerde.conjugation
#print axioms VanWerde.rotation_orthogonal
#print axioms VanWerde.square_mod_four
#print axioms VanWerde.primitive_odd
#print axioms VanWerde.normalized_parities
