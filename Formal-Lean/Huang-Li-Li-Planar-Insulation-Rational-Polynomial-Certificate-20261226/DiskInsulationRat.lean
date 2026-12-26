import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
open BigOperators
set_option maxHeartbeats 3000000

namespace DiskInsulationRat


def pc (i : Fin 5) : ℚ := (-(339/400 : ℚ))^i.val / (Nat.factorial i.val : ℚ)^2

def qc (i : Fin 5) : ℚ := (12/25 : ℚ) * (-(339/400 : ℚ))^i.val /
  ((Nat.factorial i.val : ℚ)*(Nat.factorial (i.val+1) : ℚ))

def P1 : ℚ := ∑ i : Fin 5, pc i

def Q1 : ℚ := ∑ i : Fin 5, qc i

def normSq : ℚ :=
   (∑ i : Fin 5, ∑ j : Fin 5, pc i * pc j / (i.val+j.val+1 : ℕ)) +
   (1/2) * (∑ i : Fin 5, ∑ j : Fin 5, qc i * qc j / (i.val+j.val+2 : ℕ))

def radial : ℚ := 2 * (∑ i : Fin 5, ∑ j : Fin 5,
  (i.val : ℚ)*(j.val : ℚ)*pc i*pc j / (i.val+j.val : ℕ))

def gradX : ℚ := radial +
   (∑ i : Fin 5, ∑ j : Fin 5, qc i * qc j / (i.val+j.val+1 : ℕ)) +
   2*(∑ i : Fin 5, ∑ j : Fin 5, (j.val : ℚ)*qc i*qc j / (i.val+j.val+1 : ℕ)) +
   (3/2)*(∑ i : Fin 5, ∑ j : Fin 5, (i.val : ℚ)*(j.val : ℚ)*qc i*qc j / (i.val+j.val+1 : ℕ))

def gradY : ℚ := radial +
   (1/2)*(∑ i : Fin 5, ∑ j : Fin 5, (i.val : ℚ)*(j.val : ℚ)*qc i*qc j / (i.val+j.val+1 : ℕ))

def qTest : ℚ := 169/50
def zTest : ℚ := qTest/4
def mass : ℚ := 93/50
def semiAxis : ℚ := 103/100
def piLower : ℚ := 157/50
def piUpper : ℚ := 22/7

def J0lower : ℚ := ∑ j : Fin 6, (-zTest)^j.val/(Nat.factorial j.val : ℚ)^2

def kJ1upper : ℚ := qTest/2 * (∑ j : Fin 5, (-zTest)^j.val/((Nat.factorial j.val : ℚ)*(Nat.factorial (j.val+1) : ℚ)))

def cubic (z : ℚ) : ℚ := 1 - 3*z/2 + 5*z^2/12 - 7*z^3/144

theorem exactP1 : P1 = 517817563849/1638400000000 := by norm_num [P1, pc, Fin.sum_univ_succ, Nat.factorial]
theorem exactQ1 : Q1 = 15533422494747/51200000000000 := by norm_num [Q1, qc, Fin.sum_univ_succ, Nat.factorial]
theorem exactNorm : normSq = 691263848791243557959338522127/1468006400000000000000000000000 := by norm_num [normSq, pc, qc, Fin.sum_univ_succ, Nat.factorial]
theorem exactGradX : gradX = 5348094085814851111182137757/10485760000000000000000000000 := by norm_num [gradX, radial, pc, qc, Fin.sum_univ_succ, Nat.factorial]
theorem exactGradY : gradY = 30022002500439632038106683599/73400320000000000000000000000 := by norm_num [gradY, radial, pc, qc, Fin.sum_univ_succ, Nat.factorial]

theorem trace_positive : 0<Q1 ∧ Q1<P1 ∧ P1<31606/100000 := by
  rw [exactP1,exactQ1]
  norm_num

theorem quotient_bounds : 47088/100000 < normSq ∧ gradX < 51004/100000 ∧ gradY < 40902/100000 := by
  rw [exactNorm,exactGradX,exactGradY]
  norm_num

theorem strict_supercritical_numeric : 2*piUpper/qTest < mass := by norm_num [piUpper,qTest,mass]

theorem bessel_ratio_numeric : 0<J0lower ∧ kJ1upper/J0lower < 2*piLower/mass := by norm_num [J0lower, kJ1upper, piLower, mass, zTest, qTest, Fin.sum_univ_succ, Nat.factorial]

theorem cubic_decreasing (x y : ℚ) (hx : 0≤x) (hy : y≤1) (hxy : x≤y) :
    cubic y ≤ cubic x := by
  have hy0 : 0≤y := hx.trans hxy
  have hx1 : x≤1 := hxy.trans hy
  have hm : 0≤x^2+x*y+y^2 := by positivity
  have hn : 0 ≤ (y-x)*(3/2 - 5*(x+y)/12 + 7*(x^2+x*y+y^2)/144) := by
    apply mul_nonneg (sub_nonneg.mpr hxy)
    linarith
  unfold cubic
  nlinarith

