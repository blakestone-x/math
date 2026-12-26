import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
namespace CoolingFourier
noncomputable def primitive (k : ℤ) (t : ℝ) : ℝ :=
  if k = 0 then 0 else Real.sin ((k:ℝ)*t)/(k:ℝ)

theorem primitive_deriv (k : ℤ) (t : ℝ) :
    HasDerivAt (primitive k) (Real.cos ((k:ℝ)*t) - if k=0 then 1 else 0) t := by
  unfold primitive
  by_cases h : k=0
  · subst k; simp; exact hasDerivAt_const t 0
  · have hk : (k:ℝ) ≠ 0 := by exact_mod_cast h
    simp only [if_neg h, sub_zero]
    convert (((hasDerivAt_id t).const_mul (k:ℝ)).sin.div_const (k:ℝ)) using 1 <;> simp only [id_eq] <;> field_simp

theorem primitive_endpoints (k : ℤ) :
    primitive k 0 = 0 ∧ primitive k (2*Real.pi) = 0 := by
  constructor
  · simp [primitive]
  · have h : (k:ℝ)*(2*Real.pi) = ((2*k:ℤ):ℝ)*Real.pi := by push_cast; ring
    by_cases hz : k=0
    · simp [primitive,hz]
    · rw [primitive,if_neg hz,h,Real.sin_int_mul_pi,zero_div]

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
noncomputable def pairQ (k : ι → ℤ) (i j : ι) (t : ℝ) :=
  2*Real.sin ((k i:ℝ)*t)*Real.sin ((k j:ℝ)*t) - if i=j then 1 else 0

noncomputable def pairP (k : ι → ℤ) (i j : ι) (t : ℝ) :=
  primitive (k i-k j) t - primitive (k i+k j) t

theorem pairP_deriv (k : ι → ℤ) (hk : Function.Injective k) (hpos : ∀ i, 0 < k i)
    (i j : ι) (t : ℝ) : HasDerivAt (pairP k i j) (pairQ k i j t) t := by
  have hsum : k i + k j ≠ 0 := (add_pos (hpos i) (hpos j)).ne'
  have hdiff : k i - k j = 0 ↔ i=j := sub_eq_zero.trans hk.eq_iff
  convert (primitive_deriv (k i-k j) t).sub (primitive_deriv (k i+k j) t) using 1
  unfold pairQ
  simp only [hdiff, if_neg hsum, sub_zero, Int.cast_sub, Int.cast_add, sub_mul, add_mul,
    Real.cos_sub, Real.cos_add]
  ring

noncomputable def Q (k : ι → ℤ) (a b : ι → ℝ) (t : ℝ) :=
  ∑ i, ∑ j, a i*b j*pairQ k i j t

noncomputable def P (k : ι → ℤ) (a b : ι → ℝ) (t : ℝ) :=
  ∑ i, ∑ j, a i*b j*pairP k i j t

theorem P_deriv (k : ι → ℤ) (hk : Function.Injective k) (hpos : ∀ i, 0 < k i)
    (a b : ι → ℝ) (t : ℝ) : HasDerivAt (P k a b) (Q k a b t) t := by
  unfold P Q
  exact HasDerivAt.fun_sum fun i _ => HasDerivAt.fun_sum fun j _ =>
    (pairP_deriv k hk hpos i j t).const_mul (a i*b j)

theorem Q_source (k : ι → ℤ) (a b : ι → ℝ) (t : ℝ) :
    Q k a b t = 2*(∑ i,a i*Real.sin ((k i:ℝ)*t))*(∑ j,b j*Real.sin ((k j:ℝ)*t)) -
      ∑ i, a i*b i := by
  unfold Q pairQ
  simp only [mul_sub, Finset.sum_sub_distrib, mul_ite, mul_one, mul_zero]
  have hdiag (i : ι) : (∑ j, if i=j then a i*b j else 0) = a i*b i := by
    simp
  simp only [hdiag]
  apply congrArg₂ (·-·) _ rfl
  calc
    _ = ∑ i, ∑ j, (2*(a i*Real.sin ((k i:ℝ)*t)))*(b j*Real.sin ((k j:ℝ)*t)) := by
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = _ := by simp only [←Finset.mul_sum, ←Finset.sum_mul]

