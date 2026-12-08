import Lean
/-! Kernel-checked scalar algebra for A202062. No Mathlib or symbolic-algebra dependency.
`curve` is the primitive cubic in the generating series coordinate. The universal
polynomial identity `elim`, the first and second derivative identities and the expansion
of the six-term Euler certificate are each proved over the stated coefficient type.
This is not a formal proof that the counting series satisfies this cubic. -/
open Lean Grind
set_option maxRecDepth 12000
set_option maxHeartbeats 8000000
namespace A202062.Scalar
variable {R : Type} [CommRing R]
def curve (z g : R) : R :=
  (z*(z*(z*(z*(z*(z*(-4*z - 335) + 1419) - 2082) + 1249) - 272) + 27) - 1)
  + (z*(z*(z*(z*(z*(z*(z*(z + 148) + 226) - 1952) + 2819) - 1512) + 298) - 28) + 1)*g
  + (z^3*(z*(z*(z*(z*(-16*z - 400) + 1136) - 1008) + 272) + 16))*g^2
  + (z^6*(z*(64*z - 128) + 64))*g^3
def fz (z g : R) : R :=
  (z*(z*(z*(z*(z*(-28*z - 2010) + 7095) - 8328) + 3747) - 544) + 27)
  + (z*(z*(z*(z*(z*(z*(8*z + 1036) + 1356) - 9760) + 11276) - 4536) + 596) - 28)*g
  + (z^2*(z*(z*(z*(z*(-128*z - 2800) + 6816) - 5040) + 1088) + 48))*g^2
  + (z^5*(z*(512*z - 896) + 384))*g^3
def fg (z g : R) : R :=
  (z*(z*(z*(z*(z*(z*(z*(z + 148) + 226) - 1952) + 2819) - 1512) + 298) - 28) + 1)
  + (z^3*(z*(z*(z*(z*(-32*z - 800) + 2272) - 2016) + 544) + 32))*g
  + (z^6*(z*(192*z - 384) + 192))*g^2
def fzz (z g : R) : R :=
  (z*(z*(z*(z*(-168*z - 10050) + 28380) - 24984) + 7494) - 544)
  + (z*(z*(z*(z*(z*(56*z + 6216) + 6780) - 39040) + 33828) - 9072) + 596)*g
  + (z*(z*(z*(z*(z*(-896*z - 16800) + 34080) - 20160) + 3264) + 96))*g^2
  + (z^4*(z*(3584*z - 5376) + 1920))*g^3
def fzg (z g : R) : R :=
  (z*(z*(z*(z*(z*(z*(8*z + 1036) + 1356) - 9760) + 11276) - 4536) + 596) - 28)
  + (z^2*(z*(z*(z*(z*(-256*z - 5600) + 13632) - 10080) + 2176) + 96))*g
  + (z^5*(z*(1536*z - 2688) + 1152))*g^2
def fgg (z g : R) : R :=
  (z^3*(z*(z*(z*(z*(-32*z - 800) + 2272) - 2016) + 544) + 32))
  + (z^6*(z*(384*z - 768) + 384))*g
def cofactor (z g : R) : R :=
  (z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(120*z + 18617) + 963398) - 12248247) + 23666572) + 282612685) - 2026299188) + 6406166558) - 12082215792) + 14718778385) - 11736739214) + 5851341039) - 1469461796) - 111056745) + 217968316) - 75892618) + 13629816) - 1265117) + 27990) + 5745) - 540) + 15)
  + (z^3*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(-3584*z - 443456) - 1255040) + 5463552) - 57191168) + 454243904) - 1506614912) + 2504870848) - 2045565568) + 278621888) + 999199232) - 962948672) + 412453248) - 89839104) + 9645952) - 699712) + 70528) - 8320) + 384))*g
  + (z^6*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(54272*z + 2810240) + 13591808) - 149781248) + 488226048) - 958503808) + 1451781632) - 1812251520) + 1718240512) - 1102385024) + 422564352) - 74713984) - 873216) + 1098496) + 136448) + 4992))*g^2
  + (z^9*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(-425984*z - 9187328) + 64409600) - 187420672) + 342216704) - 463466496) + 480686080) - 355733504) + 165769216) - 38465536) + 684032) + 897024) + 36864))*g^3
  + (z^12*(z*(z*(z*(z*(z*(z*(z*(z*(1277952*z - 6942720) + 17227776) - 27856896) + 34308096) - 31678464) + 19243008) - 6279168) + 589824) + 110592))*g^4

def paperD (z : R) := (1-z+z^2)*(1+229*z+270*z^2-1695*z^3+1430*z^4-235*z^5+z^6)
def paperQ (z : R) := z^12+510*z^11-14631*z^10+80090*z^9-218058*z^8+316290*z^7
  -253239*z^6+131562*z^5-70998*z^4+37950*z^3-8955*z^2-522*z+1

def paperY (z g : R) := 12*(1-z)*z^3*g + (z^4+26*z^3-45*z^2+18*z+1)
theorem depressed_curve_identity (z g : R) :
    4*(paperY z g)^3-3*paperD z*paperY z g-paperQ z = 108*z^3*(1-z)*curve z g := by
  unfold paperY paperD paperQ curve
  grind only

def l0 (z g : R) := (21*z^4-90*z^3+117*z^2-64*z+15)*g-4*z^4+30*z^3-48*z^2+36*z-15
def l1 (z : R) := z*(z-1)*(3*z^4+42*z^3-119*z^2+82*z-13)
def l2 (z : R) := 2*z^2*(z-1)^2*(z^3+5*z^2-8*z+1)

