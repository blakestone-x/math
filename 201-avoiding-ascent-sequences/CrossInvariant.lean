import KernelBoundary
import PoleReduction

/-! Division-free identities on the two x-roots of the A202062 kernel.
The coefficients of the partial fractions are those of the certified J. -/
open Lean Grind
namespace A202062.CrossInvariant
variable {R : Type} [CommRing R]

def Cancel (R : Type) [CommRing R] : Prop := ∀ a b:R, a≠0 → a*b=0 → b=0
def t (z:R) : R := 1-z
def k (z y:R) : R := t z+z*y
def disc (z x:R) : R := 1-t z*x
def snum (z y:R) : R := t z+(z+t z^2)*y-z^2*y^2

private theorem cancel_eq (C:Cancel R) {a b c:R} (ha:a≠0) (h:a*b=a*c) : b=c := by
  have e : a*(b-c)=0 := by grind only
  have he := C a (b-c) ha e
  grind only

theorem mul_ne (C:Cancel R) {a b:R} (ha:a≠0) (hb:b≠0) : a*b≠0 :=
  fun e=>hb (C _ _ ha e)

private theorem pow_ne (C:Cancel R) (a:R) (ha:a≠0) (h1:(1:R)≠0) (n:Nat) : a^n≠0 := by
  induction n with
  | zero => simpa only [Semiring.pow_zero]
  | succ n ih => rw [Semiring.pow_succ]; exact mul_ne C ih ha

theorem quadratic_form (z x y:R) :
    A202062.KernelBoundary.K z x y = t z*(k z y)*x^2-snum z y*x+t z*y := by
  simp only [t,k,snum,A202062.KernelBoundary.K]
  grind only

/-- Denominator-cleared Vieta statements sufficient for the divided difference proof. -/
theorem vieta (C:Cancel R) (z x u y:R) (ht:t z≠0) (hk:k z y≠0)
    (hx:u-x≠0) (h1:A202062.KernelBoundary.K z x y=0) (h2:A202062.KernelBoundary.K z u y=0) :
    t z*k z y*(x+u)=snum z y ∧
    k z y*(x*u)=y ∧
    t z*((x-1)*(u-1))=z*(y-1) ∧
    k z y*(disc z x*disc z u)=z^2*y^2 := by
  rw [quadratic_form] at h1 h2
  have hS : t z*k z y*(x+u)=snum z y := by
    apply cancel_eq C hx
    grind only
  have hP : k z y*(x*u)=y := by
    apply cancel_eq C ht
    grind only
  have hU : t z*((x-1)*(u-1))=z*(y-1) := by
    apply cancel_eq C hk
    simp only [t,k,snum] at *
    grind only
  have hE : k z y*(disc z x*disc z u)=z^2*y^2 := by
    simp only [t,k,snum,disc] at *
    grind only
  exact ⟨hS,hP,hU,hE⟩

def jDen (z x:R) : R := x^2*(x-1)^2*disc z x

/-- Numerator of (t²/4)J using the common denominator x²(x−1)²(1−tx). -/
def jNum (z x:R) : R :=
  let T := t z
  let u := x-1
  let d := disc z x
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*jDen z x
    +z^2*T*x^2*u^2 + z^2*x^2*d - z*(z^2-3*z+1)*x^2*u*d
    -T*(z^2-z+1)*x*u^2*d+T^2*u^2*d

private def jDifference (z S P U E:R) : R :=
  let T := t z
  (z^2*T^2*S-z*T*(1+z-z^2))*P^2*U^2*E+z^2*T^2*P^2*U^2
    -z^2*(S-2)*P^2*E+z*(z^2-3*z+1)*P^2*U*E
    +T*(z^2-z+1)*P*U^2*E-T^2*S*U^2*E

private theorem jDifference_certificate (z x u:R) :
    jNum z x*jDen z u-jNum z u*jDen z x =
      (x-u)*jDifference z (x+u) (x*u) ((x-1)*(u-1)) (disc z x*disc z u) := by
  simp only [jNum,jDen,jDifference,disc]
  grind only

