import BetaNat
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
open scoped BigOperators
open MeasureTheory
namespace BapatSphere
noncomputable def radialMass (u v : ℝ) : Fin 3→ℝ :=
  ![u,(1-u)*v,(1-u)*(1-v)]
theorem radialMass_nonneg {u v : ℝ} (hu : u∈Set.Icc (0:ℝ) 1) (hv : v∈Set.Icc (0:ℝ) 1)
    (i : Fin 3) : 0≤radialMass u v i := by
  fin_cases i <;> simp [radialMass] <;> nlinarith [hu.1,hu.2,hv.1,hv.2,mul_nonneg (sub_nonneg.mpr hu.2) hv.1,mul_nonneg (sub_nonneg.mpr hu.2) (sub_nonneg.mpr hv.2)]
theorem radialMass_sum (u v : ℝ) : ∑ i,radialMass u v i=1 := by
  simp [radialMass,Fin.sum_univ_three]
  ring
theorem radial_moment_integrand (u v : ℝ) (a b c : ℕ) :
    (2:ℂ)*(1-(u:ℂ))*(radialMass u v 0 : ℂ)^a*(radialMass u v 1 : ℂ)^b*
      (radialMass u v 2 : ℂ)^c =
    2*((u:ℂ)^a*(1-(u:ℂ))^(b+c+1))*((v:ℂ)^b*(1-(v:ℂ))^c) := by
  simp [radialMass,mul_pow,pow_add]
  ring
noncomputable def radialMoment (a b c : ℕ) : ℂ :=
  ∫ u : ℝ in 0..1,∫ v : ℝ in 0..1,
    (2:ℂ)*(1-(u:ℂ))*(radialMass u v 0 : ℂ)^a*(radialMass u v 1 : ℂ)^b*
      (radialMass u v 2 : ℂ)^c
theorem radialMoment_formula (a b c : ℕ) :
    radialMoment a b c=2*(a.factorial:ℂ)*(b.factorial:ℂ)*(c.factorial:ℂ)/((a+b+c+2).factorial:ℂ) := by
  unfold radialMoment
  simp_rw [radial_moment_integrand]
  have h : (∫ u : ℝ in 0..1,∫ v : ℝ in 0..1,
      2*((u:ℂ)^a*(1-(u:ℂ))^(b+c+1))*((v:ℂ)^b*(1-(v:ℂ))^c)) =
      2*(∫ u : ℝ in 0..1, (u:ℂ)^a*(1-(u:ℂ))^(b+c+1))*
      (∫ v : ℝ in 0..1, (v:ℂ)^b*(1-(v:ℂ))^c) := by
    calc
      _ = ∫ u : ℝ in 0..1,2*((u:ℂ)^a*(1-(u:ℂ))^(b+c+1))*
          (∫ v : ℝ in 0..1,(v:ℂ)^b*(1-(v:ℂ))^c) := by
        apply intervalIntegral.integral_congr
        intro u hu
        exact intervalIntegral.integral_const_mul _ _
      _ = (∫ u : ℝ in 0..1,2*((u:ℂ)^a*(1-(u:ℂ))^(b+c+1)))*
          (∫ v : ℝ in 0..1,(v:ℂ)^b*(1-(v:ℂ))^c) := intervalIntegral.integral_mul_const _ _
      _ = _ := congrArg (fun z : ℂ=>z*(∫ v : ℝ in 0..1,(v:ℂ)^b*(1-(v:ℂ))^c))
        (intervalIntegral.integral_const_mul (2:ℂ) (fun u => (u:ℂ)^a*(1-(u:ℂ))^(b+c+1)))
  rw [h,beta_nat,beta_nat]
  have h1 : ((a+(b+c+1)+1).factorial:ℂ)≠0 := by exact_mod_cast Nat.factorial_ne_zero _
  have h2 : ((b+c+1).factorial:ℂ)≠0 := by exact_mod_cast Nat.factorial_ne_zero _
  have he : a+(b+c+1)+1=a+b+c+2 := by omega
  rw [he] at h1 ⊢
  field_simp
end BapatSphere

#print axioms BapatSphere.radialMass
#print axioms BapatSphere.radialMass_nonneg
#print axioms BapatSphere.radialMass_sum
#print axioms BapatSphere.radial_moment_integrand
#print axioms BapatSphere.radialMoment
#print axioms BapatSphere.radialMoment_formula
