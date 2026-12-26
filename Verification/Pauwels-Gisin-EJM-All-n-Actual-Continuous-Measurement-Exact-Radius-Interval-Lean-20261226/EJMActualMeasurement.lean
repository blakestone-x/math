import EJMCompleteRadius
open scoped BigOperators
namespace EJMActualMeasurement
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMCompleteRadius
noncomputable section

theorem flat_complex {n : ℕ} (f : Amp n) (hf : Flat f) (z : Q n) :
    (starRingEnd ℂ) (f z)*f z=1 := by
  apply Complex.ext
  · exact hf z
  · simp [Complex.mul_im]
    ring

theorem arbitrary_orbit_orthogonal {n : ℕ} (hn : 2≤n) (f : Amp n) (hf : Flat f) (c d : Q n) :
    inner (U hn (Z c f)) (U hn (Z d f))=if c=d then 1 else 0 := by
  rw [U_inner]
  unfold inner
  have hp : ∀ z : Q n, (starRingEnd ℂ) (Z c f z)*Z d f z=(char (c+d) z:ℂ) := by
    intro z
    unfold Z
    rw [map_mul,map_intCast,char_add_left]
    push_cast
    calc
      _ = (char c z:ℂ)*(char d z:ℂ)*((starRingEnd ℂ) (f z)*f z) := by ring
      _ = _ := by rw [flat_complex f hf z,mul_one]
  simp_rw [hp]
  by_cases h : c=d
  · subst d
    rw [cube_add_self]
    simp [char_zero_left,show (2:ℂ)^n≠0 from pow_ne_zero _ (by norm_num)]
  · rw [if_neg h]
    have hn : c+d≠0 := by
      intro he
      have hh := congrArg (fun t => t+d) he
      exact h (by simpa [add_assoc,cube_add_self] using hh)
    have hs := char_sum_of_ne_zero (c+d) hn
    have hs' : ∑ z : Q n,(char (c+d) z:ℂ)=0 := by exact_mod_cast hs
    rw [hs',zero_div]

theorem arbitrary_generator_orbit {n : ℕ} (hn : 2≤n) (f : Amp n) (c : Q n) :
    generatorWord hn (activeIndices c).toList (U hn f)=U hn (Z c f) := by
  have he := generatorWord_pullback hn (activeIndices c).toList f
  rw [active_sum] at he
  have hh := congrArg (U hn) he
  simpa [U_Udag] using hh

theorem arbitrary_generator_orbit_orthogonal {n : ℕ} (hn : 2≤n) (f : Amp n) (hf : Flat f)
    (c d : Q n) :
    inner (generatorWord hn (activeIndices c).toList (U hn f))
      (generatorWord hn (activeIndices d).toList (U hn f))=if c=d then 1 else 0 := by
  rw [arbitrary_generator_orbit,arbitrary_generator_orbit]
  exact arbitrary_orbit_orthogonal hn f hf c d

theorem all_n_sharp_measurement (n : ℕ) (hn : 4≤n) :
    (∃ f : Amp n, Flat f ∧
      (∀ c d : Q n, inner (generatorWord (by omega) (activeIndices c).toList (U (by omega) f))
        (generatorWord (by omega) (activeIndices d).toList (U (by omega) f))=if c=d then 1 else 0) ∧
      (∀ j : Fin n, ∀ axis : Axis,
        |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=coeff (n/2))) ∧
    (∀ (f : Amp n) (a : ℝ), Flat f →
      (∀ j : Fin n, ∀ axis : Axis,
        |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=a) → a≤coeff (n/2)) := by
  obtain ⟨⟨f,hf,ha⟩,hu⟩ := all_n_sharp_optimum n hn
  exact ⟨⟨f,hf,fun c d => arbitrary_generator_orbit_orthogonal (by omega) f hf c d,ha⟩,hu⟩

end
end EJMActualMeasurement

#print axioms EJMActualMeasurement.flat_complex
#print axioms EJMActualMeasurement.arbitrary_orbit_orthogonal
#print axioms EJMActualMeasurement.arbitrary_generator_orbit
#print axioms EJMActualMeasurement.arbitrary_generator_orbit_orthogonal
#print axioms EJMActualMeasurement.all_n_sharp_measurement