private def jScaledDifference (z y S' P' U' E':R) : R :=
  let T := t z
  let K := k z y
  (z^2*T^2*S'-z*T*(1+z-z^2)*T*K)*P'^2*U'^2*E'
    +z^2*T^3*K^2*P'^2*U'^2
    -z^2*(S'-2*T*K)*T^2*P'^2*E' + z*(z^2-3*z+1)*T^2*K*P'^2*U'*E'
    +T^2*(z^2-z+1)*K^2*P'*U'^2*E' - T^2*S'*K^2*U'^2*E'

private theorem jDifference_scale (z y S P U E:R) :
    t z^3*k z y^4 * jDifference z S P U E =
      jScaledDifference z y (t z*k z y*S) (k z y*P) (t z*U) (k z y*E) := by
  unfold jDifference jScaledDifference
  grind only

private theorem jScaledDifference_zero (z y:R) :
    jScaledDifference z y (snum z y) y (z*(y-1)) (z^2*y^2)=0 := by
  simp only [jScaledDifference,t,k,snum]
  grind only

/-- Exact cross-multiplied J invariance, using only the two root equations.
Neither root value is divided by a possibly nonunit series. -/
theorem jNum_agrees (C:Cancel R) (z x u y:R) (h1:(1:R)≠0)
    (ht:t z≠0) (hk:k z y≠0) (hd:u-x≠0)
    (hx:A202062.KernelBoundary.K z x y=0) (hu:A202062.KernelBoundary.K z u y=0) :
    jNum z x*jDen z u=jNum z u*jDen z x := by
  obtain ⟨hS,hP,hU,hE⟩ := vieta C z x u y ht hk hd hx hu
  have he := jDifference_scale z y (x+u) (x*u) ((x-1)*(u-1)) (disc z x*disc z u)
  rw [hS,hP,hU,hE,jScaledDifference_zero] at he
  have hz := C _ _ (mul_ne C (pow_ne C _ ht h1 3) (pow_ne C _ hk h1 4)) he
  have hc := jDifference_certificate z x u
  rw [hz,Semiring.mul_zero] at hc
  grind only

#print axioms jNum_agrees
end A202062.CrossInvariant

namespace A202062.CrossInvariant
open Lean Grind
open A202062.PoleReduction
variable {R : Type} [CommRing R]

def sq1 (x:R) : R := (x-1)^2
def mDen (z x:R) : R := x^2*disc z x

theorem jDen_factor (z x:R) : jDen z x=mDen z x*sq1 x := by
  unfold jDen mDen sq1
  grind only

private def dDifference (z y S U:R) : R :=
  let T := t z
  (-z*T^2*S+T-y*z^2*T)*U^2-(T^2+T-1)*U+z*(S-2)

private def dScaledDifference (z y S' U':R) : R :=
  let T := t z
  let K := k z y
  (-z*T^2*S'+T^2*K-y*z^2*T^2*K)*U'^2-
    (T^2+T-1)*T^2*K*U'+z*T^2*(S'-2*T*K)

private theorem dDifference_scale (z y S U:R) :
    t z^3*k z y*dDifference z y S U =
      dScaledDifference z y (t z*k z y*S) (t z*U) := by
  simp only [dDifference,dScaledDifference]
  grind only

private theorem dScaledDifference_zero (z y:R) :
    dScaledDifference z y (snum z y) (z*(y-1))=0 := by
  simp only [dScaledDifference,t,k,snum]
  grind only

/-- The concrete D rational equality with its two denominators multiplied out. -/
theorem dNum_agrees (C:Cancel R) (z x u y Bx Bu:R) (h1:(1:R)≠0)
    (ht:t z≠0) (hk:k z y≠0) (hd:u-x≠0)
    (hx:A202062.KernelBoundary.K z x y=0) (hu:A202062.KernelBoundary.K z u y=0)
    (hb:t z*disc z x*Bx+z*t z*x*y=t z*disc z u*Bu+z*t z*u*y) :
    normalizedD z x Bx*sq1 u=normalizedD z u Bu*sq1 x := by
  obtain ⟨hS,_,hU,_⟩ := vieta C z x u y ht hk hd hx hu
  have he := dDifference_scale z y (x+u) ((x-1)*(u-1))
  rw [hS,hU,dScaledDifference_zero] at he
  have hz := C _ _ (mul_ne C (pow_ne C _ ht h1 3) hk) he
  have hf : normalizedD z x Bx*sq1 u-normalizedD z u Bu*sq1 x =
      z*((x-1)*(u-1))^2*(t z*disc z x*Bx+z*t z*x*y-
                          (t z*disc z u*Bu+z*t z*u*y))+
      (x-u)*dDifference z y (x+u) ((x-1)*(u-1)) := by
    clear hx hu hS hU he hz hb ht hk hd
    simp only [normalizedD,sq1,dDifference,disc,t]
    grind only
  rw [hb,hz] at hf
  clear hx hu hS hU he hz hb ht hk hd
  grind only

/-- Compatibility of the two published rational expressions for H−b.
The only denominators are represented by their explicit factors. -/
theorem hNum_certificate (z x B bT:R) :
    t z*sq1 x*normalizedH z x B bT =
      4*jNum z x+4*z*mDen z x*normalizedD z x B-bT*t z*sq1 x*mDen z x := by
  simp only [t,sq1,normalizedH,jNum,mDen,jDen,disc,normalizedD]
  grind only

theorem hNum_agrees (C:Cancel R) (z x u Bx Bu bT:R)
    (ht:t z≠0) (hsx:sq1 x≠0) (hsu:sq1 u≠0)
    (hJ:jNum z x*jDen z u=jNum z u*jDen z x)
    (hD:normalizedD z x Bx*sq1 u=normalizedD z u Bu*sq1 x) :
    normalizedH z x Bx bT*mDen z u=normalizedH z u Bu bT*mDen z x := by
  have ex := hNum_certificate z x Bx bT
  have eu := hNum_certificate z u Bu bT
  rw [jDen_factor,jDen_factor] at hJ
  apply cancel_eq C (mul_ne C (mul_ne C ht hsx) hsu)
  grind only

/-- Cross multiplication of the individually invariant D and H−b eliminates
all catalytic factors from the equality of the direct normalized product. -/
theorem reduced_product_agrees (C:Cancel R) (z x u Nx Nu Mx Mu Dx Du Hx Hu:R)
    (hpx : mDen z x≠0) (hpu : mDen z u≠0)
    (hsx : sq1 x≠0) (hsu : sq1 u≠0)
    (hN : Nx*sq1 u=Nu*sq1 x) (hM : Mx*mDen z u=Mu*mDen z x)
    (hx : Nx=mDen z x*Dx) (hu : Nu=mDen z u*Du)
    (hx' : Mx=sq1 x*Hx) (hu' : Mu=sq1 u*Hu) : Dx*Hx=Du*Hu := by
  rw [hx,hu] at hN
  rw [hx',hu'] at hM
  have e : (mDen z x*Dx*sq1 u)*(sq1 x*Hx*mDen z u) =
      (mDen z u*Du*sq1 x)*(sq1 u*Hu*mDen z x) := by rw [hN,hM]
  apply cancel_eq C (mul_ne C (mul_ne C hpx hpu) (mul_ne C hsx hsu))
  clear hN hM hx hu hx' hu'
  grind only

#print axioms dNum_agrees
#print axioms hNum_agrees
#print axioms reduced_product_agrees
end A202062.CrossInvariant
