import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-!
Local consequences used in Optimal oscillations. Real parameters encode
the preceding combinatorial reductions. This file does not formalize
random walks, all the charge estimates, or the limit passages.
-/
namespace OptimalOscillations
noncomputable section

def residual (P s u : ℝ) :=
  5/6*(s^2-2*u) - 3/4*(s^3-3*s*u) - (2-P)*u/3 - P^2/4

def certificate (P v : ℝ) :=
  P*(3*P^2-22*P+14) + (4-5*P)*(14-25*P)*v +
    P^2*(47-64*P)*v^2 + 9*P^4*v^3

theorem endpoint_identity (P v : ℝ) (hd : 0 < 2-P) :
    let u := (1-v)*P^2/(2-P)^2
    12*(2-P)^3 * residual P (P+(2-P)*u) u = P^2 * certificate P v := by
  dsimp [residual, certificate]
  field_simp
  ring

theorem endpoint_nonneg (P v : ℝ) (hp : 0 < P) (hb : P ≤ 1/2) (hv : 0 ≤ v) :
    let u := (1-v)*P^2/(2-P)^2
    0 ≤ residual P (P+(2-P)*u) u := by
  have hd : 0 < 2-P := by linarith
  have h1 : 0 ≤ 3*P^2-22*P+14 := by nlinarith [sq_nonneg P]
  have h2 : 0 ≤ 4-5*P := by linarith
  have h3 : 0 ≤ 14-25*P := by linarith
  have h4 : 0 ≤ 47-64*P := by linarith
  have h : 0 ≤ P^2 * certificate P v := by
    unfold certificate
    positivity
  rw [← endpoint_identity P v hd] at h
  exact nonneg_of_mul_nonneg_right h (by positivity)

theorem endpoint_pair (P y z : ℝ) (hp : 0 < P) (hb : P ≤ 1/2)
    (hs : y+z = P+(2-P)*(y*z))
    (hu : (2-P)^2*(y*z) ≤ P^2) :
    0 ≤ 5/6*(y^2+z^2) - 3/4*(y^3+z^3) - (2-P)*y*z/3 - P^2/4 := by
  let v := 1 - (2-P)^2*(y*z)/P^2
  have hd : 0 < 2-P := by linarith
  have hv : 0 ≤ v := sub_nonneg.mpr ((div_le_one (by positivity)).mpr hu)
  have hu' : (1-v)*P^2/(2-P)^2 = y*z := by
    dsimp [v]
    field_simp
  have h := endpoint_nonneg P v hp hb hv
  dsimp only at h
  rw [hu', ← hs] at h
  unfold residual at h
  linarith

theorem split_margin : (2:ℝ)*(2/46)*(1-2/46) < 1/12 := by norm_num

theorem price_saving (d : ℝ) (hd : 4 ≤ d) :
    1/12 ≤ (d-2)*(d-3)/(6*d) - (d-3)*(d-4)/(6*(d-1)) := by
  have hp : 0 < d := by linarith
  have hm : 0 < d-1 := by linarith
  field_simp
  apply (div_le_div_iff₀ (by norm_num) (by positivity)).mpr
  nlinarith [sq_nonneg (d-4)]

theorem binary_square (a b : ℝ) :
    a^2+b^2 = ((a+b)^2 - (a^2+b^2)) + (a-b)^2 := by ring

theorem arm_first (m : ℝ) :
    (m+1)*(m+7) - m*(m+6) = 7+2*m := by ring

theorem arm_second (m : ℝ) :
    (4/3*(m+4)^3 - (m+4)/3 - 35) - (4/3*(m+3)^3 - (m+3)/3 - 35)
      = (7+2*m)^2 := by ring

theorem internal_mass (N n L s x D r M : ℝ)
    (hm : M = n-4*L+s) (hN : N = 2*(n+L-1)) :
    2*M*x+7*L*x+2*D+3*L*x-3-2*r - N*x =
    2*D+2*(s+1)*x-3-2*r := by
  rw [hm, hN]
  ring

theorem cut_delta (x e : ℝ) :
    2*(x+e)*(1-x-e)-2*x*(1-x) = 2*(1-2*x)*e - 2*e^2 := by ring

theorem split_period (x : ℝ) :
    x*(1-x) = x/2 + ((2*x)*(1-2*x))/4 := by ring

theorem short_window (d : ℝ) (hd : 20 ≤ d) :
    1/6 + 5*(d+1/2)+101 < 2*d^2/3 := by nlinarith [sq_nonneg (d-20)]

theorem peak_relation (u : ℝ) (hu : u^2 = 6) :
    (48+16*u-87)^2 + 78*(48+16*u-87) - 15 = 0 := by nlinarith

theorem hub_correction (y d b U : ℝ) (hd : 0 < d) (hy : 0 < y) (h : U ≤ b)
    (hu : 0 ≤ U) :
    (4*(3*y-2*d-b)+2*U)/y^2 - 4/d ≤ 4*(2*(d/y)-1)*(1-d/y)/d := by
  field_simp
  rw [← sq y]
  apply (div_le_div_iff_of_pos_right (by positivity)).mpr
  nlinarith [mul_nonneg hd.le (sub_nonneg.mpr h), mul_nonneg hd.le hu]

end

#print axioms endpoint_identity
#print axioms endpoint_nonneg
#print axioms endpoint_pair
#print axioms split_margin
#print axioms price_saving
#print axioms binary_square
#print axioms arm_first
#print axioms arm_second
#print axioms internal_mass
#print axioms cut_delta
#print axioms split_period
#print axioms short_window
#print axioms peak_relation
#print axioms hub_correction
end OptimalOscillations
