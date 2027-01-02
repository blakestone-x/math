import PhasePi
import Radial
import Mathlib.Algebra.MvPolynomial.Basic
open scoped BigOperators
open MeasureTheory AddCircle
namespace BapatSphere
local instance : Fact (0 < (1:ℝ)) := ⟨by norm_num⟩
local instance : IsProbabilityMeasure phaseLaw := by unfold phaseLaw; infer_instance
theorem continuous_phaseMonomial (a : Fin 3→ℕ) : Continuous (phaseMonomial a) := by
  unfold phaseMonomial
  fun_prop
theorem phaseEnergy_diagonal {K : Type*} [DecidableEq K] (s : Finset K) (e : K→Fin 3→ℕ)
    (he : Function.Injective e) (c : K→ℂ) :
    (∫ θ,(∑ a∈s,c a*phaseMonomial (e a) θ)*star (∑ b∈s,c b*phaseMonomial (e b) θ) ∂phaseLaw)=
      ∑ a∈s,c a*star (c a) := by
  classical
  have hc (a b : K) : Continuous (fun θ => c a*star (c b)*
      (phaseMonomial (e a) θ*star (phaseMonomial (e b) θ))) := by
    have h1 := continuous_phaseMonomial (e a)
    have h2 := continuous_phaseMonomial (e b)
    fun_prop
  calc
    _ = ∫ θ,∑ a∈s,∑ b∈s,c a*star (c b)*
       (phaseMonomial (e a) θ*star (phaseMonomial (e b) θ)) ∂phaseLaw := by
      apply integral_congr_ae
      filter_upwards [] with θ
      simp only [star_sum,star_mul,Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      ring
    _ = ∑ a∈s,∑ b∈s, ∫ θ,c a*star (c b)*
       (phaseMonomial (e a) θ*star (phaseMonomial (e b) θ)) ∂phaseLaw := by
      rw [integral_finset_sum]
      · apply Finset.sum_congr rfl
        intro a ha
        rw [integral_finset_sum]
        exact fun b hb=>(hc a b).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
      · intro a ha
        exact integrable_finset_sum _ (fun b hb=>(hc a b).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    _ = ∑ a∈s,∑ b∈s,c a*star (c b)*(if e a=e b then 1 else 0) := by
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      rw [←phaseMonomial_pair_integral]
      exact integral_const_mul _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro a ha
      rw [Finset.sum_eq_single a]
      · simp
      · intro b hb hne
        simp [he.eq_iff,Ne.symm hne]
      · simp [ha]
noncomputable def sphereChart (u v : ℝ) (θ : PhaseSpace) (i : Fin 3) : ℂ :=
  (Real.sqrt (radialMass u v i):ℂ)*fourier 1 (θ i)
theorem sphereChart_norm_sq {u v : ℝ} (hu : u∈Set.Icc (0:ℝ) 1) (hv : v∈Set.Icc (0:ℝ) 1)
    (θ : PhaseSpace) : ∑ i,‖sphereChart u v θ i‖^2=1 := by
  calc
    _ = ∑ i,radialMass u v i := by
      apply Finset.sum_congr rfl
      intro i hi
      simp [sphereChart,fourier_apply,Complex.norm_real,abs_of_nonneg (Real.sqrt_nonneg _),Real.sq_sqrt (radialMass_nonneg hu hv i)]
    _ = _ := radialMass_sum u v
noncomputable def radialAmplitude (u v : ℝ) (m : Fin 3→₀ℕ) : ℂ :=
  ∏ i,(Real.sqrt (radialMass u v i):ℂ)^m i
theorem monomial_eval_chart (m : Fin 3→₀ℕ) (u v : ℝ) (θ : PhaseSpace) :
  (∏ i,sphereChart u v θ i ^m i)=radialAmplitude u v m * phaseMonomial m θ := by
  unfold sphereChart radialAmplitude phaseMonomial
  simp [mul_pow,Finset.prod_mul_distrib]
end BapatSphere

#print axioms BapatSphere.continuous_phaseMonomial
#print axioms BapatSphere.phaseEnergy_diagonal
#print axioms BapatSphere.sphereChart
#print axioms BapatSphere.sphereChart_norm_sq
#print axioms BapatSphere.radialAmplitude
#print axioms BapatSphere.monomial_eval_chart
