import Lean

/-! Finite algebra behind the kernel-curve boundary equation and decoupling. -/
open Lean Grind
namespace A202062.KernelBoundary
variable {R : Type}

def K [CommRing R] (z x y : R) : R :=
  let t := 1-z
  z^2*x*y^2+(1-t*x)*(t-z*x)*y-t*x*(1-t*x)


/-- A polynomial identity with no divisions, valid even at special fibers. -/
theorem boundary_certificate [CommRing R] (z x y A B : R) :
    let t := 1-z
    let d := 1-t*x
    let rhs := z*y*(1-x)*(y-x)+(t+z*y)*z*x*(y-x)*A-z*x*y*(1-x)*B
    t*d*rhs + z*x*y*(1-x)*(t*d*B+z*t*x*y-z*t*y*A-z*y*(1-z*y)) =
      z*(y*(1-x)+t*x*A)*K z x y := by
  simp only [K]
  grind

variable [Field R]

private theorem mul_inj_of_nonzero (a b c : R) (h : a ≠ 0) (he : a*b = a*c) : b = c := by
  have hi := Field.mul_inv_cancel h
  calc
    b = a⁻¹ * (a*b) := by grind
    _ = a⁻¹ * (a*c) := by rw [he]
    _ = c := by grind

private theorem mul_nonzero (a b : R) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  have h' : a*b = a*0 := by rw [h, Semiring.mul_zero]
  exact hb (mul_inj_of_nonzero a b 0 ha h')

theorem boundary (z x y A B : R)
    (hz : z ≠ 0) (ht : 1-z ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0) (hx' : 1-x ≠ 0)
    (hk : K z x y = 0)
    (h : z*y*(1-x)*(y-x)+(1-z+z*y)*z*x*(y-x)*A-z*x*y*(1-x)*B = 0) :
    (1-(1-z)*x)*B+z*x*y = z*y*A+z*y/(1-z)*(1-z*y) := by
  have cert := boundary_certificate z x y A B
  dsimp only at cert
  rw [hk, h, Semiring.mul_zero, Semiring.mul_zero] at cert
  have hp := mul_nonzero _ _ (mul_nonzero _ _ (mul_nonzero z x hz hx) hy) hx'
  have he : (1-z)*(1-(1-z)*x)*B+z*(1-z)*x*y-z*(1-z)*y*A-z*y*(1-z*y) = 0 := by
    apply mul_inj_of_nonzero _ _ _ hp
    rw [Semiring.mul_zero]
    clear h hk
    grind only
  have hti := Field.mul_inv_cancel ht
  rw [Field.div_eq_mul_inv]
  clear cert h hk
  grind


def T (z y : R) : R := (1-z)*(1-z+z*y)
def Snum (z y : R) : R := (1-z)+(z+(1-z)^2)*y-z^2*y^2
def den (z x : R) : R := z^2*(1-z)*(x-1)^2

def num (z x : R) : R :=
  let t := 1-z
  (-z*t^2*x^2+t*x)*(x-1)^2+(t^2+t-1)*(x-1)-z

/-- The manuscript's separator, expressed over one common denominator. -/
def sep (z x : R) : R := num z x / den z x

private theorem as_quadratic (z x y : R) :
    K z x y = T z y*x^2-Snum z y*x+(1-z)*y := by
  simp only [K,T,Snum]
  grind

private theorem vieta_sum (z x u y : R) (hxu : x ≠ u)
    (hx : K z x y=0) (hu : K z u y=0) : T z y*(x+u) = Snum z y := by
  have hd : x-u ≠ 0 := by grind
  apply mul_inj_of_nonzero _ _ _ hd
  rw [as_quadratic] at hx hu
  grind

private theorem vieta_shift (z x u y : R) (hty : 1-z+z*y ≠ 0)
    (hS : T z y*(x+u) = Snum z y)
    (hx : K z x y=0) : (1-z)*((x-1)*(u-1)) = z*(y-1) := by
  have hp : T z y*(x*u)=(1-z)*y := by rw [as_quadratic] at hx; grind
  apply mul_inj_of_nonzero _ _ _ hty
  clear hx
  simp only [T,Snum] at hS hp
  grind

private def divdiff (z x u y : R) : R :=
  let t := 1-z
  let S := x+u
  let U := (x-1)*(u-1)
  (-z*t^2*S+t)*U^2 - (t^2+t-1)*U + z*(S-2) - y*z^2*t*U^2

private theorem divdiff_zero (z x u y : R) (ht : 1-z ≠ 0) (hty : 1-z+z*y ≠ 0)
    (hS : T z y*(x+u) = Snum z y)
    (hU : (1-z)*((x-1)*(u-1))=z*(y-1)) : divdiff z x u y=0 := by
  let t := 1-z
  let U := (x-1)*(u-1)
  let S := x+u
  let Z := T z y
  let N := Snum z y
  let V := z*(y-1)
  have hZ : Z ≠ 0 := mul_nonzero _ _ ht hty
  have ht2 : t^2 ≠ 0 := by rw [Semiring.pow_succ, Semiring.pow_one]; exact mul_nonzero _ _ ht ht
  have hne := mul_nonzero (t^2) Z ht2 hZ
  apply mul_inj_of_nonzero _ _ _ hne
  rw [Semiring.mul_zero]
  unfold divdiff
  change t^2*Z*((-z*t^2*S+t)*U^2-(t^2+t-1)*U+z*(S-2)-y*z^2*t*U^2)=0
  have he : t^2*Z*((-z*t^2*S+t)*U^2-(t^2+t-1)*U+z*(S-2)-y*z^2*t*U^2) =
      (-z*t^2*(Z*S)+t*Z)*(t*U)^2-(t^2+t-1)*t*Z*(t*U)+z*t^2*(Z*S-2*Z)-y*z^2*t*Z*(t*U)^2 := by
    clear hS hU ht hty hZ ht2 hne
    grind
  rw [he, show Z*S=N from hS, show t*U=V from hU]
  dsimp [Z,N,V,t]
  clear hS hU ht hty hZ ht2 hne
  simp only [T,Snum]
  grind

private theorem divdiff_certificate (z x u y : R) :
    num z x*(u-1)^2-num z u*(x-1)^2-y*(x-u)*den z x*(u-1)^2 = (x-u)*divdiff z x u y := by
  simp only [num,den,divdiff]
  grind

private theorem den_ne (z x : R) (hz : z ≠ 0) (ht : 1-z ≠ 0) (hx : x ≠ 1) : den z x ≠ 0 := by
  have hx' : x-1 ≠ 0 := by grind
  have hp (a : R) (h : a ≠ 0) : a^2 ≠ 0 := by rw [Semiring.pow_succ, Semiring.pow_one]; exact mul_nonzero _ _ h h
  exact mul_nonzero _ _ (mul_nonzero _ _ (hp z hz) ht) (hp _ hx')

/-- Both points of the x-fiber give exactly the same value of xy-f(x). -/
theorem separation (z x u y : R) (hz : z ≠ 0) (ht : 1-z ≠ 0)
    (hty : 1-z+z*y ≠ 0) (hx₁ : x ≠ 1) (hu₁ : u ≠ 1)
    (hx : K z x y=0) (hu : K z u y=0) :
    x*y-sep z x = u*y-sep z u := by
  by_cases he : x=u
  · simp [he]
  have hS := vieta_sum z x u y he hx hu
  have hU := vieta_shift z x u y hty hS hx
  have hzD := divdiff_zero z x u y ht hty hS hU
  have hc := divdiff_certificate z x u y
  rw [hzD, Semiring.mul_zero] at hc
  have hDx := den_ne z x hz ht hx₁
  have hDu := den_ne z u hz ht hu₁
  have h1 := Field.mul_inv_cancel hDx
  have h2 := Field.mul_inv_cancel hDu
  let DX := den z x
  let DU := den z u
  let NX := num z x
  let NU := num z u
  have hd : z^2*(1-z)*((x-1)^2) = DX := rfl
  have hd' : z^2*(1-z)*((u-1)^2) = DU := rfl
  have hc' : NX*DU-NU*DX-y*(x-u)*DX*DU=0 := by
    have hm := congrArg (fun p : R => (z^2*(1-z))*p) hc
    dsimp only at hm
    rw [Semiring.mul_zero] at hm
    change z^2*(1-z)*(NX*(u-1)^2-NU*(x-1)^2-y*(x-u)*DX*(u-1)^2)=0 at hm
    apply Eq.trans _ hm
    have rearrange (c p q m n a b : R) :
        m*(c*q)-n*(c*p)-a*b*(c*q) = c*(m*q-n*p-a*b*q) := by grind
    conv => lhs; rw [← hd', ← hd]
    simpa only [hd] using rearrange (z^2*(1-z)) ((x-1)^2) ((u-1)^2) NX NU (y*(x-u)) DX
  change x*y-NX/DX=u*y-NU/DU
  simp only [Field.div_eq_mul_inv]
  clear hS hU hzD hc hx hu hd hd' hDx hDu hty hz ht hx₁ hu₁ he
  change DX*DX⁻¹=1 at h1
  change DU*DU⁻¹=1 at h2
  grind only


/-- The boundary invariant D from the counting proof. -/
def boundaryInvariant (z x B : R) : R :=
    (1-(1-z)*x)*B+z*sep z x+(1-z)/z

theorem boundary_invariance (z x u y A Bx Bu : R)
    (hz : z ≠ 0) (ht : 1-z ≠ 0) (hty : 1-z+z*y ≠ 0)
    (hx : x ≠ 0) (hu : u ≠ 0) (hy : y ≠ 0) (hx' : 1-x ≠ 0) (hu' : 1-u ≠ 0)
    (hkx : K z x y = 0) (hku : K z u y = 0)
    (hbx : z*y*(1-x)*(y-x)+(1-z+z*y)*z*x*(y-x)*A-z*x*y*(1-x)*Bx = 0)
    (hbu : z*y*(1-u)*(y-u)+(1-z+z*y)*z*u*(y-u)*A-z*u*y*(1-u)*Bu = 0) :
    boundaryInvariant z x Bx = boundaryInvariant z u Bu := by
  have h₁ := boundary z x y A Bx hz ht hx hy hx' hkx hbx
  have h₂ := boundary z u y A Bu hz ht hu hy hu' hku hbu
  have h₃ := separation z x u y hz ht hty (by grind) (by grind) hkx hku
  unfold boundaryInvariant
  clear hx hu hx' hu' hy hkx hku hbx hbu ht hty hz
  grind only

#print axioms boundary_invariance
#print axioms boundary
#print axioms separation

end A202062.KernelBoundary
