import TreeIntegral
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.QuadraticDiscriminant
open MeasureTheory Filter
noncomputable section
namespace TreeSeven

/-- Inverse hyperbolic cosine, written explicitly to avoid an additional
    analytic import. -/
def acosh (x:ℝ):ℝ := Real.log (x+Real.sqrt (x^2-1))

theorem acosh_nonneg {x:ℝ} (hx:1≤x):0≤acosh x:=by
  unfold acosh
  apply Real.log_nonneg
  linarith [Real.sqrt_nonneg (x^2-1)]

theorem cosh_acosh {x:ℝ} (hx:1≤x):Real.cosh (acosh x)=x:=by
  have hq:0≤x^2-1:=by nlinarith
  have hp:0<x+Real.sqrt (x^2-1):=by linarith [Real.sqrt_nonneg (x^2-1)]
  have hinv:(x+Real.sqrt (x^2-1))⁻¹=x-Real.sqrt (x^2-1):=by
    apply inv_eq_of_mul_eq_one_right
    nlinarith only [Real.sq_sqrt hq]
  unfold acosh
  rw [Real.cosh_eq,Real.exp_neg,Real.exp_log hp,hinv]
  ring

theorem sinh_acosh {x:ℝ} (hx:1≤x):Real.sinh (acosh x)=Real.sqrt (x^2-1):=by
  have hq:0≤x^2-1:=by nlinarith
  have hp:0<x+Real.sqrt (x^2-1):=by linarith [Real.sqrt_nonneg (x^2-1)]
  have hinv:(x+Real.sqrt (x^2-1))⁻¹=x-Real.sqrt (x^2-1):=by
    apply inv_eq_of_mul_eq_one_right
    nlinarith only [Real.sq_sqrt hq]
  unfold acosh
  rw [Real.sinh_eq,Real.exp_neg,Real.exp_log hp,hinv]
  ring

theorem cosh_strict_nonneg {x y:ℝ} (hx:0≤x) (hxy:x<y):Real.cosh x<Real.cosh y:=by
  let a:=Real.exp x
  let b:=Real.exp y
  have ha:1≤a:=by simpa [a] using Real.exp_le_exp_of_le hx
  have hab:a<b:=Real.exp_strictMono hxy
  have ha0:0<a:=by linarith
  have hb0:0<b:=by linarith
  have hp:0<(b-a)*(a*b-1):=mul_pos (sub_pos.mpr hab) (by
    have hb:1<b:=lt_of_le_of_lt ha hab
    nlinarith only [ha,hb,mul_nonneg (show 0≤a-1 by linarith) (show 0≤b-1 by linarith)])
  rw [Real.cosh_eq,Real.cosh_eq,Real.exp_neg,Real.exp_neg]
  change (a+a⁻¹)/2<(b+b⁻¹)/2
  apply (lt_div_iff₀ (by norm_num:0<(2:ℝ))).2
  rw [div_mul_cancel₀ _ (by norm_num: (2:ℝ)≠0)]
  change a+a⁻¹<b+b⁻¹
  field_simp [ha0.ne',hb0.ne']
  nlinarith only [hp]

theorem cosh_inj_nonneg {x y:ℝ} (hx:0≤x) (hy:0≤y) (h:Real.cosh x=Real.cosh y):x=y:=by
  rcases lt_trichotomy x y with hlt|heq|hgt
  · exact False.elim ((ne_of_lt (cosh_strict_nonneg hx hlt)) h)
  · exact heq
  · exact False.elim ((ne_of_lt (cosh_strict_nonneg hy hgt)) h.symm)

theorem acosh_cosh_nonneg {x:ℝ} (hx:0≤x):acosh (Real.cosh x)=x:=by
  have h:1≤Real.cosh x:=by simpa using cosh_mono_nonneg (show 0≤(0:ℝ) by norm_num) hx
  exact cosh_inj_nonneg (acosh_nonneg h) hx (cosh_acosh h)

