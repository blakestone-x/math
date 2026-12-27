import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Finset Matrix
namespace FiveStateActivity
noncomputable section

structure Interval where
  lo : ℚ
  hi : ℚ
deriving DecidableEq

def contains (I : Interval) (x : ℝ) : Prop := (I.lo:ℝ)≤x ∧ x≤(I.hi:ℝ)
def singleton (x : ℚ) : Interval := ⟨x,x⟩
def iadd (I J : Interval) : Interval := ⟨I.lo+J.lo,I.hi+J.hi⟩
def ineg (I : Interval) : Interval := ⟨-I.hi,-I.lo⟩
def isub (I J : Interval) : Interval := iadd I (ineg J)
def imul (I J : Interval) : Interval :=
  ⟨min (min (I.lo*J.lo) (I.lo*J.hi)) (min (I.hi*J.lo) (I.hi*J.hi)),
   max (max (I.lo*J.lo) (I.lo*J.hi)) (max (I.hi*J.lo) (I.hi*J.hi))⟩

def iscale (q : ℚ) (I : Interval) := imul (singleton q) I

theorem contains_singleton (q : ℚ) : contains (singleton q) q := by simp [contains,singleton]

theorem add_sound {I J : Interval} {x y : ℝ} (hx : contains I x) (hy : contains J y) :
    contains (iadd I J) (x+y) := by
  unfold contains iadd at *
  push_cast
  exact ⟨by linarith [hx.1,hy.1],by linarith [hx.2,hy.2]⟩

theorem neg_sound {I : Interval} {x : ℝ} (hx : contains I x) :
    contains (ineg I) (-x) := by
  unfold contains ineg at *
  push_cast
  exact ⟨by linarith [hx.2],by linarith [hx.1]⟩

theorem sub_sound {I J : Interval} {x y : ℝ} (hx : contains I x) (hy : contains J y) :
    contains (isub I J) (x-y) := add_sound hx (neg_sound hy)

theorem mul_sound {I J : Interval} {x y : ℝ} (hx : contains I x) (hy : contains J y) :
    contains (imul I J) (x*y) := by
  unfold contains imul at *
  push_cast
  have hx0 := hx.1; have hx1 := hx.2; have hy0 := hy.1; have hy1 := hy.2
  have hxy0 : min ((I.lo:ℝ)*y) ((I.hi:ℝ)*y)≤x*y := by
    by_cases h : 0≤y
    · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_right hx0 h)
    · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_right hx1 (le_of_not_ge h))
  have hxy1 : x*y≤max ((I.lo:ℝ)*y) ((I.hi:ℝ)*y) := by
    by_cases h : 0≤y
    · exact (mul_le_mul_of_nonneg_right hx1 h).trans (le_max_right _ _)
    · exact (mul_le_mul_of_nonpos_right hx0 (le_of_not_ge h)).trans (le_max_left _ _)
  have hlow (z : ℝ) : min (z*(J.lo:ℝ)) (z*(J.hi:ℝ))≤z*y := by
    by_cases h : 0≤z
    · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left hy0 h)
    · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left hy1 (le_of_not_ge h))
  have hhigh (z : ℝ) : z*y≤max (z*(J.lo:ℝ)) (z*(J.hi:ℝ)) := by
    by_cases h : 0≤z
    · exact (mul_le_mul_of_nonneg_left hy1 h).trans (le_max_right _ _)
    · exact (mul_le_mul_of_nonpos_left hy0 (le_of_not_ge h)).trans (le_max_left _ _)
  exact ⟨(min_le_min (hlow _) (hlow _)).trans hxy0,hxy1.trans (max_le_max (hhigh _) (hhigh _))⟩

theorem scale_sound (q : ℚ) {I : Interval} {x : ℝ} (hx : contains I x) :
    contains (iscale q I) ((q:ℝ)*x) := mul_sound (contains_singleton q) hx

structure Box where
  re : Interval
  im : Interval
deriving DecidableEq

def bcontains (B : Box) (z : ℂ) : Prop := contains B.re z.re ∧ contains B.im z.im
def bconst (a : ℚ) : Box := ⟨singleton a,singleton 0⟩
def badd (B C : Box) : Box := ⟨iadd B.re C.re,iadd B.im C.im⟩
def bsub (B C : Box) : Box := ⟨isub B.re C.re,isub B.im C.im⟩
def bmul (B C : Box) : Box :=
  ⟨isub (imul B.re C.re) (imul B.im C.im),iadd (imul B.re C.im) (imul B.im C.re)⟩
def bscale (q : ℚ) (B : Box) : Box := ⟨iscale q B.re,iscale q B.im⟩
def bnormSq (B : Box) : Interval := iadd (imul B.re B.re) (imul B.im B.im)
def bconj (B : Box) : Box := ⟨B.re,ineg B.im⟩

theorem bconst_sound (q : ℚ) : bcontains (bconst q) q := by simp [bcontains,bconst,contains,singleton]

