-- Exact finite coherent-gap Cesaro orbit and cut mixing. No asymptotic entropy or GAA claim.
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic
open Filter Topology MeasureTheory intervalIntegral
open scoped BigOperators
noncomputable section
namespace ResonantOrbit

def wave (w t : ℝ) : ℂ := Complex.exp ((w : ℂ) * Complex.I * (t : ℂ))
def avg (T : ℝ) (f : ℝ → ℂ) : ℂ := (T : ℂ)⁻¹ * ∫ t in (0:ℝ)..T, f t

theorem wave_norm (w t : ℝ) : ‖wave w t‖ = 1 := by
  rw [wave, Complex.norm_exp]
  simp [Complex.mul_re, Complex.mul_im]

theorem wave_zero (t : ℝ) : wave 0 t = 1 := by simp [wave]

theorem wave_integral (w T : ℝ) (hw : w ≠ 0) :
    (∫ t in (0:ℝ)..T, wave w t) = (wave w T - 1) / ((w : ℂ) * Complex.I) := by
  have hn : (w : ℂ) * Complex.I ≠ 0 := mul_ne_zero (by exact_mod_cast hw) Complex.I_ne_zero
  simpa [wave] using (integral_exp_mul_complex (a := 0) (b := T) hn)

theorem avg_wave_bound (w T : ℝ) (hw : w ≠ 0) (hT : 0 < T) :
    ‖avg T (wave w)‖ ≤ T⁻¹ * (2 / |w|) := by
  rw [avg, wave_integral w T hw, norm_mul, norm_inv, Complex.norm_real,
    norm_div, norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs, abs_of_pos hT]
  simp only [Real.norm_eq_abs]
  gcongr
  calc
    ‖wave w T - 1‖ ≤ ‖wave w T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
    _ = 2 := by rw [wave_norm, norm_one]; norm_num

theorem avg_wave_tendsto (w : ℝ) (hw : w ≠ 0) :
    Tendsto (fun T : ℝ => avg T (wave w)) atTop (𝓝 0) := by
  apply squeeze_zero_norm'
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with T hT
    exact avg_wave_bound w T hw hT
  · simpa using (tendsto_inv_atTop_zero.const_mul (2 / |w|)).congr' (Eventually.of_forall (fun T : ℝ => mul_comm _ _))

theorem avg_wave_zero (T : ℝ) (hT : T ≠ 0) :
    avg T (wave 0) = 1 := by
  simp [avg, wave]
  change (T : ℂ) * (T : ℂ)⁻¹ = 1
  exact mul_inv_cancel₀ (by exact_mod_cast hT)

theorem avg_wave_limit (w : ℝ) :
    Tendsto (fun T : ℝ => avg T (wave w)) atTop (𝓝 (if w = 0 then 1 else 0)) := by
  by_cases hw : w = 0
  · subst w
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℝ)] with T hT
    simpa using (avg_wave_zero T hT.ne').symm
  · simpa [hw] using avg_wave_tendsto w hw

theorem wave_continuous (w : ℝ) : Continuous (wave w) := by
  unfold wave
  fun_prop

theorem wave_add (u v t : ℝ) : wave u t * wave v t = wave (u+v) t := by
  rw [wave, wave, wave, ← Complex.exp_add]
  congr 1
  push_cast
  ring

def orbit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) (t : ℝ) :=
  ∑ j ∈ s, c j * wave (w j) t

theorem avg_orbit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) (T : ℝ) :
    avg T (orbit s w c) = ∑ j ∈ s, c j * avg T (wave (w j)) := by
  unfold avg orbit
  rw [intervalIntegral.integral_finset_sum]
  · rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    have h := intervalIntegral.integral_const_mul (a := 0) (b := T) (μ := volume) (c j) (wave (w j))
    calc
      _ = (T : ℂ)⁻¹ * (c j * ∫ t in (0:ℝ)..T, wave (w j) t) := congrArg (fun z : ℂ => (T : ℂ)⁻¹ * z) h
      _ = _ := by ring
  · intro j hj
    exact ((continuous_const.mul (wave_continuous (w j))).intervalIntegrable _ _)

theorem orbit_limit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) :
    Tendsto (fun T : ℝ => avg T (orbit s w c)) atTop
      (𝓝 (∑ j ∈ s, c j * (if w j = 0 then 1 else 0))) := by
  simp only [avg_orbit]
  exact tendsto_finset_sum s (fun j _ => (avg_wave_limit (w j)).const_mul (c j))

theorem orbit_mul {ι κ : Type*} (s : Finset ι) (r : Finset κ)
    (w : ι → ℝ) (v : κ → ℝ) (c : ι → ℂ) (d : κ → ℂ) (t : ℝ) :
    orbit s w c t * orbit r v d t =
      orbit (s ×ˢ r) (fun j => w j.1 + v j.2) (fun j => c j.1 * d j.2) t := by
  unfold orbit
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_product]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [← wave_add]
  ring