/-- A vector on the positive unit hyperboloid in Lorentz three-space. -/
structure HPoint where
  t:ℝ
  x:ℝ
  y:ℝ
  future:0<t
  unit:t^2-x^2-y^2=1

def lorentz (a b:HPoint):ℝ := a.t*b.t-a.x*b.x-a.y*b.y

theorem lorentz_symm (a b:HPoint):lorentz a b=lorentz b a:=by unfold lorentz; ring
theorem lorentz_self (a:HPoint):lorentz a a=1:=by unfold lorentz; nlinarith only [a.unit]

theorem tangent_nonpos (a:HPoint) (t x y:ℝ)
    (h:a.t*t-a.x*x-a.y*y=0):t^2-x^2-y^2≤0:=by
  have he:(a.t*t)^2=(a.x*x+a.y*y)^2:=by
    congr 1
    linarith
  have hh:(a.x*x+a.y*y)^2≤(a.x^2+a.y^2)*(x^2+y^2):=by
    nlinarith only [sq_nonneg (a.x*y-a.y*x)]
  have hu:a.t^2=1+a.x^2+a.y^2:=by linarith only [a.unit]
  have hb:a.t^2*(t^2-x^2-y^2)≤-(x^2+y^2):=by
    nlinarith only [he,hh,congrArg (fun z:ℝ=>z*(x^2+y^2)) hu]
  have hp:0<a.t^2:=sq_pos_of_pos a.future
  apply nonpos_of_mul_nonpos_left _ hp
  nlinarith only [hb,sq_nonneg x,sq_nonneg y]

theorem lorentz_positive (a b:HPoint):0<lorentz a b:=by
  have ha:a.t^2=1+a.x^2+a.y^2:=by linarith only [a.unit]
  have hb:b.t^2=1+b.x^2+b.y^2:=by linarith only [b.unit]
  have hxy:(a.x*b.x+a.y*b.y)^2≤(a.x^2+a.y^2)*(b.x^2+b.y^2):=by
    nlinarith only [sq_nonneg (a.x*b.y-a.y*b.x)]
  have hp:(a.t*b.t)^2>(a.x*b.x+a.y*b.y)^2:=by
    rw [mul_pow,ha,hb]
    nlinarith only [hxy,sq_nonneg a.x,sq_nonneg a.y,sq_nonneg b.x,sq_nonneg b.y]
  have hpos:=mul_pos a.future b.future
  unfold lorentz
  nlinarith only [hp,hpos]

theorem lorentz_ge_one (a b:HPoint):1≤lorentz a b:=by
  let A:=lorentz a b
  have ht:b.t*(a.t-A*b.t)-b.x*(a.x-A*b.x)-b.y*(a.y-A*b.y)=0:=by
    unfold A lorentz
    nlinarith only [congrArg (fun z:ℝ=>z*(a.t*b.t-a.x*b.x-a.y*b.y)) b.unit]
  have hh:=tangent_nonpos b _ _ _ ht
  have hsq: (a.t-A*b.t)^2-(a.x-A*b.x)^2-(a.y-A*b.y)^2=1-A^2:=by
    have hA:A=a.t*b.t-a.x*b.x-a.y*b.y:=rfl
    nlinarith only [a.unit,congrArg (fun z:ℝ=>A^2*z) b.unit,congrArg (fun z:ℝ=>2*A*z) hA]
  rw [hsq] at hh
  exact le_of_not_gt (by intro hn; nlinarith only [hh,lorentz_positive a b,hn])

