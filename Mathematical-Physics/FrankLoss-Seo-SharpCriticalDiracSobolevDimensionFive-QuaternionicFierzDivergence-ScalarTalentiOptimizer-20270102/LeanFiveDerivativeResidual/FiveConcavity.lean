import FiveSigns
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace DiracBernstein

def da5 (f:ℝ→ℝ) (x:ℝ) := deriv f x / deriv a5 x

theorem a5_hasDerivAt (x:ℝ) :
    HasDerivAt a5 (4*x^3/(1+x^4)^2) x := by
  have hA : HasDerivAt (fun t:ℝ=>1+t^4) (4*x^3) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 4 x).const_add (1:ℝ)
  have hA0 : 1+x^4≠0 := by positivity
  have hh := (hasDerivAt_pow 4 x).div hA hA0
  convert hh using 1
  norm_num
  ring

theorem w5_hasDerivAt (x:ℝ) (hx:0<x) :
    HasDerivAt w5 (20*x^3*(1-x)*(1+x^4)^4/(1+x^5)^5) x := by
  have hA : HasDerivAt (fun t:ℝ=>1+t^4) (4*x^3) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 4 x).const_add (1:ℝ)
  have hB : HasDerivAt (fun t:ℝ=>1+t^5) (5*x^4) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 5 x).const_add (1:ℝ)
  have hB0 : (1+x^5)^4≠0:=by positivity
  have hh := (hA.pow 5).div (hB.pow 4) hB0
  convert hh using 1
  norm_num
  field_simp
  ring

def wA5 (x:ℝ) := 5*(1-x)*(1+x^4)^6/(1+x^5)^5

theorem da5_w_eq (x:ℝ) (hx:0<x) :
    da5 w5 x=wA5 x := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  rw [da5,(w5_hasDerivAt x hx).deriv,(a5_hasDerivAt x).deriv]
  unfold wA5
  field_simp
  ring

def wA5Prime (x:ℝ) :=
    (5*(-(1+x^4)^6+(1-x)*6*(1+x^4)^5*(4*x^3))*(1+x^5)^5-
      5*(1-x)*(1+x^4)^6*(5*(1+x^5)^4*(5*x^4)))/((1+x^5)^5)^2

theorem wA5_hasDerivAt (x:ℝ) (hx:0<x) :
    HasDerivAt wA5 (wA5Prime x) x := by
  have hA : HasDerivAt (fun t:ℝ=>1+t^4) (4*x^3) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 4 x).const_add (1:ℝ)
  have hB : HasDerivAt (fun t:ℝ=>1+t^5) (5*x^4) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 5 x).const_add (1:ℝ)
  have hM : HasDerivAt (fun t:ℝ=>1-t) (-1) x := by
    simpa using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)
  have hB0 : (1+x^5)^5≠0:=by positivity
  have hh := (((hM.mul (hA.pow 6)).const_mul 5).div (hB.pow 5) hB0)
  convert hh using 1
  · unfold wA5
    funext t
    simp only [Pi.div_apply,Pi.mul_apply,Pi.pow_apply]
    ring
  · unfold wA5Prime
    norm_num
    ring

theorem da5_w_hasDerivAt (x:ℝ) (hx:0<x) :
    HasDerivAt (da5 w5) (wA5Prime x) x := by
  apply (wA5_hasDerivAt x hx).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds hx] with y hy
  exact da5_w_eq y hy

theorem concavity5_exact (x:ℝ) (hx:0<x) :
    -da5 (da5 w5) x = concPoly x/(4*x^3*(1+x^5)^6) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  rw [da5,(da5_w_hasDerivAt x hx).deriv,(a5_hasDerivAt x).deriv]
  unfold wA5Prime
  simp [concPoly,concRows,evalPower,ratHom]
  field_simp
  ring

theorem concavity5_strict (x:ℝ) (hx:0<x) (hxx:x≤1) :
    da5 (da5 w5) x<0 := by
  have h := conc_positive x hx.le hxx
  have hh:0 < -da5 (da5 w5) x:=by rw [concavity5_exact x hx]; positivity
  linarith

end DiracBernstein

#print axioms DiracBernstein.da5
#print axioms DiracBernstein.a5_hasDerivAt
#print axioms DiracBernstein.w5_hasDerivAt
#print axioms DiracBernstein.wA5
#print axioms DiracBernstein.da5_w_eq
#print axioms DiracBernstein.wA5Prime
#print axioms DiracBernstein.wA5_hasDerivAt
#print axioms DiracBernstein.da5_w_hasDerivAt
#print axioms DiracBernstein.concavity5_exact
#print axioms DiracBernstein.concavity5_strict
