import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Finite algebraic steps in the transition proof.
All rational expressions are cleared of denominators. -/
namespace Transition
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The signed error of a quadratic after choosing its linear coefficient. -/
def Fits (S : F → Prop) (L e : F) : Prop :=
  ∀ x, S x → -e ≤ x^2 - L*x ∧ x^2 - L*x ≤ e

/-- Exact minimax feasibility on any subset of [0,1] containing 1.
The existence quantifier is eliminated, and the proof provides L = 1-e. -/
theorem minimax {S : F → Prop} (one : S 1)
    (unit : ∀ x, S x → 0 ≤ x ∧ x ≤ 1) (e : F) :
    (∃ L, Fits S L e) ↔ (∀ x, S x → x*(1-x) ≤ e*(1+x)) := by
  constructor
  · rintro ⟨L, h⟩ x hx
    have bot := (h x hx).1
    have right : 1 - L ≤ e := by linarith [(h 1 one).2]
    linarith [mul_le_mul_of_nonneg_right right (unit x hx).1]
  · intro bound
    refine ⟨1-e, ?_⟩
    intro x hx
    obtain ⟨hx0, hx1⟩ := unit x hx
    have he : 0 ≤ e := by linarith [bound 1 one]
    constructor
    · linarith [bound x hx]
    · nlinarith [mul_nonneg hx0 (sub_nonneg.mpr hx1),
        mul_nonneg he (sub_nonneg.mpr hx1)]

/-- The exact excess of the two-setting coefficient above its minimum,
after multiplication by T. Here s is the positive root of s² = 2b². -/
theorem excess {s b : F} (hs : s^2 = 2*b^2) (T : F) :
    (b+T)*(2*b+T) - T*(3*b+2*s) = (T-s)^2 := by
  linarith

#print axioms minimax
#print axioms excess

/-- Sharp slope bound for a center from two scalar settings.
X is h C_i, R is h p_i R_i, and w is the singleton budget c p_i.
The inputs are signed sides of the two cleared cross bounds. -/
theorem center {d b T U V w X R : F} (hT : 0 ≤ T) (hd : d ≤ b)
    (hb : 0 ≤ b) (hw : 0 ≤ w)
    (hs : d*U + V ≤ d*w)
    (lo : b*(d*U+V) + R - d*X ≤ b*d*w)
    (hi : -(b+T)*(d+T)*w ≤ (b+T)*((d+T)*U+V) + R - (d+T)*X) :
    T*X ≤ (b+T)*(T*U+(2*b+T)*w) := by
  have h1 := mul_le_mul_of_nonneg_left hs hT
  have h2 := mul_le_mul_of_nonneg_left hd
    (mul_nonneg (mul_nonneg (show (0 : F) ≤ 2 by linarith) (add_nonneg hb hT)) hw)
  linarith only [lo, hi, h1, h2]

/-- The two blocks together cancel the unknown change U in signal mass.
A and X are the two changes in the first moment, multiplied by h. -/
theorem aggregate {b T U w W A X : F}
    (he : T*X ≤ (b+T)*(T*U+(2*b+T)*w))
    (ha : T*A ≤ (b+T)*(-T*U+(2*b+T)*W)) :
    T*(X+A) ≤ (b+T)*(2*b+T)*(w+W) := by
  linarith only [he, ha]

/-- Star examples for a scalar sweep. When (1-v)^2 = 4v the
two endpoints both stay in the error band, for every load y. -/
theorem starBounds {v y : F} (hv : 0 ≤ v) (he : (1-v)^2 = 4*v)
    (hy : 0 ≤ y) (hu : y ≤ 1) :
    0 ≤ v*y ∧ v*y ≤ v ∧ -v ≤ y^2-(1-v)*y ∧ y^2-(1-v)*y ≤ v := by
  have upper := mul_le_mul_of_nonneg_left hu hv
  have lower := sq_nonneg (2*y-(1-v))
  refine ⟨mul_nonneg hv hy, by linarith, by linarith, ?_⟩
  nlinarith [mul_nonneg hy (sub_nonneg.mpr hu)]

#print axioms center
#print axioms aggregate
#print axioms starBounds


