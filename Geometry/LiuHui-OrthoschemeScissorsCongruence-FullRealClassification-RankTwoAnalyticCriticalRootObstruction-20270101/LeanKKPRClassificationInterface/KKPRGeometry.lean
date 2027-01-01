import KKPR
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
noncomputable section
namespace Orthoscheme
theorem normalized_arctan_lt_half (x : ℝ) : Real.arctan x/Real.pi < 1/2 := by
  apply (div_lt_iff₀ Real.pi_pos).mpr
  linarith [Real.arctan_lt_pi_div_two x]
theorem orthoscheme_equal_from_KKPR {a b c : ℝ} (_ha : 0<a) (hb : 0<b) (_hc : 0<c)
    (h : ∃ v, kkprAllowed v ∧ oppositeEquivalent
      (orthoschemeAngles (Real.arctan (c/b)/Real.pi) (Real.arctan (a/b)/Real.pi)
        (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c))/Real.pi)) v) :
    a=b ∧ b=c := by
  obtain ⟨hA,hC,hD⟩ := kkpr_orthoscheme_classification
    (normalized_arctan_lt_half _) (normalized_arctan_lt_half _) (normalized_arctan_lt_half _) h
  have hA' : Real.arctan (c/b)=Real.pi/4 := by
    apply (div_eq_iff Real.pi_pos.ne').mp at hA
    linarith
  have hC' : Real.arctan (a/b)=Real.pi/4 := by
    apply (div_eq_iff Real.pi_pos.ne').mp at hC
    linarith
  have hh1 := congrArg Real.tan hA'
  have hh2 := congrArg Real.tan hC'
  rw [Real.tan_arctan,Real.tan_pi_div_four] at hh1 hh2
  exact ⟨(div_eq_one_iff_eq hb.ne').mp hh2,((div_eq_one_iff_eq hb.ne').mp hh1).symm⟩
end Orthoscheme

#print axioms Orthoscheme.normalized_arctan_lt_half
#print axioms Orthoscheme.orthoscheme_equal_from_KKPR
