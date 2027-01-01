import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic
noncomputable section
namespace Orthoscheme
open Real Set
def phi (j : Bool) (x : ℝ) := if j then sinh x else cosh x
def psi (j : Bool) (x : ℝ) := phi (!j) x
theorem phi_deriv (j : Bool) (x : ℝ) : HasDerivAt (phi j) (psi j x) x := by
  cases j
  · exact Real.hasDerivAt_cosh x
  · exact Real.hasDerivAt_sinh x
theorem psi_deriv (j : Bool) (x : ℝ) : HasDerivAt (psi j) (phi j x) x := by
  cases j
  · exact Real.hasDerivAt_sinh x
  · exact Real.hasDerivAt_cosh x
theorem phi_pos (j : Bool) {x : ℝ} (hx : 0 < x) : 0 < phi j x := by
  cases j <;> simp [phi,Real.sinh_pos_iff,hx,Real.cosh_pos]
theorem psi_pos (j : Bool) {x : ℝ} (hx : 0 < x) : 0 < psi j x := phi_pos _ hx
theorem sinh_cosh_gt {x : ℝ} (hx : 0 < x) : x < sinh x * cosh x := by
  have h := (Real.self_lt_sinh_iff.mpr (show 0 < x+x by positivity))
  rw [Real.sinh_add] at h
  linarith
def rate (j : Bool) (x : ℝ) := x * psi j x / phi j x
theorem rate_deriv_pos (j : Bool) {x : ℝ} (hx : 0 < x) : 0 < deriv (rate j) x := by
  have h := ((hasDerivAt_id x).mul (psi_deriv j x)).div (phi_deriv j x) (phi_pos j hx).ne'
  change 0 < deriv (id * psi j / phi j) x
  rw [h.deriv]
  apply div_pos _ (sq_pos_of_pos (phi_pos j hx))
  cases j
  all_goals simp [phi,psi]
  · have H := Real.cosh_sq_sub_sinh_sq x
    have ht : 0 < sinh x * cosh x := mul_pos (Real.sinh_pos_iff.mpr hx) (Real.cosh_pos x)
    nlinarith [congrArg (fun t : ℝ => x*t) H]
  · have H := Real.cosh_sq_sub_sinh_sq x
    have ht := sinh_cosh_gt hx
    nlinarith [congrArg (fun t : ℝ => x*t) H]
theorem rate_strict (j : Bool) : StrictMonoOn (rate j) (Ioi 0) := by
  apply strictMonoOn_of_deriv_pos (convex_Ioi _)
  · intro x hx
    exact (((hasDerivAt_id x).mul (psi_deriv j x)).div (phi_deriv j x) (phi_pos j hx).ne').continuousAt.continuousWithinAt
  · intro x hx
    exact rate_deriv_pos j (by simpa using hx)
end Orthoscheme

#print axioms Orthoscheme.phi
#print axioms Orthoscheme.psi
#print axioms Orthoscheme.phi_deriv
#print axioms Orthoscheme.psi_deriv
#print axioms Orthoscheme.phi_pos
#print axioms Orthoscheme.psi_pos
#print axioms Orthoscheme.sinh_cosh_gt
#print axioms Orthoscheme.rate
#print axioms Orthoscheme.rate_deriv_pos
#print axioms Orthoscheme.rate_strict
