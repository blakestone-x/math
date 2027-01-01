import Laurent
noncomputable section
namespace Orthoscheme
open Complex
def angleExp (t : ℝ) : ℂ := Complex.exp ((2:ℂ)*(t:ℂ)*I)
theorem angleExp_csum (t : ℝ) : csum (angleExp t)=2*Complex.cos ((2:ℂ)*(t:ℂ)) := by exact csum_exp _
theorem angleExp_cos_identity {A C D : ℝ} (h : Real.cos D=Real.sin A*Real.sin C) :
    2+csum (angleExp D) = (2-csum (angleExp A))*(2-csum (angleExp C))/4 := by
  rw [angleExp_csum,angleExp_csum,angleExp_csum]
  rw [Complex.cos_two_mul,Complex.cos_two_mul,Complex.cos_two_mul]
  have h' : Complex.cos (D:ℂ) = Complex.sin (A:ℂ)*Complex.sin (C:ℂ) := by exact_mod_cast h
  have hA := Complex.sin_sq_add_cos_sq (A:ℂ)
  have hC := Complex.sin_sq_add_cos_sq (C:ℂ)
  rw [show Complex.cos (A:ℂ)^2 = 1-Complex.sin (A:ℂ)^2 by linear_combination hA,
    show Complex.cos (C:ℂ)^2 = 1-Complex.sin (C:ℂ)^2 by linear_combination hC,h']
  ring
end Orthoscheme

#print axioms Orthoscheme.angleExp
#print axioms Orthoscheme.angleExp_csum
#print axioms Orthoscheme.angleExp_cos_identity
