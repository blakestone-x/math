import Kronecker
import Mathlib.Analysis.Complex.Basic
noncomputable section
namespace Orthoscheme
theorem mobius_disk_identity (t : ℝ) (x : ℂ) :
    Complex.normSq (1+(t:ℂ)*x)-Complex.normSq (x+(t:ℂ)) =
      (1-t^2)*(1-Complex.normSq x) := by
  simp [Complex.normSq_apply,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im]
  ring
theorem mobius_disk_same_side {t : ℝ} {x y : ℂ}
    (ht : |t|<1) (hd : 1+(t:ℂ)*x≠0) (h : y=(x+(t:ℂ))/(1+(t:ℂ)*x)) :
    (‖x‖<1 ↔ ‖y‖<1) ∧ (1<‖x‖ ↔ 1<‖y‖) := by
  have H := mobius_disk_identity t x
  have hsq : 0<1-t^2 := by
    have he := abs_lt.mp ht
    nlinarith
  have hN : 0<‖1+(t:ℂ)*x‖ := norm_pos_iff.mpr hd
  rw [← Complex.sq_norm,← Complex.sq_norm,← Complex.sq_norm] at H
  rw [h,norm_div]
  constructor
  · rw [div_lt_one hN]
    constructor <;> intro hh
    · have h' : 0<(1-t^2)*(1-‖x‖^2) := by apply mul_pos hsq; nlinarith [norm_nonneg x]
      nlinarith [norm_nonneg (x+(t:ℂ))]
    · have h' : 0<(1-t^2)*(1-‖x‖^2) := by
        rw [← H]
        nlinarith [norm_nonneg (x+(t:ℂ))]
      have h'' := pos_of_mul_pos_right h' hsq.le
      nlinarith [norm_nonneg x]
  · rw [one_lt_div hN]
    constructor <;> intro hh
    · have h' : (1-t^2)*(1-‖x‖^2)<0 := mul_neg_of_pos_of_neg hsq (by nlinarith)
      nlinarith [norm_nonneg (x+(t:ℂ))]
    · have h' : (1-t^2)*(1-‖x‖^2)<0 := by rw [← H]; nlinarith [norm_nonneg (x+(t:ℂ))]
      have h'' : 1-‖x‖^2<0 := neg_of_mul_neg_right (by simpa [mul_comm] using h') hsq.le
      nlinarith [norm_nonneg x]
theorem mobius_phase_norm_one {t : ℝ} {x y : ℂ} {m n : ℕ}
    (ht : |t|<1) (hd : 1+(t:ℂ)*x≠0) (h : y=(x+(t:ℂ))/(1+(t:ℂ)*x))
    (hm : 0<m) (hn : 0<n)
    (hr : ∃ k : ℕ, 0<k ∧ (x^m*y^n)^k=1) : ‖x‖=1 ∧ ‖y‖=1 := by
  obtain ⟨hbelow,habove⟩ := mobius_disk_same_side ht hd h
  have H : ‖x‖^m*‖y‖^n=1 := by simpa [norm_mul,norm_pow] using phase_norm_one hr
  have hx : ‖x‖=1 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hl|hg
    · have hly := hbelow.mp hl
      have h1 := pow_lt_one₀ (norm_nonneg x) hl hm.ne'
      have h2 := pow_lt_one₀ (norm_nonneg y) hly hn.ne'
      have hn1 : 0≤‖x‖^m := by positivity
      have hn2 : 0≤‖y‖^n := by positivity
      nlinarith [mul_le_mul_of_nonneg_left h2.le hn1]
    · have hgy := habove.mp hg
      have h1 := one_lt_pow₀ hg hm.ne'
      have h2 := one_lt_pow₀ hgy hn.ne'
      nlinarith [mul_lt_mul_of_pos_left h2 (show 0<‖x‖^m by linarith)]
  refine ⟨hx,?_⟩
  by_contra hy
  rcases lt_or_gt_of_ne hy with h|h
  · exact (not_lt_of_ge hx.ge) (hbelow.mpr h)
  · exact (not_lt_of_ge hx.le) (habove.mpr h)
end Orthoscheme
#print axioms Orthoscheme.mobius_disk_identity
#print axioms Orthoscheme.mobius_disk_same_side
#print axioms Orthoscheme.mobius_phase_norm_one
