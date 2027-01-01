import Lengths
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
noncomputable section
namespace Orthoscheme
open Real
theorem sqrt_one_div_sq {a b : ℝ} (hb : 0 < b) :
    Real.sqrt (1+(a/b)^2) = Real.sqrt (a^2+b^2)/b := by
  have h : 1+(a/b)^2 = (a^2+b^2)/b^2 := by field_simp; ring
  rw [h,Real.sqrt_div (by positivity),Real.sqrt_sq hb.le]
theorem orthoscheme_angle_geometry {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    let d := Real.sqrt (a^2+b^2+c^2)
    let A := Real.arctan (c/b)
    let C := Real.arctan (a/b)
    let D := Real.arctan (b*d/(a*c))
    a<d ∧ c<d ∧ Real.cos D=Real.sin A*Real.sin C ∧
      a*Real.sin D=d*Real.cos A*Real.sin C ∧
      c*Real.sin D=d*Real.sin A*Real.cos C := by
  dsimp
  let d := Real.sqrt (a^2+b^2+c^2)
  let u := Real.sqrt (c^2+b^2)
  let v := Real.sqrt (a^2+b^2)
  have hd : 0 < d := Real.sqrt_pos.mpr (by positivity)
  have hu : 0 < u := Real.sqrt_pos.mpr (by positivity)
  have hv : 0 < v := Real.sqrt_pos.mpr (by positivity)
  have hd2 : d^2=a^2+b^2+c^2 := Real.sq_sqrt (by positivity)
  have hu2 : u^2=c^2+b^2 := Real.sq_sqrt (by positivity)
  have hv2 : v^2=a^2+b^2 := Real.sq_sqrt (by positivity)
  have hA : Real.sqrt (1+(c/b)^2) = u/b := sqrt_one_div_sq hb
  have hC : Real.sqrt (1+(a/b)^2) = v/b := sqrt_one_div_sq hb
  have hD : Real.sqrt (1+(b*d/(a*c))^2) = u*v/(a*c) := by
    rw [sqrt_one_div_sq (mul_pos ha hc)]
    congr 1
    have he : (b*d)^2+(a*c)^2 = (c^2+b^2)*(a^2+b^2) := by
      rw [mul_pow,mul_pow,hd2]; ring
    rw [he,Real.sqrt_mul (by positivity)]
  have had : a < d := by nlinarith [sq_nonneg c,sq_pos_of_pos hb]
  have hcd : c < d := by nlinarith [sq_nonneg a,sq_pos_of_pos hb]
  refine ⟨had,hcd,?_,?_,?_⟩
  · rw [Real.cos_arctan,Real.sin_arctan,Real.sin_arctan]
    change 1 / Real.sqrt (1+(b*d/(a*c))^2) = (c/b)/Real.sqrt (1+(c/b)^2) * ((a/b)/Real.sqrt (1+(a/b)^2))
    rw [hD,hA,hC]
    field_simp
  · rw [Real.sin_arctan,Real.cos_arctan,Real.sin_arctan]
    change a*((b*d/(a*c))/Real.sqrt (1+(b*d/(a*c))^2)) = d*(1/Real.sqrt (1+(c/b)^2))*((a/b)/Real.sqrt (1+(a/b)^2))
    rw [hD,hA,hC]
    field_simp
  · rw [Real.sin_arctan,Real.sin_arctan,Real.cos_arctan]
    change c*((b*d/(a*c))/Real.sqrt (1+(b*d/(a*c))^2)) = d*((c/b)/Real.sqrt (1+(c/b)^2))*(1/Real.sqrt (1+(a/b)^2))
    rw [hD,hA,hC]
    field_simp
theorem actual_orthoscheme_rank_two_rationality {a b c : ℝ} {p q : ℚ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hp : p≠0) (hq : q≠0)
    (hd : Real.sqrt (a^2+b^2+c^2)=(p:ℝ)*a+(q:ℝ)*c)
    (hA : rationalPi (Real.arctan (c/b)+(p:ℝ)*Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))))
    (hC : rationalPi (Real.arctan (a/b)+(q:ℝ)*Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) :
    rationalPi (Real.arctan (c/b)) ∧ rationalPi (Real.arctan (a/b)) ∧
      rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))) := by
  obtain ⟨had,hcd,hcos,ha',hc'⟩ := orthoscheme_angle_geometry ha hb hc
  exact rank_two_length_relation_rationality ha hc had hcd hp hq hd hA hC hcos ha' hc'
end Orthoscheme

#print axioms Orthoscheme.sqrt_one_div_sq
#print axioms Orthoscheme.orthoscheme_angle_geometry
#print axioms Orthoscheme.actual_orthoscheme_rank_two_rationality