theorem lorentz_triangle_bound (a b c:HPoint) :
    lorentz a c≤lorentz a b*lorentz b c+
      Real.sqrt (lorentz a b^2-1)*Real.sqrt (lorentz b c^2-1) := by
  let A:=lorentz a b
  let B:=lorentz b c
  let D:=lorentz a c
  have hA:A=a.t*b.t-a.x*b.x-a.y*b.y:=rfl
  have hB:B=b.t*c.t-b.x*c.x-b.y*c.y:=rfl
  have hD:D=a.t*c.t-a.x*c.x-a.y*c.y:=rfl
  have hquad (z:ℝ):0≤(B^2-1)*(z*z)-2*(D-A*B)*z+(A^2-1):=by
    let k:=A+z*B
    have hk:k=A+z*B:=rfl
    have he:b.t*(a.t+z*c.t-k*b.t)-b.x*(a.x+z*c.x-k*b.x)-
        b.y*(a.y+z*c.y-k*b.y)=0:=by
      nlinarith only [hA,hk,congrArg (fun t:ℝ=>z*t) hB,congrArg (fun t:ℝ=>k*t) b.unit]
    have hn:=tangent_nonpos b _ _ _ he
    have hnorm:(a.t+z*c.t-k*b.t)^2-(a.x+z*c.x-k*b.x)^2-(a.y+z*c.y-k*b.y)^2=
      1+z^2+k^2+2*z*D-2*k*A-2*z*k*B:=by
      nlinarith only [a.unit,congrArg (fun t:ℝ=>z^2*t) c.unit,congrArg (fun t:ℝ=>k^2*t) b.unit,
        congrArg (fun t:ℝ=>2*z*t) hD,congrArg (fun t:ℝ=>2*k*t) hA,
        congrArg (fun t:ℝ=>2*z*k*t) hB]
    rw [hnorm] at hn
    dsimp [k] at hn
    nlinarith only [hn]
  have hd:discrim (B^2-1) (-2*(D-A*B)) (A^2-1)≤0:=
    discrim_le_zero (fun z=>by simpa only [sub_eq_add_neg,neg_mul] using hquad z)
  unfold discrim at hd
  have hAA:0≤A^2-1:=by nlinarith only [lorentz_ge_one a b]
  have hBB:0≤B^2-1:=by nlinarith only [lorentz_ge_one b c]
  have hsq:(D-A*B)^2≤(A^2-1)*(B^2-1):=by nlinarith only [hd]
  have hp:0≤Real.sqrt (A^2-1)*Real.sqrt (B^2-1):=by positivity
  have hh:(Real.sqrt (A^2-1)*Real.sqrt (B^2-1))^2=(A^2-1)*(B^2-1):=by
    rw [mul_pow,Real.sq_sqrt hAA,Real.sq_sqrt hBB]
  change D≤A*B+Real.sqrt (A^2-1)*Real.sqrt (B^2-1)
  nlinarith only [hsq,hh,hp]

def hypDist (a b:HPoint):ℝ:=acosh (lorentz a b)

theorem hypDist_nonneg (a b:HPoint):0≤hypDist a b:=acosh_nonneg (lorentz_ge_one a b)
theorem hypDist_cosh (a b:HPoint):Real.cosh (hypDist a b)=lorentz a b:=cosh_acosh (lorentz_ge_one a b)
theorem hypDist_sinh (a b:HPoint):Real.sinh (hypDist a b)=Real.sqrt (lorentz a b^2-1):=sinh_acosh (lorentz_ge_one a b)
theorem hypDist_symm (a b:HPoint):hypDist a b=hypDist b a:=by unfold hypDist; rw [lorentz_symm]
theorem hypDist_self (a:HPoint):hypDist a a=0:=by simp [hypDist,lorentz_self,acosh]
theorem hypDist_triangle (a b c:HPoint):hypDist a c≤hypDist a b+hypDist b c:=by
  by_contra hn
  have hh:=cosh_strict_nonneg (add_nonneg (hypDist_nonneg a b) (hypDist_nonneg b c)) (lt_of_not_ge hn)
  rw [Real.cosh_add,hypDist_cosh,hypDist_cosh,hypDist_sinh,hypDist_sinh,hypDist_cosh] at hh
  exact (not_lt_of_ge (lorentz_triangle_bound a b c)) hh

