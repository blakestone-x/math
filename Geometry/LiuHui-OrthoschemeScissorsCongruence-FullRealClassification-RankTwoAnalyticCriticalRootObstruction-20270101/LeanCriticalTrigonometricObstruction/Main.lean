import Signs
import Scalar
noncomputable section
namespace Orthoscheme
open Real Set
theorem large_t_coord {a b Gt Gs : ℝ} (hGt : 0 ≤ Gt) (hGs : Gt < Gs)
    (hz : a*Gt + b*Gs=0) : b^2 ≤ a^2 ∧ (a ≠ 0 → b^2 < a^2) := by
  have hGs0 : 0 < Gs := lt_of_le_of_lt hGt hGs
  have he : b = -a * (Gt/Gs) := by
    have h : b = (-a*Gt)/Gs := (eq_div_iff hGs0.ne').mpr (by linarith)
    rw [h,mul_div_assoc]
  have hr0 : 0 ≤ Gt/Gs := div_nonneg hGt hGs0.le
  have hr1 : Gt/Gs < 1 := (div_lt_one hGs0).mpr hGs
  have hr2 : (Gt/Gs)^2 < 1 := by nlinarith
  have h : b^2 = a^2 * (Gt/Gs)^2 := by rw [he]; ring
  rw [h]
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hr2.le (sq_nonneg a)]
  · intro ha
    nlinarith [mul_lt_mul_of_pos_left hr2 (sq_pos_of_ne_zero ha)]
theorem no_scalar_critical {v t s a b c d x y : ℝ} (hv : 0 < v)
    (ht : 0 ≤ t) (hts : t < s) (hs : 1 < s)
    (ha : a^2+c^2=1) (hb : b^2+d^2=1) (hxy : x^2+y^2=4)
    (hx : x = a*F false v t+b*F false v s)
    (hy : y = c*F true v t+d*F true v s)
    (hz1 : a*G false v t+b*G false v s=0)
    (hz2 : c*G true v t+d*G true v s=0) : False := by
  have hn : a ≠ 0 ∨ c ≠ 0 := by
    by_contra! h; obtain ⟨h1,h2⟩ := h; simp [h1,h2] at ha
  by_cases hlarge : 1 ≤ t
  · obtain ⟨hg1,hg1'⟩ := G_inc_gt false hv hlarge hts
    obtain ⟨hg2,hg2'⟩ := G_inc_gt true hv hlarge hts
    obtain ⟨h1,h1'⟩ := large_t_coord hg1 hg1' hz1
    obtain ⟨h2,h2'⟩ := large_t_coord hg2 hg2' hz2
    rcases hn with h|h
    · linarith [h1' h]
    · linarith [h2' h]
  · have hsmall : t < 1 := lt_of_not_ge hlarge
    obtain ⟨h1,h1'⟩ := scalar_coord (F_nonneg false hv ht) (F_nonneg false hv (by linarith))
      (G_pos false hv hs) (G_nonpos false hv ht hsmall.le) (secant_cross false hv ht hsmall hs) hz1
    obtain ⟨h2,h2'⟩ := scalar_coord (F_nonneg true hv ht) (F_nonneg true hv (by linarith))
      (G_pos true hv hs) (G_nonpos true hv ht hsmall.le) (secant_cross true hv ht hsmall hs) hz2
    rw [← hx] at h1 h1'
    rw [← hy] at h2 h2'
    exact two_coordinate_contradiction ha hb hxy h1 h2 (hn.elim (fun h => Or.inl (h1' h)) (fun h => Or.inr (h2' h)))
end Orthoscheme

#print axioms Orthoscheme.large_t_coord
#print axioms Orthoscheme.no_scalar_critical
