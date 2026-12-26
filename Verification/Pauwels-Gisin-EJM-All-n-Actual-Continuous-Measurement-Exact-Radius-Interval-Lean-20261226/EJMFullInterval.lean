import EJMFourLine
import EJMContinuousEven
import EJMActualMeasurement
open scoped BigOperators
namespace EJMFullInterval
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMContinuousOdd EJMContinuousEven EJMFourLine EJMActualMeasurement EJMCompleteRadius
noncomputable section
set_option maxHeartbeats 1000000

theorem coeff_pos (h : ℕ) : 0<coeff h := by
  unfold coeff
  exact div_pos (central_pos h) (by positivity)

theorem linear_radius_mem (h : ℕ) (a : Param) : par a*coeff h∈Set.Icc 0 (coeff h) := by
  exact ⟨mul_nonneg a.property.1 (coeff_nonneg h),by simpa using mul_le_mul_of_nonneg_right a.property.2 (coeff_nonneg h)⟩

theorem linear_radius_surjective (h : ℕ) :
    ∀ r∈Set.Icc (0:ℝ) (coeff h),∃ a : Param,par a*coeff h=r := by
  intro r hr
  have hh := coeff_pos h
  let a : Param := ⟨r/coeff h,div_nonneg hr.1 hh.le,(div_le_iff₀ hh).mpr (by simpa using hr.2)⟩
  exact ⟨a,div_mul_cancel₀ r hh.ne'⟩

def FullPath (n : ℕ) (hn : 2≤n) : Prop :=
  ∃ (f : Param→Amp n) (R : Param→ℝ),
    (∀ z,Continuous (fun a => f a z)) ∧ Continuous R ∧
    (∀ a,Flat (f a) ∧ R a∈Set.Icc 0 (coeff (n/2)) ∧
      (∀ j : Fin n,∀ axis : Axis,
        |(inner (U hn (f a)) (physical j axis (U hn (f a)))).re|=R a) ∧
      (∀ c d : Q n,
        inner (generatorWord hn (activeIndices c).toList (U hn (f a)))
          (generatorWord hn (activeIndices d).toList (U hn (f a)))=if c=d then 1 else 0)) ∧
    (∀ r∈Set.Icc (0:ℝ) (coeff (n/2)),∃ a : Param,R a=r)

theorem fullPath_linear (n : ℕ) (hn : 2≤n) (f : Param→Amp n)
    (hc : ∀ z,Continuous (fun a => f a z))
    (hf : ∀ a,Flat (f a) ∧ ∀ j : Fin n,∀ axis : Axis,
      (inner (U hn (f a)) (physical j axis (U hn (f a)))).re=par a*coeff (n/2)) :
    FullPath n hn := by
  refine ⟨f,fun a => par a*coeff (n/2),hc,continuous_subtype_val.mul continuous_const,?_,linear_radius_surjective (n/2)⟩
  intro a
  obtain ⟨hf,hm⟩ := hf a
  refine ⟨hf,linear_radius_mem (n/2) a,?_,fun c d => arbitrary_generator_orbit_orthogonal hn (f a) hf c d⟩
  intro j axis
  rw [hm,abs_of_nonneg (linear_radius_mem (n/2) a).1]

theorem fullPath_four : FullPath 4 (by decide) := by
  let f : Param→Amp 4 := fun a => lineAmp (par a)
  let R : Param→ℝ := fun a => radius4 (par a)
  refine ⟨f,R,?_,radius4_continuous.comp continuous_subtype_val,?_,?_⟩
  · intro z
    exact (lineAmp_continuous z).comp continuous_subtype_val
  · intro a
    have hf := lineAmp_flat (par a)
    have hr := radius4_mem (par a) a.property
    refine ⟨hf,hr,fun j axis => four_line_abs (par a) a.property j axis,fun c d =>
      arbitrary_generator_orbit_orthogonal (by decide) (f a) hf c d⟩
  · intro r hr
    obtain ⟨t,ht,he⟩ := four_line_full_interval r hr
    exact ⟨⟨t,ht⟩,he⟩

theorem fullPath_odd (h : ℕ) (hh : 2≤h) : FullPath (2*h+1) (by omega) := by
  obtain ⟨f,hc,hf⟩ := odd_continuous_radius h hh
  apply fullPath_linear _ _ f hc
  simpa only [show (2*h+1)/2=h by omega] using hf

theorem fullPath_even (h : ℕ) (hh : 3≤h) : FullPath (2*h) (by omega) := by
  by_cases h3 : h=3
  · subst h
    obtain ⟨f,hc,hf⟩ := six_continuous_radius
    exact fullPath_linear _ _ f hc hf
  · obtain ⟨f,hc,hf⟩ := even_continuous_radius_large h (by omega)
    apply fullPath_linear _ _ f hc
    simpa only [show (2*h)/2=h by omega] using hf

/-- Complete continuous actual orthonormal Pauli-orbit measurement path
through all common absolute radii, for every n≥4. The four-bit
source class159 line is prior; exact law and all-n sharp upper follow
the companion modules. -/
theorem all_n_continuous_measurement_interval (n : ℕ) (hn : 4≤n) : FullPath n (by omega) := by
  by_cases h4 : n=4
  · subst n
    exact fullPath_four
  · by_cases hp : n%2=0
    · obtain ⟨h,he⟩ : ∃ h : ℕ,n=2*h := ⟨n/2,by omega⟩
      subst n
      exact fullPath_even h (by omega)
    · obtain ⟨h,he⟩ : ∃ h : ℕ,n=2*h+1 := ⟨n/2,by omega⟩
      subst n
      exact fullPath_odd h (by omega)

/-- Complete exact attainable interval, in the full arbitrary flat-amplitude
phase ansatz. Radius in Euclidean Bloch coordinates is sqrt(3) times this common
absolute component. -/
theorem all_n_exact_attainable_interval (n : ℕ) (hn : 4≤n) (r : ℝ) :
    (∃ f : Amp n,Flat f ∧ ∀ j : Fin n,∀ axis : Axis,
      |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=r) ↔
    r∈Set.Icc 0 (coeff (n/2)) := by
  constructor
  · rintro ⟨f,hf,hm⟩
    have j : Fin n := ⟨0,by omega⟩
    refine ⟨?_,(all_n_sharp_optimum n hn).2 f r hf hm⟩
    rw [← hm j Axis.X]
    exact abs_nonneg _
  · intro hr
    obtain ⟨f,R,hfc,hRc,hpoint,hsurj⟩ := all_n_continuous_measurement_interval n hn
    obtain ⟨a,he⟩ := hsurj r hr
    exact ⟨f a,(hpoint a).1,fun j axis => ((hpoint a).2.2.1 j axis).trans he⟩

end
end EJMFullInterval

#print axioms EJMFullInterval.coeff_pos
#print axioms EJMFullInterval.linear_radius_mem
#print axioms EJMFullInterval.linear_radius_surjective
#print axioms EJMFullInterval.fullPath_linear
#print axioms EJMFullInterval.fullPath_four
#print axioms EJMFullInterval.fullPath_odd
#print axioms EJMFullInterval.fullPath_even
#print axioms EJMFullInterval.all_n_continuous_measurement_interval
#print axioms EJMFullInterval.all_n_exact_attainable_interval
