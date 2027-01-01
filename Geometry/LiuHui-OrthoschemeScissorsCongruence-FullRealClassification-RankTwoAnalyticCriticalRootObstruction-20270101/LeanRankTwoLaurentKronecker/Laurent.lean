import General
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
noncomputable section
namespace Orthoscheme
open Complex
def csum {K : Type*} [Field K] (z : K) := z + z⁻¹
def sdiff {K : Type*} [Field K] (z : K) := z - z⁻¹
theorem csum_exp (A : ℂ) : csum (Complex.exp (A*I)) = 2 * Complex.cos A := by
  rw [csum,← Complex.exp_neg,Complex.two_cos]
  rw [show -(A*I) = -A*I by ring]
theorem sdiff_exp (A : ℂ) : sdiff (Complex.exp (A*I)) = 2 * Complex.sin A * I := by
  rw [sdiff,← Complex.exp_neg,Complex.two_sin]
  have h : -(A*I) = -A*I := by ring
  rw [h]
  linear_combination (Complex.exp (A*I)-Complex.exp (-A*I))*Complex.I_sq
theorem exp_laurent_equivalence {A C D : ℂ} {p q : ℝ} :
    (Complex.cos D = Complex.sin A*Complex.sin C ∧
      Complex.sin D = (p:ℂ)*Complex.cos A*Complex.sin C + (q:ℂ)*Complex.sin A*Complex.cos C) ↔
    (2*csum (Complex.exp (D*I)) = -sdiff (Complex.exp (A*I))*sdiff (Complex.exp (C*I)) ∧
      2*sdiff (Complex.exp (D*I)) =
        (p:ℂ)*csum (Complex.exp (A*I))*sdiff (Complex.exp (C*I)) +
        (q:ℂ)*sdiff (Complex.exp (A*I))*csum (Complex.exp (C*I))) := by
  simp only [csum_exp,sdiff_exp]
  constructor
  · rintro ⟨h1,h2⟩
    constructor
    · rw [h1]; linear_combination (4*Complex.sin A*Complex.sin C)*Complex.I_sq
    · rw [h2]; ring
  · rintro ⟨h1,h2⟩
    constructor
    · linear_combination h1/4 - (Complex.sin A*Complex.sin C)*Complex.I_sq
    · apply (mul_left_inj' Complex.I_ne_zero).mp
      linear_combination h2/4
theorem exp_angle_exists {x : ℂ} (hx : x ≠ 0) : ∃ tau : ℂ, Complex.exp (tau*I) = x := by
  refine ⟨Complex.log x / I,?_⟩
  rw [div_mul_cancel₀ _ Complex.I_ne_zero,Complex.exp_log hx]
theorem exp_angle_norm (z : ℂ) : ‖Complex.exp (z*I)‖ = Real.exp (-z.im) := by
  rw [Complex.norm_exp]
  congr 1
  simp [Complex.mul_re]
theorem phase_angle_exists {x : ℂ} (hx : ‖x‖ = 1) :
    ∃ a : ℝ, Complex.exp ((a:ℂ)*I)=x := by
  have hx0 : x ≠ 0 := by intro he; simp [he] at hx
  obtain ⟨tau,ht⟩ := exp_angle_exists hx0
  have hn := exp_angle_norm tau
  rw [ht,hx,← Real.exp_zero] at hn
  have h := Real.exp_injective hn
  have ht' : tau = (tau.re:ℂ) := by
    apply Complex.ext
    · simp
    · simp; linarith
  exact ⟨tau.re,ht' ▸ ht⟩
theorem exp_zmul (z : ℂ) (n : ℤ) : Complex.exp (((n:ℂ)*z)*I) = Complex.exp (z*I)^n := by
  rw [mul_assoc,Complex.exp_int_mul]
theorem exp_nmul (z : ℂ) (n : ℕ) : Complex.exp (((n:ℂ)*z)*I) = Complex.exp (z*I)^n := by
  rw [mul_assoc,Complex.exp_nat_mul]
theorem exp_sub_angle (a z : ℂ) (n : ℤ) :
    Complex.exp ((a-(n:ℂ)*z)*I) = Complex.exp (a*I) * Complex.exp (z*I)^(-n) := by
  rw [sub_mul,Complex.exp_sub,exp_zmul,zpow_neg,div_eq_mul_inv]
theorem laurent_norm_one {L : ℕ} {P Q : ℤ} {x e f : ℂ}
    (hL : 0 < L) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : (L:ℝ) < |(P:ℝ)|+|(Q:ℝ)|)
    (hx : x ≠ 0) (he : ‖e‖=1) (hf : ‖f‖=1)
    (hcos : 2*csum (x^L) = -sdiff (e*x^(-P))*sdiff (f*x^(-Q)))
    (hsin : 2*sdiff (x^L) =
      ((P:ℝ)/L:ℝ)*csum (e*x^(-P))*sdiff (f*x^(-Q)) +
      ((Q:ℝ)/L:ℝ)*sdiff (e*x^(-P))*csum (f*x^(-Q))) : ‖x‖ = 1 := by
  by_contra hn
  obtain ⟨tau,ht⟩ := exp_angle_exists hx
  obtain ⟨a,ha⟩ := phase_angle_exists he
  obtain ⟨c,hc⟩ := phase_angle_exists hf
  let D : ℂ := (L:ℂ)*tau
  let A : ℂ := (a:ℂ)-(P:ℂ)*tau
  let C : ℂ := (c:ℂ)-(Q:ℂ)*tau
  have hDexp : Complex.exp (D*I) = x^L := by dsimp [D]; rw [exp_nmul,ht]
  have hAexp : Complex.exp (A*I) = e*x^(-P) := by dsimp [A]; rw [exp_sub_angle,ht,ha]
  have hCexp : Complex.exp (C*I) = f*x^(-Q) := by dsimp [C]; rw [exp_sub_angle,ht,hc]
  have hLr : (0:ℝ) < L := by exact_mod_cast hL
  have htau : tau.im ≠ 0 := by
    intro h
    have h' := exp_angle_norm tau
    rw [ht,h,neg_zero,Real.exp_zero] at h'
    exact hn h'
  have hD : D.im ≠ 0 := by
    simp [D,Complex.mul_im, hLr.ne',htau]
  have hA : A.im = -((P:ℝ)/L)*D.im := by
    simp [A,D,Complex.sub_im,Complex.mul_im]
    field_simp
  have hC : C.im = -((Q:ℝ)/L)*D.im := by
    simp [C,D,Complex.sub_im,Complex.mul_im]
    field_simp
  have hP' : (P:ℝ)/L ≠ 0 := div_ne_zero (by exact_mod_cast hP) hLr.ne'
  have hQ' : (Q:ℝ)/L ≠ 0 := div_ne_zero (by exact_mod_cast hQ) hLr.ne'
  have hratio : 1 < |(P:ℝ)/L|+|(Q:ℝ)/L| := by
    rw [abs_div,abs_div,abs_of_pos hLr,← add_div]
    exact (lt_div_iff₀ hLr).mpr (by linarith)
  obtain ⟨h1,h2⟩ := (exp_laurent_equivalence (A:=A) (C:=C) (D:=D) (p:=(P:ℝ)/L) (q:=(Q:ℝ)/L)).mpr (by
    rw [hDexp,hAexp,hCexp]
    exact ⟨hcos,hsin⟩)
  exact no_nonreal_critical_trigonometric_solution hP' hQ' hratio hD hA hC h1 h2
end Orthoscheme

#print axioms Orthoscheme.csum
#print axioms Orthoscheme.sdiff
#print axioms Orthoscheme.csum_exp
#print axioms Orthoscheme.sdiff_exp
#print axioms Orthoscheme.exp_laurent_equivalence
#print axioms Orthoscheme.exp_angle_exists
#print axioms Orthoscheme.exp_angle_norm
#print axioms Orthoscheme.phase_angle_exists
#print axioms Orthoscheme.exp_zmul
#print axioms Orthoscheme.exp_nmul
#print axioms Orthoscheme.exp_sub_angle
#print axioms Orthoscheme.laurent_norm_one
