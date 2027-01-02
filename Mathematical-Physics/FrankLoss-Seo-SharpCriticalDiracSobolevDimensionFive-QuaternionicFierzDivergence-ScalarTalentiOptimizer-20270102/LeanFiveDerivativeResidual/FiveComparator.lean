import FiveConcavity

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace DiracBernstein

def aX5 (x:ℝ) := 4*x^3/(1+x^4)^2
def wX5 (x:ℝ) := 20*x^3*(1-x)*(1+x^4)^4/(1+x^5)^5
def gX5 (x:ℝ) :=
    ((-(1+x^4)+(1-x)*4*x^3)*(2*(1+x^5))-(1-x)*(1+x^4)*(10*x^4))/(2*(1+x^5))^2

theorem g5_hasDerivAt (x:ℝ) (hx:0<x) :
    HasDerivAt g5 (gX5 x) x := by
  have hA : HasDerivAt (fun t:ℝ=>1+t^4) (4*x^3) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 4 x).const_add (1:ℝ)
  have hB : HasDerivAt (fun t:ℝ=>1+t^5) (5*x^4) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 5 x).const_add (1:ℝ)
  have hM : HasDerivAt (fun t:ℝ=>1-t) (-1) x := by
    simpa using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)
  have hB0 : 2*(1+x^5)≠0:=by positivity
  have hh := (hM.mul hA).div (hB.const_mul 2) hB0
  convert hh using 1
  unfold gX5
  norm_num
  ring

theorem m5_hasDerivAt (x:ℝ) :
    HasDerivAt m5 (z5 x*aX5 x) x := by
  have ha:=a5_hasDerivAt x
  have hh:=ha.mul ((hasDerivAt_const x (1:ℝ)).sub ha)
  convert hh using 1
  unfold z5 aX5
  norm_num
  ring

def LDen5 (x:ℝ) := z5 x+4*m5 x*g5 x
def LNum5 (o x:ℝ) := o-w5 x+o*m5 x*((2/5)+4*g5 x^2)
def L5 (o x:ℝ) := LNum5 o x/LDen5 x

theorem LDen5_eq (x:ℝ) (hx:0<x) : LDen5 x=(1-x^5)/(1+x^5) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  unfold LDen5 g5
  rw [z5_eq,m5_eq]
  field_simp
  ring

theorem LDen5_pos (x:ℝ) (hx:0<x) (hxx:x<1) : 0<LDen5 x := by
  rw [LDen5_eq x hx]
  have hh:x^5<1:=pow_lt_one₀ hx.le hxx (by decide)
  exact div_pos (sub_pos.mpr hh) (by positivity)

def LNumX5 (o x:ℝ) :=
    -wX5 x+o*(z5 x*aX5 x*((2/5)+4*g5 x^2)+m5 x*8*g5 x*gX5 x)

def LDenX5 (x:ℝ) := -10*x^4/(1+x^5)^2

theorem LNum5_hasDerivAt (o x:ℝ) (hx:0<x) :
    HasDerivAt (LNum5 o) (LNumX5 o x) x := by
  have hw:=w5_hasDerivAt x hx
  have hm:=m5_hasDerivAt x
  have hg:=g5_hasDerivAt x hx
  have hh := ((hasDerivAt_const x o).sub hw).add
    ((hm.mul (((hg.pow 2).const_mul 4).const_add (2/5))).const_mul o)
  convert hh using 1
  · unfold LNum5
    funext t
    simp only [Pi.add_apply,Pi.sub_apply,Pi.mul_apply,Pi.pow_apply]
    ring
  · unfold LNumX5 wX5
    norm_num
    ring_nf
    all_goals simp

