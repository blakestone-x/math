import CrossInvariant
import BivariateCert

/-! Finite polynomial certificate for the cubic of critical values, with J
written in the original x-coordinate. -/
open Lean Grind
namespace A202062.CriticalCubic
open A202062.CrossInvariant
variable {R:Type} [CommRing R]

def tors (z x:R) : R := disc z x*(t z-z*x)^2+4*z^2*t z*x^2
def A2 (z:R) : R := z^4+2*z^3+3*z^2-6*z+1
def A4 (z:R) : R := -2*z*t z*(10*z^5-59*z^4+81*z^3-61*z^2+10*z+10)
def A6 (z:R) : R := -z*t z*(4*z^9-72*z^8+304*z^7-727*z^6+843*z^5-528*z^4+
  280*z^3-148*z^2+36*z+4)

def jDenPrime (z x:R) : R :=
  2*x*(x-1)^2*disc z x+2*x^2*(x-1)*disc z x-t z*x^2*(x-1)^2

def jNumPrime (z x:R) : R :=
  let T:=t z
  let u:=x-1
  let d:=disc z x
  (2*z^2*T^2*x-z*T*(1+z-z^2))*jDen z x+
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*jDenPrime z x
  +z^2*T*(2*x*u^2+2*x^2*u)+z^2*(2*x*d-T*x^2)
  -z*(z^2-3*z+1)*(2*x*u*d+x^2*d-T*x^2*u)
  -T*(z^2-z+1)*(u^2*d+2*x*u*d-T*x*u^2)
  +T^2*(2*u*d-T*u^2)

def dNum (z x:R) : R :=
  jNumPrime z x*jDen z x-jNum z x*jDenPrime z x

def imageCubic (z v:R) : R := 4*v^3+A2 z*v^2+A4 z*v+A6 z


open A202062.Bivariate
set_option linter.constructorNameAsVariable false
local notation "E" => A202062.Bivariate.Expr

private theorem ev_add (z x:R) (a b:E) :
    (a+b).eval z x=a.eval z x+b.eval z x := rfl
private theorem ev_sub (z x:R) (a b:E) :
    (a-b).eval z x=a.eval z x-b.eval z x := rfl
private theorem ev_mul (z x:R) (a b:E) :
    (a*b).eval z x=a.eval z x*b.eval z x := rfl
private theorem ev_pow (z x:R) (a:E) (n:Nat) :
    (a^n).eval z x=a.eval z x^n := rfl
private theorem ev_nat (z x:R) (n:Nat) :
    (OfNat.ofNat n:E).eval z x=(OfNat.ofNat n:R) := Ring.intCast_ofNat n
private theorem ev_neg (z x:R) (a:E) :
    (-a).eval z x= -a.eval z x := by
  change (A202062.Bivariate.Expr.con 0).eval z x-a.eval z x= -a.eval z x
  have h : (A202062.Bivariate.Expr.con 0).eval z x=0 := ev_nat z x 0
  rw [h]
  grind only

private def eT (z:E) : E := 1-z
private def eDisc (z x:E) : E := 1-eT z*x
private def eDen (z x:E) : E := x^2*(x-1)^2*eDisc z x
private def eNum (z x:E) : E :=
  let T := eT z
  let u := x-1
  let d := eDisc z x
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*eDen z x
    +z^2*T*x^2*u^2+z^2*x^2*d-z*(z^2-3*z+1)*x^2*u*d
    -T*(z^2-z+1)*x*u^2*d+T^2*u^2*d

private def eDenP (z x:E) : E :=
  2*x*(x-1)^2*eDisc z x+2*x^2*(x-1)*eDisc z x-eT z*x^2*(x-1)^2

private def eNumP (z x:E) : E :=
  let T:=eT z
  let u:=x-1
  let d:=eDisc z x
  (2*z^2*T^2*x-z*T*(1+z-z^2))*eDen z x+
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*eDenP z x
  +z^2*T*(2*x*u^2+2*x^2*u)+z^2*(2*x*d-T*x^2)
  -z*(z^2-3*z+1)*(2*x*u*d+x^2*d-T*x^2*u)
  -T*(z^2-z+1)*(u^2*d+2*x*u*d-T*x*u^2)
  +T^2*(2*u*d-T*u^2)

private def eDiff (z x:E) : E := eNumP z x*eDen z x-eNum z x*eDenP z x
private def eTors (z x:E) : E := eDisc z x*(eT z-z*x)^2+4*z^2*eT z*x^2
private def eA2 (z:E) : E := z^4+2*z^3+3*z^2-6*z+1
private def eA4 (z:E) : E := -2*z*eT z*(10*z^5-59*z^4+81*z^3-61*z^2+10*z+10)
private def eA6 (z:E) : E := -z*eT z*(4*z^9-72*z^8+304*z^7-727*z^6+843*z^5-528*z^4+
  280*z^3-148*z^2+36*z+4)

