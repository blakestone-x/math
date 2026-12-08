import Lean
open Lean Grind
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
namespace A202062.Cubic
variable {R : Type} [CommRing R]
def P (z w : R) := w^3-(2+z-2*z^2)*w^2+(1-z)^2*(1+z^2)*w-(1-z)^4*z
def M (z w : R) :=
  (2+26*z-115*z^2+166*z^3-111*z^4+42*z^5-10*z^6)
  +(6-36*z+72*z^2+12*z^3-54*z^4+12*z^5)*w+(-9+30*z-45*z^2+12*z^3)*w^2
def D (z : R) := (1-z+z^2)*(1+229*z+270*z^2-1695*z^3+1430*z^4-235*z^5+z^6)
def Q (z : R) := z^12+510*z^11-14631*z^10+80090*z^9-218058*z^8+316290*z^7
  -253239*z^6+131562*z^5-70998*z^4+37950*z^3-8955*z^2-522*z+1
def H (z w : R) :=
    (z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(972*z - 378) - 65529) + 444798) - 1542969) + 3283578) - 4461426) + 3916188) - 2226798) + 818586) - 192645) + 27702) - 2133) + 54)
  + (z^2*(z*(z*(z*(z*(z*(z*(z*(z*(z*(24948 - 2592*z) - 97497) + 288144) - 853713) + 1807704) - 2291058) + 1728432) - 788130) + 207252) - 25461) + 243)*w
  + (z*(z*(z*(z*(z*(z*(z*(z*(z*(z*(1728*z - 21600) + 91260) - 126036) - 124173) + 561330) - 707427) + 483192) - 195075) + 44874) - 4617))*w^2
  + (z*(z*(z*(z*(z*(z*(z*(z*(1728*z - 19440) + 85860) - 192213) + 243810) - 195615) + 102816) - 35235) + 7290) - 729)*w^3

/-- Explicit divisibility identity, valid even in rings of positive characteristic. -/
theorem polynomial_certificate (z w : R) :
    M z w ^ 3 - 3 * D z * (1-z)^4 * M z w - 2 * Q z * (1-z)^6 = P z w * H z w := by
  unfold M D Q P H
  grind only

theorem cubic_transform (z w : R) (hw : P z w = 0) :
    M z w ^ 3 - 3 * D z * (1-z)^4 * M z w - 2 * Q z * (1-z)^6 = 0 := by
  rw [polynomial_certificate, hw]
  grind

end A202062.Cubic
#print axioms A202062.Cubic.cubic_transform
