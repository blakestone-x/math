import EJMEven
import EJMCyclic
namespace EJMCompleteRadius
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMEven EJMCyclic
noncomputable section

/-- Full exact even sharp optimum, including prior class159 at n=4,
six-qubit exact tie orientation, and the new cyclic zero-tie argument
for every even n≥8. -/
theorem even_sharp_optimum (h : ℕ) (hh : 2≤h) :
    (∃ f : Amp (2*h), Flat f ∧ ∀ j : Fin (2*h), ∀ axis : Axis,
      |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=coeff h) ∧
    (∀ (f : Amp (2*h)) (a : ℝ), Flat f →
      (∀ j : Fin (2*h), ∀ axis : Axis,
        |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=a) → a≤coeff h) := by
  refine ⟨?_,?_⟩
  · by_cases h2 : h=2
    · subst h
      exact four_sharp_attainment
    · by_cases h3 : h=3
      · subst h
        obtain ⟨f,hf,he⟩ := six_sharp_attainment
        exact ⟨f,hf,fun j axis => by rw [he j axis,abs_of_nonneg (coeff_nonneg 3)]⟩
      · have h4 : 4≤h := by omega
        let m := 2*h-1
        have hm : m+1=2*h := by dsimp [m]; omega
        letI : NeZero m := ⟨by dsimp [m]; omega⟩
        have hc : 2*m≤Nat.choose m h := enough_reps h (by omega)
        have hgeneric := generic_zero_tie m h hm hc
        rw [hm] at hgeneric
        obtain ⟨q,hu,hb⟩ := hgeneric
        obtain ⟨f,hf,he⟩ := even_attainment_zero_tie h h4 q hu hb
        exact ⟨f,hf,fun j axis => by rw [he j axis,abs_of_nonneg (coeff_nonneg h)]⟩
  · intro f a hf ha
    exact sharp_even_upper h hh f hf a (fun j => ha j Axis.Z)

/-- Actual common-component optimum for every n≥4, in the fixed phase
circuit ansatz, with radius obtained by multiplying sqrt(3). -/
theorem all_n_sharp_optimum (n : ℕ) (hn : 4≤n) :
    (∃ f : Amp n, Flat f ∧ ∀ j : Fin n, ∀ axis : Axis,
      |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=coeff (n/2)) ∧
    (∀ (f : Amp n) (a : ℝ), Flat f →
      (∀ j : Fin n, ∀ axis : Axis,
        |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=a) → a≤coeff (n/2)) := by
  by_cases hp : n%2=0
  · obtain ⟨h,he⟩ : ∃ h : ℕ,n=2*h := ⟨n/2,by omega⟩
    subst n
    have hh : 2≤h := by omega
    have ho := even_sharp_optimum h hh
    have hdiv : (2*h)/2=h := by omega
    rw [hdiv]
    exact ho
  · obtain ⟨h,he⟩ : ∃ h : ℕ,n=2*h+1 := ⟨n/2,by omega⟩
    subst n
    have hh : 2≤h := by omega
    have ho := odd_sharp_optimum h hh
    have hdiv : (2*h+1)/2=h := by omega
    rw [hdiv]
    obtain ⟨⟨f,hf,ha⟩,hu⟩ := ho
    exact ⟨⟨f,hf,fun j axis => by rw [ha j axis,abs_of_nonneg (coeff_nonneg h)]⟩,hu⟩

end
end EJMCompleteRadius

#print axioms EJMCompleteRadius.even_sharp_optimum
#print axioms EJMCompleteRadius.all_n_sharp_optimum
