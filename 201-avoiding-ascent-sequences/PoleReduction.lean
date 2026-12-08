import Lean

/-! Exact numerator reduction for the A202062 pole normalization.
The simultaneous x²(1−tx) factor is extracted before forming the product. -/
open Lean Grind
namespace A202062.PoleReduction
variable {R : Type} [CommRing R]

def normalizedD (z x B:R) : R :=
  let t := 1-z
  let u := x-1
  z*t*u^2*(1-t*x)*B-z*t^2*u^2*x^2+t*u^2*x+
    (t^2+t-1)*u-z+t^2*u^2

def reducedD (z x V:R) : R :=
  z*(1-z)*(x-1)^2*V+z*x-1-z

/-- The x² and (1−tx) cancellations are simultaneous. The only B facts
needed are B=x·c+x²V and tc=z. -/
theorem factor_normalizedD (z x c V:R) (hc:(1-z)*c=z) :
    normalizedD z x (x*c+x^2*V) =
      x^2*(1-(1-z)*x)*reducedD z x V := by
  unfold normalizedD reducedD
  grind only

/-- Polynomial numerator of t*x²*(1−tx)*(J−aD−b), written without any division.
The argument bT is t*b and is itself polynomial in z and the boundary value B(1). -/
def normalizedH (z x B bT:R) : R :=
  let t := 1-z
  let d := 1-t*x
  4*z^2*x^2*d^2*B -4*z^2*t*x^3*d+4*z*x^2*d+4*z^2*x^2
    -4*(z^2-z+1)*x*d+4*t*d-x^2*d*bT

def regularValueScaled (z B1:R) : R :=
  let t := 1-z
  4*z^3*B1-4*z^2*t+4*z*(1+t)

/-- The concrete regular-value formula gives the fixed x=1 zero already
at the polynomial-numerator level, independently of the local invariance argument. -/
theorem normalizedH_zero_at_one (z B1:R) :
    normalizedH z 1 B1 (regularValueScaled z B1)=0 := by
  unfold normalizedH regularValueScaled
  grind only

/-- If the concrete regularized boundary is invariant at the local swap,
normalizing its order-two zero is the only remaining catalytic division:
the old apparent poles x=0 and x=1/(1−z) cancel in the exact product identity. -/
theorem quadratic_product_reduction (z x c V H b B D L:R)
    (hB:B=x*c+x^2*V) (hc:(1-z)*c=z)
    (hD:z*(1-z)*(x-1)^2*D=normalizedD z x B)
    (hH:(1-z)*x^2*(1-(1-z)*x)*H=normalizedH z x B ((1-z)*b))
    (hL:L=D*H) :
    x^2*(1-(1-z)*x)*
      (z*(1-z)^2*(x-1)^2*L-reducedD z x V*normalizedH z x B ((1-z)*b))=0 := by
  rw [hB] at hD
  rw [factor_normalizedD z x c V hc] at hD
  grind only


/-- Quotient after the exact x=1 double zero. c and e stand for B(1) and B′(1);
W is the remaining Taylor polynomial-series quotient of B. -/
def reducedH (z x c e W:R) : R :=
  let t := 1-z
  let u := x-1
  let d := 1-t*x
  4*z^2*x^2*d^2*W
    + 4*(c*z^2*t*(1-3*z)+2*e*z^3*(2*z-1)+3*z^4-2*z^3-z^2+1)
    + u*4*z*(c*z*t*(2-3*z)+e*z*(6*z^2-6*z+1)+3*z^3-4*z^2+1)
    + u^2*4*z^2*(c*t^2+2*e*t*(1-2*z)+t^2)
    + u^3*4*z^2*e*t^2

theorem normalizedH_exact_jet (z x c e W:R) :
    normalizedH z x (c+(x-1)*e+(x-1)^2*W) (regularValueScaled z c) =
      (x-1)*4*z^3*(z*(e+1)-(1-z)*c)+(x-1)^2*reducedH z x c e W := by
  unfold normalizedH regularValueScaled reducedH
  grind only

/-- The counting jet relation z(B′(1)+1)=t B(1) makes the x=1 double zero
an explicit algebraic factorization, without any local x-root exchange. -/
theorem normalizedH_double_zero (z x c e W:R) (he:z*(e+1)=(1-z)*c) :
    normalizedH z x (c+(x-1)*e+(x-1)^2*W) (regularValueScaled z c) =
      (x-1)^2*reducedH z x c e W := by
  rw [normalizedH_exact_jet,he]
  grind only

/-- All catalytic divisors cancel algebraically after the two B jets.
Only the z shift and t² unit remain. This form records the generic
denominator that must be canceled in the rational-function ring. -/
theorem no_remaining_catalytic_pole (z x c V H b B D L c1 e W:R)
    (hB0:B=x*c+x^2*V) (hc:(1-z)*c=z)
    (hB1:B=c1+(x-1)*e+(x-1)^2*W) (he:z*(e+1)=(1-z)*c1)
    (hb:(1-z)*b=regularValueScaled z c1)
    (hD:z*(1-z)*(x-1)^2*D=normalizedD z x B)
    (hH:(1-z)*x^2*(1-(1-z)*x)*H=normalizedH z x B ((1-z)*b))
    (hL:L=D*H) :
    x^2*(1-(1-z)*x)*(x-1)^2*
      (z*(1-z)^2*L-reducedD z x V*reducedH z x c1 e W)=0 := by
  have hi := quadratic_product_reduction z x c V H b B D L hB0 hc hD hH hL
  rw [hB1,hb,normalizedH_double_zero z x c1 e W he] at hi
  clear hB0 hc hB1 he hb hD hH hL
  grind only

#print axioms factor_normalizedD
#print axioms normalizedH_zero_at_one
#print axioms quadratic_product_reduction
#print axioms normalizedH_double_zero
#print axioms no_remaining_catalytic_pole
end A202062.PoleReduction