theorem LDen5_hasDerivAt (x:ℝ) (hx:0<x) :
    HasDerivAt LDen5 (LDenX5 x) x := by
  have hA : HasDerivAt (fun t:ℝ=>1-t^5) (-(5*x^4)) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 5 x).const_sub (1:ℝ)
  have hB : HasDerivAt (fun t:ℝ=>1+t^5) (5*x^4) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub] using (hasDerivAt_pow 5 x).const_add (1:ℝ)
  have hB0 : 1+x^5≠0:=by positivity
  have hh : HasDerivAt (fun t:ℝ=>(1-t^5)/(1+t^5)) (LDenX5 x) x := by
    convert hA.div hB hB0 using 1
    unfold LDenX5
    ring
  apply hh.congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds hx] with y hy
  exact LDen5_eq y hy

theorem L5_hasDerivAt (o x:ℝ) (hx:0<x) (hxx:x<1) :
    HasDerivAt (L5 o) ((LNumX5 o x*LDen5 x-LNum5 o x*LDenX5 x)/(LDen5 x)^2) x :=
  (LNum5_hasDerivAt o x hx).div (LDen5_hasDerivAt x hx) (ne_of_gt (LDen5_pos x hx hxx))

def residual5 (o x:ℝ) := (5/2)/m5 x*(o-w5 x-z5 x*L5 o x)-da5 (L5 o) x

theorem residual5_exact (o x:ℝ) (hx:0<x) (hxx:x<1) :
    residual5 o x =
      ((1811-1000*o)*residlowerPoly x+(1000*o-1810)*residupperPoly x)/
        (10*(1+x^4)*(1+x^5)^4*(1-x^5)^2) := by
  have h1:1+x^4≠0:=by positivity
  have h2:1+x^5≠0:=by positivity
  have h3:x≠0:=ne_of_gt hx
  have h4:1-x^5≠0:=by
    have hh:x^5<1:=pow_lt_one₀ hx.le hxx (by decide)
    linarith
  unfold residual5 da5
  rw [(L5_hasDerivAt o x hx hxx).deriv,(a5_hasDerivAt x).deriv]
  unfold L5 LNumX5 LNum5 LDenX5 w5 wX5 aX5 g5 gX5
  rw [LDen5_eq x hx,m5_eq,z5_eq]
  simp [residlowerPoly,residlowerRows,residupperPoly,residupperRows,evalPower,ratHom]
  field_simp
  ring

theorem residual5_positive (o x:ℝ) (hx:0<x) (hxx:x<1)
    (ho:181/100≤o) (hoo:o≤1811/1000) : 0<residual5 o x := by
  rw [residual5_exact o x hx hxx]
  have hl:=residlower_positive x hx.le hxx.le
  have hh:=residupper_positive x hx.le hxx.le
  have ha:0≤1811-1000*o:=by linarith
  have hb:0≤1000*o-1810:=by linarith
  have hsum: (1811-1000*o)+(1000*o-1810)=1:=by ring
  have hnum:0<(1811-1000*o)*residlowerPoly x+(1000*o-1810)*residupperPoly x:=by
    rcases lt_or_eq_of_le ha with h|h
    · positivity
    · have hb':0<1000*o-1810:=by linarith
      positivity
  have h4:0<1-x^5:=sub_pos.mpr (pow_lt_one₀ hx.le hxx (by decide))
  positivity

end DiracBernstein

#print axioms DiracBernstein.aX5
#print axioms DiracBernstein.wX5
#print axioms DiracBernstein.gX5
#print axioms DiracBernstein.g5_hasDerivAt
#print axioms DiracBernstein.m5_hasDerivAt
#print axioms DiracBernstein.LDen5
#print axioms DiracBernstein.LNum5
#print axioms DiracBernstein.L5
#print axioms DiracBernstein.LDen5_eq
#print axioms DiracBernstein.LDen5_pos
#print axioms DiracBernstein.LNumX5
#print axioms DiracBernstein.LDenX5
#print axioms DiracBernstein.LNum5_hasDerivAt
#print axioms DiracBernstein.LDen5_hasDerivAt
#print axioms DiracBernstein.L5_hasDerivAt
#print axioms DiracBernstein.residual5
#print axioms DiracBernstein.residual5_exact
#print axioms DiracBernstein.residual5_positive