theorem orbit_mul_limit {ι κ : Type*} (s : Finset ι) (r : Finset κ)
    (w : ι → ℝ) (v : κ → ℝ) (c : ι → ℂ) (d : κ → ℂ) :
    Tendsto (fun T : ℝ => avg T (fun t => orbit s w c t * orbit r v d t)) atTop
      (𝓝 (∑ j ∈ s ×ˢ r, (c j.1 * d j.2) * (if w j.1 + v j.2 = 0 then 1 else 0))) := by
  convert orbit_limit (s ×ˢ r) (fun j => w j.1 + v j.2) (fun j => c j.1 * d j.2) using 1
  funext T
  congr 1
  funext t
  exact orbit_mul s r w v c d t

theorem wave_conj (w t : ℝ) : (starRingEnd ℂ) (wave w t) = wave (-w) t := by
  rw [wave, wave, ← Complex.exp_conj]
  congr 1
  simp [map_mul]

theorem orbit_conj {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) (t : ℝ) :
    star (orbit s w c t) = orbit s (fun j => -w j) (fun j => star (c j)) t := by
  change (starRingEnd ℂ) (orbit s w c t) = _
  simp [orbit, map_sum, map_mul, wave_conj]

theorem orbit_normSq_limit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) :
    Tendsto (fun T : ℝ => avg T (fun t => (Complex.normSq (orbit s w c t) : ℂ))) atTop
      (𝓝 (∑ j ∈ s ×ˢ s, (c j.1 * star (c j.2)) * (if w j.1 = w j.2 then 1 else 0))) := by
  have hh := orbit_mul_limit s s w (fun j => -w j) c (fun j => star (c j))
  simp only [add_neg_eq_zero] at hh
  convert hh using 1
  funext T
  congr 1
  funext t
  rw [← orbit_conj]
  exact (Complex.mul_conj _).symm
  
def gapCoeff {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) (z : ℝ) :=
  ∑ j ∈ s.filter (fun j => w j = z), c j

theorem orbit_grouped {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) (t : ℝ) :
    orbit s w c t = orbit (s.image w) id (gapCoeff s w c) t := by
  unfold orbit gapCoeff
  symm
  simp only [id_eq, Finset.sum_mul]
  rw [← Finset.sum_fiberwise_of_maps_to (fun j hj => Finset.mem_image_of_mem w hj) (fun j => c j * wave (w j) t)]
  apply Finset.sum_congr rfl
  intro z hz
  apply Finset.sum_congr rfl
  intro j hj
  rw [(Finset.mem_filter.mp hj).2]

theorem orbit_normSq_grouped_limit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) :
    Tendsto (fun T : ℝ => avg T (fun t => (Complex.normSq (orbit s w c t) : ℂ))) atTop
      (𝓝 (∑ z ∈ s.image w, (Complex.normSq (gapCoeff s w c z) : ℂ))) := by
  have hh := orbit_normSq_limit (s.image w) id (gapCoeff s w c)
  simp only [id_eq] at hh
  have he : (∑ j ∈ (s.image w) ×ˢ (s.image w),
      (gapCoeff s w c j.1 * star (gapCoeff s w c j.2)) *
        (if j.1 = j.2 then 1 else 0)) =
      ∑ z ∈ s.image w, (Complex.normSq (gapCoeff s w c z) : ℂ) := by
    rw [Finset.sum_product]
    apply Finset.sum_congr rfl
    intro z hz
    simp_rw [mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq]
    simp only [hz, if_true]
    exact Complex.mul_conj _
  have hh' : Tendsto (fun T : ℝ => avg T (fun t => (Complex.normSq (orbit (s.image w) id (gapCoeff s w c) t) : ℂ))) atTop
      (𝓝 (∑ z ∈ s.image w, (Complex.normSq (gapCoeff s w c z) : ℂ))) := by
    convert hh using 1
    rw [← he]
    congr
  convert hh' using 1
  funext T
  congr 1
  funext t
  rw [orbit_grouped s w c]

theorem orbit_first_grouped_limit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) :
    Tendsto (fun T : ℝ => avg T (orbit s w c)) atTop (𝓝 (gapCoeff s w c 0)) := by
  have hh := orbit_limit s w c
  have he : (∑ j ∈ s, c j * (if w j = 0 then 1 else 0)) = gapCoeff s w c 0 := by
    simp [gapCoeff, Finset.sum_filter, mul_ite]
  convert hh using 1
  rw [← he]

theorem avg_sub (f g : ℝ → ℂ) (hf : Continuous f) (hg : Continuous g) (T : ℝ) :
    avg T (fun t => f t - g t) = avg T f - avg T g := by
  unfold avg
  rw [intervalIntegral.integral_sub (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _), mul_sub]

theorem orbit_continuous {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ) :
    Continuous (orbit s w c) := by
  unfold orbit
  exact continuous_finset_sum _ (fun j _ => continuous_const.mul (wave_continuous (w j)))