theorem tangent_null_zero (a:HPoint) (t x y:ℝ)
    (h:a.t*t-a.x*x-a.y*y=0) (hz:t^2-x^2-y^2=0) :
    t=0 ∧ x=0 ∧ y=0:=by
  have he:(a.t*t)^2=(a.x*x+a.y*y)^2:=by congr 1; linarith
  have hh:(a.x*x+a.y*y)^2≤(a.x^2+a.y^2)*(x^2+y^2):=by
    nlinarith only [sq_nonneg (a.x*y-a.y*x)]
  have hu:a.t^2=1+a.x^2+a.y^2:=by linarith only [a.unit]
  have hb:a.t^2*(t^2-x^2-y^2)≤-(x^2+y^2):=by
    nlinarith only [he,hh,congrArg (fun z:ℝ=>z*(x^2+y^2)) hu]
  rw [hz] at hb
  refine ⟨?_,?_,?_⟩ <;> nlinarith only [hb,hz,sq_nonneg x,sq_nonneg y]

theorem hypDist_eq_zero {a b:HPoint} (h:hypDist a b=0):a=b:=by
  have hL:=hypDist_cosh a b
  rw [h,Real.cosh_zero] at hL
  have he:a.t*b.t-a.x*b.x-a.y*b.y=1:=hL.symm
  have ht:b.t*(a.t-b.t)-b.x*(a.x-b.x)-b.y*(a.y-b.y)=0:=by nlinarith only [he,b.unit]
  have hz:(a.t-b.t)^2-(a.x-b.x)^2-(a.y-b.y)^2=0:=by nlinarith only [he,a.unit,b.unit]
  obtain ⟨h1,h2,h3⟩:=tangent_null_zero b _ _ _ ht hz
  have h1':a.t=b.t:=by linarith
  have h2':a.x=b.x:=by linarith
  have h3':a.y=b.y:=by linarith
  cases a; cases b; simp_all

instance : MetricSpace HPoint where
  dist:=hypDist
  dist_self:=hypDist_self
  dist_comm:=hypDist_symm
  dist_triangle:=hypDist_triangle
  eq_of_dist_eq_zero:=hypDist_eq_zero
def rt6:ℝ:=Real.sqrt 6
theorem rt6_pos:0<rt6:=Real.sqrt_pos.2 (by norm_num)
theorem rt6_sq:rt6^2=6:=Real.sq_sqrt (by norm_num)

def midpoint2 (a b:HPoint) (h:lorentz a b=2):HPoint :=
  ⟨(a.t+b.t)/rt6,(a.x+b.x)/rt6,(a.y+b.y)/rt6,
    div_pos (add_pos a.future b.future) rt6_pos,by
      have he:a.t*b.t-a.x*b.x-a.y*b.y=2:=h
      rw [div_pow,div_pow,div_pow,rt6_sq]
      nlinarith only [a.unit,b.unit,he]⟩

theorem lorentz_midpoint2 (c a b:HPoint) (h:lorentz a b=2):
    lorentz c (midpoint2 a b h)=(lorentz c a+lorentz c b)/rt6:=by
  unfold lorentz midpoint2
  dsimp
  ring

