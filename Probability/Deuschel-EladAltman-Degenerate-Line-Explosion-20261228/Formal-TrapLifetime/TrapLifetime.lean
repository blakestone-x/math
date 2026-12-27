import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic

open MeasureTheory Set
set_option linter.unusedVariables false
open scoped BigOperators

namespace TrapLifetime

variable {Ω : Type*} [MeasurableSpace Ω]

theorem integral_sq_cauchy (μ : Measure Ω) [IsFiniteMeasure μ] (f : Ω → ℝ)
    (hf : Integrable f μ) (hf2 : Integrable (fun x => f x ^ 2) μ) :
    (∫ x, f x ∂μ)^2 ≤ μ.real Set.univ * (∫ x, f x ^ 2 ∂μ) := by
  let a := ∫ x, f x ∂μ
  let p := μ.real Set.univ
  let b := ∫ x, f x ^ 2 ∂μ
  by_cases hp : p = 0
  · have hu : μ Set.univ = 0 := by
      exact (((ENNReal.toReal_eq_zero_iff _).mp hp)).resolve_right (measure_ne_top μ _)
    have hz : μ = 0 := Measure.measure_univ_eq_zero.mp hu
    subst μ
    simp
  · have pp : 0 < p := lt_of_le_of_ne ENNReal.toReal_nonneg (Ne.symm hp)
    let c := a / p
    have h1 : Integrable (fun x => f x ^ 2 - (2*c) * f x) μ :=
      hf2.sub (hf.const_mul _)
    have hpos : 0 ≤ ∫ x, (f x ^ 2 - (2*c)*f x) + c^2 ∂μ := by
      apply integral_nonneg
      intro x
      change 0 ≤ f x ^ 2 - 2*c*f x + c^2
      nlinarith [sq_nonneg (f x-c)]
    rw [integral_add h1 (integrable_const _), integral_sub hf2 (hf.const_mul _),
      integral_const_mul, integral_const, smul_eq_mul] at hpos
    change 0 ≤ (b - 2*c*a) + p*c^2 at hpos
    have hca : p*c = a := by dsimp [c]; field_simp
    have h := mul_nonneg pp.le hpos
    nlinarith [congrArg (fun z : ℝ => z^2) hca, congrArg (fun z : ℝ => a*z) hca]

