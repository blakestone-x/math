import Integral
import Mathlib.Analysis.Real.Pi.Bounds
open scoped BigOperators
open MeasureTheory
namespace BapatGini
noncomputable def binMean : Fin 4→ℝ :=
  ![1+2*Real.sqrt 2/Real.pi,1+(4-2*Real.sqrt 2)/Real.pi,
    1-(4-2*Real.sqrt 2)/Real.pi,1-2*Real.sqrt 2/Real.pi]
theorem sqrt2_bounds : (1414:ℝ)/1000<Real.sqrt 2 ∧ Real.sqrt 2<(1415:ℝ)/1000 := by
  constructor
  · apply (sq_lt_sq₀ (by norm_num) (Real.sqrt_nonneg _)).mp
    rw [Real.sq_sqrt (by norm_num)]
    norm_num
  · apply (sq_lt_sq₀ (Real.sqrt_nonneg _) (by norm_num)).mp
    rw [Real.sq_sqrt (by norm_num)]
    norm_num
theorem bin_numerical_bounds :
  2*Real.sqrt 2/Real.pi<(901:ℝ)/1000 ∧ (4-2*Real.sqrt 2)/Real.pi<(374:ℝ)/1000 ∧
  (372:ℝ)/1000<(4-2*Real.sqrt 2)/Real.pi ∧ (899:ℝ)/1000<2*Real.sqrt 2/Real.pi := by
  have hs := sqrt2_bounds
  have hp1 := Real.pi_gt_d4
  have hp2 := Real.pi_lt_d4
  refine ⟨(div_lt_iff₀ Real.pi_pos).mpr ?_,(div_lt_iff₀ Real.pi_pos).mpr ?_,
    (lt_div_iff₀ Real.pi_pos).mpr ?_,(lt_div_iff₀ Real.pi_pos).mpr ?_⟩ <;> linarith
theorem binMean_pos (i : Fin 4) : 0<binMean i := by
  obtain ⟨h1,h2,h3,h4⟩ := bin_numerical_bounds
  fin_cases i <;> simp [binMean] <;> linarith
theorem binMean_upper (i : Fin 4) : binMean i<(aVals i:ℝ)/1000 := by
  obtain ⟨h1,h2,h3,h4⟩ := bin_numerical_bounds
  fin_cases i <;> norm_num [binMean,aVals] <;> linarith
theorem moment_strict : (899:ℝ)/1000<2*Real.sqrt 2/Real.pi :=
  bin_numerical_bounds.2.2.2
noncomputable def envelope (x a : ℝ) : ℝ := 1-x/Real.sqrt (x^2+a)
theorem envelope_mono_a (x a b : ℝ) (hx : 0<x) (ha : 0≤a) (hab : a≤b) :
  envelope x a≤envelope x b := by
  unfold envelope
  have hs : 0<Real.sqrt (x^2+a) := Real.sqrt_pos.2 (by positivity)
  exact sub_le_sub_left (div_le_div_of_nonneg_left hx.le hs (Real.sqrt_le_sqrt (by linarith))) _
theorem bin_envelope (x : ℝ) (hx : 0<x) :
  (∑ i : Fin 4,envelope x (binMean i))/4≤pbar x := by
  have h (i : Fin 4) : envelope x (binMean i)≤envelope x ((aVals i:ℝ)/1000) :=
    envelope_mono_a x _ _ hx (binMean_pos i).le (binMean_upper i).le
  have H := Finset.sum_le_sum (fun i (_ : i∈(Finset.univ:Finset (Fin 4)))=>h i)
  have Heq : (∑ i : Fin 4,envelope x ((aVals i:ℝ)/1000))/4=pbar x := by
    unfold envelope pbar ratio
    rw [Finset.sum_sub_distrib]
    simp
    ring
  linarith
theorem one_mean_tail (x : ℝ) (hx : 0<x) : envelope x 1≤1/(2*x^2) := by
  let s := Real.sqrt (x^2+1)
  have hs : 0<s := Real.sqrt_pos.2 (by positivity)
  have hsq : s^2=x^2+1 := Real.sq_sqrt (by positivity)
  have hxs : x≤s := (sq_le_sq₀ hx.le hs.le).mp (by linarith)
  have h1 : envelope x 1=1/(s*(s+x)) := by
    change 1-x/s=_
    have hsp : 0<s+x := add_pos hs hx
    field_simp [hs.ne',hsp.ne']
    nlinarith
  rw [h1]
  apply one_div_le_one_div_of_le (by positivity)
  have h2 := mul_le_mul_of_nonneg_right hxs (show 0≤s+x by positivity)
  have h3 := mul_le_mul_of_nonneg_left (show 2*x≤s+x by linarith) hx.le
  nlinarith
theorem deterministic_gini_certificate {p : ℝ→ℝ}
    (hi : IntegrableOn (fun x=>p x^2) (Set.Ioi (0:ℝ)))
    (hI : IntervalIntegrable (fun x=>p x^2) volume 0 5)
    (hn : ∀ x,0≤x → 0≤p x) (h0 : p 0≤1)
    (hbin : ∀ x,0<x → p x≤(∑ i : Fin 4,envelope x (binMean i))/4)
    (hone : ∀ x,0<x → p x≤envelope x 1) :
    1/Real.sqrt 2 < 2*Real.sqrt 2/Real.pi-(∫ x in Set.Ioi (0:ℝ),p x^2)/2 := by
  have hb : ∀ x∈Set.Icc (0:ℝ) 5,p x≤pbar x := by
    intro x hx
    by_cases h : x=0
    · subst x
      simpa [pbar,ratio] using h0
    · have hp : 0<x := lt_of_le_of_ne hx.1 (Ne.symm h)
      exact (hbin x hp).trans (bin_envelope x hp)
  have ht : (∫ x in Set.Ioi (0:ℝ),p x^2)<(379:ℝ)/1000 :=
    full_envelope_square_integral hi hI (fun x hx=>hn x hx.1) hb
      (fun x hx=>hn x (le_of_lt (lt_trans (by norm_num : (0:ℝ)<5) hx)))
      (fun x hx=>let h : 0<x := lt_trans (by norm_num : (0:ℝ)<5) hx; (hone x h).trans (one_mean_tail x h))
  exact gini_strict_margin _ _ moment_strict ht
end BapatGini
#print axioms BapatGini.binMean
#print axioms BapatGini.sqrt2_bounds
#print axioms BapatGini.bin_numerical_bounds
#print axioms BapatGini.binMean_pos
#print axioms BapatGini.binMean_upper
#print axioms BapatGini.moment_strict
#print axioms BapatGini.envelope
#print axioms BapatGini.envelope_mono_a
#print axioms BapatGini.bin_envelope
#print axioms BapatGini.one_mean_tail
#print axioms BapatGini.deterministic_gini_certificate