theorem badd_sound {B C : Box} {z w : ℂ} (hz : bcontains B z) (hw : bcontains C w) :
    bcontains (badd B C) (z+w) := by
  unfold bcontains badd at *
  exact ⟨add_sound hz.1 hw.1,add_sound hz.2 hw.2⟩

theorem bsub_sound {B C : Box} {z w : ℂ} (hz : bcontains B z) (hw : bcontains C w) :
    bcontains (bsub B C) (z-w) := by
  unfold bcontains bsub at *
  exact ⟨sub_sound hz.1 hw.1,sub_sound hz.2 hw.2⟩

theorem bmul_sound {B C : Box} {z w : ℂ} (hz : bcontains B z) (hw : bcontains C w) :
    bcontains (bmul B C) (z*w) := by
  unfold bcontains bmul at *
  rw [Complex.mul_re,Complex.mul_im]
  exact ⟨sub_sound (mul_sound hz.1 hw.1) (mul_sound hz.2 hw.2),
    add_sound (mul_sound hz.1 hw.2) (mul_sound hz.2 hw.1)⟩

theorem bscale_sound (q : ℚ) {B : Box} {z : ℂ} (hz : bcontains B z) :
    bcontains (bscale q B) ((q:ℂ)*z) := by
  unfold bcontains bscale at *
  simpa [Complex.mul_re,Complex.mul_im] using And.intro (scale_sound q hz.1) (scale_sound q hz.2)

theorem bnormSq_sound {B : Box} {z : ℂ} (hz : bcontains B z) :
    contains (bnormSq B) (Complex.normSq z) := by
  unfold bnormSq
  rw [Complex.normSq_apply]
  exact add_sound (mul_sound hz.1 hz.1) (mul_sound hz.2 hz.2)

theorem bconj_sound {B : Box} {z : ℂ} (hz : bcontains B z) :
    bcontains (bconj B) (starRingEnd ℂ z) := by
  exact ⟨hz.1,neg_sound hz.2⟩

inductive Expr where
  | arg
  | rat (q : ℚ)
  | plus (a b : Expr)
  | minus (a b : Expr)
  | times (a b : Expr)
  | scale (q : ℚ) (a : Expr)
  | conj (a : Expr)

def eval (z : ℂ) : Expr → ℂ
  | .arg => z
  | .rat q => q
  | .plus a b => eval z a+eval z b
  | .minus a b => eval z a-eval z b
  | .times a b => eval z a*eval z b
  | .scale q a => (q:ℂ)*eval z a
  | .conj a => starRingEnd ℂ (eval z a)

def enclose (B : Box) : Expr → Box
  | .arg => B
  | .rat q => bconst q
  | .plus a b => badd (enclose B a) (enclose B b)
  | .minus a b => bsub (enclose B a) (enclose B b)
  | .times a b => bmul (enclose B a) (enclose B b)
  | .scale q a => bscale q (enclose B a)
  | .conj a => bconj (enclose B a)

theorem expression_sound (B : Box) (z : ℂ) (hz : bcontains B z) (e : Expr) :
    bcontains (enclose B e) (eval z e) := by
  induction e with
  | arg => exact hz
  | rat q => exact bconst_sound q
  | plus a b ha hb => exact badd_sound ha hb
  | minus a b ha hb => exact bsub_sound ha hb
  | times a b ha hb => exact bmul_sound ha hb
  | scale q a ha => exact bscale_sound q ha
  | conj a ha => exact bconj_sound ha

def f0 : Expr := .rat 1
def f1 : Expr := .times f0 (.plus (.rat 1) (.scale (1/5) .arg))
def f2 : Expr := .times f1 (.plus (.rat 1) .arg)
def f3 : Expr := .times f2 (.plus (.rat 1) (.scale (1/5) .arg))
def f4 : Expr := .times f3 (.plus (.rat 1) .arg)

def sum5 (a b c d e : Expr) : Expr := .plus (.plus (.plus (.plus a b) c) d) e

def u0 := Expr.scale (1/5) f0
def u1 := f1
def u2 := Expr.scale (1/5) f2
def u3 := f3
def u4 := Expr.scale (1/10) f4

def d0 : Expr := .rat 0
def d1 := Expr.minus d0 (.scale 2 u0)
def d2 := Expr.minus d1 (.scale 2 u1)
def d3 := Expr.minus d2 (.scale 2 u2)
def d4 := Expr.minus d3 (.scale 2 u3)
def dMean := Expr.scale (1/5) (sum5 d0 d1 d2 d3 d4)

def g0 : Expr := .rat 0
def g1 := Expr.plus g0 (.minus d1 dMean)
def g2 := Expr.plus g1 (.minus d2 dMean)
def g3 := Expr.plus g2 (.minus d3 dMean)
def g4 := Expr.plus g3 (.minus d4 dMean)

def entropyN := sum5 (.times (.conj f0) u0) (.times (.conj f1) u1)
  (.times (.conj f2) u2) (.times (.conj f3) u3) (.times (.conj f4) u4)
