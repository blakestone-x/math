import UnconditionalFinal
noncomputable section
namespace Orthoscheme
theorem integer_slice_no_solution {a c d : ℕ} (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2) :
    ¬integerSliceAngleCondition a c d :=
  integer_slice_no_solution_from_one_angle normalized_places_exist one_rational_angle_rigidity ha hc hd
theorem question_2_2_no_positive_integer_angle_cancellation {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2) :
    let b := Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
    ¬rationalPi ((a:ℝ)*Real.arctan ((c:ℝ)/b)+(c:ℝ)*Real.arctan ((a:ℝ)/b)+
      (d:ℝ)*Real.arctan (b*(d:ℝ)/((a:ℝ)*(c:ℝ)))) :=
  integer_slice_no_solution ha hc hd
theorem commensurable_dehn_nonzero {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c)
    (hcomp:commensurable a c (Real.sqrt (a^2+b^2+c^2))) :
    dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))≠0 := by
  intro hz
  obtain ⟨A,C,D,hA,hC,hD,hangle⟩:=rank_one_integer_reduction ha hb hc hcomp hz
  exact integer_slice_no_solution hA hC hangle.1 hangle.2
end Orthoscheme
#print axioms Orthoscheme.integer_slice_no_solution
#print axioms Orthoscheme.question_2_2_no_positive_integer_angle_cancellation
#print axioms Orthoscheme.commensurable_dehn_nonzero
