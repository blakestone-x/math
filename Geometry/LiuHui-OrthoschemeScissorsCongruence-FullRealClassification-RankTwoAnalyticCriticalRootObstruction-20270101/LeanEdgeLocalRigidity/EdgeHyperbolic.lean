import Rate
noncomputable section
namespace Orthoscheme
open Real Set
theorem hyperbolic_edge_angle_obstruction {s r u v : ℝ}
    (hs : 0<s) (hs1 : s<1) (hu : 0<u) (hv : 0<v)
    (hrel : Real.sinh v=s*Real.sinh u)
    (hr : r=s*Real.cosh u/Real.cosh v) (hvru : v=r*u) : False := by
  have hsu : 0<Real.sinh u := Real.sinh_pos_iff.mpr hu
  have hsv : 0<Real.sinh v := Real.sinh_pos_iff.mpr hv
  have hlt : v<u := Real.sinh_lt_sinh.mp (by rw [hrel]; nlinarith [mul_lt_mul_of_pos_right hs1 hsu])
  have H := rate_strict true (show v ∈ Ioi 0 from hv) (show u ∈ Ioi 0 from hu) hlt
  change v*Real.cosh v/Real.sinh v < u*Real.cosh u/Real.sinh u at H
  have H' := (div_lt_div_iff₀ hsv hsu).mp H
  rw [hrel] at H'
  have H'' : v*Real.cosh v<u*Real.cosh u*s := by
    apply (lt_of_mul_lt_mul_right ?_ hsu.le)
    nlinarith
  nth_rw 1 [hvru] at H''
  rw [hr] at H''
  have he : (s*Real.cosh u/Real.cosh v)*u*Real.cosh v=u*Real.cosh u*s := by
    have hcv := (Real.cosh_pos v).ne'
    field_simp
  linarith
end Orthoscheme
#print axioms Orthoscheme.hyperbolic_edge_angle_obstruction
