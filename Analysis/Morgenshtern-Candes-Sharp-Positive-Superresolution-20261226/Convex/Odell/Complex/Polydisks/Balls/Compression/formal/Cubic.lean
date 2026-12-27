import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
Algebra underlying the local representation by a cubic arc.
These statements do not prove the sampling or inversion estimates.
-/

noncomputable section
namespace CubicContact

def g (a b x : ℝ) : ℝ := a*x^2 + b*x^3

def error (a b x s : ℝ) : ℝ :=
  g a b x - g a b s - (2*a*s + 3*b*s^2)*(x-s)

def weight (a b s : ℝ) : ℝ :=
  1 - g a b s + s*(2*a*s + 3*b*s^2)

theorem contact (a b s x : ℝ) :
    1 - g a b x + (2*a*s + 3*b*s^2)*x = weight a b s - error a b x s := by
  unfold weight error
  ring

theorem cubic_error (a b s x : ℝ) :
    error a b x s = (a+3*b*s)*(x-s)^2 + b*(x-s)^3 := by
  unfold error g
  ring

theorem even_pair (a b s x : ℝ) :
    error a b x s + error a b (-x) (-s) = 2*a*(x-s)^2 := by
  unfold error g
  ring

theorem signed_triple (a b x y z : ℝ) :
    g a b (x+y+z) + g a b (x-y-z) + g a b (-x+y-z) + g a b (-x-y+z)
      = 4*a*(x^2+y^2+z^2) + 24*b*x*y*z := by
  unfold g
  ring

def prodError (x y z r s t : ℝ) : ℝ :=
  x*y*z - r*s*t - (x-r)*s*t - r*(y-s)*t - r*s*(z-t)

theorem moving (x y r s ε : ℝ) :
    let z := ε*x*y
    let t := ε*r*s
    (z-t)^2 - ε*prodError x y z r s t + ε*t*(x-r)*(y-s) = 0 := by
  dsimp [prodError]
  ring

theorem centered_product (x y r s d : ℝ) :
    x*y - r*s - (x-r)*s - r*d = (x-r)*(y-s) + r*(y-s-d) := by
  ring

theorem exterior (t η k u : ℝ) :
    t*(η-(1-k)) + (1/4-η)*t + 3/4*(t+4/3*(u-t*k)) = u := by
  ring

theorem exterior_slack (k γ : ℝ) (hl : 0 ≤ k) (hγ : 0 ≤ γ) (hu : k ≤ 1 - γ) (hs : γ ≤ 1/4) :
    |1 + 4/3*(k-1)| ≤ 1-γ := by
  rw [abs_le]
  constructor <;> linarith


open Complex in
theorem phase (x r θ h : ℝ) :
    (1 : ℂ) - (((θ*x)^2+h^2 : ℝ) : ℂ)/2 +
      ((θ:ℂ)*r - h*I) * ((θ:ℂ)*x + h*I) =
    1 + (((θ*r)^2+h^2 : ℝ) : ℂ)/2 - (θ:ℂ)^2*(x-r)^2/2 -
      I*h*θ*(x-r) := by
  apply Complex.ext <;> simp [pow_two, Complex.mul_re, Complex.mul_im] <;> ring

end CubicContact
#print axioms CubicContact.contact
#print axioms CubicContact.cubic_error
#print axioms CubicContact.even_pair
#print axioms CubicContact.signed_triple
#print axioms CubicContact.moving
#print axioms CubicContact.centered_product
#print axioms CubicContact.exterior
#print axioms CubicContact.exterior_slack
#print axioms CubicContact.phase