theorem paley_half (μ : Measure Ω) [IsProbabilityMeasure μ] (f : Ω → ℝ)
    (hm : Measurable f) (hn : ∀ x, 0 ≤ f x)
    (hf : Integrable f μ) (hf2 : Integrable (fun x => f x ^ 2) μ) :
    (∫ x, f x ∂μ)^2 / 4 ≤
      μ.real {x | (∫ y, f y ∂μ)/2 ≤ f x} * (∫ x, f x ^ 2 ∂μ) := by
  let a := ∫ x, f x ∂μ
  let E : Set Ω := {x | a/2 ≤ f x}
  have hE : MeasurableSet E := measurableSet_le measurable_const hm
  have ha : 0 ≤ a := integral_nonneg hn
  have hsmall : ∫ x in Eᶜ, f x ∂μ ≤ a/2 := by
    calc
      _ ≤ ∫ _ in Eᶜ, a/2 ∂μ := integral_mono_ae hf.restrict (integrable_const _) (ae_restrict_iff' hE.compl |>.mpr (ae_of_all _ fun x hx => le_of_lt (lt_of_not_ge hx)))
      _ = μ.real Eᶜ * (a/2) := by rw [integral_const, smul_eq_mul]; simp [Measure.real, Measure.restrict_apply MeasurableSet.univ]
      _ ≤ a/2 := by
        simpa using mul_le_mul_of_nonneg_right (measureReal_le_one (μ := μ) (s := Eᶜ)) (show 0 ≤ a/2 by positivity)
  have hsum := integral_add_compl hE hf
  have hl : a/2 ≤ ∫ x in E, f x ∂μ := by linarith
  have hq := integral_sq_cauchy (μ.restrict E) f hf.restrict hf2.restrict
  have hp : (μ.restrict E).real univ = μ.real E := by simp [Measure.real, Measure.restrict_apply MeasurableSet.univ]
  rw [hp] at hq
  have hs : ∫ x in E, f x ^ 2 ∂μ ≤ ∫ x, f x ^ 2 ∂μ :=
    integral_mono_measure Measure.restrict_le_self (ae_of_all _ fun x => sq_nonneg _) hf2
  have hsq : a^2/4 ≤ (∫ x in E, f x ∂μ)^2 := by
    nlinarith [mul_nonneg (show 0 ≤ a/2 by positivity) (sub_nonneg.mpr hl),sq_nonneg ((∫ x in E, f x ∂μ) - a/2)]
  exact hsq.trans (hq.trans (mul_le_mul_of_nonneg_left hs ENNReal.toReal_nonneg))

theorem diag_bound {X : Type*} (B : Finset X) (w k : X → ℝ) (d e R : ℝ)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hR : 0 ≤ R)
    (hw : ∀ x ∈ B, 0 ≤ w x)
    (hvol : 0 < ∑ x ∈ B, w x)
    (hnorm : ∑ x ∈ B, w x*k x ≤ 1)
    (hosc : ∀ x ∈ B, (d-k x)^2 ≤ R*e)
    (ht : ℝ) (htp : 0 < ht) (hc : 0 ≤ e) (henergy : e ≤ d/ht) :
    d ≤ 4*R/ht + 2/(∑ x ∈ B, w x) := by
  by_cases H : d ≤ 4*R/ht
  · have := div_nonneg (show (0:ℝ) ≤ 2 by norm_num) hvol.le
    linarith
  · have hd' : 0 < d := lt_of_le_of_lt (by positivity : 0 ≤ 4*R/ht) (lt_of_not_ge H)
    have hr : R*e < d^2/4 := by
      calc
        R*e ≤ R*(d/ht) := mul_le_mul_of_nonneg_left henergy hR
        _ = (4*R/ht)*d/4 := by ring
        _ < d*d/4 := by gcongr; exact lt_of_not_ge H
        _ = d^2/4 := by ring
    have hk : ∀ x ∈ B, d/2 ≤ k x := by
      intro x hx
      by_contra hn
      have hh : d/2 < d-k x := by linarith
      have hsq := mul_lt_mul_of_pos_left hh (show 0 < d/2 by positivity)
      nlinarith [hosc x hx,sq_nonneg ((d-k x)-d/2)]
    have hsum : (∑ x ∈ B, w x) * (d/2) ≤ 1 := by
      rw [Finset.sum_mul]
      exact (Finset.sum_le_sum (fun x hx => mul_le_mul_of_nonneg_left (hk x hx) (hw x hx))).trans hnorm
    have hdd : d ≤ 2/(∑ x ∈ B, w x) := (le_div_iff₀ hvol).2 (by nlinarith)
    have : 0 ≤ 4*R/ht := by positivity
    linarith

theorem product_holding_rate (h v : ℝ) (hh : 0 < h) (hv : 0 < v) :
    (2/v+2/h)/(1/(v*h)) = 2*h+2*v ∧
    (1/v)/(2/v+2/h) = h/(2*h+2*v) ∧
    (1/h)/(2/v+2/h) = v/(2*h+2*v) := by
  have hsum : h+v ≠ 0 := ne_of_gt (by positivity)
  constructor
  · field_simp
  constructor <;> field_simp

