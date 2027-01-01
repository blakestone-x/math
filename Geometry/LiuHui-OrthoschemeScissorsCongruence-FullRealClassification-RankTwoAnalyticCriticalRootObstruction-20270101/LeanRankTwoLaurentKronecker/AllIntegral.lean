import SignedIntegral
noncomputable section
namespace Orthoscheme
theorem phase_inv_root {K : Type*} [Field K] {e : K}
    (he : ∃ n : ℕ, 0 < n ∧ e^n=1) : ∃ n : ℕ, 0 < n ∧ (e⁻¹)^n=1 := by
  obtain ⟨n,hn,h⟩ := he
  exact ⟨n,hn,by rw [inv_pow,h,inv_one]⟩
theorem sdiff_inv {K : Type*} [Field K] (x : K) : sdiff x⁻¹ = -sdiff x := by
  simp [sdiff]
theorem csum_inv {K : Type*} [Field K] (x : K) : csum x⁻¹ = csum x := by
  simp [csum,add_comm]
theorem laurent_integral {K : Type*} [Field K] [CharZero K]
    {x e f : K} {P Q : ℤ} {L : ℕ} (hx : x ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : L < P.natAbs+Q.natAbs)
    (he : ∃ n : ℕ, 0 < n ∧ e^n=1) (hf : ∃ n : ℕ, 0 < n ∧ f^n=1)
    (heq : 2*csum (x^L) = -sdiff (e*x^(-P))*sdiff (f*x^(-Q))) : IsIntegral ℤ x := by
  have hP' : 0 < P.natAbs := by omega
  have hQ' : 0 < Q.natAbs := by omega
  rcases lt_or_gt_of_ne hP with hp|hp
  <;> rcases lt_or_gt_of_ne hQ with hq|hq
  · have hpe : P = -(P.natAbs:ℤ) := by omega
    have hqe : Q = -(Q.natAbs:ℤ) := by omega
    have he' : e⁻¹*x^(-(P.natAbs:ℤ)) = (e*x^(-P))⁻¹ := by rw [show -P = (P.natAbs:ℤ) by omega,mul_inv_rev,← zpow_neg]; ring
    have hf' : f⁻¹*x^(-(Q.natAbs:ℤ)) = (f*x^(-Q))⁻¹ := by rw [show -Q = (Q.natAbs:ℤ) by omega,mul_inv_rev,← zpow_neg]; ring
    apply signed_laurent_integral_pos hx hP' hQ' hM (phase_inv_root he) (phase_inv_root hf) (eps:=(-1:K)) (by ring)
    rw [he',hf',sdiff_inv,sdiff_inv,heq]; ring
  · have hpe : P = -(P.natAbs:ℤ) := by omega
    have hqe : Q = (Q.natAbs:ℤ) := by omega
    have he' : e⁻¹*x^(-(P.natAbs:ℤ)) = (e*x^(-P))⁻¹ := by rw [show -P = (P.natAbs:ℤ) by omega,mul_inv_rev,← zpow_neg]; ring
    apply signed_laurent_integral_pos hx hP' hQ' hM (phase_inv_root he) hf (eps:=(1:K)) (by ring)
    rw [he',sdiff_inv,← hqe,heq]; ring
  · have hpe : P = (P.natAbs:ℤ) := by omega
    have hqe : Q = -(Q.natAbs:ℤ) := by omega
    have hf' : f⁻¹*x^(-(Q.natAbs:ℤ)) = (f*x^(-Q))⁻¹ := by rw [show -Q = (Q.natAbs:ℤ) by omega,mul_inv_rev,← zpow_neg]; ring
    apply signed_laurent_integral_pos hx hP' hQ' hM he (phase_inv_root hf) (eps:=(1:K)) (by ring)
    rw [hf',sdiff_inv,← hpe,heq]; ring
  · have hpe : P = (P.natAbs:ℤ) := by omega
    have hqe : Q = (Q.natAbs:ℤ) := by omega
    apply signed_laurent_integral_pos hx hP' hQ' hM he hf (eps:=(-1:K)) (by ring)
    rw [← hpe,← hqe,heq]; ring
theorem laurent_integral_unit {K : Type*} [Field K] [CharZero K]
    {x e f : K} {P Q : ℤ} {L : ℕ} (hx : x ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : L < P.natAbs+Q.natAbs)
    (he : ∃ n : ℕ, 0 < n ∧ e^n=1) (hf : ∃ n : ℕ, 0 < n ∧ f^n=1)
    (heq : 2*csum (x^L) = -sdiff (e*x^(-P))*sdiff (f*x^(-Q))) :
    IsIntegral ℤ x ∧ IsIntegral ℤ x⁻¹ := by
  refine ⟨laurent_integral hx hP hQ hM he hf heq,?_⟩
  apply laurent_integral (P:=-P) (Q:=-Q) (L:=L) (x:=x⁻¹) (inv_ne_zero hx) (neg_ne_zero.mpr hP) (neg_ne_zero.mpr hQ)
    (by simpa using hM) he hf
  rw [inv_pow, csum_inv,neg_neg,neg_neg,inv_zpow,inv_zpow,← zpow_neg,← zpow_neg]
  exact heq
end Orthoscheme

#print axioms Orthoscheme.phase_inv_root
#print axioms Orthoscheme.sdiff_inv
#print axioms Orthoscheme.csum_inv
#print axioms Orthoscheme.laurent_integral
#print axioms Orthoscheme.laurent_integral_unit
