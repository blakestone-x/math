import Std

namespace HeatVariance
open Std Lean.Grind
variable {F : Type} [CommRing F] [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F]

theorem small {h v : F} (hv : 0 < v) (hineq : h^2 ≤ 18*v*h + 17*v^2) :
    h ≤ 19*v := by
  apply Classical.byContradiction
  intro bad
  have : 0 < (h - 19*v)*(h + v) := OrderedRing.mul_pos (by grind) (by grind)
  have : 0 < v*v := OrderedRing.mul_pos hv hv
  grind

#print axioms small

open OrderedRing

-- Squaring an ordered pair of nonnegative quantities.
theorem sq_mono {a b : F} (ha : 0 ≤ a) (hab : a ≤ b) : a^2 ≤ b^2 := by
  have := mul_nonneg (show 0 ≤ b-a by grind) (show 0 ≤ b+a by grind)
  grind

theorem le_of_sq {a b : F} (hb : 0 ≤ b) (h : a^2 ≤ b^2) : a ≤ b := by
  apply Classical.byContradiction
  intro bad
  have := mul_pos (show 0 < a-b by grind) (show 0 < a+b by grind)
  grind

-- Cauchy and the trace-free square bound with r = sqrt n.
theorem trace_bound {r J V U : F}
    (hr : 1 ≤ r) (hj : 0 < J) (hv : 0 ≤ V)
    (cauchy : (J-V)^2 ≤ V*U)
    (trace : (2*r-1)*(U-V) ≤ (r^2+2)*J) :
    (2*r-1)*J ≤ (r^2+4*r)*V := by
  have := mul_le_mul_of_nonneg_left cauchy (show 0 ≤ 2*r-1 by grind)
  have := mul_le_mul_of_nonneg_left trace hv
  apply Classical.byContradiction
  intro bad
  have := mul_pos hj (show 0 < (2*r-1)*J - (r^2+4*r)*V by grind)
  grind

-- v, h, i and k are V^(1/4), sqrt U, sqrt I and sqrt J.
theorem localized {v h i k J : F}
    (hv : 0 < v) (hv1 : v ≤ 1) (hh : 0 ≤ h) (hh2 : h^2 ≤ 17)
    (hk : k^2 = J) (start : J ≤ v^4 + v^2*h)
    (bochner : 7*i^2 ≤ 22*v^2*h^2 + 119*v^4)
    (split : h^2 ≤ 4*i + 4*k*h + v^2*h) : J ≤ 20*v^3 := by
  have v2 : 0 ≤ v^2 := by have := mul_pos hv hv; grind
  have v4 : 0 ≤ v^4 := by have := mul_nonneg v2 v2; grind
  have vh : 0 ≤ v*h := mul_nonneg (by grind) hh
  have hv2 : v^2 ≤ v := by
    have := mul_nonneg (show 0 ≤ 1-v by grind) (show 0 ≤ v by grind)
    grind
  have h5 : h ≤ 5 := le_of_sq (by grind) (by grind)
  have hj : J ≤ 6*v^2 := by
    have := mul_le_mul_of_nonneg_left h5 v2
    have := mul_le_mul_of_nonneg_left (show v^2 ≤ 1 by grind) v2
    grind
  have kbound : 20*k ≤ 49*v := by apply le_of_sq (by grind); grind
  have ibound : 40*i ≤ 72*v*h + 165*v^2 := by
    apply le_of_sq (by grind)
    have := mul_nonneg vh vh
    have := mul_nonneg v2 vh
    grind
  have hbound : h ≤ 19*v := by
    apply small hv
    have := mul_le_mul_of_nonneg_right kbound hh
    have := mul_le_mul_of_nonneg_right hv2 hh
    grind
  have := mul_le_mul_of_nonneg_left hbound v2
  have := mul_le_mul_of_nonneg_left hv2 v2
  grind

theorem scale_small {v J n : F} (hj : 0 < J) (hn : 1 ≤ n)
    (th : 4 ≤ n*J) (local_bound : J ≤ 20*v^3) :
    J^3 ≤ 40000*n*(v^4)^3 := by
  have j3 : 0 ≤ J^3 := by have := mul_pos hj (mul_pos hj hj); grind
  have j2 : 0 ≤ J^2 := by have := mul_pos hj hj; grind
  have := mul_le_mul_of_nonneg_left th j3
  have := mul_le_mul_of_nonneg_left (sq_mono j2 (sq_mono (by grind) local_bound)) (show 0 ≤ n by grind)
  grind

#print axioms trace_bound
#print axioms localized
#print axioms scale_small

theorem scale_large {V U J n : F} (hv : 1 ≤ V) (hj : 0 < J) (hn : 1 ≤ n)
    (fourth : U ≤ 8 + 9*V) (cauchy : (J-V)^2 ≤ V*U) :
    J^3 ≤ 40000*n*V^3 := by
  have vpos : 0 < V := by grind
  have vn : 0 ≤ V := by grind
  have jbound : J ≤ 6*V := by
    have := mul_le_mul_of_nonneg_left (show U ≤ 17*V by grind) vn
    have : J-V ≤ 5*V := by
      apply le_of_sq (by grind)
      have := mul_pos vpos vpos
      grind
    grind
  have v3 : 0 ≤ V^3 := by have := mul_pos vpos (mul_pos vpos vpos); grind
  have := mul_le_mul_of_nonneg_left hn v3
  have := mul_le_mul_of_nonneg_left (sq_mono (by grind) jbound) (show 0 ≤ J by grind)
  have := mul_le_mul_of_nonneg_right jbound (show 0 ≤ V^2 by have := mul_pos vpos vpos; grind)
  grind

-- Explicit n=94, p=8 radial test. "prodStep a b k" = product of a+bi for 0<=i<k.
def prodStep (a b : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (a + b*k) * prodStep a b k

theorem exact_radial :
    2*(9542*prodStep 1 4 13*prodStep 3 4 11)^2 <
      (10000*2^24*(prodStep 1 2 12)^2)^2 := by
  decide +kernel

#print axioms scale_large
#print axioms exact_radial
end HeatVariance