def entropyS := sum5 (.times f0 u0) (.times f1 u1) (.times f2 u2) (.times f3 u3) (.times f4 u4)
def dvN := sum5 (.times (.conj u0) g0) (.times (.conj u1) g1)
  (.times (.conj u2) g2) (.times (.conj u3) g3) (.times (.conj u4) g4)
def dvS := sum5 (.times u0 g0) (.times u1 g1) (.times u2 g2) (.times u3 g3) (.times u4 g4)

def rootBox : Box := ⟨⟨-2799856/1000000,-2799854/1000000⟩,⟨1362157/1000000,1362159/1000000⟩⟩

def entropyNBound := (enclose rootBox entropyN).re
def entropySBound := bnormSq (enclose rootBox entropyS)
def dvNBound := (enclose rootBox dvN).re
def dvSBound := bnormSq (enclose rootBox dvS)

set_option maxHeartbeats 0 in
theorem exact_entropyN_bounds : 12925147/10000000 < entropyNBound.lo ∧
    entropyNBound.hi < 12925236/10000000 := by decide +kernel
set_option maxHeartbeats 0 in
theorem exact_entropyS_bounds : 11339462/10000000 < entropySBound.lo ∧
    entropySBound.hi < 11339709/10000000 := by decide +kernel
set_option maxHeartbeats 0 in
theorem exact_dvN_bounds : 9540478/10000000 < dvNBound.lo ∧
    dvNBound.hi < 9540649/10000000 := by decide +kernel
set_option maxHeartbeats 0 in
theorem exact_dvS_bounds : 7510988/10000000 < dvSBound.lo ∧
    dvSBound.hi < 7511405/10000000 := by decide +kernel

theorem entropy_inequality (z : ℂ) (hz : bcontains rootBox z) :
    0<(eval z entropyN).re ∧
      (82/100:ℝ)^2*(eval z entropyN).re^2 < Complex.normSq (eval z entropyS) := by
  have hn := (expression_sound rootBox z hz entropyN).1
  have hs := bnormSq_sound (expression_sound rootBox z hz entropyS)
  have hnl : (12925147/10000000:ℝ)<entropyNBound.lo := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_entropyN_bounds.1
  have hnh : (entropyNBound.hi:ℝ)<12925236/10000000 := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_entropyN_bounds.2
  have hsl : (11339462/10000000:ℝ)<entropySBound.lo := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_entropyS_bounds.1
  change contains entropyNBound (eval z entropyN).re at hn
  change contains entropySBound (Complex.normSq (eval z entropyS)) at hs
  have hp : 0<(eval z entropyN).re := by linarith [hn.1]
  have hup : (eval z entropyN).re<12925236/10000000 := hn.2.trans_lt hnh
  have hsq := (sq_lt_sq₀ hp.le (by norm_num)).mpr hup
  exact ⟨hp,by nlinarith [hsq,hs.1,hsl]⟩

theorem dv_inequality (z : ℂ) (hz : bcontains rootBox z) :
    0<(eval z dvN).re ∧
      (181/200:ℝ)^2*(eval z dvN).re^2 < Complex.normSq (eval z dvS) := by
  have hn := (expression_sound rootBox z hz dvN).1
  have hs := bnormSq_sound (expression_sound rootBox z hz dvS)
  have hnl : (9540478/10000000:ℝ)<dvNBound.lo := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_dvN_bounds.1
  have hnh : (dvNBound.hi:ℝ)<9540649/10000000 := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_dvN_bounds.2
  have hsl : (7510988/10000000:ℝ)<dvSBound.lo := by simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_dvS_bounds.1
  change contains dvNBound (eval z dvN).re at hn
  change contains dvSBound (Complex.normSq (eval z dvS)) at hs
  have hp : 0<(eval z dvN).re := by linarith [hn.1]
  have hup : (eval z dvN).re<9540649/10000000 := hn.2.trans_lt hnh
  have hsq := (sq_lt_sq₀ hp.le (by norm_num)).mpr hup
  exact ⟨hp,by nlinarith [hsq,hs.1,hsl]⟩

abbrev State := Fin 5

def r : State→ℚ := ![5,1,5,1,10]
def pi : State→ℚ := ![2/25,10/25,2/25,10/25,1/25]
def eta : ℚ := 1/1000

def L0 : Matrix State State ℚ := fun j k => (if k=j-1 then r j else 0)-(if k=j then r j else 0)
def A0 : Matrix State State ℚ := fun j k => (if k=j+1 then r j else 0)-(if k=j then r j else 0)
def refresh : Matrix State State ℚ := fun j k => eta*(pi k-(if k=j then 1 else 0))
def L : Matrix State State ℚ := L0+refresh
def A : Matrix State State ℚ := A0+refresh
def B0 : Matrix State State ℚ := (-1/2:ℚ) • (L0+A0)

