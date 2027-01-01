import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Sequences
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
noncomputable section

def g1 (P Q a b : ℝ) := 3*P*a-3*Q*b
def g2 (P Q a b : ℝ) := 6*P*(a^2-b^2)-12*Q*a*b
def g3 (P Q a b : ℝ) := P*(a^3-3*a*b^2)-Q*(3*a^2*b-b^3)
def h1 (L M a b : ℝ) := (9*L+M)*a-9*M*b
def h2 (L M a b : ℝ) := (45*L+13*M)*a^2+2*(-45*M+6*L)*a*b+(-45*L+M)*b^2

def Au (x : ℝ) : ℝ := x/2
def Bu (x y : ℝ) := -x-y/2
def Av (x y : ℝ) := -(x+y)/2
def Bv (x y : ℝ) := -(3*x+y)/2
def Pv (x y : ℝ) := -x-y
def Qv (x y : ℝ) := x-y
def Lu (x y : ℝ) := x^2-y^2
def Mu (x y : ℝ) := 2*x*y
def Lv (x y : ℝ) := Mu x y
def Mv (x y : ℝ) := -Lu x y

def U (x y : ℝ) := (g2 x y (Au x) (Bu x y))/4 + (h1 (Lu x y) (Mu x y) (Au x) (Bu x y))/2
def V (x y : ℝ) := (g2 (Pv x y) (Qv x y) (Av x y) (Bv x y))/8 +
  (h1 (Lv x y) (Mv x y) (Av x y) (Bv x y))/2

def B2before (x y : ℝ) := g1 x y (Au x) (Bu x y)-g1 (Pv x y) (Qv x y) (Av x y) (Bv x y)/2
def B2 (x y : ℝ) := B2before x y+(3/2)*(Lu x y-Lv x y)
def B4 (x y : ℝ) := g1 x y (U x y) (V x y-U x y)-
    g1 (Pv x y) (Qv x y) (V x y) (V x y-2*U x y)/2+
    g3 x y (Au x) (Bu x y)-g3 (Pv x y) (Qv x y) (Av x y) (Bv x y)/4+
    h2 (Lu x y) (Mu x y) (Au x) (Bu x y)/2-
    h2 (Lv x y) (Mv x y) (Av x y) (Bv x y)/4

def N12 (x y : ℝ) := (Lu x y)^2-(Mu x y)^2
def M12 (x y : ℝ) := 2*Lu x y*Mu x y
def kCircle (L M N T : ℝ) := (225*L+3*M+99*N-T)/8
def kDiff (x y : ℝ) := kCircle (Lu x y) (Mu x y) (N12 x y) (M12 x y) -
  kCircle (Lv x y) (Mv x y) (-N12 x y) (-M12 x y)

theorem B2_before_formula (x y : ℝ) :
    B2before x y= -(3/2)*x^2+3*x*y+(3/2)*y^2 := by
  unfold B2before g1 Au Bu Av Bv Pv Qv
  ring

theorem B2_zero (x y : ℝ) : B2 x y=0 := by
  rw [B2,B2_before_formula]
  unfold Lu Lv Mu
  ring

theorem U_formula (x y : ℝ) : U x y=9/8*x^3+19/2*x^2*y+21/8*x*y^2 := by
  unfold U g2 h1 Au Bu Lu Mu
  ring

theorem V_formula (x y : ℝ) : V x y= -49/8*x^3-37/8*x^2*y+31/8*x*y^2+19/8*y^3 := by
  unfold V g2 h1 Pv Qv Av Bv Lv Mv Lu Mu
  ring

theorem B4_quartic (x y : ℝ) : B4 x y= -215/4*x^4+113/2*x^3*y+295/2*x^2*y^2+109/2*x*y^3+13/4*y^4 := by
  unfold B4
  rw [U_formula,V_formula]
  unfold g1 g3 h2 Au Bu Pv Qv Av Bv Lv Mv Lu Mu
  ring

theorem B4_Fourier (x y : ℝ) (h : x^2+y^2=1) :
    B4 x y= -1/2-57/2*Lu x y+111/4*Mu x y-99/4*N12 x y+1/4*M12 x y := by
  rw [B4_quartic]
  unfold N12 M12 Lu Mu
  linear_combination (-57/2*(x^2-y^2)+111/4*(2*x*y)-1/2*(x^2+y^2+1))*h

theorem kDiff_Fourier (x y : ℝ) :
    kDiff x y=57/2*Lu x y-111/4*Mu x y+99/4*N12 x y-1/4*M12 x y := by
  unfold kDiff kCircle Lv Mv
  ring

theorem B4_corrected (x y : ℝ) (h : x^2+y^2=1) : B4 x y+kDiff x y= -1/2 := by
  rw [B4_Fourier x y h,kDiff_Fourier]
  ring

theorem B4_corrected_negative (x y : ℝ) (h : x^2+y^2=1) : B4 x y+kDiff x y<0 := by
  rw [B4_corrected x y h]
  norm_num

end
end Fenn

#print axioms Fenn.g1
#print axioms Fenn.g2
#print axioms Fenn.g3
#print axioms Fenn.h1
#print axioms Fenn.h2
#print axioms Fenn.Au
#print axioms Fenn.Bu
#print axioms Fenn.Av
#print axioms Fenn.Bv
#print axioms Fenn.Pv
#print axioms Fenn.Qv
#print axioms Fenn.Lu
#print axioms Fenn.Mu
#print axioms Fenn.Lv
#print axioms Fenn.Mv
#print axioms Fenn.U
#print axioms Fenn.V
#print axioms Fenn.B2before
#print axioms Fenn.B2
#print axioms Fenn.B4
#print axioms Fenn.N12
#print axioms Fenn.M12
#print axioms Fenn.kCircle
#print axioms Fenn.kDiff
#print axioms Fenn.B2_before_formula
#print axioms Fenn.B2_zero
#print axioms Fenn.U_formula
#print axioms Fenn.V_formula
#print axioms Fenn.B4_quartic
#print axioms Fenn.B4_Fourier
#print axioms Fenn.kDiff_Fourier
#print axioms Fenn.B4_corrected
#print axioms Fenn.B4_corrected_negative