theorem midpoint2_distances (a b:HPoint) (h:lorentz a b=2):
    hypDist a (midpoint2 a b h)=hypDist a b/2 ∧
    hypDist b (midpoint2 a b h)=hypDist a b/2:=by
  have h1:lorentz a (midpoint2 a b h)=3/rt6:=by
    rw [lorentz_midpoint2,lorentz_self,h]; ring
  have h2:lorentz b (midpoint2 a b h)=3/rt6:=by
    rw [lorentz_midpoint2,lorentz_symm b a,lorentz_self,h]; ring
  have hh:(3/rt6)^2=3/2:=by rw [div_pow,rt6_sq]; norm_num
  have hgen (x:HPoint) (hx:lorentz x (midpoint2 a b h)=3/rt6):
      hypDist x (midpoint2 a b h)=hypDist a b/2:=by
    let u:=hypDist x (midpoint2 a b h)
    have hu:Real.cosh u=3/rt6:=(hypDist_cosh _ _).trans hx
    have hv:Real.cosh (2*u)=2:=by
      rw [Real.cosh_two_mul]
      have hh':=Real.cosh_sq_sub_sinh_sq u
      rw [hu] at hh' ⊢
      linarith only [hh,hh']
    have he:2*u=hypDist a b:=cosh_inj_nonneg (mul_nonneg (by norm_num) (hypDist_nonneg _ _)) (hypDist_nonneg _ _) (hv.trans ((hypDist_cosh a b).trans h).symm)
    linarith
  exact ⟨hgen a h1,hgen b h2⟩

def t0:ℝ:=Real.sqrt (5/3)
def u0:ℝ:=Real.sqrt (2/3)
def v0:ℝ:=Real.sqrt (1/2)
theorem t0_pos:0<t0:=Real.sqrt_pos.2 (by norm_num)
theorem u0_pos:0<u0:=Real.sqrt_pos.2 (by norm_num)
theorem t0_sq:t0^2=5/3:=Real.sq_sqrt (by norm_num)
theorem u0_sq:u0^2=2/3:=Real.sq_sqrt (by norm_num)
theorem v0_sq:v0^2=1/2:=Real.sq_sqrt (by norm_num)

def pointA:HPoint:=⟨t0,u0,0,t0_pos,by nlinarith only [t0_sq,u0_sq]⟩
def pointB:HPoint:=⟨t0,-u0/2,v0,t0_pos,by nlinarith only [t0_sq,u0_sq,v0_sq]⟩
def pointC:HPoint:=⟨t0,-u0/2,-v0,t0_pos,by nlinarith only [t0_sq,u0_sq,v0_sq]⟩
def pointO:HPoint:=⟨1,0,0,by norm_num,by norm_num⟩

theorem lab:lorentz pointA pointB=2:=by
  unfold lorentz pointA pointB
  dsimp
  nlinarith only [t0_sq,u0_sq]
theorem lac:lorentz pointA pointC=2:=by
  unfold lorentz pointA pointC
  dsimp
  nlinarith only [t0_sq,u0_sq]
theorem lbc:lorentz pointB pointC=2:=by
  unfold lorentz pointB pointC
  dsimp
  nlinarith only [t0_sq,u0_sq,v0_sq]

def pointMA:HPoint:=midpoint2 pointB pointC lbc
def pointMB:HPoint:=midpoint2 pointA pointC lac
def pointMC:HPoint:=midpoint2 pointA pointB lab
def sideLen:ℝ:=acosh 2
def medianLen:ℝ:=acosh (4/rt6)
def radiusLen:ℝ:=acosh t0
def restLen:ℝ:=acosh (2*t0/rt6)

theorem side_distances : hypDist pointA pointB=sideLen ∧ hypDist pointA pointC=sideLen ∧
    hypDist pointB pointC=sideLen:=by simp [hypDist,sideLen,lab,lac,lbc]

theorem midpoint_distances :
    hypDist pointB pointMA=sideLen/2 ∧ hypDist pointC pointMA=sideLen/2 ∧
    hypDist pointA pointMB=sideLen/2 ∧ hypDist pointC pointMB=sideLen/2 ∧
    hypDist pointA pointMC=sideLen/2 ∧ hypDist pointB pointMC=sideLen/2:=by
  exact ⟨by simpa [pointMA,hypDist,lbc,sideLen] using (midpoint2_distances pointB pointC lbc).1,
    by simpa [pointMA,hypDist,lbc,sideLen] using (midpoint2_distances pointB pointC lbc).2,
    by simpa [pointMB,hypDist,lac,sideLen] using (midpoint2_distances pointA pointC lac).1,
    by simpa [pointMB,hypDist,lac,sideLen] using (midpoint2_distances pointA pointC lac).2,
    by simpa [pointMC,hypDist,lab,sideLen] using (midpoint2_distances pointA pointB lab).1,
    by simpa [pointMC,hypDist,lab,sideLen] using (midpoint2_distances pointA pointB lab).2⟩

theorem median_distances :
    hypDist pointA pointMA=medianLen ∧ hypDist pointB pointMB=medianLen ∧
    hypDist pointC pointMC=medianLen:=by
  unfold hypDist medianLen pointMA pointMB pointMC
  rw [lorentz_midpoint2,lorentz_midpoint2,lorentz_midpoint2,
    lab,lac,lorentz_symm pointB pointA,lbc,lorentz_symm pointC pointA,lorentz_symm pointC pointB,
    lab,lac,lbc]
  norm_num

theorem radius_distances :
    hypDist pointA pointO=radiusLen ∧ hypDist pointB pointO=radiusLen ∧ hypDist pointC pointO=radiusLen:=by
  simp [hypDist,radiusLen,lorentz,pointA,pointB,pointC,pointO]

theorem rest_distances :
    hypDist pointMA pointO=restLen ∧ hypDist pointMB pointO=restLen ∧ hypDist pointMC pointO=restLen:=by
  simp [hypDist,restLen,lorentz,pointMA,pointMB,pointMC,midpoint2,pointA,pointB,pointC,pointO,two_mul]

theorem length_nonneg : 0≤sideLen ∧ 0≤medianLen ∧ 0≤radiusLen ∧ 0≤restLen := by
  rw [←side_distances.1,←median_distances.1,←radius_distances.1,←rest_distances.1]
  exact ⟨hypDist_nonneg _ _,hypDist_nonneg _ _,hypDist_nonneg _ _,hypDist_nonneg _ _⟩

theorem length_cosh :
    Real.cosh sideLen=2 ∧ Real.cosh medianLen=4/rt6 ∧
    Real.cosh radiusLen=t0 ∧ Real.cosh restLen=2*t0/rt6:=by
  refine ⟨cosh_acosh (by norm_num),cosh_acosh ?_,cosh_acosh ?_,cosh_acosh ?_⟩
  · have hh:=lorentz_ge_one pointA pointMA
    unfold pointMA at hh
    rw [lorentz_midpoint2,lab,lac] at hh
    convert hh using 1; ring
  · have hh:=lorentz_ge_one pointA pointO
    simpa [lorentz,pointA,pointO] using hh
  · have hh:=lorentz_ge_one pointMA pointO
    simpa [lorentz,pointMA,midpoint2,pointB,pointC,pointO,two_mul] using hh

theorem radius_sinh:Real.sinh radiusLen=u0:=by
  have h:1≤t0:=by
    have hh:=lorentz_ge_one pointA pointO
    simpa [lorentz,pointA,pointO] using hh
  unfold radiusLen u0
  rw [sinh_acosh h,t0_sq]
  congr 1
  ring

theorem rest_sinh:Real.sinh restLen=u0/rt6:=by
  have h:1≤2*t0/rt6:=by
    have hh:=lorentz_ge_one pointMA pointO
    simpa [lorentz,pointMA,midpoint2,pointB,pointC,pointO,two_mul] using hh
  unfold restLen
  rw [sinh_acosh h]
  apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (div_nonneg u0_pos.le rt6_pos.le)).1
  rw [Real.sq_sqrt (by nlinarith only [h]),div_pow,mul_pow,t0_sq,rt6_sq,div_pow,u0_sq,rt6_sq]
  norm_num