theorem pi_positive : ∀ j : State, 0<pi j := by decide +kernel
theorem pi_total : (∑ j : State, pi j)=1 := by decide +kernel
theorem stationary_flow : ∀ j : State, pi j*r j=2/5 := by decide +kernel
theorem offdiag_rates : ∀ j k : State, j≠k → 1/25000≤L j k := by decide +kernel
theorem generator_rows : ∀ j : State, (∑ k, L j k)=0 := by decide +kernel
theorem actual_stationary : ∀ k : State, (∑ j, pi j*L j k)=0 := by decide +kernel
theorem actual_adjoint : ∀ j k : State, pi j*A j k=pi k*L k j := by decide +kernel
theorem A0_stationary : ∀ k : State, (∑ j, pi j*A0 j k)=0 := by decide +kernel

def A0C : Matrix State State ℂ := A0.map Rat.cast
def AC : Matrix State State ℂ := A.map Rat.cast
def B0C : Matrix State State ℂ := B0.map Rat.cast

theorem A0_action (f : State→ℂ) (j : State) :
    A0C.mulVec f j = (r j:ℂ)*(f (j+1)-f j) := by
  fin_cases j <;> simp [A0C,A0,r,Matrix.mulVec,dotProduct,Fin.sum_univ_succ] <;> ring

theorem B0_action (f : State→ℂ) (j : State) :
    B0C.mulVec f j = (r j:ℂ)/2*(2*f j-f (j-1)-f (j+1)) := by
  fin_cases j <;> simp [B0C,B0,A0,L0,r,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,show (-1:State)=4 by decide] <;> ring

theorem A_action (f : State→ℂ) (j : State) :
    AC.mulVec f j = (r j:ℂ)*(f (j+1)-f j)+
      (eta:ℂ)*((∑ k : State, (pi k:ℂ)*f k)-f j) := by
  fin_cases j <;> simp [AC,A,A0,refresh,r,pi,eta,Matrix.mulVec,dotProduct,Fin.sum_univ_succ] <;> ring

def P (z : ℂ) := z^4+22*z^3+166*z^2+520*z+625

theorem actual_quartic_factor (z : ℂ) :
    (z+5)^2*(z+1)^2*(z+10)-250=z*P z := by unfold P; ring

def fVec (z : ℂ) : State→ℂ := ![eval z f0,eval z f1,eval z f2,eval z f3,eval z f4]
def gVec (z : ℂ) : State→ℂ := ![eval z g0,eval z g1,eval z g2,eval z g3,eval z g4]

theorem fVec_nonzero (z : ℂ) : fVec z≠0 := by
  intro h
  have hh := congrFun h 0
  norm_num [fVec,f0,eval] at hh

theorem fVec_cycle (z : ℂ) (hz : P z=0) :
    ∀ j : State, fVec z (j+1)=(1+z/(r j:ℂ))*fVec z j := by
  intro j
  fin_cases j <;> simp [fVec,f0,f1,f2,f3,f4,r,eval] <;> ring_nf
  have hp := actual_quartic_factor z
  rw [hz,mul_zero] at hp
  linear_combination -hp/250

theorem actual_eigenvector (z : ℂ) (hz : P z=0) :
    A0C.mulVec (fVec z)=fun j=>z*fVec z j := by
  funext j
  rw [A0_action,fVec_cycle z hz j]
  have hr : (r j:ℂ)≠0 := by fin_cases j <;> norm_num [r]
  field_simp
  ring

theorem centered_eigenvector (z : ℂ) (hz : P z=0) (hn : z≠0) :
    ∑ j : State, (pi j:ℂ)*fVec z j=0 := by
  have he := actual_eigenvector z hz
  have hs : ∑ j : State, (pi j:ℂ)*A0C.mulVec (fVec z) j=0 := by
    simp [A0_action,pi,r,Fin.sum_univ_succ]
    ring
  rw [he] at hs
  have hh : (∑ j : State, (pi j:ℂ)*(z*fVec z j))=z*(∑ j : State, (pi j:ℂ)*fVec z j) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro j hj
    ring
  rw [hh] at hs
  exact (mul_eq_zero.mp hs).resolve_left hn

theorem refreshed_eigenvector (z : ℂ) (hz : P z=0) (hn : z≠0) :
    AC.mulVec (fVec z)=fun j=>(z-(eta:ℂ))*fVec z j := by
  funext j
  rw [A_action,centered_eigenvector z hz hn,fVec_cycle z hz j]
  have hr : (r j:ℂ)≠0 := by fin_cases j <;> norm_num [r]
  field_simp
  ring

theorem constructive_inverse (z : ℂ) (hz : P z=0) (hn : z≠0) :
    B0C.mulVec (gVec z)=fVec z := by
  have hcenter := centered_eigenvector z hz hn
  simp [pi,fVec,f0,f1,f2,f3,f4,eval,Fin.sum_univ_succ] at hcenter
  ring_nf at hcenter
  funext j
  rw [B0_action]
  fin_cases j <;>
    simp [gVec,g0,g1,g2,g3,g4,dMean,sum5,d0,d1,d2,d3,d4,u0,u1,u2,u3,fVec,f0,f1,f2,f3,f4,r,eval,
      show (-1:State)=4 by decide] <;> ring_nf
  all_goals first | linear_combination 25/2*hcenter | linear_combination -25*hcenter

