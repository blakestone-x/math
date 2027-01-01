import AllIntegral
import Kronecker
import Mathlib.FieldTheory.IsAlgClosed.Basic
noncomputable section
namespace Orthoscheme
theorem diagonal_laurent_integral {q f z : ℂ} {m n : ℕ}
    (hq : q≠0) (hm : 0<m) (hn : 0<n)
    (hf : ∃ k : ℕ, 0<k ∧ f^k=1) (hz : ∃ k : ℕ, 0<k ∧ z^k=1)
    (hcos : 2*csum z = -sdiff (q^n)*sdiff (f*q^(-(m:ℤ)))) :
    IsIntegral ℤ q := by
  obtain ⟨hfi,hfin,hf0⟩ := root_phase_integral hf
  obtain ⟨hzi,hzin,hz0⟩ := root_phase_integral hz
  have eq : q^(n+m) =
      (2*f*csum z)*q^(0:ℤ) + f^2*q^((n:ℤ)-(m:ℤ)) +
      f^2*q^(-(n:ℤ)-(m:ℤ))*(-1) + q^((m:ℤ)-(n:ℤ)) := by
    rw [csum,sdiff,sdiff] at hcos
    rw [mul_inv_rev,zpow_neg,inv_inv] at hcos
    have hh : q^m≠0 := pow_ne_zero _ hq
    have h1 : q^((n:ℤ)-(m:ℤ))=q^n/(q^m) := by rw [zpow_sub₀ hq,zpow_natCast,zpow_natCast]
    have h2 : q^(-(n:ℤ)-(m:ℤ))=(q^n * q^m)⁻¹ := by
      rw [show -(n:ℤ)-(m:ℤ)= -((n:ℤ)+(m:ℤ)) by ring,zpow_neg,zpow_add₀ hq,zpow_natCast,zpow_natCast]
    have h3 : q^((m:ℤ)-(n:ℤ))=q^m/(q^n) := by rw [zpow_sub₀ hq,zpow_natCast,zpow_natCast]
    rw [zpow_zero,mul_one,h1,h2,h3,pow_add,csum]
    rw [zpow_natCast] at hcos
    have HC := congrArg (fun x : ℂ => f*x) hcos
    dsimp only at HC
    field_simp at HC ⊢
    linear_combination -HC
  let a : Fin 4 → ℂ := ![2*f*csum z, f^2, -f^2, 1]
  let e : Fin 4 → ℤ := ![0,(n:ℤ)-(m:ℤ),-(n:ℤ)-(m:ℤ),(m:ℤ)-(n:ℤ)]
  apply integral_laurent_root hq a e (n+m)
  · intro i
    have hm' : (0:ℤ)<m := by exact_mod_cast hm
    have hn' : (0:ℤ)<n := by exact_mod_cast hn
    fin_cases i <;> simp [e] <;> omega
  · intro i
    have h2 : IsIntegral ℤ (2:ℂ) := by simpa using (isIntegral_algebraMap (R:=ℤ) (A:=ℂ) (x:=2))
    fin_cases i <;> dsimp [a]
    · exact (h2.mul hfi).mul (hzi.add hzin)
    · exact hfi.pow 2
    · exact (hfi.pow 2).neg
    · exact isIntegral_one
  · simpa only [a,e,Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,Matrix.cons_val_succ,Matrix.cons_val_fin_one,one_mul,add_zero,← add_assoc] using (show q^(n+m)=
      (2*f*csum z)*q^(0:ℤ)+f^2*q^((n:ℤ)-(m:ℤ))+(-f^2)*q^(-(n:ℤ)-(m:ℤ))+q^((m:ℤ)-(n:ℤ)) by linear_combination eq)
theorem diagonal_phase_parameter {x y : ℂ} {m n : ℕ} (hx : x≠0) (_hm : 0<m) (hn : 0<n)
    (hr : ∃ k : ℕ, 0<k ∧ (x^m*y^n)^k=1) :
    ∃ q f : ℂ, q≠0 ∧ x=q^n ∧ y=f*q^(-(m:ℤ)) ∧ ∃ r : ℕ, 0<r ∧ f^r=1 := by
  obtain ⟨q,hq⟩ := IsAlgClosed.exists_pow_nat_eq x hn
  have hq0 : q≠0 := by intro he; rw [he,zero_pow hn.ne'] at hq; exact hx hq.symm
  let f:=y*q^m
  refine ⟨q,f,hq0,hq.symm,?_,?_⟩
  · dsimp [f]
    rw [zpow_neg,zpow_natCast,mul_assoc,mul_inv_cancel₀ (pow_ne_zero _ hq0),mul_one]
  · obtain ⟨k,hk,hr⟩ := hr
    refine ⟨n*k,Nat.mul_pos hn hk,?_⟩
    rw [pow_mul]
    have H : f^n=x^m*y^n := by rw [show f=y*q^m by rfl,mul_pow,pow_right_comm q m n,hq,mul_comm]
    rw [H,hr]
end Orthoscheme
#print axioms Orthoscheme.diagonal_laurent_integral
#print axioms Orthoscheme.diagonal_phase_parameter
