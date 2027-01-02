import SignProducts
noncomputable section
namespace MeyerSign
open scoped BigOperators
variable {P : Type*} [Fintype P] [Nonempty P]

theorem abs_l1_lower_from_second_fourth (y : P→ℝ)
    (h2:(∑ p,y p^2)=(Fintype.card P:ℝ))
    (h4:(∑ p,y p^4)≤3*(Fintype.card P:ℝ)) :
    1/Real.sqrt 3≤(∑ p,|y p|)/(Fintype.card P:ℝ) := by
  classical
  let A:ℝ:=∑ p,|y p|
  let B:ℝ:=∑ p,|y p|^2
  let C:ℝ:=∑ p,|y p|^3
  let D:ℝ:=∑ p,|y p|^4
  have hA:0≤A:=Finset.sum_nonneg (fun _ _=>abs_nonneg _)
  have hC:0≤C:=Finset.sum_nonneg (fun _ _=>by positivity)
  have hB : B=(Fintype.card P:ℝ):=by unfold B; simpa [sq_abs] using h2
  have hBp : 0<B:=by rw [hB]; exact_mod_cast Fintype.card_pos
  have hD : D≤3*B:=by
    have he (x : ℝ) : |x|^4=x^4 := by
      calc
        _ = (|x|^2)^2:=by ring
        _ = _:=by rw [sq_abs]; ring
    unfold D; simp_rw [he]; rw [hB]; exact h4
  have hcs1 := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
    (fun p=>Real.sqrt |y p|) (fun p=>Real.sqrt |y p| * |y p|)
  have hAB : B^2≤A*C := by
    have he (p : P) : Real.sqrt |y p| *  (Real.sqrt |y p| * |y p|)=|y p|^2 := by
      rw [← mul_assoc,Real.mul_self_sqrt (abs_nonneg _)]
      ring
    have he' (p:P) : (Real.sqrt |y p| * |y p|)^2=|y p|^3 := by
      rw [mul_pow,Real.sq_sqrt (abs_nonneg _)]
      ring
    simp_rw [he,he',Real.sq_sqrt (abs_nonneg _)] at hcs1
    exact hcs1
  have hcs2 := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun p=>|y p|) (fun p=>|y p|^2)
  have hCD : C^2≤B*D := by
    have he (p:P) : |y p| * |y p|^2=|y p|^3 := by ring
    have he' (p:P) : (|y p|^2)^2=|y p|^4 := by ring
    simp_rw [he,he'] at hcs2
    exact hcs2
  have hCbound : C≤Real.sqrt 3*B := by
    have hh := hCD.trans (mul_le_mul_of_nonneg_left hD hBp.le)
    have hh' : (Real.sqrt 3*B)^2=3*(B*B) := by
      rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤3)]
      ring
    apply (sq_le_sq₀ hC (by positivity : 0≤Real.sqrt 3*B)).mp
    rw [hh']
    nlinarith
  have hfin : B≤Real.sqrt 3*A := by
    have h := hAB.trans (mul_le_mul_of_nonneg_left hCbound hA)
    apply (mul_le_mul_iff_of_pos_right hBp).mp
    nlinarith
  have hs : 0<Real.sqrt 3:=Real.sqrt_pos.2 (by norm_num)
  apply (le_div_iff₀ (by exact_mod_cast Fintype.card_pos : (0:ℝ)<Fintype.card P)).mpr
  change 1/Real.sqrt 3*(Fintype.card P:ℝ)≤A
  rw [← hB]
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hs).mpr (show (1:ℝ)*B≤A*Real.sqrt 3 by simpa [mul_comm] using hfin)

end MeyerSign

#print axioms MeyerSign.abs_l1_lower_from_second_fourth