theorem entropyN_actual (z : ℂ) :
    (eval z entropyN).re=∑ j : State, Complex.normSq (fVec z j)/(r j:ℝ) := by
  simp [entropyN,sum5,fVec,u0,u1,u2,u3,u4,r,eval,Complex.normSq_apply,Complex.mul_re,
    Complex.mul_im,Fin.sum_univ_succ]
  ring

theorem entropyS_actual (z : ℂ) :
    eval z entropyS=∑ j : State, (fVec z j)^2/(r j:ℂ) := by
  simp [entropyS,sum5,fVec,u0,u1,u2,u3,u4,r,eval,Fin.sum_univ_succ]
  ring

theorem dvN_actual (z : ℂ) :
    (eval z dvN).re=(∑ j : State, starRingEnd ℂ (fVec z j)*gVec z j/(r j:ℂ)).re := by
  simp [dvN,sum5,fVec,gVec,u0,u1,u2,u3,u4,r,eval,Fin.sum_univ_succ]
  ring_nf

theorem dvS_actual (z : ℂ) :
    eval z dvS=∑ j : State, fVec z j*gVec z j/(r j:ℂ) := by
  simp [dvS,sum5,fVec,gVec,u0,u1,u2,u3,u4,r,eval,Fin.sum_univ_succ]
  ring

theorem actual_entropy_anisotropy (z : ℂ) (hz : bcontains rootBox z) :
    0<(∑ j : State, Complex.normSq (fVec z j)/(r j:ℝ)) ∧
    (82/100:ℝ)^2*(∑ j : State, Complex.normSq (fVec z j)/(r j:ℝ))^2 <
      Complex.normSq (∑ j : State, (fVec z j)^2/(r j:ℂ)) := by
  rw [← entropyN_actual,← entropyS_actual]
  exact entropy_inequality z hz

theorem actual_dv_anisotropy (z : ℂ) (hz : bcontains rootBox z) :
    0<(∑ j : State, starRingEnd ℂ (fVec z j)*gVec z j/(r j:ℂ)).re ∧
      (181/200:ℝ)^2*(∑ j : State, starRingEnd ℂ (fVec z j)*gVec z j/(r j:ℂ)).re^2 <
        Complex.normSq (∑ j : State, fVec z j*gVec z j/(r j:ℂ)) := by
  rw [← dvN_actual,← dvS_actual]
  exact dv_inequality z hz

def horner : List ℚ→Expr
  | []=>.rat 0
  | c::cs=>.plus (.rat c) (.times .arg (horner cs))

def Pe := horner [625,520,166,22,1]
def P1e := horner [520,332,66,4]
def P2e := horner [166,66,6]
def P3e := horner [22,4]

def center : ℂ := ⟨-2799855/1000000,1362158/1000000⟩
def centerBox : Box := ⟨singleton (-2799855/1000000),singleton (1362158/1000000)⟩

theorem center_contains : bcontains centerBox center := by
  norm_num [bcontains,centerBox,center,contains,singleton]

theorem P_eval (z : ℂ) : eval z Pe=P z := by simp [eval,Pe,horner,P]; ring
theorem P1_eval (z : ℂ) : eval z P1e=4*z^3+66*z^2+332*z+520 := by simp [eval,P1e,horner]; ring
theorem P2_eval (z : ℂ) : eval z P2e=6*z^2+66*z+166 := by simp [eval,P2e,horner]; ring
theorem P3_eval (z : ℂ) : eval z P3e=4*z+22 := by simp [eval,P3e,horner]; ring

theorem raw_center_bounds :
    (bnormSq (enclose centerBox Pe)).hi < 9/10^10 ∧
    77^2 < (bnormSq (enclose centerBox P1e)).lo ∧
    (bnormSq (enclose centerBox P2e)).hi < 48^2 ∧
    (bnormSq (enclose centerBox P3e)).hi < 13^2 := by decide +kernel

theorem actual_center_bounds :
    Complex.normSq (P center)<9/10^10 ∧
    77^2 < Complex.normSq (4*center^3+66*center^2+332*center+520) ∧
    Complex.normSq (6*center^2+66*center+166)<48^2 ∧
    Complex.normSq (4*center+22)<13^2 := by
  obtain ⟨h₀,h₁,h₂,h₃⟩ := raw_center_bounds
  have hp₀ := bnormSq_sound (expression_sound centerBox center center_contains Pe)
  have hp₁ := bnormSq_sound (expression_sound centerBox center center_contains P1e)
  have hp₂ := bnormSq_sound (expression_sound centerBox center center_contains P2e)
  have hp₃ := bnormSq_sound (expression_sound centerBox center center_contains P3e)
  rw [P_eval] at hp₀
  rw [P1_eval] at hp₁
  rw [P2_eval] at hp₂
  rw [P3_eval] at hp₃
  refine ⟨hp₀.2.trans_lt ?_,lt_of_lt_of_le ?_ hp₁.1,hp₂.2.trans_lt ?_,hp₃.2.trans_lt ?_⟩ <;>
    first | simpa using (Rat.cast_lt (K:=ℝ)).mpr h₀ | simpa using (Rat.cast_lt (K:=ℝ)).mpr h₁ |
      simpa using (Rat.cast_lt (K:=ℝ)).mpr h₂ | simpa using (Rat.cast_lt (K:=ℝ)).mpr h₃

