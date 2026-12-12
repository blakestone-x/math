import CrossInvariant

/-! Finite rational bridge from the exceptional critical value to the paper's
scalar transform. This is a denominator-cleared polynomial certificate. -/
open Lean Grind
namespace A202062.ExceptionalScalar
open A202062.CrossInvariant
variable {R:Type} [CommRing R]

def torsion (z x:R) : R := (1-t z*x)*(t z-z*x)^2+4*z^2*t z*x^2

def auxiliary (z w:R) : R :=
  w^3-(2+z-2*z^2)*w^2+(t z)^2*(1+z^2)*w-(t z)^4*z

/-- The x-specialization of the exceptional auxiliary root equation. -/
theorem auxiliary_torsion (z x:R) :
    auxiliary z (z*t z*x) = -z*(t z)^2*torsion z x := by
  simp only [auxiliary,torsion,t]
  grind only

def Mpaper (z w:R) : R :=
  (2+26*z-115*z^2+166*z^3-111*z^4+42*z^5-10*z^6)+
  (6-36*z+72*z^2+12*z^3-54*z^4+12*z^5)*w+
  (-9+30*z-45*z^2+12*z^3)*w^2

def offset (z:R) : R :=
  let T:=t z
  24*z^2*T^3-3*T^2*(T^2-z)^2+2*T^2*(z^4+26*z^3-45*z^2+18*z+1)+
    24*T^3*(z^3+T*z^2-(1+T)*z)

private def correction (z x:R) : R :=
  -3*t z*(
    (4*z^4-15*z^3+13*z^2-z-1)*x^4+
    (-4*z^4+22*z^3-22*z^2-6*z+6)*x^3+
    (-3*z^3+z^2+23*z-13)*x^2+
    (4*z^2-20*z+12)*x+4*z-4)

/-- The numerator of the difference between the exceptional critical value
formula and the scalar transform is an explicit multiple of the torsion cubic. -/
theorem exceptional_scalar_certificate (z x:R) :
    (Mpaper z (z*t z*x)-offset z)*jDen z x+12*(t z)^2*jNum z x =
      torsion z x*correction z x := by
  simp only [Mpaper,offset,jDen,jNum,torsion,correction,disc,t]
  grind only

/-- If J_e is the exceptional finite value and x_e satisfies the torsion equation,
then the paper's scalar transform is fixed by the single affine identity below. -/
theorem exceptional_scalar_value (C:Cancel R) (z x Je:R)
    (hden:jDen z x≠0)
    (hJ:4*jNum z x=(t z)^2*jDen z x*Je) (ht:torsion z x=0) :
    Mpaper z (z*t z*x)+3*(t z)^4*Je=offset z := by
  have h := exceptional_scalar_certificate z x
  rw [ht,Semiring.zero_mul] at h
  have e : jDen z x*(Mpaper z (z*t z*x)+3*(t z)^4*Je-offset z)=0 := by grind only
  have e' := C _ _ hden e
  grind only


def critCubic (A₂ A₄ A₆ v:R) : R := v^3+A₂*v^2+A₄*v+A₆

/-- Vieta's sum for three distinct roots, using only nonzero-factor cancellation. -/
theorem cubic_sum_of_distinct_roots (C:Cancel R) (A₂ A₄ A₆ p q e:R)
    (hpq:p-q≠0) (hpe:p-e≠0) (hqe:q-e≠0)
    (hp:critCubic A₂ A₄ A₆ p=0) (hq:critCubic A₂ A₄ A₆ q=0)
    (he:critCubic A₂ A₄ A₆ e=0) : p+q+e= -A₂ := by
  unfold critCubic at hp hq he
  have eq₁ : (p-q)*(p^2+p*q+q^2+A₂*(p+q)+A₄)=0 := by grind only
  have eq₂ : (p-e)*(p^2+p*e+e^2+A₂*(p+e)+A₄)=0 := by grind only
  have f₁ := C _ _ hpq eq₁
  have f₂ := C _ _ hpe eq₂
  have eq₃ : (q-e)*(p+q+e+A₂)=0 := by grind only
  have f₃ := C _ _ hqe eq₃
  grind only

/-- Final affine extraction: if the two selected small values sum to 2b
and their common cubic supplies the cleared sum with the exceptional value,
then the true counting G=1+B has exactly the paper's M transform.
There is no remaining rational-function computation in this implication. -/
theorem counting_transform_from_critical_sum (C:Cancel R) (z x B b p q Je:R)
    (hden:jDen z x≠0) (hJ:4*jNum z x=(t z)^2*jDen z x*Je) (ht:torsion z x=0)
    (hb:t z*b=A202062.PoleReduction.regularValueScaled z B)
    (hs:p+q=2*b)
    (hsum:(t z)^2*(p+q+Je)=8*z^2*t z-((t z)^2-z)^2) :
    Mpaper z (z*t z*x)=
      2*(t z)^2*(z^4+26*z^3-45*z^2+18*z+1)+24*(t z)^3*z^3*(1+B) := by
  have h := exceptional_scalar_value C z x Je hden hJ ht
  have he : Mpaper z (z*t z*x)=offset z-3*(t z)^4*Je := by
    clear C hden hJ ht hb hs hsum
    grind only
  rw [hs] at hsum
  have hm := congrArg (fun u:R=>3*(t z)^2*u) hsum
  dsimp only at hm
  have hJe : 3*(t z)^4*Je=
      24*z^2*(t z)^3-3*(t z)^2*((t z)^2-z)^2-6*(t z)^3*(t z*b) := by
    clear h he hb hJ ht hden hs hsum
    grind only
  change t z*b=4*z^3*B-4*z^2*t z+4*z*(1+t z) at hb
  rw [he,hJe,hb]
  clear he h hJe hb hJ ht hden hs hsum hm
  unfold offset
  grind only

#print axioms counting_transform_from_critical_sum
#print axioms exceptional_scalar_certificate
#print axioms exceptional_scalar_value
end A202062.ExceptionalScalar