theorem cubic_lower_positive (x : ℚ) (hx : 0≤x) (h : x≤zTest) : 0<cubic x := by
  have he : 0<cubic zTest := by norm_num [cubic,zTest,qTest]
  have hz : zTest≤1 := by norm_num [zTest,qTest]
  exact he.trans_le (cubic_decreasing x zTest hx hz h)

def quotientUpper : ℚ :=
  ((51004/100000)/semiAxis^2 + (40902/100000)*semiAxis^2 +
    (4*piUpper/mass)*(31606/100000)^2*(semiAxis^2+1/semiAxis^2)/2)/(47088/100000)

theorem exactUpper : quotientUpper = 1373554320820604269/406514176740000000 := by norm_num [quotientUpper, qTest, semiAxis, piUpper, mass]

theorem strict_gap : qTest-quotientUpper = 463596560595731/406514176740000000 := by norm_num [quotientUpper, qTest, semiAxis, piUpper, mass]

theorem upper_lt_target : quotientUpper < qTest := by norm_num [quotientUpper, qTest, semiAxis, piUpper, mass]

#print axioms exactP1
#print axioms exactQ1
#print axioms exactNorm
#print axioms exactGradX
#print axioms exactGradY
#print axioms trace_positive
#print axioms quotient_bounds
#print axioms strict_supercritical_numeric
#print axioms bessel_ratio_numeric
#print axioms cubic_decreasing
#print axioms cubic_lower_positive
#print axioms exactUpper
#print axioms strict_gap
#print axioms upper_lt_target


noncomputable def cubicReal (z : ℝ) : ℝ := 1 - 3*z/2 + 5*z^2/12 - 7*z^3/144

theorem cubic_real_decreasing (x y : ℝ) (hx : 0≤x) (hy : y≤1) (hxy : x≤y) :
    cubicReal y ≤ cubicReal x := by
  have hy0 : 0≤y := hx.trans hxy
  have hx1 : x≤1 := hxy.trans hy
  have hm : 0≤x^2+x*y+y^2 := by positivity
  have hn : 0 ≤ (y-x)*(3/2 - 5*(x+y)/12 + 7*(x^2+x*y+y^2)/144) := by
    apply mul_nonneg (sub_nonneg.mpr hxy)
    linarith
  unfold cubicReal
  nlinarith

theorem cubic_real_positive (x : ℝ) (hx : 0≤x) (h : x≤(169/200 : ℝ)) :
    0<cubicReal x := by
  have he : 0<cubicReal (169/200 : ℝ) := by norm_num [cubicReal]
  exact he.trans_le (cubic_real_decreasing x (169/200) hx (by norm_num) h)

theorem explicit_ellipse_numeric (p : ℝ) (hp : p < (22/7 : ℝ)) :
    (((gradX : ℝ)/(103/100 : ℝ)^2 + (gradY : ℝ)*(103/100 : ℝ)^2 +
      (4*p/(93/50 : ℝ))*((P1 : ℝ)^2)*((103/100 : ℝ)^2+1/(103/100 : ℝ)^2)/2) / (normSq : ℝ))
        < (169/50 : ℝ) := by
  rw [exactGradX, exactGradY, exactP1, exactNorm]
  push_cast
  norm_num
  linarith

#print axioms cubic_real_decreasing
#print axioms cubic_real_positive
#print axioms explicit_ellipse_numeric


theorem pi_bounds : (157/50 : ℝ)<Real.pi ∧ Real.pi<(22/7 : ℝ) := by
  constructor
  · convert Real.pi_gt_d2 using 1 <;> norm_num
  · exact Real.pi_lt_d4.trans (by norm_num)

theorem actual_mass_sufficient : 2*Real.pi/(169/50 : ℝ) < (93/50 : ℝ) := by
  have h := pi_bounds.2
  linarith

theorem actual_robin_ratio : (0 : ℝ)<(J0lower : ℝ) ∧
    (kJ1upper : ℝ)/(J0lower : ℝ) < 2*Real.pi/(93/50 : ℝ) := by
  have h0 := bessel_ratio_numeric.1
  have h1 := bessel_ratio_numeric.2
  constructor
  · exact_mod_cast h0
  · have h2 : ((kJ1upper/J0lower : ℚ) : ℝ) < ((2*piLower/mass : ℚ) : ℝ) := by exact_mod_cast h1
    push_cast at h2
    have hp := pi_bounds.1
    norm_num [piLower,mass] at h2
    linarith

theorem explicit_ellipse_pi :
    (((gradX : ℝ)/(103/100 : ℝ)^2 + (gradY : ℝ)*(103/100 : ℝ)^2 +
      (4*Real.pi/(93/50 : ℝ))*((P1 : ℝ)^2)*((103/100 : ℝ)^2+1/(103/100 : ℝ)^2)/2) / (normSq : ℝ))
        < (169/50 : ℝ) :=
  explicit_ellipse_numeric Real.pi pi_bounds.2

#print axioms pi_bounds
#print axioms actual_mass_sufficient
#print axioms actual_robin_ratio
#print axioms explicit_ellipse_pi

end DiskInsulationRat