theorem coherent_mixing_limit {ι : Type*} (s : Finset ι) (w : ι → ℝ) (c : ι → ℂ)
    (p : ℝ → ℝ) (hp : ∀ t, orbit s w c t = (p t : ℂ)) :
    Tendsto (fun T : ℝ => avg T (fun t => ((p t * (1 - p t) : ℝ) : ℂ))) atTop
      (𝓝 (gapCoeff s w c 0 - ∑ z ∈ s.image w, (Complex.normSq (gapCoeff s w c z) : ℂ))) := by
  have hcont := orbit_continuous s w c
  have hs : Continuous (fun t => (Complex.normSq (orbit s w c t) : ℂ)) :=
    Complex.continuous_ofReal.comp (Complex.continuous_normSq.comp hcont)
  have hh := (orbit_first_grouped_limit s w c).sub (orbit_normSq_grouped_limit s w c)
  convert hh using 1
  funext T
  rw [← avg_sub _ _ hcont hs]
  congr 1
  funext t
  rw [hp, Complex.normSq_ofReal]
  push_cast
  ring

def transition {ι : Type*} (s : Finset ι) (E : ι → ℝ)
    (v : ι → ℂ) (t : ℝ) := orbit s E v t

theorem transition_probability {ι : Type*} (s : Finset ι) (E : ι → ℝ)
    (v : ι → ℂ) (t : ℝ) :
    (Complex.normSq (transition s E v t) : ℂ) =
      orbit (s ×ˢ s) (fun j => E j.1 - E j.2) (fun j => v j.1 * star (v j.2)) t := by
  unfold transition
  rw [← Complex.mul_conj]
  change orbit s E v t * star (orbit s E v t) = _
  rw [orbit_conj]
  simpa [sub_eq_add_neg] using orbit_mul s s E (fun j => -E j) v (fun j => star (v j)) t

def cutProbability {ι κ : Type*} (s : Finset ι) (A : Finset κ) (E : ι → ℝ)
    (v : κ → ι → ℂ) (t : ℝ) :=
  ∑ a ∈ A, Complex.normSq (transition s E (v a) t)

theorem cut_probability_orbit {ι κ : Type*} (s : Finset ι) (A : Finset κ) (E : ι → ℝ)
    (v : κ → ι → ℂ) (t : ℝ) :
    (cutProbability s A E v t : ℂ) =
      orbit (s ×ˢ s) (fun j => E j.1 - E j.2)
        (fun j => ∑ a ∈ A, v a j.1 * star (v a j.2)) t := by
  unfold cutProbability
  push_cast
  simp_rw [transition_probability]
  unfold orbit
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  rw [Finset.sum_mul]

theorem spectral_cut_coherent_limit {ι κ : Type*} (s : Finset ι) (A : Finset κ) (E : ι → ℝ)
    (v : κ → ι → ℂ) :
    let w : ι × ι → ℝ := fun j => E j.1 - E j.2
    let c : ι × ι → ℂ := fun j => ∑ a ∈ A, v a j.1 * star (v a j.2)
    let p := cutProbability s A E v
    Tendsto (fun T : ℝ => avg T (fun t => ((p t * (1 - p t) : ℝ) : ℂ))) atTop
      (𝓝 (gapCoeff (s ×ˢ s) w c 0 -
        ∑ z ∈ (s ×ˢ s).image w, (Complex.normSq (gapCoeff (s ×ˢ s) w c z) : ℂ))) := by
  exact coherent_mixing_limit (s ×ˢ s) _ _ _ (fun t => (cut_probability_orbit s A E v t).symm)

end ResonantOrbit

#print axioms ResonantOrbit.wave
#print axioms ResonantOrbit.avg
#print axioms ResonantOrbit.wave_norm
#print axioms ResonantOrbit.wave_zero
#print axioms ResonantOrbit.wave_integral
#print axioms ResonantOrbit.avg_wave_bound
#print axioms ResonantOrbit.avg_wave_tendsto
#print axioms ResonantOrbit.avg_wave_zero
#print axioms ResonantOrbit.avg_wave_limit
#print axioms ResonantOrbit.wave_continuous
#print axioms ResonantOrbit.wave_add
#print axioms ResonantOrbit.orbit
#print axioms ResonantOrbit.avg_orbit
#print axioms ResonantOrbit.orbit_limit
#print axioms ResonantOrbit.orbit_mul
#print axioms ResonantOrbit.orbit_mul_limit
#print axioms ResonantOrbit.wave_conj
#print axioms ResonantOrbit.orbit_conj
#print axioms ResonantOrbit.orbit_normSq_limit
#print axioms ResonantOrbit.gapCoeff
#print axioms ResonantOrbit.orbit_grouped
#print axioms ResonantOrbit.orbit_normSq_grouped_limit
#print axioms ResonantOrbit.orbit_first_grouped_limit
#print axioms ResonantOrbit.avg_sub
#print axioms ResonantOrbit.orbit_continuous
#print axioms ResonantOrbit.coherent_mixing_limit
#print axioms ResonantOrbit.transition
#print axioms ResonantOrbit.transition_probability
#print axioms ResonantOrbit.cutProbability
#print axioms ResonantOrbit.cut_probability_orbit
#print axioms ResonantOrbit.spectral_cut_coherent_limit
