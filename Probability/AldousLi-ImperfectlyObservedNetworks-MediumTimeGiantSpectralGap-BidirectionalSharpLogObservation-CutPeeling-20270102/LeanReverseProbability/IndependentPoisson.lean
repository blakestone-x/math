import PoissonTail
noncomputable section
namespace AldousLi
open MeasureTheory ProbabilityTheory
open scoped NNReal BigOperators

variable {Ω E : Type*} [MeasurableSpace Ω] [Fintype E]

theorem independent_poisson_mgf (μ : Measure Ω) (N : E→Ω→ℕ) (rate : E→ℝ≥0)
    (hind : iIndepFun N μ) (hN : ∀ e,AEMeasurable (N e) μ)
    (hlaw : ∀ e, μ.map (N e)=poissonMeasure (rate e)) (a : E→ℝ) :
    ∫ ω, Real.exp (∑ e,a e*(N e ω:ℝ)) ∂μ =
      Real.exp (∑ e,(rate e:ℝ)*(Real.exp (a e)-1)) := by
  classical
  let f (e : E) (n : ℕ) := Real.exp (a e*n)
  have hf (e : E) : AEStronglyMeasurable (f e) (μ.map (N e)) :=
    (measurable_of_countable (f e)).aestronglyMeasurable
  calc
    _ = ∫ ω,∏ e,f e (N e ω) ∂μ := by
      apply integral_congr_ae
      exact Filter.Eventually.of_forall (fun ω=>Real.exp_sum _ _)
    _ = ∏ e,∫ ω,f e (N e ω) ∂μ := hind.integral_fun_prod_comp hN hf
    _ = ∏ e,Real.exp ((rate e:ℝ)*(Real.exp (a e)-1)) := by
      apply Finset.prod_congr rfl
      intro e _
      rw [← integral_map (hN e) (hf e),hlaw]
      exact poisson_mgf (rate e) (a e)
    _ = _ := (Real.exp_sum _ _).symm

theorem independent_poisson_exp_integrable (μ : Measure Ω) (N : E→Ω→ℕ) (rate : E→ℝ≥0)
    (hind : iIndepFun N μ) (hN : ∀ e,AEMeasurable (N e) μ)
    (hlaw : ∀ e, μ.map (N e)=poissonMeasure (rate e)) (a : E→ℝ) :
    Integrable (fun ω=>Real.exp (∑ e,a e*(N e ω:ℝ))) μ := by
  by_contra h
  have hh := independent_poisson_mgf μ N rate hind hN hlaw a
  rw [integral_undef h] at hh
  exact (Real.exp_pos _).ne' hh.symm

theorem independent_poisson_markov (μ : Measure Ω) (N : E→Ω→ℕ) (rate : E→ℝ≥0)
    (hind : iIndepFun N μ) (hN : ∀ e,AEMeasurable (N e) μ)
    (hlaw : ∀ e, μ.map (N e)=poissonMeasure (rate e)) (a : E→ℝ) (z : ℝ) :
    Real.exp z * μ.real {ω | z≤∑ e,a e*(N e ω:ℝ)} ≤
      Real.exp (∑ e,(rate e:ℝ)*(Real.exp (a e)-1)) := by
  have h := mul_meas_ge_le_integral_of_nonneg
    (μ:=μ) (f:=fun ω=>Real.exp (∑ e,a e*(N e ω:ℝ)))
    (Filter.Eventually.of_forall (fun ω=>(Real.exp_pos _).le))
    (independent_poisson_exp_integrable μ N rate hind hN hlaw a) (Real.exp z)
  rw [independent_poisson_mgf μ N rate hind hN hlaw a] at h
  have he : {ω | Real.exp z≤Real.exp (∑ e,a e*(N e ω:ℝ))}={ω | z≤∑ e,a e*(N e ω:ℝ)} := by ext ω; simp
  rwa [he] at h

end AldousLi

#print axioms AldousLi.independent_poisson_mgf
#print axioms AldousLi.independent_poisson_exp_integrable
#print axioms AldousLi.independent_poisson_markov
