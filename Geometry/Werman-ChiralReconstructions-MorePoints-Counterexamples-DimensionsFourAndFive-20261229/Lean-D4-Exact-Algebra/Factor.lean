import Singular
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
namespace Werman4
open Matrix
open scoped BigOperators

def J : Matrix (Fin 2) (Fin 2) ℝ := !![0,-1;1,0]

theorem factor_singular (P Q : Matrix (Fin 2) (Fin 3) ℝ) :
    det (Pᵀ*J*Q)=0 := by
  rw [det_fin_three]
  norm_num [J,Matrix.mul_apply,Fin.sum_univ_two,transpose_apply]
  ring

theorem skew_dot_zero (x : Fin 2 → ℝ) : x ⬝ᵥ (J *ᵥ x)=0 := by
  norm_num [J,Matrix.mulVec,dotProduct,Fin.sum_univ_two]
  ring

theorem equations_from_rows (P Q : Matrix (Fin 2) (Fin 3) ℝ) (d : Fin 7 → ℝ)
    (h : ∀ i : Fin 7, Q *ᵥ Bg i = (d i/r i) • (P *ᵥ Ug i)) :
    Equations (Pᵀ*J*Q) := by
  intro i
  have he : (∑ p : Fin 3, ∑ q : Fin 3, Ug i p * (Pᵀ*J*Q) p q * Bg i q)
      = Ug i ⬝ᵥ ((Pᵀ*J*Q) *ᵥ Bg i) := by
    simp only [dotProduct,Matrix.mulVec,Finset.mul_sum,mul_assoc]
  rw [he,←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose,h i,Matrix.mulVec_smul,dotProduct_smul,skew_dot_zero,smul_zero]

theorem factor_third_zero (P Q : Matrix (Fin 2) (Fin 3) ℝ)
    (R S : Matrix (Fin 3) (Fin 2) ℝ) (hP : P*R=1) (hQ : Q*S=1)
    (alpha : ℝ) (he : Pᵀ*J*Q=alpha•F0) :
    (∀ i : Fin 2, P i 2=0) ∧ (∀ i : Fin 2,Q i 2=0) := by
  have ht : Rᵀ*Pᵀ=(1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [←transpose_mul,hP,transpose_one]
  have hq : J*Q=Rᵀ*(alpha•F0) := by
    rw [←he]
    calc
      J*Q = (Rᵀ*Pᵀ)*J*Q := by rw [ht,one_mul]
      _ = Rᵀ*(Pᵀ*J*Q) := by simp [Matrix.mul_assoc]
  have hp : Pᵀ*J=(alpha•F0)*S := by
    rw [←he,Matrix.mul_assoc,hQ]
    simp
  constructor
  · intro i
    have h0 := congrFun (congrFun hp 2) 0
    have h1 := congrFun (congrFun hp 2) 1
    norm_num [Matrix.mul_apply,Fin.sum_univ_two,Fin.sum_univ_succ,J,F0,transpose_apply,Matrix.smul_apply] at h0 h1
    fin_cases i
    · exact h1
    · exact h0
  · intro i
    have h0 := congrFun (congrFun hq 0) 2
    have h1 := congrFun (congrFun hq 1) 2
    norm_num [Matrix.mul_apply,Fin.sum_univ_two,Fin.sum_univ_succ,J,F0,transpose_apply,Matrix.smul_apply] at h0 h1
    fin_cases i
    · exact h1
    · exact h0

def firstCols (P : Matrix (Fin 2) (Fin 3) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j => P i ⟨j.val,by omega⟩

def firstRows (R : Matrix (Fin 3) (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j => R ⟨i.val,by omega⟩ j

theorem truncate_right_inverse (P : Matrix (Fin 2) (Fin 3) ℝ) (R : Matrix (Fin 3) (Fin 2) ℝ)
    (h : P*R=1) (hz : ∀ i : Fin 2, P i 2=0) :
    firstCols P*firstRows R=1 := by
  ext i j
  have he := congrFun (congrFun h i) j
  norm_num [Matrix.mul_apply,Fin.sum_univ_succ,hz] at he
  -- explicit two-coordinate restriction
  change ∑ k : Fin 2, P i ⟨k.val,by omega⟩ * R ⟨k.val,by omega⟩ j = (1 : Matrix (Fin 2) (Fin 2) ℝ) i j
  rw [Fin.sum_univ_two]
  exact he

theorem row_truncate_U (P : Matrix (Fin 2) (Fin 3) ℝ) (hz : ∀ i : Fin 2, P i 2=0) (i : Fin 7) :
    P*ᵥ Ug i=firstCols P*ᵥ l i := by
  ext j
  simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,firstCols,l,hz]

theorem row_truncate_B (Q : Matrix (Fin 2) (Fin 3) ℝ) (hz : ∀ i : Fin 2, Q i 2=0) (i : Fin 7) :
    Q*ᵥ Bg i=firstCols Q*ᵥ l i := by
  ext j
  simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,firstCols,l,hz]
  have h0 : Bg i 0=Ug i 0 := by fin_cases i <;> norm_num [Ug,Bg]
  have h1 : Bg i 1=Ug i 1 := by fin_cases i <;> norm_num [Ug,Bg]
  rw [h0,h1]

theorem positive_ranktwo_factor_impossible (P Q : Matrix (Fin 2) (Fin 3) ℝ)
    (R S : Matrix (Fin 3) (Fin 2) ℝ) (hP : P*R=1) (hQ : Q*S=1)
    (d : Fin 7 → ℝ) (hd : ∀ i, 0<d i)
    (hrow : ∀ i : Fin 7, Q *ᵥ Bg i = (d i/r i) • (P *ᵥ Ug i)) : False := by
  obtain ⟨alpha,he⟩ := singular_equation_unique (Pᵀ*J*Q) (equations_from_rows P Q d hrow) (factor_singular P Q)
  obtain ⟨hp,hq⟩ := factor_third_zero P Q R S hP hQ alpha he
  have hinv := truncate_right_inverse P R hP hp
  have hinv' : firstRows R*firstCols P=1 := mul_eq_one_comm.mp hinv
  apply no_positive_diagonal (firstRows R*firstCols Q) d hd
  intro i
  have he' := hrow i
  rw [row_truncate_U P hp,row_truncate_B Q hq] at he'
  rw [←Matrix.mulVec_mulVec,he',Matrix.mulVec_smul,Matrix.mulVec_mulVec,hinv',one_mulVec]

end Werman4

#print axioms Werman4.factor_singular
#print axioms Werman4.skew_dot_zero
#print axioms Werman4.equations_from_rows
#print axioms Werman4.factor_third_zero
#print axioms Werman4.truncate_right_inverse
#print axioms Werman4.row_truncate_U
#print axioms Werman4.row_truncate_B
#print axioms Werman4.positive_ranktwo_factor_impossible
