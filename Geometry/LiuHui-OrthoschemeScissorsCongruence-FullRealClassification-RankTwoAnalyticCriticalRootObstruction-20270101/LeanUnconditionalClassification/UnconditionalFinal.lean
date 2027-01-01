import ActualEdge
import ActualDiagonal
import RankOneConclusion
import RationalDirect
noncomputable section
namespace Orthoscheme
theorem dehn_tensor_outer_swap {a b c:ℝ}
    (hz:dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0) :
    dehnTensor c a (Real.sqrt (c^2+b^2+a^2))
      (Real.arctan (a/b)) (Real.arctan (c/b))
      (Real.arctan (b*Real.sqrt (c^2+b^2+a^2)/(c*a)))=0 := by
  simpa [dehnTensor,add_comm,add_left_comm,add_assoc,mul_comm] using hz
theorem one_rational_angle_rigidity : OneRationalAngleRigidity := by
  intro a b c ha hb hc hz h
  rcases h with hA|hC|hD
  · obtain ⟨hC,hD⟩:=actual_edge_angle_rationality normalized_places_exist ha hb hc hz hA
    exact rational_angles_equal_direct ha hb hc hA hC hD
  · obtain ⟨hA,hD⟩:=actual_edge_angle_rationality normalized_places_exist hc hb ha (dehn_tensor_outer_swap hz) hC
    have hD' : rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))) := by
      simpa [add_comm,add_left_comm,add_assoc,mul_comm] using hD
    exact rational_angles_equal_direct ha hb hc hA hC hD'
  · obtain ⟨hA,hC⟩:=actual_diagonal_angle_rationality ha hb hc hz hD
    exact rational_angles_equal_direct ha hb hc hA hC hD
theorem full_orthoscheme_classification
    {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c) :
    dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0 ↔ a=b ∧ b=c := by
  constructor
  · exact classification_from_one_angle_and_places normalized_places_exist one_rational_angle_rigidity ha hb hc
  · rintro ⟨rfl,rfl⟩
    have hA : Real.arctan (a/a)=Real.pi/4 := by rw [div_self ha.ne',Real.arctan_one]
    have hD : Real.arctan (a*Real.sqrt (a^2+a^2+a^2)/(a*a))=Real.pi/3 := by
      have he : a^2+a^2+a^2=3*a^2 := by ring
      rw [he,Real.sqrt_mul (by norm_num : (0:ℝ)≤3),Real.sqrt_sq ha.le]
      have h : a*(Real.sqrt 3*a)/(a*a)=Real.sqrt 3 := by field_simp
      rw [h,Real.arctan_sqrt_three]
    have hA' : rationalPi (Real.pi/4) := ⟨1/4,by norm_num; ring⟩
    have hD' : rationalPi (Real.pi/3) := ⟨1/3,by norm_num; ring⟩
    rw [hA,hD,dehnTensor,(angleClass_zero_iff _).mpr hA',(angleClass_zero_iff _).mpr hD']
    simp
end Orthoscheme
#print axioms Orthoscheme.dehn_tensor_outer_swap
#print axioms Orthoscheme.one_rational_angle_rigidity
#print axioms Orthoscheme.full_orthoscheme_classification