theorem exact_rouche_margin :
    (3/10^5:ℚ)+48*(1/10^6)^2+13*(1/10^6)^3+(1/10^6)^4 <77*(1/10^6) := by norm_num

def PR (x : ℝ) := x^4+22*x^3+166*x^2+520*x+625

theorem real_root_brackets :
    PR (-6535/1000)<0 ∧ 0<PR (-6534/1000) ∧ 0<PR (-9866/1000) ∧ PR (-9865/1000)<0 := by
  norm_num [PR]

theorem actual_shifted_threshold (z : ℂ) (hz : bcontains rootBox z) :
    19*(-z.re+1/1000)^2<81*z.im^2 := by
  have hr := hz.1
  have hi := hz.2
  norm_num [contains,rootBox] at hr hi
  have hlo : 0≤ -z.re+1/1000 := by linarith [hr.2]
  have hhi : -z.re+1/1000≤2800856/1000000 := by linarith [hr.1]
  have him : 0≤(1362157/1000000:ℝ) := by norm_num
  have hu := (sq_le_sq₀ hlo (show 0≤(2800856/1000000:ℝ) by norm_num)).mpr hhi
  have him' : 0≤z.im := by linarith [hi.1]
  have hl := (sq_le_sq₀ him him').mpr hi.1
  nlinarith only [hu,hl]

def B : Matrix State State ℚ := B0-refresh

def K : Matrix State State ℚ := (1/195657647272001:ℚ) •
  !![44964235240920,15106093699600,-7610531760080,-59921408800400,7461611619960;
      3021218739920,118319862200600,-2603781260080,-113057658800400,-5679640880040;
      -7610531760080,-13018906300400,33702985240920,-9893906300400,-3179640880040;
      -11984281760080,-113057658800400,-1978781260080,124571112200600,2449609619960;
      14923223239920,-56796408800400,-6359281760080,24496096199600,23736371120960]

def centeredProject : Matrix State State ℚ := fun j k=> (if j=k then 1 else 0)-pi k

set_option maxHeartbeats 0 in
theorem right_inverse_centered : ∀ j k : State, (B*K) j k=centeredProject j k := by decide +kernel
set_option maxHeartbeats 0 in
theorem left_inverse_centered : ∀ j k : State, (K*B) j k=centeredProject j k := by decide +kernel
theorem inverse_centered : ∀ k : State, (∑ j, pi j*K j k)=0 := by decide +kernel

def gEtaE (j : State) : Expr :=
  sum5 (.scale (K j 0) f0) (.scale (K j 1) f1) (.scale (K j 2) f2) (.scale (K j 3) f3) (.scale (K j 4) f4)
def gEta (z : ℂ) (j : State) := eval z (gEtaE j)

def dvEtaN := sum5 (.times (.conj u0) (gEtaE 0)) (.times (.conj u1) (gEtaE 1))
  (.times (.conj u2) (gEtaE 2)) (.times (.conj u3) (gEtaE 3)) (.times (.conj u4) (gEtaE 4))
def dvEtaS := sum5 (.times u0 (gEtaE 0)) (.times u1 (gEtaE 1))
  (.times u2 (gEtaE 2)) (.times u3 (gEtaE 3)) (.times u4 (gEtaE 4))

def dvEtaNBound := (enclose rootBox dvEtaN).re
def dvEtaSBound := bnormSq (enclose rootBox dvEtaS)

set_option maxHeartbeats 0 in
theorem exact_dvEta_bounds : 0<dvEtaNBound.lo ∧ 0<dvEtaNBound.hi ∧
    (9/10:ℚ)^2*dvEtaNBound.hi^2<dvEtaSBound.lo := by decide +kernel

theorem dv_eta_anisotropy (z : ℂ) (hz : bcontains rootBox z) :
    0<(eval z dvEtaN).re ∧
      (9/10:ℝ)^2*(eval z dvEtaN).re^2 < Complex.normSq (eval z dvEtaS) := by
  have hn := (expression_sound rootBox z hz dvEtaN).1
  have hs := bnormSq_sound (expression_sound rootBox z hz dvEtaS)
  have hnl : (0:ℝ)<dvEtaNBound.lo := by exact_mod_cast exact_dvEta_bounds.1
  have hnh : (0:ℝ)<dvEtaNBound.hi := by exact_mod_cast exact_dvEta_bounds.2.1
  have hcomp : (9/10:ℝ)^2*(dvEtaNBound.hi:ℝ)^2<dvEtaSBound.lo := by
    simpa using (Rat.cast_lt (K:=ℝ)).mpr exact_dvEta_bounds.2.2
  change contains dvEtaNBound (eval z dvEtaN).re at hn
  change contains dvEtaSBound (Complex.normSq (eval z dvEtaS)) at hs
  have hp := hnl.trans_le hn.1
  have hsq := (sq_le_sq₀ hp.le hnh.le).mpr hn.2
  exact ⟨hp,by nlinarith [hsq,hs.1,hcomp]⟩

def BC : Matrix State State ℂ := B.map Rat.cast
def KC : Matrix State State ℂ := K.map Rat.cast
def centeredProjectC : Matrix State State ℂ := centeredProject.map Rat.cast

theorem centered_inverse_matrix : BC*KC=centeredProjectC := by
  change B.map (Rat.castHom ℂ)*K.map (Rat.castHom ℂ)=centeredProject.map (Rat.castHom ℂ)
  rw [← Matrix.map_mul]
  congr 1
  ext j k
  exact right_inverse_centered j k

theorem gEta_matrix (z : ℂ) : gEta z=KC.mulVec (fVec z) := by
  funext j
  simp [gEta,gEtaE,sum5,eval,KC,Matrix.mulVec,dotProduct,fVec,Fin.sum_univ_succ]
  ring

theorem centered_projection_acts (f : State→ℂ) (h : ∑ k : State, (pi k:ℂ)*f k=0) :
    centeredProjectC.mulVec f=f := by
  funext j
  have hjk (k : State) : centeredProjectC j k=(if j=k then (1:ℂ) else 0)-(pi k:ℂ) := by
    unfold centeredProjectC centeredProject
    simp only [Matrix.map_apply]
    split_ifs <;> norm_num
  unfold Matrix.mulVec dotProduct
  simp_rw [hjk,sub_mul,ite_mul,zero_mul,one_mul,sum_sub_distrib]
  simp [h]

theorem actual_refreshed_inverse (z : ℂ) (hz : P z=0) (hn : z≠0) :
    BC.mulVec (gEta z)=fVec z := by
  rw [gEta_matrix,mulVec_mulVec,centered_inverse_matrix]
  exact centered_projection_acts _ (centered_eigenvector z hz hn)

theorem centered_refreshed_inverse (z : ℂ) : ∑ j : State, (pi j:ℂ)*gEta z j=0 := by
  rw [gEta_matrix]
  unfold Matrix.mulVec dotProduct KC
  simp only [Matrix.map_apply]
  simp_rw [mul_sum,← mul_assoc]
  rw [sum_comm]
  simp_rw [← sum_mul]
  have h (k : State) : (∑ j, (pi j:ℂ)*(K j k:ℂ))=0 := by
    exact_mod_cast inverse_centered k
  simp [h]

theorem dvEtaN_actual (z : ℂ) :
    (eval z dvEtaN).re=(∑ j : State, starRingEnd ℂ (fVec z j)*gEta z j/(r j:ℂ)).re := by
  simp [dvEtaN,sum5,fVec,gEta,u0,u1,u2,u3,u4,r,eval,Fin.sum_univ_succ]
  ring_nf

theorem dvEtaS_actual (z : ℂ) :
    eval z dvEtaS=∑ j : State, fVec z j*gEta z j/(r j:ℂ) := by
  simp [dvEtaS,sum5,fVec,gEta,u0,u1,u2,u3,u4,r,eval,Fin.sum_univ_succ]
  ring

theorem actual_refreshed_anisotropy (z : ℂ) (hz : bcontains rootBox z) :
    0<(∑ j : State, starRingEnd ℂ (fVec z j)*gEta z j/(r j:ℂ)).re ∧
      (9/10:ℝ)^2*(∑ j : State, starRingEnd ℂ (fVec z j)*gEta z j/(r j:ℂ)).re^2 <
        Complex.normSq (∑ j : State, fVec z j*gEta z j/(r j:ℂ)) := by
  rw [← dvEtaN_actual,← dvEtaS_actual]
  exact dv_eta_anisotropy z hz

theorem eigenfunction_recurrence (z : ℂ) (f : State→ℂ)
    (he : A0C.mulVec f=fun j=>z*f j) (j : State) :
    f (j+1)=(1+z/(r j:ℂ))*f j := by
  have hh := congrFun he j
  rw [A0_action] at hh
  have hr : (r j:ℂ)≠0 := by fin_cases j <;> norm_num [r]
  field_simp
  linear_combination hh

theorem actual_nonzero_eigen_quartic (z : ℂ) (f : State→ℂ) (hf : f≠0) (hz : z≠0)
    (he : A0C.mulVec f=fun j=>z*f j) : P z=0 := by
  have h₁ := eigenfunction_recurrence z f he 0
  have h₂ := eigenfunction_recurrence z f he 1
  have h₃ := eigenfunction_recurrence z f he 2
  have h₄ := eigenfunction_recurrence z f he 3
  have h₅ := eigenfunction_recurrence z f he 4
  rw [show (0:State)+1=1 by decide,show r 0=5 by decide] at h₁
  rw [show (1:State)+1=2 by decide,show r 1=1 by decide] at h₂
  rw [show (2:State)+1=3 by decide,show r 2=5 by decide] at h₃
  rw [show (3:State)+1=4 by decide,show r 3=1 by decide] at h₄
  rw [show (4:State)+1=0 by decide,show r 4=10 by decide] at h₅
  norm_num at h₁ h₂ h₃ h₄ h₅
  have h0 : f 0≠0 := by
    intro hh
    rw [hh,mul_zero] at h₁
    rw [h₁,mul_zero] at h₂
    rw [h₂,mul_zero] at h₃
    rw [h₃,mul_zero] at h₄
    apply hf
    funext j
    fin_cases j <;> simp [hh,h₁,h₂,h₃,h₄]
  rw [h₄,h₃,h₂,h₁] at h₅
  have hp := actual_quartic_factor z
  have hh : z*P z*f 0=0 := by
    linear_combination -250*h₅-f 0*hp
  exact (mul_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right h0)).resolve_left hz

