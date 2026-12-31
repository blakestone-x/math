import Assoc.TrueEvents
namespace Assoc
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J]

-- Occupancy probability for an independent Poisson count at each finite site.
noncomputable def poissonOccupancy (rate : Fin n→ℝ) (i : Fin n) : ℝ := 1-Real.exp (-rate i)

theorem poisson_params (rate : Fin n→ℝ) (hrate : ∀ i,0≤rate i) : probParams (poissonOccupancy rate) := by
  intro i
  unfold poissonOccupancy
  have H := Real.exp_nonneg (-rate i)
  have H' := Real.exp_le_one_iff.mpr (show -rate i≤0 by linarith [hrate i])
  exact ⟨by linarith,by linarith⟩

theorem poisson_absence (rate : Fin n→ℝ) (S : Finset (Fin n)) :
    expect (poissonOccupancy rate) (fun x => indicator (absent S x)) = Real.exp (-∑ i∈S, rate i) := by
  rw [absent_probability,←Finset.sum_neg_distrib,Real.exp_sum]
  apply Finset.prod_congr rfl
  intro i _
  unfold poissonOccupancy
  ring

theorem poisson_finite_exact [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j)
    (rate : Fin n→ℝ) (hrate : ∀ i,0≤rate i) :
    expect (poissonOccupancy rate) (fun x => indicator (trueLeader z x))*expect (poissonOccupancy rate) (fun x => indicator (trueAnti z x)) -
        (∑ j, Real.exp (-∑ i∈upSites z u j, rate i)) - (∑ j, Real.exp (-∑ i∈lowSites z l j, rate i)) ≤
        expect (poissonOccupancy rate) (fun x => indicator (trueLeader z x ∧ trueAnti z x)) := by
  have H := finite_association z l u h (poissonOccupancy rate) (poisson_params rate hrate)
  have he (S : Finset (Fin n)) : ∏ i∈S, (1-poissonOccupancy rate i) = Real.exp (-∑ i∈S, rate i) := by
    rw [←absent_probability,poisson_absence]
  simp_rw [he] at H
  exact H

theorem poisson_finite_uniform_error [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j)
    (rate : Fin n→ℝ) (hrate : ∀ i,0≤rate i) (κ : ℝ)
    (hU : ∀ j, κ≤∑ i∈upSites z u j, rate i) (hL : ∀ j, κ≤∑ i∈lowSites z l j, rate i) :
    expect (poissonOccupancy rate) (fun x => indicator (trueLeader z x))*expect (poissonOccupancy rate) (fun x => indicator (trueAnti z x)) -
        2*(Fintype.card J : ℝ)*Real.exp (-κ) ≤
        expect (poissonOccupancy rate) (fun x => indicator (trueLeader z x ∧ trueAnti z x)) := by
  have H := poisson_finite_exact z l u h rate hrate
  have H₁ : ∑ j, Real.exp (-∑ i∈upSites z u j, rate i) ≤ (Fintype.card J : ℝ)*Real.exp (-κ) := by
    calc
      _ ≤ ∑ _j : J, Real.exp (-κ) := Finset.sum_le_sum (fun j _ => Real.exp_le_exp.mpr (by linarith [hU j]))
      _ = _ := by simp [nsmul_eq_mul]
  have H₂ : ∑ j, Real.exp (-∑ i∈lowSites z l j, rate i) ≤ (Fintype.card J : ℝ)*Real.exp (-κ) := by
    calc
      _ ≤ ∑ _j : J, Real.exp (-κ) := Finset.sum_le_sum (fun j _ => Real.exp_le_exp.mpr (by linarith [hL j]))
      _ = _ := by simp [nsmul_eq_mul]
  linarith

end Assoc

#print axioms Assoc.poissonOccupancy
#print axioms Assoc.poisson_params
#print axioms Assoc.poisson_absence
#print axioms Assoc.poisson_finite_exact
#print axioms Assoc.poisson_finite_uniform_error
