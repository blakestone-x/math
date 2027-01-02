import Phase
import Mathlib.MeasureTheory.Integral.Pi
open scoped BigOperators
open MeasureTheory AddCircle
namespace BapatSphere
local instance : Fact (0 < (1:ℝ)) := ⟨by norm_num⟩
abbrev PhaseSpace := Fin 3→AddCircle (1:ℝ)
noncomputable def phaseLaw : Measure PhaseSpace := Measure.pi (fun _=>haarAddCircle)
noncomputable def phaseMonomial (a : Fin 3→ℕ) (θ : PhaseSpace) : ℂ :=
  ∏ i,fourier 1 (θ i)^a i
theorem phaseMonomial_pair_integral (a b : Fin 3→ℕ) :
    (∫ θ,phaseMonomial a θ*star (phaseMonomial b θ) ∂phaseLaw)=if a=b then 1 else 0 := by
  unfold phaseMonomial phaseLaw
  simp_rw [star_prod,←Finset.prod_mul_distrib]
  calc
    _ = ∏ i : Fin 3,∫ θ : AddCircle (1:ℝ),fourier 1 θ ^ a i * star (fourier 1 θ ^ b i) ∂haarAddCircle :=
      integral_fintype_prod_eq_prod (E:=fun _ : Fin 3=>AddCircle (1:ℝ)) (μ:=fun _ => haarAddCircle)
        (fun i θ=>fourier 1 θ ^ a i * star (fourier 1 θ ^ b i))
    _ = _ := by
      simp_rw [phase_pair_integral]
      by_cases h : a=b
      · subst b
        simp
      · have hex : ∃ i,a i≠b i := by
          by_contra! hn
          exact h (funext hn)
        obtain ⟨i,hi⟩ := hex
        rw [if_neg h]
        exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
end BapatSphere


#print axioms BapatSphere.PhaseSpace
#print axioms BapatSphere.phaseLaw
#print axioms BapatSphere.phaseMonomial
#print axioms BapatSphere.phaseMonomial_pair_integral
