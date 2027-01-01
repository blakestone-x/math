import Integral
import Laurent
noncomputable section
namespace Orthoscheme
open Polynomial
theorem signed_laurent_integral_pos {K : Type*} [Field K] [CharZero K]
    {x e f eps : K} {P Q L : ℕ} (hx : x ≠ 0) (hP : 0 < P) (hQ : 0 < Q)
    (hM : L < P+Q) (he : ∃ n : ℕ, 0 < n ∧ e^n=1) (hf : ∃ n : ℕ, 0 < n ∧ f^n=1)
    (heps : eps^2=1)
    (heq : 2*csum (x^L) = eps*sdiff (e*x^(-(P:ℤ)))*sdiff (f*x^(-(Q:ℤ)))) :
    IsIntegral ℤ x := by
  obtain ⟨hei,hein,he0⟩ := root_phase_integral he
  obtain ⟨hfi,hfin,hf0⟩ := root_phase_integral hf
  have hepsi : IsIntegral ℤ eps := (root_phase_integral ⟨2,by norm_num,heps⟩).1
  have heps0 : eps ≠ 0 := by intro hz; rw [hz] at heps; norm_num at heps
  have hei' : (e*x^(-(P:ℤ)))⁻¹ = e⁻¹*x^(P:ℤ) := by
    rw [mul_inv_rev,zpow_neg,inv_inv,mul_comm]
  have hfi' : (f*x^(-(Q:ℤ)))⁻¹ = f⁻¹*x^(Q:ℤ) := by
    rw [mul_inv_rev,zpow_neg,inv_inv,mul_comm]
  have hprod : eps * e * f * (eps*sdiff (e*x^(-(P:ℤ)))*sdiff (f*x^(-(Q:ℤ)))) =
      e^2*f^2*x^(-(P:ℤ)-(Q:ℤ)) - e^2*x^(-(P:ℤ)+(Q:ℤ)) -
        f^2*x^((P:ℤ)-(Q:ℤ)) + x^((P:ℤ)+(Q:ℤ)) := by
    have h1 : -(P:ℤ)-(Q:ℤ) = -(P:ℤ)+ -(Q:ℤ) := by ring
    have h2 : (P:ℤ)-(Q:ℤ) = (P:ℤ)+ -(Q:ℤ) := by ring
    rw [sdiff,sdiff,hei',hfi',h1,h2]
    simp only [zpow_add₀ hx]
    field_simp
    linear_combination (e^2*f^2*x^(-(P:ℤ))*x^(-(Q:ℤ)) - e^2*x^(-(P:ℤ))*x^(Q:ℤ) -
      f^2*x^(P:ℤ)*x^(-(Q:ℤ)) + x^(P:ℤ)*x^(Q:ℤ)) * heps
  have heq' := congrArg (fun z : K => eps*e*f*z) heq
  dsimp only at heq'
  rw [hprod,csum] at heq'
  have heq'' : x^(P+Q) =
      (2*eps*e*f)*x^(L:ℤ) + (2*eps*e*f)*x^(-(L:ℤ)) +
      (-e^2*f^2)*x^(-(P:ℤ)-(Q:ℤ)) + e^2*x^(-(P:ℤ)+(Q:ℤ)) + f^2*x^((P:ℤ)-(Q:ℤ)) := by
    rw [zpow_natCast,zpow_neg,zpow_natCast]
    rw [← Int.natCast_add,zpow_natCast] at heq'
    linear_combination -heq'
  let a : Fin 5 → K := ![2*eps*e*f, 2*eps*e*f, -e^2*f^2,e^2,f^2]
  let m : Fin 5 → ℤ := ![(L:ℤ), -(L:ℤ), -(P:ℤ)-(Q:ℤ), -(P:ℤ)+(Q:ℤ), (P:ℤ)-(Q:ℤ)]
  apply integral_laurent_root hx a m (P+Q)
  · intro i
    have hP' : (0:ℤ)<P := by exact_mod_cast hP
    have hQ' : (0:ℤ)<Q := by exact_mod_cast hQ
    have hM' : (L:ℤ)<(P:ℤ)+(Q:ℤ) := by exact_mod_cast hM
    fin_cases i <;> simp [m] <;> omega
  · intro i
    have ht : IsIntegral ℤ (2:K) := by simpa using (isIntegral_algebraMap (R:=ℤ) (A:=K) (x:=2))
    fin_cases i <;> dsimp [a]
    · exact (((ht.mul hepsi).mul hei).mul hfi)
    · exact (((ht.mul hepsi).mul hei).mul hfi)
    · exact (hei.pow 2).neg.mul (hfi.pow 2)
    · exact hei.pow 2
    · exact hfi.pow 2
  · simpa [a,m,Fin.sum_univ_succ,add_assoc] using heq''
end Orthoscheme

#print axioms Orthoscheme.signed_laurent_integral_pos