end
end FiveStateActivity

#print axioms FiveStateActivity.contains_singleton
#print axioms FiveStateActivity.add_sound
#print axioms FiveStateActivity.neg_sound
#print axioms FiveStateActivity.sub_sound
#print axioms FiveStateActivity.mul_sound
#print axioms FiveStateActivity.scale_sound
#print axioms FiveStateActivity.bconst_sound
#print axioms FiveStateActivity.badd_sound
#print axioms FiveStateActivity.bsub_sound
#print axioms FiveStateActivity.bmul_sound
#print axioms FiveStateActivity.bscale_sound
#print axioms FiveStateActivity.bnormSq_sound
#print axioms FiveStateActivity.bconj_sound
#print axioms FiveStateActivity.expression_sound
#print axioms FiveStateActivity.exact_entropyN_bounds
#print axioms FiveStateActivity.exact_entropyS_bounds
#print axioms FiveStateActivity.exact_dvN_bounds
#print axioms FiveStateActivity.exact_dvS_bounds
#print axioms FiveStateActivity.entropy_inequality
#print axioms FiveStateActivity.dv_inequality
#print axioms FiveStateActivity.pi_positive
#print axioms FiveStateActivity.pi_total
#print axioms FiveStateActivity.stationary_flow
#print axioms FiveStateActivity.offdiag_rates
#print axioms FiveStateActivity.generator_rows
#print axioms FiveStateActivity.actual_stationary
#print axioms FiveStateActivity.actual_adjoint
#print axioms FiveStateActivity.A0_stationary
#print axioms FiveStateActivity.A0_action
#print axioms FiveStateActivity.B0_action
#print axioms FiveStateActivity.A_action
#print axioms FiveStateActivity.actual_quartic_factor
#print axioms FiveStateActivity.fVec_nonzero
#print axioms FiveStateActivity.fVec_cycle
#print axioms FiveStateActivity.actual_eigenvector
#print axioms FiveStateActivity.centered_eigenvector
#print axioms FiveStateActivity.refreshed_eigenvector
#print axioms FiveStateActivity.constructive_inverse
#print axioms FiveStateActivity.entropyN_actual
#print axioms FiveStateActivity.entropyS_actual
#print axioms FiveStateActivity.dvN_actual
#print axioms FiveStateActivity.dvS_actual
#print axioms FiveStateActivity.actual_entropy_anisotropy
#print axioms FiveStateActivity.actual_dv_anisotropy
#print axioms FiveStateActivity.center_contains
#print axioms FiveStateActivity.P_eval
#print axioms FiveStateActivity.P1_eval
#print axioms FiveStateActivity.P2_eval
#print axioms FiveStateActivity.P3_eval
#print axioms FiveStateActivity.raw_center_bounds
#print axioms FiveStateActivity.actual_center_bounds
#print axioms FiveStateActivity.exact_rouche_margin
#print axioms FiveStateActivity.real_root_brackets
#print axioms FiveStateActivity.actual_shifted_threshold
#print axioms FiveStateActivity.right_inverse_centered
#print axioms FiveStateActivity.left_inverse_centered
#print axioms FiveStateActivity.inverse_centered
#print axioms FiveStateActivity.exact_dvEta_bounds
#print axioms FiveStateActivity.dv_eta_anisotropy
#print axioms FiveStateActivity.centered_inverse_matrix
#print axioms FiveStateActivity.gEta_matrix
#print axioms FiveStateActivity.centered_projection_acts
#print axioms FiveStateActivity.actual_refreshed_inverse
#print axioms FiveStateActivity.centered_refreshed_inverse
#print axioms FiveStateActivity.dvEtaN_actual
#print axioms FiveStateActivity.dvEtaS_actual
#print axioms FiveStateActivity.actual_refreshed_anisotropy
#print axioms FiveStateActivity.eigenfunction_recurrence
#print axioms FiveStateActivity.actual_nonzero_eigen_quartic