theorem P_endpoints (k : ι → ℤ) (a b : ι → ℝ) :
    P k a b 0 = 0 ∧ P k a b (2*Real.pi) = 0 := by
  constructor
  · simp only [P, pairP, (primitive_endpoints _).1, sub_zero, mul_zero, Finset.sum_const_zero]
  · simp only [P, pairP, (primitive_endpoints _).2, sub_zero, mul_zero, Finset.sum_const_zero]

theorem Q_continuous (k : ι → ℤ) (a b : ι → ℝ) :
    Continuous (Q k a b) := by
  unfold Q pairQ
  fun_prop

open MeasureTheory intervalIntegral
theorem Q_zero_integral (k : ι → ℤ) (hk : Function.Injective k) (hpos : ∀ i, 0 < k i)
    (a b : ι → ℝ) :
    (∫ t in 0..2*Real.pi, Q k a b t) = 0 := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => P_deriv k hk hpos a b x)
    ((Q_continuous k a b).intervalIntegrable 0 (2*Real.pi))
  rw [h, (P_endpoints k a b).1, (P_endpoints k a b).2, sub_zero]


noncomputable def sinWave (k : ι → ℤ) (b : ι → ℝ) (t : ℝ) :=
  ∑ i, b i * Real.sin ((k i:ℝ)*t)

noncomputable def cosWave (k : ι → ℤ) (b : ι → ℝ) (t : ℝ) :=
  ∑ i, b i * Real.cos ((k i:ℝ)*t)

theorem cosWave_deriv (k : ι → ℤ) (b : ι → ℝ) (t : ℝ) :
    HasDerivAt (cosWave k b) (-sinWave k (fun i => b i*(k i:ℝ)) t) t := by
  unfold cosWave sinWave
  rw [← Finset.sum_neg_distrib]
  apply HasDerivAt.fun_sum
  intro i hi
  convert (((hasDerivAt_id t).const_mul (k i:ℝ)).cos.const_mul (b i)) using 1 <;> simp only [id_eq] <;> ring

noncomputable def stream (r : ℝ) (k : ι → ℤ) (b : ι → ℝ) (F : ℝ → ℝ) (t : ℝ) :=
  2*Real.sqrt 2*Real.sqrt r * F t * cosWave k b t

noncomputable def temperatureTest (r : ℝ) (k : ι → ℤ) (b : ι → ℝ) (t : ℝ) :=
  Real.sqrt r/Real.sqrt 2 * sinWave k b t

noncomputable def correction (r : ℝ) (k : ι → ℤ) (b : ι → ℝ) (F : ℝ → ℝ) (t : ℝ) :=
  -r * F t * P k (fun i => b i*(k i:ℝ)) b t

