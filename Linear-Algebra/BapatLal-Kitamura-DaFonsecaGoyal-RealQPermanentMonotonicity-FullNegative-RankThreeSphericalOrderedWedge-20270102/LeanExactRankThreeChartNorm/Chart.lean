import Energy
import Mathlib.Algebra.MvPolynomial.Eval
open scoped BigOperators
open MeasureTheory AddCircle MvPolynomial
namespace BapatSphere
theorem radialAmplitude_square {u v : ℝ} (hu : u∈Set.Icc (0:ℝ) 1) (hv : v∈Set.Icc (0:ℝ) 1)
    (m : Fin 3→₀ℕ) :
    radialAmplitude u v m*star (radialAmplitude u v m)=
    ∏ i,(radialMass u v i:ℂ)^m i := by
  unfold radialAmplitude
  simp_rw [star_prod,star_pow,Complex.star_def,Complex.conj_ofReal,←Finset.prod_mul_distrib,←mul_pow,←Complex.ofReal_mul,Real.mul_self_sqrt (radialMass_nonneg hu hv _)]
theorem eval_chart (P : MvPolynomial (Fin 3) ℝ) (u v : ℝ) (θ : PhaseSpace) :
  eval₂ Complex.ofRealHom (sphereChart u v θ) P=
  ∑ m∈P.support,(((coeff m P:ℝ):ℂ)*radialAmplitude u v m)*phaseMonomial m θ := by
  conv_lhs => rw [P.as_sum]
  simp only [eval₂_sum,eval₂_monomial]
  apply Finset.sum_congr rfl
  intro m hm
  rw [Finsupp.prod_fintype _ _ (by simp),monomial_eval_chart,mul_assoc]
  rfl
theorem chart_phase_norm (P : MvPolynomial (Fin 3) ℝ) (u v : ℝ) :
    (∫ θ,eval₂ Complex.ofRealHom (sphereChart u v θ) P *
      star (eval₂ Complex.ofRealHom (sphereChart u v θ) P) ∂phaseLaw)=
    ∑ m∈P.support,(((coeff m P:ℝ):ℂ)*radialAmplitude u v m)*
        star (((coeff m P:ℝ):ℂ)*radialAmplitude u v m) := by
  simp_rw [eval_chart]
  exact phaseEnergy_diagonal P.support (fun m=>⇑m) (fun x y h=>Finsupp.ext fun i=>congrFun h i) _
noncomputable def chartIntegral (P : MvPolynomial (Fin 3) ℝ) : ℂ :=
  ∫ u : ℝ in 0..1, ∫ v : ℝ in 0..1,
  2*(1-(u:ℂ))*(∫ θ,eval₂ Complex.ofRealHom (sphereChart u v θ) P *
      star (eval₂ Complex.ofRealHom (sphereChart u v θ) P) ∂phaseLaw)
