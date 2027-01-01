import KKPRGeometry
import Tensor
noncomputable section
namespace Orthoscheme
def KKPRRationalOrthoschemeInterface : Prop :=
  ∀ (a b c : ℝ), 0<a → 0<b → 0<c →
    rationalPi (Real.arctan (c/b)) → rationalPi (Real.arctan (a/b)) →
    rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))) →
    ∃ v, kkprAllowed v ∧ oppositeEquivalent
      (orthoschemeAngles (Real.arctan (c/b)/Real.pi) (Real.arctan (a/b)/Real.pi)
        (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))/Real.pi)) v
theorem rational_angles_equal_from_KKPR
    (hKKPR : KKPRRationalOrthoschemeInterface) {a b c : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hA : rationalPi (Real.arctan (c/b))) (hC : rationalPi (Real.arctan (a/b)))
    (hD : rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) :
    a=b ∧ b=c :=
  orthoscheme_equal_from_KKPR ha hb hc (hKKPR a b c ha hb hc hA hC hD)
theorem equal_step_angle_values {a : ℝ} (ha : 0<a) :
    Real.arctan (a/a)=Real.pi/4 ∧
    Real.arctan (a*Real.sqrt (a^2+a^2+a^2)/(a*a))=Real.pi/3 := by
  constructor
  · rw [div_self ha.ne',Real.arctan_one]
  · have he : a^2+a^2+a^2=3*a^2 := by ring
    rw [he,Real.sqrt_mul (by norm_num : (0:ℝ)≤3),Real.sqrt_sq ha.le]
    have h : a*(Real.sqrt 3*a)/(a*a)=Real.sqrt 3 := by field_simp
    rw [h,Real.arctan_sqrt_three]
theorem equal_step_zero_dehn {a : ℝ} (ha : 0<a) :
    dehnTensor a a (Real.sqrt (a^2+a^2+a^2))
      (Real.arctan (a/a)) (Real.arctan (a/a)) (Real.arctan (a*Real.sqrt (a^2+a^2+a^2)/(a*a)))=0 := by
  obtain ⟨hA,hD⟩ := equal_step_angle_values ha
  have hA' : rationalPi (Real.pi/4) := ⟨1/4,by norm_num; ring⟩
  have hD' : rationalPi (Real.pi/3) := ⟨1/3,by norm_num; ring⟩
  rw [hA,hD,dehnTensor,(angleClass_zero_iff _).mpr hA',(angleClass_zero_iff _).mpr hD']
  simp
end Orthoscheme

#print axioms Orthoscheme.KKPRRationalOrthoschemeInterface
#print axioms Orthoscheme.rational_angles_equal_from_KKPR
#print axioms Orthoscheme.equal_step_angle_values
#print axioms Orthoscheme.equal_step_zero_dehn
