import RoundedProcess
namespace PerfectOrder
open Finset
theorem rounded_log_coverage (n α L:ℝ) (h:ℕ) (hn:1≤n) (ha:1≤α) (han:α≤n)
    (hL:0<L) (hlog:Real.log n≤L)
    (hb:(h:ℝ)*(1/(8*n))≥(128*n^3*L)*(1/(8*n))*(1/α-1/(8*n^2))*(1-1/(8*n))-Real.log n) :
    (128*n^3*L)*(1-5/(16*n))≤(h:ℝ)*α := by
  have hn0:0<n:=by linarith
  have ha0:0<α:=by linarith
  have h1 := mul_le_mul_of_nonneg_right hb (show 0≤8*n*α by positivity)
  have h2 : (h:ℝ)*α≥128*n^3*L*(1-1/(8*n))-
      (128*n^3*L)*α/(8*n^2)*(1-1/(8*n))-Real.log n*(8*n*α) := by
    field_simp at h1 ⊢
    nlinarith
  have hlogn : Real.log n*(8*n*α)≤L*(8*n*n) := by
    have h3:=mul_le_mul_of_nonneg_right hlog (show 0≤8*n*α by positivity)
    have h4:=mul_le_mul_of_nonneg_left han (show 0≤L*(8*n) by positivity)
    nlinarith
  have h3 : (128*n^3*L)*α/(8*n^2)*(1-1/(8*n))≤16*n^2*L := by
    have h3a:(128*n^3*L)*α/(8*n^2)≤16*n^2*L := by
      field_simp
      have hh:=mul_le_mul_of_nonneg_left han (show 0≤128*n^3*L by positivity)
      nlinarith
    have h3b:0≤(128*n^3*L)*α/(8*n^2):=by positivity
    nlinarith [mul_nonneg h3b (show 0≤1/(8*n) by positivity)]
  have hgap : 128*n^3*L*(1-5/(16*n))≤128*n^3*L*(1-1/(8*n))-L*(8*n*n)-16*n^2*L := by
    field_simp
    ring_nf
    linarith
  linarith
theorem rounded_coverage_round (n α T h:ℕ) (hn:0<n) (han:α≤n) (hT:0<T)
    (hb:(T:ℝ)*(1-5/(16*(n:ℝ)))≤(h:ℝ)*α) :
    0<h ∧ T<(α+1)*h := by
  have hn' : 1≤(n:ℝ):=by exact_mod_cast hn
  have hna : (α:ℝ)≤n:=by exact_mod_cast han
  have hT' : 0<(T:ℝ):=by positivity
  have hk : 0<1-5/(16*(n:ℝ)) := by
    apply sub_pos.mpr
    rw [div_lt_one (by positivity)]
    linarith
  have hp : 0<h := by
    by_contra! hz
    have hz':h=0:=by omega
    rw [hz',Nat.cast_zero,zero_mul] at hb
    exact (not_le.mpr (mul_pos hT' hk)) hb
  refine ⟨hp,?_⟩
  by_contra! hbad
  have hbad' : ((α:ℝ)+1)*h≤T := by exact_mod_cast hbad
  have hmul:=mul_le_mul_of_nonneg_right hbad' hk.le
  have hgap : (α:ℝ)<((α:ℝ)+1)*(1-5/(16*(n:ℝ))) := by
    field_simp
    nlinarith
  have hm:=mul_lt_mul_of_pos_right hgap (show 0<(h:ℝ) by positivity)
  nlinarith
end PerfectOrder

#print axioms PerfectOrder.rounded_log_coverage
#print axioms PerfectOrder.rounded_coverage_round
