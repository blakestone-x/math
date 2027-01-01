import BPZ.Finite
open scoped BigOperators Topology
open Filter Asymptotics
namespace BPZ
noncomputable section
theorem eventually_log_large (b : ℝ) : ∀ᶠ n : ℕ in atTop, b ≤ Real.log n :=
  (Real.tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop (R := ℝ))).eventually (eventually_ge_atTop b)
theorem eventually_loglog_small {A e : ℝ} (hA : 0 < A) (he : 0 < e) :
    ∀ᶠ n : ℕ in atTop, ∀ t : ℕ, (t:ℝ) ≤ A*Real.log n →
      Real.log (1+(t:ℝ)) ≤ e*Real.log n := by
  have hL : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hT : Tendsto (fun n : ℕ => 1+A*Real.log n) atTop atTop :=
    tendsto_atTop_add_const_left _ _ (hL.const_mul_atTop hA)
  have hb : 0 < e/(1+A) := by positivity
  have h := hT.eventually (Real.isLittleO_log_id_atTop.bound hb)
  filter_upwards [eventually_log_large 1, h] with n hn h t ht
  have hpos : 0 < 1 + A*Real.log n := by positivity
  have h0 : 0 ≤ Real.log (1+A*Real.log n) := Real.log_nonneg (by nlinarith)
  rw [Real.norm_eq_abs, abs_of_nonneg h0, id_eq, Real.norm_eq_abs, abs_of_pos hpos] at h
  calc
    Real.log (1+(t:ℝ)) ≤ Real.log (1+A*Real.log n) := Real.log_le_log (by positivity) (by linarith)
    _ ≤ (e/(1+A))*(1+A*Real.log n) := h
    _ ≤ (e/(1+A))*((1+A)*Real.log n) := mul_le_mul_of_nonneg_left (by nlinarith) hb.le
    _ = e*Real.log n := by field_simp
theorem eventually_error_small {C : ℕ → ℝ} (hC : ∀ k, 0 ≤ C k) (k : ℕ)
    {A e : ℝ} (hA : 0 < A) (he : 0 < e) :
    ∀ᶠ n : ℕ in atTop, ∀ t : ℕ, (t:ℝ) ≤ A*Real.log n → error C k n t ≤ e*Real.log n := by
  have hCk := hC k
  let E := e/(6*(C k+1)*(k+1))
  have hE : 0 < E := by dsimp [E]; positivity
  have hEbound : 2*C k*k*E ≤ e/3 := by
    dsimp [E]
    have hp : 0 < 6*(C k+1)*((k:ℝ)+1) := by positivity
    rw [← mul_div_assoc]
    apply (div_le_iff₀ hp).2
    nlinarith [mul_nonneg (hC k) (Nat.cast_nonneg (α:=ℝ) k), mul_nonneg he.le (hC k),
      mul_nonneg he.le (Nat.cast_nonneg (α:=ℝ) k), mul_nonneg (mul_nonneg he.le (hC k)) (Nat.cast_nonneg (α:=ℝ) k)]
  filter_upwards [eventually_log_large (6*C k/e), eventually_log_large 0,
    eventually_ge_atTop (⌈3*(k:ℝ)*A/e⌉₊),
    eventually_ge_atTop (1:ℕ), eventually_loglog_small hA hE] with n h1 hlog h2 hn h3 t ht
  have hnR : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have hconst : 2*C k ≤ (e/3)*Real.log n := by
    have hh := (div_le_iff₀ he).mp h1
    nlinarith
  have hlogterm : 2*C k*k*Real.log (1+(t:ℝ)) ≤ e/3*Real.log n := by
    calc
      _ ≤ (2*C k*k)*(E*Real.log n) := mul_le_mul_of_nonneg_left (h3 t ht) (by positivity)
      _ = (2*C k*k*E)*Real.log n := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hEbound hlog
  have hnat : 3*(k:ℝ)*A/e ≤ n := (Nat.le_ceil _).trans (by exact_mod_cast h2)
  have hcoef : (k:ℝ)*A ≤ (e/3)*n := by nlinarith [(div_le_iff₀ he).mp hnat]
  have hln : Real.log (1+(t:ℝ)/n) ≤ (t:ℝ)/n := by
    have h := Real.log_le_sub_one_of_pos (show 0 < 1+(t:ℝ)/n by positivity)
    linarith
  have hlast : (k:ℝ)*Real.log (1+(t:ℝ)/n) ≤ e/3*Real.log n := by
    calc
      _ ≤ (k:ℝ)*((t:ℝ)/n) := mul_le_mul_of_nonneg_left hln (by positivity)
      _ ≤ (k:ℝ)*(A*Real.log n/n) :=
        mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right ht hnR.le) (by positivity)
      _ = (k*A*Real.log n)/n := by ring
      _ ≤ _ := (div_le_iff₀ hnR).2 (by
        have hh := mul_le_mul_of_nonneg_right hcoef hlog
        nlinarith)
  unfold error
  nlinarith
end
end BPZ

#print axioms BPZ.eventually_log_large
#print axioms BPZ.eventually_loglog_small
#print axioms BPZ.eventually_error_small