/-- Fraction-free eliminant of two implicit differentiations. -/
theorem elim (z g : R) :
    (fg z g)^3*l0 z g-(fg z g)^2*l1 z*fz z g
      -l2 z*(fzz z g*(fg z g)^2-2*fzg z g*fz z g*fg z g+fgg z g*(fz z g)^2)
      = curve z g*cofactor z g := by
  unfold fg fz fzz fzg fgg l0 l1 l2 curve cofactor
  grind only

private theorem jet_elim {K : Type} [Field K] (a b u v w p q s y yy : K)
    (ha : a ≠ 0) (h₁ : a*y+b = 0) (h₂ : a*yy+u+2*v*y+w*y^2=0)
    (h : a^3*p-a^2*q*b-s*(u*a^2-2*v*b*a+w*b^2) = 0) :
    p+q*y+s*yy=0 := by
  grind

/-- For a solution of the curve with its two implicit jet equations and invertible
separant, the specific inhomogeneous linear differential relation follows. -/
theorem linear_ode {K : Type} [Field K] (z g y yy : K)
    (hc : curve z g = 0) (hs : fg z g ≠ 0)
    (h₁ : fg z g*y+fz z g=0)
    (h₂ : fg z g*yy+fzz z g+2*fzg z g*y+fgg z g*y^2=0) :
    l0 z g+l1 z*y+l2 z*yy = 0 := by
  apply jet_elim (fg z g) (fz z g) (fzz z g) (fzg z g) (fgg z g) _ _ _ _ _ hs h₁ h₂
  rw [elim, hc]
  grind

/-! A differential field is supplied only by the usual rules for its derivation.
The natural-power and numeral rules are listed explicitly to use just Lean's core. -/
structure Differential (K : Type) [Field K] where
  d : K → K
  num : ∀ n : Nat, d (OfNat.ofNat n : K) = 0
  neg : ∀ x, d (-x) = -d x
  add : ∀ x y, d (x+y) = d x+d y
  sub : ∀ x y, d (x-y) = d x-d y
  mul : ∀ x y, d (x*y) = d x*y+x*d y
  pow : ∀ x (n:Nat), d (x^n) = (OfNat.ofNat n : K)*x^(n-1)*d x

set_option linter.unusedSimpArgs false
private theorem dcurve {K : Type} [Field K] (E : Differential K) (z g : K) (hz : E.d z = 1) :
    E.d (curve z g) = fg z g * E.d g + fz z g := by
  unfold curve fg fz
  simp only [E.pow, E.add, E.sub, E.neg, E.mul, E.num, hz]
  grind only
private theorem dfz {K : Type} [Field K] (E : Differential K) (z g : K) (hz : E.d z = 1) :
    E.d (fz z g) = fzz z g + fzg z g * E.d g := by
  unfold fz fzz fzg
  simp only [E.pow, E.add, E.sub, E.neg, E.mul, E.num, hz]
  grind only
private theorem dfg {K : Type} [Field K] (E : Differential K) (z g : K) (hz : E.d z = 1) :
    E.d (fg z g) = fzg z g + fgg z g * E.d g := by
  unfold fg fzg fgg
  simp only [E.pow, E.add, E.sub, E.neg, E.mul, E.num, hz]
  grind only

/-- Abstract differential-field implication, valid for every nonsingular
branch, not just a finite coefficient test. -/
theorem curve_implies_ode {K : Type} [Field K] (E : Differential K) (z g : K)
    (hz : E.d z = 1) (hc : curve z g = 0) (hs : fg z g ≠ 0) :
    l0 z g + l1 z * E.d g + l2 z * E.d (E.d g) = 0 := by
  have h₁ := congrArg E.d hc
  rw [dcurve E z g hz, E.num 0] at h₁
  have h₂ := congrArg E.d h₁
  rw [E.add, E.mul, dfg E z g hz, dfz E z g hz, E.num 0] at h₂
  apply linear_ode z g (E.d g) (E.d (E.d g)) hc hs h₁
  grind only

theorem regular_separant_at_origin {K : Type} [Field K] : fg (0:K) 1 = 1 := by
  unfold fg
  grind only

section Euler
variable {K : Type} [Field K]
private def shift (E : Differential K) (j z f : K) : K := z*E.d f-j*f
private def weighted (E : Differential K) (a b c j z f : K) : K :=
  a*shift E j z (shift E j z f)+b*shift E j z f+c*f
/-- The exact left side of the truncated Euler certificate in section 4. -/
def eulerCertificate (E : Differential K) (z g : K) : K :=
  z^5*weighted E 2 1 0 0 z g
  +z^4*weighted E 6 45 60 1 z (g-1)
  +z^3*weighted E (-34) (-263) (-480) 2 z (g-(1+z))
  +z^2*weighted E 44 421 984 3 z (g-(1+z+2*z^2))
  +z*weighted E (-20) (-235) (-684) 4 z (g-(1+z+2*z^2+5*z^3))
  +weighted E 2 31 120 5 z (g-(1+z+2*z^2+5*z^3+15*z^4))

theorem expand_euler (E : Differential K) (z g : K) (hz : E.d z = 1) :
    eulerCertificate E z g = l0 z g+l1 z*E.d g+l2 z*E.d (E.d g) := by
  unfold eulerCertificate weighted shift l0 l1 l2
  simp only [E.pow, E.add, E.sub, E.neg, E.mul, E.num, hz]
  grind only
end Euler

theorem curve_implies_euler {K : Type} [Field K] (E : Differential K) (z g : K)
    (hz : E.d z = 1) (hc : curve z g = 0) (hs : fg z g ≠ 0) :
    eulerCertificate E z g = 0 := by
  rw [expand_euler E z g hz, curve_implies_ode E z g hz hc hs]
end A202062.Scalar
#print axioms A202062.Scalar.curve_implies_euler