/-- Exact radial error after subtraction of the oscillatory curl, for the actual
polar stream function and test used in the manuscript. The coefficients b_i
are χ_i√ℓ_i and k_i ℓ_i=1, so Σ(b_i² k_i)=Σχ_i². -/
theorem radial_correction_exact (r : ℝ) (hr : 0 < r)
    (k : ι → ℤ) (hk : Function.Injective k) (hpos : ∀ i, 0 < k i)
    (b : ι → ℝ) (F : ℝ → ℝ) (t Fθ : ℝ) (hF : HasDerivAt F Fθ t) :
    -(deriv (stream r k b F) t)/r * temperatureTest r k b t - F t -
      (-(deriv (correction r k b F) t)/r) =
      F t*((∑ i, (b i*(k i:ℝ))*b i)-1) -
       2*Fθ*cosWave k b t*sinWave k b t -
       Fθ*P k (fun i => b i*(k i:ℝ)) b t := by
  have hψ := ((hF.const_mul (2*Real.sqrt 2*Real.sqrt r)).mul (cosWave_deriv k b t))
  have hΦ := ((hF.const_mul (-r)).mul (P_deriv k hk hpos (fun i => b i*(k i:ℝ)) b t))
  change HasDerivAt (stream r k b F) _ t at hψ
  change HasDerivAt (correction r k b F) _ t at hΦ
  unfold temperatureTest
  rw [hψ.deriv,hΦ.deriv,Q_source]
  have hsr : Real.sqrt r ^2 = r := Real.sq_sqrt hr.le
  have hs2 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  unfold sinWave cosWave
  field_simp [hr.ne',hs2]
  ring_nf
  rw [hsr]
  ring


theorem primitive_bound (k : ℤ) (t M : ℝ) (hM : 0 < M)
    (hk : k = 0 ∨ M ≤ |(k:ℝ)|) :
    |primitive k t| ≤ 1/M := by
  rcases hk with rfl|hk
  · simp [primitive,hM.le]
  · have hzero : k ≠ 0 := by
      intro h; rw [h, Int.cast_zero,abs_zero] at hk; linarith
    rw [primitive,if_neg hzero,abs_div]
    exact (div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (abs_nonneg _)).trans
      (div_le_div_of_nonneg_left zero_le_one hM hk)

theorem P_uniform_bound (k : ι → ℤ) (a b : ι → ℝ) (M t : ℝ) (hM : 0 < M)
    (hsep : ∀ i j, k i-k j=0 ∨ M ≤ |((k i-k j:ℤ):ℝ)|)
    (hsum : ∀ i j, M ≤ |((k i+k j:ℤ):ℝ)|) :
    |P k a b t| ≤ (2/M) * (∑ i, |a i|) * (∑ j, |b j|) := by
  have hp (i j : ι) : |pairP k i j t| ≤ 2/M := by
    unfold pairP
    calc
      _ ≤ |primitive (k i-k j) t| + |primitive (k i+k j) t| := abs_sub _ _
      _ ≤ 1/M + 1/M := add_le_add (primitive_bound _ _ _ hM (hsep i j))
          (primitive_bound _ _ _ hM (Or.inr (hsum i j)))
      _ = _ := by ring
  unfold P
  calc
    _ ≤ ∑ i, |∑ j, a i*b j*pairP k i j t| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, ∑ j, |a i*b j*pairP k i j t| :=
      Finset.sum_le_sum fun i _ => Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, ∑ j, |a i| * |b j| * (2/M) := by
      apply Finset.sum_le_sum
      intro i hi
      apply Finset.sum_le_sum
      intro j hj
      rw [abs_mul,abs_mul]
      exact mul_le_mul_of_nonneg_left (hp i j) (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    _ = _ := by simp only [←Finset.sum_mul, ←Finset.mul_sum]; ring


theorem P_coefficient_deriv (k : ι → ℤ) (a b : ι → ℝ → ℝ)
    (a' b' : ι → ℝ) (r t : ℝ)
    (ha : ∀ i, HasDerivAt (a i) (a' i) r)
    (hb : ∀ i, HasDerivAt (b i) (b' i) r) :
    HasDerivAt (fun r => P k (fun i => a i r) (fun i => b i r) t)
      (P k a' (fun i => b i r) t + P k (fun i => a i r) b' t) r := by
  unfold P
  have h := HasDerivAt.fun_sum (u:=Finset.univ) (fun i (_ : i ∈ Finset.univ) =>
    HasDerivAt.fun_sum (u:=Finset.univ) (fun j (_ : j ∈ Finset.univ) =>
      ((ha i).mul (hb j)).mul_const (pairP k i j t)))
  convert h using 1
  simp only [add_mul, Finset.sum_add_distrib]

theorem P_coeff_deriv_bound (k : ι → ℤ) (a b : ι → ℝ → ℝ)
    (a' b' : ι → ℝ) (r t M : ℝ) (hM : 0 < M)
    (ha : ∀ i, HasDerivAt (a i) (a' i) r)
    (hb : ∀ i, HasDerivAt (b i) (b' i) r)
    (hsep : ∀ i j, k i-k j=0 ∨ M ≤ |((k i-k j:ℤ):ℝ)|)
    (hsum : ∀ i j, M ≤ |((k i+k j:ℤ):ℝ)|) :
    |deriv (fun r => P k (fun i => a i r) (fun i => b i r) t) r| ≤
      (2/M)*(∑ i, |a' i|)*(∑ j, |b j r|) + (2/M)*(∑ i, |a i r|)*(∑ j, |b' j|) := by
  rw [(P_coefficient_deriv k a b a' b' r t ha hb).deriv]
  exact (abs_add_le _ _).trans (add_le_add
    (P_uniform_bound k _ _ M t hM hsep hsum) (P_uniform_bound k _ _ M t hM hsep hsum))

#print axioms P_coefficient_deriv
#print axioms P_coeff_deriv_bound
#print axioms P_uniform_bound
#print axioms primitive_bound
#print axioms radial_correction_exact
#print axioms primitive_deriv
#print axioms pairP_deriv
#print axioms P_deriv
#print axioms Q_source
#print axioms Q_zero_integral
end CoolingFourier
