import Partition
namespace PerfectOrder
open Finset
theorem neg_log_one_sub_bound (d:ℝ) (hd1:d<1) :
    -Real.log (1-d)≤d/(1-d) := by
  have h:=Real.log_le_sub_one_of_pos (inv_pos.mpr (show 0<1-d by linarith))
  rw [Real.log_inv] at h
  calc
    -Real.log (1-d)≤(1-d)⁻¹-1 := h
    _=d/(1-d) := by field_simp [show 1-d≠0 by linarith]; ring
theorem coverage_from_potential (n d a:ℝ) (T h:ℕ) (hn:1≤n) (hd:0<d) (hd1:d<1)
    (ha:0<1-d*a) (hbound:(1-d)^h≤n*(1-d*a)^T) :
    (h:ℝ)*d≥(T:ℝ)*d*a*(1-d)-Real.log n := by
  have hp : 0<(1-d)^h:=pow_pos (by linarith) _
  have hh:=Real.log_le_log hp hbound
  rw [Real.log_mul (by linarith : n≠0) (pow_ne_zero _ (by linarith)),Real.log_pow,Real.log_pow] at hh
  have hl:=Real.log_le_sub_one_of_pos ha
  have hlT:=mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg T)
  have h1 : (T:ℝ)*d*a-Real.log n≤(h:ℝ)*(-Real.log (1-d)) := by nlinarith
  have h2:=mul_le_mul_of_nonneg_left (neg_log_one_sub_bound d hd1) (Nat.cast_nonneg h)
  have h3 : (T:ℝ)*d*a-Real.log n≤(h:ℝ)*d/(1-d) := by
    rw [mul_div_assoc] 
    exact h1.trans h2
  have h4:((T:ℝ)*d*a-Real.log n)*(1-d)≤(h:ℝ)*d:=(le_div_iff₀ (by linarith)).mp h3
  have h5:=mul_nonneg (Real.log_nonneg hn) hd.le
  nlinarith
theorem exact_log_coverage (n α L:ℝ) (h:ℕ) (hn:1≤n) (ha:1≤α) (han:α≤n)
    (hL:0<L) (hlog:Real.log n≤L)
    (hb:(h:ℝ)*(1/(8*n))≥(64*n^3*L)*(1/(8*n))*(1/α)*(1-1/(8*n))-Real.log n) :
    (64*n^3*L)*(1-1/(4*n))≤(h:ℝ)*α := by
  have hn0:0<n:=by linarith
  have ha0:0<α:=by linarith
  have h1 := mul_le_mul_of_nonneg_right hb (show 0≤8*n*α by positivity)
  have h2 : (h:ℝ)*α≥64*n^3*L*(1-1/(8*n))-Real.log n*(8*n*α) := by
    field_simp at h1 ⊢
    nlinarith
  have hlogn : Real.log n*(8*n*α)≤L*(8*n*n) := by
    have h3:=mul_le_mul_of_nonneg_right hlog (show 0≤8*n*α by positivity)
    have h4:=mul_le_mul_of_nonneg_left han (show 0≤L*(8*n) by positivity)
    nlinarith
  have hgap : 64*n^3*L*(1-1/(4*n))≤64*n^3*L*(1-1/(8*n))-L*(8*n*n) := by
    field_simp
    ring_nf
    linarith
  linarith
end PerfectOrder

#print axioms PerfectOrder.neg_log_one_sub_bound
#print axioms PerfectOrder.coverage_from_potential
#print axioms PerfectOrder.exact_log_coverage