theorem critical_equiv (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (ha' : a < 1) (hb' : b < 1) :
    ((1/a-1)/2)*((1/b-1)/2) > 1 ↔
      (1-a)/(1+a)+(1-b)/(1+b) > 1 := by
  have h1 : 0 < 4*a*b := by positivity
  have h2 : 0 < (1+a)*(1+b) := by positivity
  rw [show ((1/a-1)/2)*((1/b-1)/2) = (1-a)*(1-b)/(4*a*b) by field_simp; ring]
  rw [show (1-a)/(1+a)+(1-b)/(1+b) = ((1-a)*(1+b)+(1-b)*(1+a))/((1+a)*(1+b)) by field_simp]
  rw [gt_iff_lt, lt_div_iff₀ h1, gt_iff_lt, lt_div_iff₀ h2]
  constructor <;> intro h <;> nlinarith

theorem positive_probability_unbounded (μ : Measure Ω) [IsProbabilityMeasure μ]
    (F : ℕ → Ω → ℝ) (hM : ∀ n, Measurable (F n))
    (hN : ∀ n x, 0 ≤ F n x)
    (hI : ∀ n, Integrable (F n) μ)
    (hI2 : ∀ n, Integrable (fun x => F n x ^ 2) μ)
    (K : ℝ) (hK : 0 < K)
    (hunbounded : ∀ M : ℝ, ∃ n, M ≤ ∫ x, F n x ∂μ)
    (hb : ∀ n, ∫ x, F n x ^ 2 ∂μ ≤ K * (∫ x, F n x ∂μ)^2) :
    ENNReal.ofReal (1/(4*K)) ≤ μ {x | ∀ m : ℕ, ∃ n : ℕ, (m : ℝ) ≤ F n x} := by
  let A (m : ℕ) : Set Ω := ⋃ n : ℕ, {x | (m : ℝ) ≤ F n x}
  have hA : ∀ m, MeasurableSet (A m) := fun m =>
    MeasurableSet.iUnion (fun n => measurableSet_le measurable_const (hM n))
  have hanti : Antitone A := by
    intro m l hml x hx
    obtain ⟨n,hn⟩ := Set.mem_iUnion.mp hx
    exact Set.mem_iUnion.mpr ⟨n,(show (m : ℝ) ≤ l by exact_mod_cast hml).trans hn⟩
  have hbound : ∀ m, ENNReal.ofReal (1/(4*K)) ≤ μ (A m) := by
    intro m
    obtain ⟨n,hn⟩ := hunbounded (2*(m:ℝ)+1)
    let a := ∫ x, F n x ∂μ
    have ha : 0 < a := by
      change 2*(m:ℝ)+1 ≤ a at hn
      have : 0 ≤ (m:ℝ) := by positivity
      linarith
    let E : Set Ω := {x | a/2 ≤ F n x}
    have hsub : E ⊆ A m := by
      intro x hx
      apply Set.mem_iUnion.mpr
      refine ⟨n,?_⟩
      change (m:ℝ) ≤ F n x
      change a/2 ≤ F n x at hx
      change 2*(m:ℝ)+1 ≤ a at hn
      linarith
    have h := paley_half μ (F n) (hM n) (hN n) (hI n) (hI2 n)
    change a^2/4 ≤ μ.real E * (∫ x, F n x ^ 2 ∂μ) at h
    have h' := h.trans (mul_le_mul_of_nonneg_left (hb n) (show 0 ≤ μ.real E from ENNReal.toReal_nonneg))
    change a^2/4 ≤ μ.real E * (K*a^2) at h'
    have ha2 : 0 < a^2 := by positivity
    have hk' : 1/4 ≤ μ.real E*K := by
      apply (mul_le_mul_iff_right₀ ha2).mp
      convert h' using 1 <;> ring
    have hreal : 1/(4*K) ≤ μ.real E := (div_le_iff₀ (by positivity : 0 < 4*K)).mpr (by nlinarith)
    exact ((ENNReal.ofReal_le_iff_le_toReal (measure_ne_top μ E)).mpr hreal).trans (measure_mono hsub)
  have hset : {x | ∀ m : ℕ, ∃ n : ℕ, (m:ℝ) ≤ F n x} = ⋂ m : ℕ, A m := by
    ext x
    simp [A]
  rw [hset, hanti.measure_iInter (fun m => (hA m).nullMeasurableSet) ⟨0,measure_ne_top μ _⟩]
  exact le_iInf hbound

theorem path_oscillation (f : ℕ → ℝ) (n : ℕ) :
    (f n - f 0)^2 ≤ (n : ℝ) * ∑ j ∈ Finset.range n, (f (j+1) - f j)^2 := by
  have ht : ∑ j ∈ Finset.range n, (f (j+1) - f j) = f n-f 0 := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih]; ring
  have hc := Finset.sum_mul_sq_le_sq_mul_sq (Finset.range n)
      (fun _ => (1 : ℝ)) (fun j => f (j+1)-f j)
  simp only [one_mul, one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, ht] at hc
  exact hc