section
variable {R : Type*} [CommRing R]

/-- The third-order interaction n for two active inputs and one hidden output.
Inputs A,B are loaded diagonals, x,y,z are v_i², v_j², v_i v_j.
F3, F2 and s,t are the triple, pair and singleton responses.
u,w are the two increments, c is g_i g_j. -/
def third (F3 F2 u w : R) := F3 - F2 - u - w

/-- Equation (1) of the supplement from the Schur determinant equation
and the two cleared increment equations. -/
theorem triple {A B x y z h c s t F3 F2 u w : R}
    (hu : (A-x)*u = s*x) (hw : (B-y)*w = t*y)
    (hf : (A*B-h^2-B*x-A*y+2*h*z)*F3 =
      (A*B-h^2)*F2 - A*s*y - B*t*x + 2*c*z) :
    2*(c-h*F3)*z = (A*B-h^2)*third F3 F2 u w - h^2*(u+w)
        - B*(F3-s-u-t)*x - A*(F3-t-w-s)*y := by
  unfold third
  have u1 := congrArg (fun a => B*a) hu
  have w1 := congrArg (fun a => A*a) hw
  dsimp at u1 w1
  apply sub_eq_zero.mp
  calc
    _ = -((A*B-h^2-B*x-A*y+2*h*z)*F3 - ((A*B-h^2)*F2 - A*s*y - B*t*x + 2*c*z)) +
      (B*((A-x)*u) - B*(s*x)) + (A*((B-y)*w) - A*(t*y)) := by ring
    _ = 0 := by rw [hf, u1, w1]; ring

/-- Second difference in the three rescaled positive quadratic forms. -/
theorem secondDiff (b x v : R) :
    x*v^2 - 2*(b*x*v^2) + b^2*x*v^2 = x*((b-1)*v)^2 := by
  ring
end
#print axioms triple
#print axioms secondDiff

/-- Report intervals overlap iff the pair tolerances match. The larger
gain is x, the smaller y. The last inequality is the denominator-cleared
relative discrepancy with epsilon = 2*r/(1+r). -/
theorem reports {x y r : F} (hle : y ≤ x) (hr : 0 ≤ r) (hr' : r ≤ 1) :
    (∃ Y, (1-r)*x ≤ Y ∧ Y ≤ (1+r)*x ∧
          (1-r)*y ≤ Y ∧ Y ≤ (1+r)*y) ↔
     (1+r)*(x-y) ≤ 2*r*x := by
  constructor
  · rintro ⟨Y, hx, _, _, hy⟩
    linarith
  · intro hab
    have bottom := mul_le_mul_of_nonneg_left hle (sub_nonneg.mpr hr')
    have top := mul_le_mul_of_nonneg_left hle (show 0 ≤ 1+r by linarith)
    exact ⟨(1-r)*x, le_rfl, by linarith, bottom, by linarith⟩

#print axioms reports

/-- The two-sensor examples in Section 8. The quotient rule numerator
for the derivative of the measured gain vanishes at 0 and T. -/
theorem cubic {R : Type*} [CommRing R] {w d T c : R}
    (hc : c*w = 2*w^2 + 2*d*(d+T)) (s : R) :
    (c-2*w)*((d+s)^2-w^2) -
      (d+s)*((d+s)*c-2*w*(2*d+T)) = 2*w*s*(T-s) := by
  apply sub_eq_zero.mp
  calc
    _ = -w*(c*w-(2*w^2 + 2*d*(d+T))) := by ring
    _ = 0 := by rw [hc]; ring

/-- The cancellation of the first endpoint when multiplying a pair
inverse equation by the effective diagonal. Both equations cleared. -/
theorem orderedPair {R : Type*} [CommRing R] {a b x f p q y n : R}
    (hinv : (a*b-x^2)*f = b*p+a*q-2*y) (hn : n*b = a*b-x^2) :
    b*(n*f-p) = a*q-2*y := by
  calc
    _ = (n*b)*f-b*p := by ring
    _ = _ := by rw [hn, hinv]; ring

#print axioms cubic
#print axioms orderedPair
end Transition