private def eCert : E :=
  let z:=A202062.Bivariate.Expr.z
  let x:=A202062.Bivariate.Expr.x
  eDisc z x*eTors z x*(eDiff z x)^2 -
    eDen z x*(4*(eNum z x)^3+eA2 z*(eNum z x)^2*eDen z x+
      eA4 z*eNum z x*(eDen z x)^2+eA6 z*(eDen z x)^3)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem eCert_zero : zeroCert eCert=true := by decide

attribute [local instance] Ring.intCast
private theorem cast_ofNat (n:Nat) : (↑(Int.ofNat n):R)=OfNat.ofNat n := by
  change (↑(OfNat.ofNat n:Int):R)=OfNat.ofNat n
  exact Ring.intCast_ofNat n
private theorem zsub (a:R) : 0-a= -a := by grind only

private theorem evN0 (z x:R) : (0:E).eval z x=(0:R) := ev_nat z x 0
private theorem evN1 (z x:R) : (1:E).eval z x=(1:R) := ev_nat z x 1
private theorem evN2 (z x:R) : (2:E).eval z x=(2:R) := ev_nat z x 2
private theorem evN3 (z x:R) : (3:E).eval z x=(3:R) := ev_nat z x 3
private theorem evN4 (z x:R) : (4:E).eval z x=(4:R) := ev_nat z x 4
private theorem evN6 (z x:R) : (6:E).eval z x=(6:R) := ev_nat z x 6
private theorem evN10 (z x:R) : (10:E).eval z x=(10:R) := ev_nat z x 10
private theorem evN36 (z x:R) : (36:E).eval z x=(36:R) := ev_nat z x 36
private theorem evN59 (z x:R) : (59:E).eval z x=(59:R) := ev_nat z x 59
private theorem evN61 (z x:R) : (61:E).eval z x=(61:R) := ev_nat z x 61
private theorem evN72 (z x:R) : (72:E).eval z x=(72:R) := ev_nat z x 72
private theorem evN81 (z x:R) : (81:E).eval z x=(81:R) := ev_nat z x 81
private theorem evN148 (z x:R) : (148:E).eval z x=(148:R) := ev_nat z x 148
private theorem evN280 (z x:R) : (280:E).eval z x=(280:R) := ev_nat z x 280
private theorem evN304 (z x:R) : (304:E).eval z x=(304:R) := ev_nat z x 304
private theorem evN528 (z x:R) : (528:E).eval z x=(528:R) := ev_nat z x 528
private theorem evN727 (z x:R) : (727:E).eval z x=(727:R) := ev_nat z x 727
private theorem evN843 (z x:R) : (843:E).eval z x=(843:R) := ev_nat z x 843
private theorem ev_Z (z x:R) : A202062.Bivariate.Expr.z.eval z x=z := rfl
private theorem ev_X (z x:R) : A202062.Bivariate.Expr.x.eval z x=x := rfl

private theorem eqOfSubZero (a b:R) (h:a-b=0) : a=b := by grind only

theorem critical_value_certificate (z x:R) :
    disc z x*tors z x*(dNum z x)^2 =
    jDen z x*(4*(jNum z x)^3+A2 z*(jNum z x)^2*jDen z x+
      A4 z*jNum z x*(jDen z x)^2+A6 z*(jDen z x)^3) := by

  have h := zeroCert_sound z x eCert eCert_zero
  simp only [eCert,eDisc,eT,eTors,eDiff,eNumP,eDenP,eNum,eDen,eA2,eA4,eA6,
    ev_add,ev_sub,ev_mul,ev_pow,ev_neg,ev_Z,ev_X,evN1,evN2,evN3,evN4,evN6,evN10,evN36,evN59,evN61,evN72,evN81,evN148,evN280,evN304,evN528,evN727,evN843] at h
  apply eqOfSubZero
  simp only [disc,tors,dNum,jNumPrime,jDenPrime,jNum,jDen,A2,A4,A6,t]
  exact h

/-- At a zero of the derivative numerator or at the exceptional torsion root,
the actual normalized value is a root of the same cubic. -/
theorem image_is_cubic_root (C:Cancel R) (z x v:R)
    (hd:jDen z x≠0) (hv:jNum z x=jDen z x*v)
    (hz:dNum z x=0 ∨ tors z x=0) : imageCubic z v=0 := by
  have e := critical_value_certificate z x
  rw [hv] at e
  have e' : (jDen z x)^4*imageCubic z v=0 := by
    unfold imageCubic
    rcases hz with h|h <;> rw [h] at e <;> grind only
  have hd4 : (jDen z x)^4≠0 := by
    rw [Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne C (mul_ne C (mul_ne C hd hd) hd) hd
  exact C _ _ hd4 e'

#print axioms critical_value_certificate
#print axioms image_is_cubic_root
end A202062.CriticalCubic
