import LargeQ
import ArithmeticDefs
open ProjectiveTiling JacobiProjective
namespace ProjectiveArithmetic

theorem analyticCover_real (q n k:ℕ) (hk:2≤k) (h : analyticCover q n k=true) :
    (4:ℝ)*(q:ℝ)^2*(k:ℝ)^2 < Real.sqrt ((q:ℝ)^n) ∨
    ((q:ℝ)^n)-2-(k:ℝ)^2*(q:ℝ)^(k-2)>(k:ℝ)^2*Real.sqrt ((q:ℝ)^n) ∨
    ((q:ℝ)^n)-2-(k:ℝ)*(q:ℝ)^(k-2)>2*(k:ℝ)^2*Real.sqrt ((q:ℝ)^n) := by
  have hQ0 : 0≤(q:ℝ)^n := by positivity
  have hs := Real.sq_sqrt hQ0
  have hs0 := Real.sqrt_nonneg ((q:ℝ)^n)
  simp only [analyticCover,Bool.or_eq_true,decide_eq_true_eq] at h
  rcases h with (h1|⟨ha,ha'⟩)|⟨hb,hb'⟩
  · left
    have hR : (16:ℝ)*(q:ℝ)^4*(k:ℝ)^4<(q:ℝ)^n := by exact_mod_cast h1
    by_contra! he
    have h0 : 0≤4*(q:ℝ)^2*(k:ℝ)^2 := by positivity
    nlinarith [mul_nonneg (sub_nonneg.mpr he) (add_nonneg h0 hs0)]
  · right;left
    have ha0 : 2+k^2*q^(k-2) ≤ Q q n := by unfold A at ha; omega
    have hAcast : (A q n k:ℝ)=(q:ℝ)^n-2-(k:ℝ)^2*(q:ℝ)^(k-2) := by
      change 2+k^2*q^(k-2) ≤ q^n at ha0
      unfold A Q
      rw [Nat.cast_sub ha0]
      push_cast
      ring
    have hR : (k:ℝ)^4*(q:ℝ)^n < (A q n k:ℝ)^2 := by exact_mod_cast ha'
    rw [hAcast] at hR
    have haR : 0<(A q n k:ℝ) := by exact_mod_cast ha
    rw [hAcast] at haR
    by_contra! he
    have h0 : 0≤(k:ℝ)^2*Real.sqrt ((q:ℝ)^n) := by positivity
    have hsq : ((k:ℝ)^2*Real.sqrt ((q:ℝ)^n))^2=(k:ℝ)^4*(q:ℝ)^n := by rw [mul_pow,hs]; ring
    rw [←hsq] at hR
    nlinarith [mul_nonneg (sub_nonneg.mpr he) (add_nonneg h0 haR.le)]
  · right;right
    have hb0 : 2+k*q^(k-2) ≤ Q q n := by unfold B at hb; omega
    have hBcast : (B q n k:ℝ)=(q:ℝ)^n-2-(k:ℝ)*(q:ℝ)^(k-2) := by
      change 2+k*q^(k-2) ≤ q^n at hb0
      unfold B Q
      rw [Nat.cast_sub hb0]
      push_cast
      ring
    have hR : 4*(k:ℝ)^4*(q:ℝ)^n < (B q n k:ℝ)^2 := by exact_mod_cast hb'
    rw [hBcast] at hR
    have hbR : 0<(B q n k:ℝ) := by exact_mod_cast hb
    rw [hBcast] at hbR
    by_contra! he
    have h0 : 0≤2*(k:ℝ)^2*Real.sqrt ((q:ℝ)^n) := by positivity
    have hsq : (2*(k:ℝ)^2*Real.sqrt ((q:ℝ)^n))^2=4*(k:ℝ)^4*(q:ℝ)^n := by rw [mul_pow,hs]; ring
    rw [←hsq] at hR
    nlinarith [mul_nonneg (sub_nonneg.mpr he) (add_nonneg h0 hbR.le)]
#print axioms analyticCover_real
end ProjectiveArithmetic