theorem finite_line_diagonal (f w : ℕ → ℝ) (R : ℕ) (t : ℝ)
    (ht : 0 < t) (hf : 0 ≤ f 0)
    (hw : ∀ j ≤ R, 0 ≤ w j)
    (hvol : 0 < ∑ j ∈ Finset.range (R+1), w j)
    (hnorm : ∑ j ∈ Finset.range (R+1), w j * f j ≤ 1)
    (henergy : (∑ j ∈ Finset.range R, (f (j+1)-f j)^2) ≤ f 0/t) :
    f 0 ≤ 4*(R:ℝ)/t + 2/(∑ j ∈ Finset.range (R+1), w j) := by
  let e := ∑ j ∈ Finset.range R, (f (j+1)-f j)^2
  have h0 : 0 ≤ e := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  apply diag_bound (Finset.range (R+1)) w f (f 0) e R hf h0 (by positivity)
    (fun j hj => hw j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))) hvol hnorm _ t ht h0 henergy
  intro j hj
  have hj' : j ≤ R := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hsum : ∑ l ∈ Finset.range j, (f (l+1)-f l)^2 ≤ e :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.mpr hj') (fun _ _ _ => sq_nonneg _)
  calc
    (f 0-f j)^2 = (f j-f 0)^2 := by ring
    _ ≤ (j:ℝ) * ∑ l ∈ Finset.range j, (f (l+1)-f l)^2 := path_oscillation f j
    _ ≤ (j:ℝ)*e := mul_le_mul_of_nonneg_left hsum (by positivity)
    _ ≤ (R:ℝ)*e := mul_le_mul_of_nonneg_right (by exact_mod_cast hj') h0


noncomputable def epsilon (a : ℝ) : ℝ := max ((1/a-1)/2) 0
noncomputable def beta (a : ℝ) : ℝ := max ((1-a)/(1+a)) 0

theorem epsilon_beta_threshold (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    epsilon a * epsilon b > 1 ↔ beta a + beta b > 1 := by
  have hb_lt (x : ℝ) (hx : 0 < x) : beta x < 1 := by
    unfold beta
    apply max_lt
    · apply (div_lt_iff₀ (by positivity : 0 < 1+x)).2
      linarith
    · norm_num
  have hezero (x : ℝ) (hx : 0 < x) (h : 1 ≤ x) : epsilon x = 0 := by
    unfold epsilon
    apply max_eq_right
    have hh : 1/x ≤ 1 := (div_le_iff₀ hx).2 (by linarith)
    linarith
  have hbzero (x : ℝ) (hx : 0 < x) (h : 1 ≤ x) : beta x = 0 := by
    unfold beta
    apply max_eq_right
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)
  by_cases hA : 1 ≤ a
  · rw [hezero a ha hA, hbzero a ha hA]
    simp [not_lt_of_ge (le_of_lt (hb_lt b hb))]
  by_cases hB : 1 ≤ b
  · rw [hezero b hb hB, hbzero b hb hB]
    simp [not_lt_of_ge (le_of_lt (hb_lt a ha))]
  have hA' : a < 1 := lt_of_not_ge hA
  have hB' : b < 1 := lt_of_not_ge hB
  have hEa (x : ℝ) (hx : 0 < x) (h : x < 1) : epsilon x = (1/x-1)/2 := by
    unfold epsilon
    apply max_eq_left
    have hv : 1 ≤ 1/x := (le_div_iff₀ hx).2 (by linarith)
    linarith
  have hBa (x : ℝ) (hx : 0 < x) (h : x < 1) : beta x = (1-x)/(1+x) := by
    unfold beta
    apply max_eq_left
    exact div_nonneg (by linarith) (by positivity)
  rw [hEa a ha hA',hEa b hb hB',hBa a ha hA',hBa b hb hB']
  exact critical_equiv a b ha hb hA' hB'


theorem critical_equality (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    ((1/a-1)/2)*((1/b-1)/2) = 1 ↔
      (1-a)/(1+a)+(1-b)/(1+b) = 1 := by
  have h1 : 0 < 4*a*b := by positivity
  have h2 : 0 < (1+a)*(1+b) := by positivity
  rw [show ((1/a-1)/2)*((1/b-1)/2) = (1-a)*(1-b)/(4*a*b) by field_simp; ring]
  rw [show (1-a)/(1+a)+(1-b)/(1+b) = ((1-a)*(1+b)+(1-b)*(1+a))/((1+a)*(1+b)) by field_simp]
  rw [div_eq_iff (ne_of_gt h1), div_eq_iff (ne_of_gt h2)]
  constructor <;> intro h <;> nlinarith


end TrapLifetime

#print axioms TrapLifetime.integral_sq_cauchy
#print axioms TrapLifetime.paley_half
#print axioms TrapLifetime.diag_bound
#print axioms TrapLifetime.product_holding_rate
#print axioms TrapLifetime.critical_equiv
#print axioms TrapLifetime.positive_probability_unbounded
#print axioms TrapLifetime.path_oscillation
#print axioms TrapLifetime.finite_line_diagonal
#print axioms TrapLifetime.epsilon
#print axioms TrapLifetime.beta
#print axioms TrapLifetime.epsilon_beta_threshold
#print axioms TrapLifetime.critical_equality