theorem chart_phase_norm_radial (P : MvPolynomial (Fin 3) ℝ) {u v : ℝ}
    (hu : u∈Set.Icc (0:ℝ) 1) (hv : v∈Set.Icc (0:ℝ) 1) :
    2*(1-(u:ℂ))*(∫ θ,eval₂ Complex.ofRealHom (sphereChart u v θ) P *
      star (eval₂ Complex.ofRealHom (sphereChart u v θ) P) ∂phaseLaw)=
    ∑ m∈P.support,((coeff m P:ℝ):ℂ)^2*
      (2*(1-(u:ℂ))*(radialMass u v 0:ℂ)^m 0*
      (radialMass u v 1:ℂ)^m 1*(radialMass u v 2:ℂ)^m 2) := by
  rw [chart_phase_norm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro m hm
  rw [star_mul]
  have hreal : star (((coeff m P:ℝ):ℂ))= ((coeff m P:ℝ):ℂ) := by simp
  rw [hreal]
  calc
    _ = ((coeff m P:ℝ):ℂ)^2*(2*(1-(u:ℂ))*(radialAmplitude u v m*star (radialAmplitude u v m))) := by ring
    _ = _ := by rw [radialAmplitude_square hu hv]; simp only [Fin.prod_univ_three]; ring
theorem chartIntegral_formula (P : MvPolynomial (Fin 3) ℝ) :
    chartIntegral P=∑ m∈P.support,((coeff m P:ℝ):ℂ)^2*radialMoment (m 0) (m 1) (m 2) := by
  classical
  let F (m : Fin 3→₀ℕ) (u v : ℝ) : ℂ :=
    2*(1-(u:ℂ))*(radialMass u v 0:ℂ)^m 0*
    (radialMass u v 1:ℂ)^m 1*(radialMass u v 2:ℂ)^m 2
  let G (m : Fin 3→₀ℕ) (u : ℝ) : ℂ := ((coeff m P:ℝ):ℂ)^2*
    (∫ v : ℝ in 0..1,F m u v)
  have hF (m : Fin 3→₀ℕ) (u : ℝ) : Continuous (F m u) := by
    unfold F radialMass
    simp
    fun_prop
  have hG (m : Fin 3→₀ℕ) : Continuous (G m) := by
    have h (u : ℝ) := intervalIntegral.integral_const_mul
      (2*((u:ℂ)^m 0*(1-(u:ℂ))^(m 1+m 2+1)))
      (fun v => (v:ℂ)^m 1*(1-(v:ℂ))^m 2) (a:=0) (b:=1) (μ:=volume)
    have hh : G m = fun u : ℝ=>((coeff m P:ℝ):ℂ)^2*
        (2*((u:ℂ)^m 0*(1-(u:ℂ))^(m 1+m 2+1)))*
        (∫ v : ℝ in 0..1,(v:ℂ)^m 1*(1-(v:ℂ))^m 2) := by
      funext u
      unfold G F
      simp_rw [radial_moment_integrand]
      rw [mul_assoc]
      exact congrArg (fun x : ℂ => ((coeff m P:ℝ):ℂ)^2*x) (h u)
    rw [hh]
    fun_prop
  calc
    _ = ∫ u : ℝ in 0..1,∫ v : ℝ in 0..1,∑ m∈P.support,((coeff m P:ℝ):ℂ)^2*F m u v := by
      unfold chartIntegral
      apply intervalIntegral.integral_congr
      intro u hu
      apply intervalIntegral.integral_congr
      intro v hv
      exact chart_phase_norm_radial P (by simpa [Set.uIcc_of_le (by norm_num : (0:ℝ)≤1)] using hu)
        (by simpa [Set.uIcc_of_le (by norm_num : (0:ℝ)≤1)] using hv)
    _ = ∫ u : ℝ in 0..1,∑ m∈P.support,G m u := by
      apply intervalIntegral.integral_congr
      intro u hu
      change (∫ v : ℝ in 0..1,∑ m∈P.support,((coeff m P:ℝ):ℂ)^2*F m u v)=∑ m∈P.support,G m u
      calc
        _ = ∑ m∈P.support,∫ v : ℝ in 0..1,((coeff m P:ℝ):ℂ)^2*F m u v :=
          intervalIntegral.integral_finset_sum (fun m hm=>(continuous_const.mul (hF m u)).intervalIntegrable _ _)
        _ = _ := by
          apply Finset.sum_congr rfl
          intro m hm
          exact intervalIntegral.integral_const_mul _ _
    _ = ∑ m∈P.support,∫ u : ℝ in 0..1,G m u := by
      rw [intervalIntegral.integral_finset_sum]
      exact fun m hm=>(hG m).intervalIntegrable _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro m hm
      unfold G radialMoment F
      exact intervalIntegral.integral_const_mul _ _
theorem chartIntegral_homogeneous (P : MvPolynomial (Fin 3) ℝ) (d : ℕ)
    (hd : ∀ m∈P.support, ∑ i : Fin 3,m i=d) :
    chartIntegral P=2/((d+2).factorial:ℂ)*
      (∑ m∈P.support,((∏ i : Fin 3,(m i).factorial):ℂ)*((coeff m P:ℝ):ℂ)^2) := by
  rw [chartIntegral_formula,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro m hm
  rw [radialMoment_formula]
  have h := hd m hm
  rw [Fin.sum_univ_three] at h
  rw [h]
  simp [Fin.prod_univ_three]
  ring
end BapatSphere

#print axioms BapatSphere.radialAmplitude_square
#print axioms BapatSphere.eval_chart
#print axioms BapatSphere.chart_phase_norm
#print axioms BapatSphere.chartIntegral
#print axioms BapatSphere.chart_phase_norm_radial
#print axioms BapatSphere.chartIntegral_formula
#print axioms BapatSphere.chartIntegral_homogeneous
