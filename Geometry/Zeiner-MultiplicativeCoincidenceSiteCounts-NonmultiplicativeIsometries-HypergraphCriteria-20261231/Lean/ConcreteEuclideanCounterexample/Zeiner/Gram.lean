import Zeiner.Lattice
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace Zeiner
open scoped BigOperators Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def rationalReal (B : Matrix ι ι ℚ) : Matrix ι ι ℝ := fun i j=>B i j

theorem gram_diagonal_equation (B : Matrix ι ι ℚ) (lam : ι→ℝ)
    (h : (rationalReal B)ᵀ*Matrix.diagonal lam*rationalReal B=Matrix.diagonal lam) (j : ι) :
    ∑ i, (B i j:ℝ)^2*lam i=lam j := by
  have H := congrArg (fun M : Matrix ι ι ℝ=>M j j) h
  change ((rationalReal B)ᵀ*Matrix.diagonal lam*rationalReal B) j j=Matrix.diagonal lam j j at H
  rw [Matrix.diagonal_apply_eq,Matrix.mul_apply] at H
  simp only [Matrix.mul_diagonal,Matrix.transpose_apply,rationalReal] at H
  convert H using 1
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem rational_gram_only_signs (B : Matrix ι ι ℚ) (lam : ι→ℝ)
    (hl : LinearIndependent ℚ lam)
    (h : (rationalReal B)ᵀ*Matrix.diagonal lam*rationalReal B=Matrix.diagonal lam) :
    ∃ e : ι→Bool, B=Matrix.diagonal (fun i=>sgn (e i)) := by
  classical
  have HB : ∀ i j, (B i j)^2=(if i=j then 1 else 0 : ℚ) := by
    intro i j
    have H := gram_diagonal_equation B lam h j
    have H0 : ∑ k∈(Finset.univ:Finset ι), ((B k j)^2-(if k=j then 1 else 0:ℚ)) • lam k=0 := by
      simp only [sub_smul,Finset.sum_sub_distrib]
      have hA : ∑ k, ((B k j)^2) • lam k=lam j := by
        convert H using 1
        apply Finset.sum_congr rfl
        intro k hk
        simp [Rat.smul_def]
      rw [hA]
      have hB : ∑ k∈(Finset.univ:Finset ι), (if k=j then (1:ℚ) else 0) • lam k=lam j := by
        simp [ite_smul]
      rw [hB,sub_self]
    have Hk := (linearIndependent_iff'.mp hl) Finset.univ
      (fun k=> (B k j)^2-(if k=j then 1 else 0:ℚ)) H0 i (Finset.mem_univ i)
    exact sub_eq_zero.mp Hk
  let e : ι→Bool := fun i=>decide (B i i= -1)
  refine ⟨e,?_⟩
  ext i j
  by_cases hij : i=j
  · subst j
    rw [Matrix.diagonal_apply_eq]
    have HD : (B i i)^2=1 := by simpa using HB i i
    have HH : (B i i-1)*(B i i+1)=0 := by nlinarith
    rcases mul_eq_zero.mp HH with H|H
    · have H' : B i i=1 := by linarith
      simp [e,sgn,H']
    · have H' : B i i= -1 := by linarith
      simp [e,sgn,H']
  · rw [Matrix.diagonal_apply_ne _ hij]
    have H : (B i j)^2=0 := by simpa [hij] using HB i j
    exact (pow_eq_zero_iff (by decide : (2:ℕ)≠0)).mp H

theorem sign_preserves_gram (e : ι→Bool) (lam : ι→ℝ) :
    (rationalReal (Matrix.diagonal (fun i=>sgn (e i))))ᵀ*
      Matrix.diagonal lam*rationalReal (Matrix.diagonal (fun i=>sgn (e i)))=Matrix.diagonal lam := by
  have H : rationalReal (Matrix.diagonal (fun i=>sgn (e i)))=Matrix.diagonal (fun i=>sgn (e i)) := by
    ext i j
    by_cases hh : i=j
    · subst j
      cases h : e i <;> simp [rationalReal,sgn,h]
    · simp [rationalReal,Matrix.diagonal_apply_ne _ hh]
  rw [H,Matrix.diagonal_transpose,Matrix.diagonal_mul_diagonal,Matrix.diagonal_mul_diagonal]
  congr 1
  funext i
  cases e i <;> simp [sgn]

theorem gram_exact (B : Matrix ι ι ℚ) (lam : ι→ℝ)
    (hl : LinearIndependent ℚ lam) :
    ((rationalReal B)ᵀ*Matrix.diagonal lam*rationalReal B=Matrix.diagonal lam) ↔
      ∃ e : ι→Bool, B=Matrix.diagonal (fun i=>sgn (e i)) := by
  constructor
  · exact rational_gram_only_signs B lam hl
  · rintro ⟨e,rfl⟩
    exact sign_preserves_gram e lam

end Zeiner

#print axioms Zeiner.gram_diagonal_equation
#print axioms Zeiner.rational_gram_only_signs
#print axioms Zeiner.sign_preserves_gram
#print axioms Zeiner.gram_exact