theorem median_split:medianLen=radiusLen+restLen:=by
  have h:=length_cosh
  apply cosh_inj_nonneg length_nonneg.2.1 (add_nonneg length_nonneg.2.2.1 length_nonneg.2.2.2)
  rw [h.2.1,Real.cosh_add,h.2.2.1,h.2.2.2,radius_sinh,rest_sinh]
  calc
    _ =(4:ℝ)/rt6:=rfl
    _ =(2*t0^2+u0^2)/rt6:=by rw [t0_sq,u0_sq]; norm_num
    _ = _:=by ring

theorem actual_cosine_laws :
    Real.cosh sideLen=2 ∧
    Real.cosh medianLen=Real.cosh sideLen/Real.cosh (sideLen/2) ∧
    Real.cosh sideLen=1+3/2*Real.sinh radiusLen^2:=by
  have h:=length_cosh
  refine ⟨h.1,?_,?_⟩
  · rw [h.2.1,h.1]
    have hh:=Real.cosh_two_mul (sideLen/2)
    rw [show 2*(sideLen/2)=sideLen by ring,h.1] at hh
    have hh':=Real.cosh_sq_sub_sinh_sq (sideLen/2)
    have hc:Real.cosh (sideLen/2)^2=3/2:=by linarith only [hh,hh']
    have he:(rt6/2)^2=3/2:=by rw [div_pow,rt6_sq]; norm_num
    have hv:Real.cosh (sideLen/2)=rt6/2:=
      (sq_eq_sq₀ (Real.cosh_pos _).le (div_nonneg rt6_pos.le (by norm_num))).1 (hc.trans he.symm)
    rw [hv]
    ring
  · rw [h.1,radius_sinh,u0_sq]
    norm_num

inductive SevenLabel
  | a | b | c | ma | mb | mc | o
  deriving DecidableEq

def sevenPoint:SevenLabel→HPoint
  | .a=>pointA | .b=>pointB | .c=>pointC
  | .ma=>pointMA | .mb=>pointMB | .mc=>pointMC | .o=>pointO

/-- Literal hyperboloid metric counterexample: the seven points given by the
    explicit unit timelike coordinates have no tree-integral representation
    of their whole squared-distance matrix. -/
theorem explicit_hyperboloid_seven_no_tree_integral {Ω:Type*} [MeasurableSpace Ω]
    (μ:Measure Ω) (d:Ω→SevenLabel→SevenLabel→ℝ)
    (hI:∀ a₁ b₁,Integrable (fun i=>d i a₁ b₁^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) :
    ¬ ∀ a₁ b₁:SevenLabel,intMoment μ d a₁ b₁=(dist (sevenPoint a₁) (sevenPoint b₁))^2 := by
  intro h
  have hs:=side_distances
  have hm:=midpoint_distances
  have hdmed:=median_distances
  have hR:=radius_distances
  have hT:=rest_distances
  have hl:=length_nonneg
  have hc:=actual_cosine_laws
  have he:=hyperbolic_no_tree_integral μ d hI hd SevenLabel.a SevenLabel.b SevenLabel.c SevenLabel.ma SevenLabel.mb SevenLabel.mc SevenLabel.o sideLen medianLen radiusLen hl.1 hl.2.1 hl.2.2.1 hc.1 hc.2.1 hc.2.2
  have hmed:0<medianLen:=by
    have hh:=cosine_laws_squared sideLen medianLen radiusLen hc.1 hc.2.1 hc.2.2
    exact lt_trans (by norm_num) (hyperbolic_length_enclosures sideLen medianLen radiusLen hl.1 hl.2.1 hl.2.2.1 hc.1 hh.1 hh.2).2.1
  have hradius:(radiusLen/medianLen)*medianLen=radiusLen:=div_mul_cancel₀ _ hmed.ne'
  have hrest:(1-radiusLen/medianLen)*medianLen=restLen:=by rw [sub_mul,one_mul,hradius]; linarith only [median_split]
  apply he
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals
    first
    | rw [h]
      change hypDist _ _ ^ 2 = _
      simp only [sevenPoint]
      first
      | rw [hs.1]
      | rw [hs.2.1]
      | rw [hs.2.2]
      | rw [hm.1]
      | rw [hm.2.1]
      | rw [hm.2.2.1]
      | rw [hm.2.2.2.1]
      | rw [hm.2.2.2.2.1]
      | rw [hm.2.2.2.2.2]
      | rw [hdmed.1]
      | rw [hdmed.2.1]
      | rw [hdmed.2.2]
      | rw [hR.1,hradius]
      | rw [hR.2.1,hradius]
      | rw [hR.2.2,hradius]
      | rw [hT.1,hrest]
      | rw [hT.2.1,hrest]
      | rw [hT.2.2,hrest]

def layerSq:SevenLabel→ℝ
  | .a | .b | .c => 5/3
  | .ma | .mb | .mc => 10/9
  | .o => 1

theorem sevenPoint_height (l:SevenLabel): (sevenPoint l).t^2=layerSq l:=by
  cases l <;> simp [sevenPoint,layerSq,pointA,pointB,pointC,pointO,pointMA,pointMB,pointMC,midpoint2,t0_sq,
    ←two_mul,div_pow,mul_pow,rt6_sq] <;> norm_num

theorem sevenPoint_injective : Function.Injective sevenPoint := by
  intro i j hij
  have ht:=congrArg (fun p:HPoint=>p.t^2) hij
  change (sevenPoint i).t^2=(sevenPoint j).t^2 at ht
  rw [sevenPoint_height,sevenPoint_height] at ht
  have hx:=congrArg HPoint.x hij
  have hy:=congrArg HPoint.y hij
  have hv:0<v0:=Real.sqrt_pos.2 (by norm_num)
  cases i <;> cases j
  all_goals try rfl
  all_goals norm_num [layerSq] at ht
  all_goals
    simp only [sevenPoint,pointMA,pointMB,pointMC,pointA,pointB,pointC,midpoint2] at hx hy
    try field_simp [rt6_pos.ne'] at hx
    try field_simp [rt6_pos.ne'] at hy
    nlinarith only [hx,hy,u0_pos,hv]

end TreeSeven

#print axioms TreeSeven.acosh_nonneg
#print axioms TreeSeven.cosh_acosh
#print axioms TreeSeven.sinh_acosh
#print axioms TreeSeven.cosh_strict_nonneg
#print axioms TreeSeven.cosh_inj_nonneg
#print axioms TreeSeven.acosh_cosh_nonneg
#print axioms TreeSeven.lorentz_symm
#print axioms TreeSeven.lorentz_self
#print axioms TreeSeven.tangent_nonpos
#print axioms TreeSeven.lorentz_positive
#print axioms TreeSeven.lorentz_ge_one
#print axioms TreeSeven.lorentz_triangle_bound
#print axioms TreeSeven.hypDist_nonneg
#print axioms TreeSeven.hypDist_cosh
#print axioms TreeSeven.hypDist_sinh
#print axioms TreeSeven.hypDist_symm
#print axioms TreeSeven.hypDist_self
#print axioms TreeSeven.hypDist_triangle
#print axioms TreeSeven.tangent_null_zero
#print axioms TreeSeven.hypDist_eq_zero
#print axioms TreeSeven.rt6_pos
#print axioms TreeSeven.rt6_sq
#print axioms TreeSeven.lorentz_midpoint2
#print axioms TreeSeven.midpoint2_distances
#print axioms TreeSeven.t0_pos
#print axioms TreeSeven.u0_pos
#print axioms TreeSeven.t0_sq
#print axioms TreeSeven.u0_sq
#print axioms TreeSeven.v0_sq
#print axioms TreeSeven.lab
#print axioms TreeSeven.lac
#print axioms TreeSeven.lbc
#print axioms TreeSeven.side_distances
#print axioms TreeSeven.midpoint_distances
#print axioms TreeSeven.median_distances
#print axioms TreeSeven.radius_distances
#print axioms TreeSeven.rest_distances
#print axioms TreeSeven.length_nonneg
#print axioms TreeSeven.length_cosh
#print axioms TreeSeven.radius_sinh
#print axioms TreeSeven.rest_sinh
#print axioms TreeSeven.median_split
#print axioms TreeSeven.actual_cosine_laws
#print axioms TreeSeven.explicit_hyperboloid_seven_no_tree_integral
#print axioms TreeSeven.sevenPoint_height
#print axioms TreeSeven.sevenPoint_injective
