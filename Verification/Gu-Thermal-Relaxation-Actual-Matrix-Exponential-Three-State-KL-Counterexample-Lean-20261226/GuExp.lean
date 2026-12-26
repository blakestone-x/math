import GuCycle
open Matrix Finset BigOperators
open scoped Matrix.Norms.Operator
namespace GuCycle
noncomputable def expFlow (ε t : ℝ) : Fin 3 → ℝ :=
    (NormedSpace.exp (t • W)).mulVec (probability ε 0)
theorem expFlow_ode (ε t : ℝ) (i : Fin 3) :
    HasDerivAt (fun u => expFlow ε u i) (W.mulVec (expFlow ε t) i) t := by
  let L : Matrix (Fin 3) (Fin 3) ℝ →ₗ[ℝ] ℝ :=
    { toFun := fun M => M.mulVec (probability ε 0) i
      map_add' := by intro M N; simp [Matrix.add_mulVec]
      map_smul' := by intro k M; simp [Matrix.smul_mulVec] }
  let C := L.toContinuousLinearMap
  have h := (C.hasFDerivAt).comp_hasDerivAt t (hasDerivAt_exp_smul_const' W t)
  simpa [C,L,Function.comp_def,expFlow,Matrix.mulVec_mulVec] using h
theorem expFlow_eq_probability (ε t : ℝ) (ht : 0  ≤  t) :
    expFlow ε t=probability ε t := by
  apply probability_unique ε (expFlow ε) (expFlow_ode ε) _ t ht
  simp [expFlow,NormedSpace.exp_zero]
lemma x_bound (i : Fin 3) : |x i| ≤ 1 := by
  fin_cases i <;> norm_num [x]
lemma y_bound (i : Fin 3) : |y i| ≤ 2*Real.sqrt 3/3 := by
  have h : 0 ≤ Real.sqrt 3 := Real.sqrt_nonneg _
  fin_cases i <;> norm_num [y,abs_of_nonneg h,abs_of_nonneg (by positivity : 0 ≤ Real.sqrt 3/3), abs_of_nonpos (by linarith : -(2*Real.sqrt 3)/3 ≤ 0)] <;> linarith
lemma exp_damped_component_bound (t : ℝ) (ht : 0 ≤ t) (i : Fin 3) :
    |Real.exp (c*t)*(Real.cos (b*t)*x i+Real.sin (b*t)*y i)| ≤ 1 := by
  have hb : 0 ≤ b := by unfold b; positivity
  have hs := Real.abs_sin_le_abs (x:=b*t)
  rw [abs_of_nonneg (mul_nonneg hb ht)] at hs
  have hc := Real.abs_cos_le_one (b*t)
  have hY : 0 ≤ 2*Real.sqrt 3/3 := by positivity
  have h1 : |Real.cos (b*t)*x i| ≤ 1 := by
    rw [abs_mul]
    simpa using mul_le_mul hc (x_bound i) (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 1)
  have h2 : |Real.sin (b*t)*y i| ≤ t := by
    rw [abs_mul]
    have hh := mul_le_mul hs (y_bound i) (abs_nonneg _) (mul_nonneg hb ht)
    have hE : b*t*(2*Real.sqrt 3/3)=t := by
      unfold b
      have hsq : Real.sqrt 3*Real.sqrt 3=3 := by nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]
      calc
        _ = (Real.sqrt 3*Real.sqrt 3)/3*t := by ring
        _ = _ := by rw [hsq]; ring
    exact hh.trans_eq hE
  have hsum : |Real.cos (b*t)*x i+Real.sin (b*t)*y i| ≤ 1+t := by linarith [abs_add_le (Real.cos (b*t)*x i) (Real.sin (b*t)*y i)]
  rw [abs_mul,abs_of_pos (Real.exp_pos _)]
  apply (mul_le_mul_of_nonneg_left hsum (Real.exp_nonneg _)).trans
  rw [show c*t= -(-c*t) by ring,Real.exp_neg,← div_eq_inv_mul]
  apply (div_le_iff₀ (Real.exp_pos _)).mpr
  have he := Real.add_one_le_exp (-c*t)
  unfold c at he ⊢
  nlinarith
theorem probability_all_time_positive (ε t : ℝ) (he : 0 < ε) (he1 : ε < 1) (ht : 0 ≤ t) (i : Fin 3) :
    0 < probability ε t i := by
  have h := exp_damped_component_bound t ht i
  have hh : -1 ≤ Real.exp (c*t)*(Real.cos (b*t)*x i+Real.sin (b*t)*y i) := (abs_le.mp h).1
  unfold probability density
  simp only [Pi.smul_apply,Pi.add_apply,smul_eq_mul]
  nlinarith [mul_nonneg he.le (show 0 ≤ Real.exp (c*t)*(Real.cos (b*t)*x i+Real.sin (b*t)*y i)+1 by linarith)]
theorem gu_literal_matrix_exponential_conjecture11_false (ε : ℝ) (he : 0 < ε) (he1 : ε < 1) :
    relEntropy (probability ε 0) stationary - relEntropy ((NormedSpace.exp (star • W)).mulVec (probability ε 0)) stationary  < 
      relEntropy (probability ε 0) ((NormedSpace.exp (star • W)).mulVec (probability ε 0)) := by
  change relEntropy (probability ε 0) stationary - relEntropy (expFlow ε star) stationary  < 
      relEntropy (probability ε 0) (expFlow ε star)
  rw [expFlow_eq_probability ε star star_pos.le]
  exact gu_conjecture11_false ε he he1
#print axioms expFlow_ode
#print axioms expFlow_eq_probability
#print axioms probability_all_time_positive
#print axioms gu_literal_matrix_exponential_conjecture11_false
end GuCycle
