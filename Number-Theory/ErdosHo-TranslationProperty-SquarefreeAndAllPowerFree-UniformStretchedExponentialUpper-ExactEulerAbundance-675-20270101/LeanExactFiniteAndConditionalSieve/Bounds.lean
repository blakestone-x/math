import ConditionalSieve


namespace Translation675
open Finset
theorem sieve_rounding_error_bound (n s R:ℕ) :
    (∑ j∈range (R+1),(n.choose j:ℝ)*(s:ℝ)^j)≤(R+1:ℕ)*(1+(n:ℝ)*s)^R := by
  calc
    _≤∑ j∈range (R+1),(1+(n:ℝ)*s)^R := by
      apply sum_le_sum
      intro j hj
      have h1:=mul_le_mul_of_nonneg_right (show (n.choose j:ℝ)≤(n:ℝ)^j by exact_mod_cast Nat.choose_le_pow n j) (show 0≤(s:ℝ)^j by positivity)
      have h2 : (n:ℝ)^j*(s:ℝ)^j≤(1+(n:ℝ)*s)^j := by
        rw [←mul_pow]
        exact pow_le_pow_left₀ (by positivity) (by linarith) j
      have h3 : (1+(n:ℝ)*s)^j≤(1+(n:ℝ)*s)^R :=
        pow_le_pow_right₀ (by nlinarith [mul_nonneg (Nat.cast_nonneg n : 0≤(n:ℝ)) (Nat.cast_nonneg s : 0≤(s:ℝ))]) (by have hh:=mem_range.mp hj; omega)
      exact h1.trans (h2.trans h3)
    _=_ := by simp
theorem neg_log_bound (u ρ:ℝ) (hu:0≤u) (hur:u≤ρ) (hr:ρ<1) :
    -Real.log (1-u)≤u/(1-ρ) := by
  have hp:0<1-u:=by linarith
  have h:=Real.log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [Real.log_inv] at h
  calc
    _≤(1-u)⁻¹-1 := h
    _=u/(1-u) := by field_simp [hp.ne']; ring
    _≤u/(1-ρ) := div_le_div_of_nonneg_left hu (by linarith) (by linarith)
variable {I:Type*} [Fintype I]
theorem finite_product_lower (w:I→ℝ) (ρ:ℝ) (hr:ρ<1) (hw:∀ i,0≤w i) (hρ:∀ i,w i≤ρ) :
    Real.exp (-(∑ i,w i)/(1-ρ))≤∏ i,(1-w i) := by
  classical
  have hp:∀ i,0<1-w i:=fun i=>by linarith [hρ i]
  have hP:0<∏ i,(1-w i):=prod_pos fun i _=>hp i
  rw [←Real.log_le_log_iff (Real.exp_pos _) hP,Real.log_exp,Real.log_prod]
  · have hs:=sum_le_sum (fun i (_:i∈(univ:Finset I))=>neg_log_bound (w i) ρ (hw i) (hρ i) hr)
    rw [sum_neg_distrib,←sum_div] at hs
    rw [neg_div]
    linarith
  · exact fun i _=>(hp i).ne'
end Translation675

#print axioms Translation675.sieve_rounding_error_bound
#print axioms Translation675.neg_log_bound
#print axioms Translation675.finite_product_lower
