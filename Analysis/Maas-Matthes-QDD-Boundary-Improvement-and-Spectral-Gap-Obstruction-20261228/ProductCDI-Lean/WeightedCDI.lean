import MeshCDI
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
open scoped BigOperators Interval
namespace WeightedCDI
open MeshCDI
noncomputable section
set_option maxHeartbeats 1000000

theorem Psi_nonnegative {x y:ℝ} (hx:0<x) (hy:0<y) : 0≤Psi x y :=
  (by positivity : (0:ℝ)≤4*(Real.sqrt y-Real.sqrt x)^2).trans (Psi_sqrt hx hy)

theorem log_sinh_bound {t:ℝ} (ht:1≤t) :
    2*Real.log t ≤ t-1/t := by
  have ht0:0<t:=by linarith
  have h:Real.log t≤Real.sinh (Real.log t):=Real.self_le_sinh_iff.mpr (Real.log_nonneg ht)
  rw [Real.sinh_eq,Real.exp_log ht0,Real.exp_neg,Real.exp_log ht0] at h
  rw [one_div]
  linarith

theorem Psi_geom_order {x y:ℝ} (hx:0<x) (hy:0<y) (hxy:x≤y) :
    Real.sqrt (x*y)*Psi x y ≤ (x-y)^2 := by
  let a:=Real.sqrt x
  let b:=Real.sqrt y
  have ha:0<a:=Real.sqrt_pos.2 hx
  have hb:0<b:=Real.sqrt_pos.2 hy
  have hab:a≤b:=Real.sqrt_le_sqrt hxy
  have hs1:a^2=x:=Real.sq_sqrt hx.le
  have hs2:b^2=y:=Real.sq_sqrt hy.le
  have ht:1≤b/a:=(le_div_iff₀ ha).mpr (by simpa)
  have h:=log_sinh_bound ht
  rw [Real.log_div hb.ne' ha.ne'] at h
  have hh:=mul_le_mul_of_nonneg_right h (mul_nonneg ha.le hb.le)
  have he:(b/a-1/(b/a))*(a*b)=b^2-a^2 := by
    field_simp
  rw [he,hs1,hs2] at hh
  have hla:Real.log a=Real.log x/2:=Real.log_sqrt hx.le
  have hlb:Real.log b=Real.log y/2:=Real.log_sqrt hy.le
  rw [hla,hlb] at hh
  have hp:=mul_le_mul_of_nonneg_right hh (sub_nonneg.mpr hxy)
  rw [Real.sqrt_mul hx.le]
  change a*b*((y-x)*(Real.log y-Real.log x))≤(x-y)^2
  nlinarith

theorem Psi_geom {x y:ℝ} (hx:0<x) (hy:0<y) :
    Real.sqrt (x*y)*Psi x y ≤ (x-y)^2 := by
  rcases le_total x y with h|h
  · exact Psi_geom_order hx hy h
  · rw [mul_comm x y,Psi_swap]
    convert Psi_geom_order hy hx h using 1; ring

-- Rates a,b with product h^-4 and nonnegative excess gamma,eta.
def coalescence (x y gamma eta:ℝ) :=
    (gamma+eta)*Psi x y+(gamma/x+eta/y)*(x-y)^2

theorem coalescence_lower {x y h a b t g e:ℝ}
    (hx:0<x) (hy:0<y) (hh:0<h) (ha:0<a) (hb:0<b)
    (hab:a*b=1/h^4) (ht:0≤t) (hg:0≤g) (he:0≤e) :
    (4*t/h^2+g+e)*Psi x y ≤ coalescence x y (t*a+g) (t*b+e) := by
  have hPsi:=Psi_nonnegative hx hy
  have hgeom:=Psi_geom hx hy
  let u:=Real.sqrt (a/x)
  let v:=Real.sqrt (b/y)
  have hu:0<u:=Real.sqrt_pos.2 (div_pos ha hx)
  have hv:0<v:=Real.sqrt_pos.2 (div_pos hb hy)
  have hu2:u^2=a/x:=Real.sq_sqrt (div_nonneg ha.le hx.le)
  have hv2:v^2=b/y:=Real.sq_sqrt (div_nonneg hb.le hy.le)
  have hsum : 2*u*v≤a/x+b/y:=by nlinarith [sq_nonneg (u-v)]
  have huv : u*v*Real.sqrt (x*y)=1/h^2 := by
    have hsq : (u*v*Real.sqrt (x*y))^2=(1/h^2)^2 := by
      rw [mul_pow,mul_pow,hu2,hv2,Real.sq_sqrt (mul_nonneg hx.le hy.le)]
      field_simp at hab ⊢
      nlinarith
    have hpos:0≤u*v*Real.sqrt (x*y):=by positivity
    have hpos2:0≤1/h^2:=by positivity
    exact (sq_eq_sq₀ hpos hpos2).mp hsq
  have hq:=mul_le_mul_of_nonneg_left hgeom (show 0≤2*t*u*v by positivity)
  have hq2:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsum ht) (sq_nonneg (x-y))
  have hgamma : t*(a/x+b/y)≤(t*a+g)/x+(t*b+e)/y := by
    have h1:0≤g/x:=div_nonneg hg hx.le
    have h2:0≤e/y:=div_nonneg he hy.le
    have hr : (t*a+g)/x+(t*b+e)/y=t*(a/x+b/y)+g/x+e/y:=by ring
    rw [hr]
    linarith
  have hq3:=mul_le_mul_of_nonneg_right hgamma (sq_nonneg (x-y))
  have hterm : (2*t/h^2)*Psi x y≤((t*a+g)/x+(t*b+e)/y)*(x-y)^2 := by
    have hleft:2*t*u*v*(Real.sqrt (x*y)*Psi x y)=(2*t/h^2)*Psi x y:=by
      calc
        _ = (2*t)*(u*v*Real.sqrt (x*y))*Psi x y := by ring
        _ = _ := by rw [huv];ring
    rw [hleft] at hq
    nlinarith
  let A:=Real.sqrt a
  let B:=Real.sqrt b
  have hA:0<A:=Real.sqrt_pos.2 ha
  have hB:0<B:=Real.sqrt_pos.2 hb
  have hAB:A*B=1/h^2 := by
    have hsq : (A*B)^2=(1/h^2)^2 := by
      rw [mul_pow,Real.sq_sqrt ha.le,Real.sq_sqrt hb.le,hab]
      ring
    exact (sq_eq_sq₀ (by positivity) (by positivity)).mp hsq
  have ham : 2/h^2≤a+b := by
    have hA2:A^2=a:=Real.sq_sqrt ha.le
    have hB2:B^2=b:=Real.sq_sqrt hb.le
    calc
      2/h^2=2*(A*B):=by rw [hAB];ring
      _ ≤ a+b:=by nlinarith [sq_nonneg (A-B)]
  have hterm2:=mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ham ht) hPsi
  unfold coalescence
  calc
    _ = (t*(2/h^2)*Psi x y)+(2*t/h^2)*Psi x y+(g+e)*Psi x y:=by ring
    _ ≤ (t*(a+b)*Psi x y)+((t*a+g)/x+(t*b+e)/y)*(x-y)^2+(g+e)*Psi x y :=
      add_le_add (add_le_add hterm2 hterm) le_rfl
    _ = _:=by ring

def gradX (x y:ℝ) := Real.log x-Real.log y+(x-y)/x
def gradY (x y:ℝ) := Real.log y-Real.log x+(y-x)/y
def linShift (x y u v:ℝ) := gradX x y*(x-u)+gradY x y*(y-v)

theorem paired_shift (x y u v:ℝ) :
    linShift x y u v+linShift u v x y=Bregman x y u v+Bregman u v x y := by
  unfold linShift gradX gradY Bregman
  ring

def L (a b f:ℕ→ℝ) (j:ℕ) :=
    a j*(f (j+1)-f j)+b j*(f (j-1)-f j)
def gamma (a:ℕ→ℝ) (j:ℕ) := a j-a (j+1)
def eta (b:ℕ→ℝ) (j:ℕ) := b (j+1)-b j
def weightedInfo (n:ℕ) (c f:ℕ→ℝ) :=
    ∑j∈Finset.range n,c j*Psi (f j) (f (j+1))
def rawJ (n:ℕ) (a b c f:ℕ→ℝ) :=
    ∑j∈Finset.range n,c j*(-gradX (f j) (f (j+1))*L a b f j-
                                  gradY (f j) (f (j+1))*L a b f (j+1))
def fw (a c f:ℕ→ℝ) (j:ℕ) :=
    c j*a (j+1)*linShift (f j) (f (j+1)) (f (j+1)) (f (j+2))
def bw (b c f:ℕ→ℝ) (j:ℕ) :=
    c j*b j*linShift (f j) (f (j+1)) (f (j-1)) (f j)
def localCo (a b c f:ℕ→ℝ) (j:ℕ) :=
    c j*coalescence (f j) (f (j+1)) (gamma a j) (eta b j)
def pairedB (f:ℕ→ℝ) (j:ℕ) :=
    Bregman (f j) (f (j+1)) (f (j+1)) (f (j+2))+
    Bregman (f (j+1)) (f (j+2)) (f j) (f (j+1))
def edgeJ (n:ℕ) (a b c f:ℕ→ℝ) :=
    (∑j∈Finset.range (n-1), c j*a (j+1)*pairedB f j)+
    ∑j∈Finset.range n, localCo a b c f j

theorem local_identity (a b c f:ℕ→ℝ) (j:ℕ) :
    c j*(-gradX (f j) (f (j+1))*L a b f j-
      gradY (f j) (f (j+1))*L a b f (j+1))=
      fw a c f j+bw b c f j+localCo a b c f j := by
  unfold fw bw localCo linShift L gamma eta coalescence gradX gradY Psi
  rw [show j+1-1=j by omega,show j+1+1=j+2 by omega]
  ring

theorem actual_weighted_edge_identity (n:ℕ) (a b c f:ℕ→ℝ) (hn:1≤n)
    (ha:a n=0) (hb:b 0=0)
    (hdb:∀j<n-1,c j*a (j+1)=c (j+1)*b (j+1)) :
    rawJ n a b c f=edgeJ n a b c f := by
  unfold rawJ edgeJ
  simp_rw [local_identity,Finset.sum_add_distrib]
  congr 1
  have hfw : (∑ j∈Finset.range n, fw a c f j)=∑ j∈Finset.range (n-1), fw a c f j := by
    conv_lhs => rw [show n=n-1+1 by omega,Finset.sum_range_succ]
    have hlast:fw a c f (n-1)=0:=by unfold fw;rw [Nat.sub_add_cancel hn,ha];ring
    rw [hlast,add_zero]
  have hbw : (∑ j∈Finset.range n, bw b c f j)=∑ j∈Finset.range (n-1), bw b c f (j+1) := by
    conv_lhs => rw [show n=n-1+1 by omega,Finset.sum_range_succ']
    have hfirst:bw b c f 0=0:=by unfold bw;rw [hb];ring
    rw [hfirst,add_zero]
  rw [hfw,hbw,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  have h:=hdb j (Finset.mem_range.mp hj)
  unfold fw bw pairedB
  rw [show j+1-1=j by omega,show j+1+1=j+2 by omega,←h]
  rw [←mul_add,paired_shift]

-- Curvature subtraction, retaining both boundary excess terms and every paired Bregman term.
theorem pairedB_nonnegative (n:ℕ) (f:ℕ→ℝ) (hf:∀j≤n,0<f j) (j:ℕ) (hj:j<n-1) :
    0≤pairedB f j := by
  unfold pairedB
  exact add_nonneg (Bregman_nonnegative _ _ _ _ (hf j (by omega)) (hf (j+1) (by omega))
      (hf (j+1) (by omega)) (hf (j+2) (by omega)))
    (Bregman_nonnegative _ _ _ _ (hf (j+1) (by omega)) (hf (j+2) (by omega))
      (hf j (by omega)) (hf (j+1) (by omega)))

theorem actual_weighted_remainder (n:ℕ) (a b c f:ℕ→ℝ) (h t q:ℝ)
    (hn:1≤n) (hh:0<h) (ht:0≤t) (_hq:0≤q)
    (hf:∀j≤n,0<f j)
    (ha:∀j<n,0<a j) (hb:∀j<n,0<b (j+1))
    (hc:∀j<n,0≤c j) (hab:∀j<n,a j*b (j+1)=1/h^4)
    (hg:∀j<n,0≤gamma a j-t*a j) (he:∀j<n,0≤eta b j-t*b (j+1))
    (hshift:∀j<n-1,q≤c j*a (j+1))
    (hleft:q≤c 0*(eta b 0-t*b 1))
    (hright:q≤c (n-1)*(gamma a (n-1)-t*a (n-1))) :
    (4*t/h^2)*weightedInfo n c f+q*fullResidual n f≤edgeJ n a b c f := by
  have hpair: q*(∑j∈Finset.range (n-1),pairedB f j)≤
      ∑j∈Finset.range (n-1),c j*a (j+1)*pairedB f j := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun j hj=>mul_le_mul_of_nonneg_right (hshift j (Finset.mem_range.mp hj))
      (pairedB_nonnegative n f hf j (Finset.mem_range.mp hj)))
  have hco (j:ℕ) (hj:j<n) :
      (4*t/h^2)*c j*Psi (f j) (f (j+1))+
      c j*(gamma a j-t*a j)*Psi (f j) (f (j+1))+
      c j*(eta b j-t*b (j+1))*Psi (f j) (f (j+1)) ≤ localCo a b c f j := by
    have h0:=coalescence_lower (hf j hj.le) (hf (j+1) (by omega)) hh (ha j hj) (hb j hj)
      (hab j hj) ht (hg j hj) (he j hj)
    have he1:t*a j+(gamma a j-t*a j)=gamma a j:=by ring
    have he2:t*b (j+1)+(eta b j-t*b (j+1))=eta b j:=by ring
    rw [he1,he2] at h0
    have h1:=mul_le_mul_of_nonneg_left h0 (hc j hj)
    unfold localCo
    convert h1 using 1; ring
  have hsum:=Finset.sum_le_sum (s:=Finset.range n) (fun j hj=>hco j (Finset.mem_range.mp hj))
  simp only [Finset.sum_add_distrib, mul_assoc,←Finset.mul_sum] at hsum
  have hG : q*Psi (f (n-1)) (f n)≤
      ∑j∈Finset.range n,c j*(gamma a j-t*a j)*Psi (f j) (f (j+1)) := by
    have hn1:n-1<n:=by omega
    have hx:=mul_le_mul_of_nonneg_right hright (Psi_nonnegative (hf (n-1) hn1.le) (hf n le_rfl))
    have hxs := Finset.single_le_sum (f:=fun j=>c j*(gamma a j-t*a j)*Psi (f j) (f (j+1)))
      (fun j hj=>mul_nonneg (mul_nonneg (hc j (Finset.mem_range.mp hj)) (hg j (Finset.mem_range.mp hj)))
        (Psi_nonnegative (hf j (by have:=Finset.mem_range.mp hj;omega)) (hf (j+1) (by have:=Finset.mem_range.mp hj;omega))))
      (Finset.mem_range.mpr hn1)
    dsimp at hxs
    rw [Nat.sub_add_cancel hn] at hxs
    exact hx.trans hxs
  have hE : q*Psi (f 0) (f 1)≤
      ∑j∈Finset.range n,c j*(eta b j-t*b (j+1))*Psi (f j) (f (j+1)) := by
    have hx:=mul_le_mul_of_nonneg_right hleft (Psi_nonnegative (hf 0 (by omega)) (hf 1 hn))
    exact hx.trans (Finset.single_le_sum (f:=fun j=>c j*(eta b j-t*b (j+1))*Psi (f j) (f (j+1)))
      (fun j hj=>mul_nonneg (mul_nonneg (hc j (Finset.mem_range.mp hj)) (he j (Finset.mem_range.mp hj)))
        (Psi_nonnegative (hf j (by have:=Finset.mem_range.mp hj;omega)) (hf (j+1) (by have:=Finset.mem_range.mp hj;omega))))
      (Finset.mem_range.mpr (by omega : 0<n)))
  unfold weightedInfo fullResidual edgeJ
  change (4*t/h^2)*(∑j∈Finset.range n,c j*Psi (f j) (f (j+1)))+
      q*((∑j∈Finset.range (n-1),pairedB f j)+Psi (f 0) (f 1)+Psi (f (n-1)) (f n))≤_
  simp only [mul_assoc] at hG hE
  rw [mul_add,mul_add]
  linarith

theorem Psi_line_derivative (x y u v:ℝ) (hx:0<x) (hy:0<y) :
    HasDerivAt (fun z:ℝ=>Psi (x+z*u) (y+z*v)) (gradX x y*u+gradY x y*v) 0 := by
  have h1:=((hasDerivAt_id (0:ℝ)).mul_const u).const_add x
  have h2:=((hasDerivAt_id (0:ℝ)).mul_const v).const_add y
  have hx':x+0*u≠0:=by simpa using hx.ne'
  have hy':y+0*v≠0:=by simpa using hy.ne'
  have hlog1 := (Real.hasDerivAt_log hx').comp 0 h1
  have hlog2 := (Real.hasDerivAt_log hy').comp 0 h2
  have h := (h2.sub h1).mul (hlog2.sub hlog1)
  convert h using 1
  unfold gradX gradY
  simp only [Pi.sub_apply,Function.comp_apply,id_eq,zero_mul,add_zero,one_mul]
  field_simp
  ring

theorem actual_Fisher_derivative (n:ℕ) (a b c f:ℕ→ℝ) (hf:∀j≤n,0<f j) :
    HasDerivAt (fun z:ℝ=>weightedInfo n c (fun j=>f j+z*L a b f j)) (-rawJ n a b c f) 0 := by
  have h:=HasDerivAt.sum (u:=Finset.range n) (fun j hj=>
    (Psi_line_derivative (f j) (f (j+1)) (L a b f j) (L a b f (j+1))
      (hf j (Finset.mem_range.mp hj).le) (hf (j+1) (by have:=Finset.mem_range.mp hj;omega))).const_mul (c j))
  convert h using 1
  · funext z
    simp [weightedInfo,Finset.sum_apply]
  · unfold rawJ
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    ring

theorem actual_weighted_CDI (n:ℕ) (a b c f:ℕ→ℝ) (h t q C:ℝ)
    (hn:1≤n) (hh:0<h) (ht:0≤t) (hq:0≤q) (hC:0<C)
    (hf:∀j≤n,0<f j)
    (ha:∀j<n,0<a j) (hb:∀j<n,0<b (j+1))
    (hc:∀j<n,0≤c j) (hab:∀j<n,a j*b (j+1)=1/h^4)
    (hg:∀j<n,0≤gamma a j-t*a j) (he:∀j<n,0≤eta b j-t*b (j+1))
    (hshift:∀j<n-1,q≤c j*a (j+1))
    (hleft:q≤c 0*(eta b 0-t*b 1))
    (hright:q≤c (n-1)*(gamma a (n-1)-t*a (n-1)))
    (hcap:∀j<n,c j≤C)
    (ha0:a n=0) (hb0:b 0=0)
    (hdb:∀j<n-1,c j*a (j+1)=c (j+1)*b (j+1)) :
    (4*t/h^2+q/(1458*(n+1:ℝ)^2*C))*weightedInfo n c f≤rawJ n a b c f := by
  rw [actual_weighted_edge_identity n a b c f hn ha0 hb0 hdb]
  have hr:=actual_weighted_remainder n a b c f h t q hn hh ht hq hf ha hb hc hab hg he hshift hleft hright
  have hI:weightedInfo n c f≤C*info n f:=by
    unfold weightedInfo info
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun j hj=>mul_le_mul_of_nonneg_right (hcap j (Finset.mem_range.mp hj))
      (Psi_nonnegative (hf j (Finset.mem_range.mp hj).le) (hf (j+1) (by have:=Finset.mem_range.mp hj;omega))))
  have hR:=actual_all_positive_path_coercivity n f hf hn
  have hpos:0<1458*(n+1:ℝ)^2:=by positivity
  have hR2:= (div_le_iff₀ hpos).mp hR
  have hR3:=mul_le_mul_of_nonneg_left hR2 hC.le
  have hI2:weightedInfo n c f≤fullResidual n f*(1458*(n+1:ℝ)^2*C):=by
    linarith [show C*(fullResidual n f*(1458*(n+1:ℝ)^2))=fullResidual n f*(1458*(n+1:ℝ)^2*C) by ring]
  have hI3:weightedInfo n c f/(1458*(n+1:ℝ)^2*C)≤fullResidual n f:=(div_le_iff₀ (by positivity)).mpr hI2
  have hI4:=mul_le_mul_of_nonneg_left hI3 hq
  calc
    _ = (4*t/h^2)*weightedInfo n c f+q*(weightedInfo n c f/(1458*(n+1:ℝ)^2*C)):=by ring
    _ ≤ _ := (add_le_add le_rfl hI4).trans hr

def sA (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (j:ℕ) :=
  if j<n then (1/h^2)*Real.exp (-(V (j+1)-V j)/2) else 0
def sB (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (j:ℕ) :=
  if 0<j ∧ j≤n then (1/h^2)*Real.exp ((V j-V (j-1))/2) else 0
def sC (h W:ℝ) (V:ℕ→ℝ) (j:ℕ) :=
  W/h*Real.exp (-(V j+V (j+1))/2)
def sPi (h W:ℝ) (V:ℕ→ℝ) (j:ℕ) := h*W*Real.exp (-V j)
def st (h lam:ℝ) := 1-Real.exp (-lam*h^2/2)
def sQ (h W vLo vHi lam:ℝ) := W/h^3*Real.exp (-vHi-(vHi-vLo)/2-lam/2)
def sCap (h W vLo:ℝ) := W/h*Real.exp (-vLo)

theorem source_rateA_pos (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (hj:j<n) :
    0<sA n h V j := by unfold sA;rw [if_pos hj];positivity
theorem source_rateB_pos (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (hj:j<n) :
    0<sB n h V (j+1) := by unfold sB;rw [if_pos (by omega:0<j+1 ∧ j+1≤n)];positivity

theorem source_ab_product (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (j:ℕ) (_hh:0<h) (hj:j<n) :
    sA n h V j*sB n h V (j+1)=1/h^4 := by
  unfold sA sB
  rw [if_pos hj,if_pos (by omega:0<j+1 ∧ j+1≤n),show j+1-1=j by omega]
  calc
    _ = (1/h^2)^2*(Real.exp (-(V (j+1)-V j)/2)*Real.exp ((V (j+1)-V j)/2)):=by ring
    _ = _:=by rw [←Real.exp_add,show -(V (j+1)-V j)/2+(V (j+1)-V j)/2=0 by ring,Real.exp_zero];ring

theorem source_conductance_left (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (hj:j<n) :
    sPi h W V j*sA n h V j=sC h W V j := by
  unfold sPi sA sC
  rw [if_pos hj]
  calc
    _ = W/h*(Real.exp (-V j)*Real.exp (-(V (j+1)-V j)/2)):=by field_simp
    _ = _:=by rw [←Real.exp_add,show -V j+(-(V (j+1)-V j)/2)=-(V j+V (j+1))/2 by ring]

theorem source_conductance_right (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (hj:j<n) :
    sPi h W V (j+1)*sB n h V (j+1)=sC h W V j := by
  unfold sPi sB sC
  rw [if_pos (by omega:0<j+1 ∧ j+1≤n),show j+1-1=j by omega]
  calc
    _ = W/h*(Real.exp (-V (j+1))*Real.exp ((V (j+1)-V j)/2)):=by field_simp
    _ = _:=by rw [←Real.exp_add,show -V (j+1)+(V (j+1)-V j)/2=-(V j+V (j+1))/2 by ring]

theorem source_shift_balance (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (hj:j<n-1) :
    sC h W V j*sA n h V (j+1)=sC h W V (j+1)*sB n h V (j+1) := by
  rw [←source_conductance_right n h W V j hh (by omega),←source_conductance_left n h W V (j+1) hh (by omega)]
  ring

theorem st_nonnegative {h lam:ℝ} (hl:0≤lam) : 0<h → 0≤st h lam := by
  intro hh
  unfold st
  have hp : 0≤lam*h^2/2:=by positivity
  have he:Real.exp (-lam*h^2/2)≤1:=Real.exp_le_one_iff.mpr (by linarith)
  linarith

theorem source_gamma_excess (n:ℕ) (h lam:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (_hl:0≤lam)
    (hj:j<n) (hcurv:∀i<n-1,lam*h^2≤V (i+2)-2*V (i+1)+V i) :
    0≤gamma (sA n h V) j-st h lam*sA n h V j := by
  unfold gamma st
  by_cases hnext:j+1<n
  · unfold sA
    rw [if_pos hj,if_pos hnext]
    have hc:=hcurv j (by omega)
    have he:Real.exp (-(V (j+1+1)-V (j+1))/2)≤
        Real.exp (-lam*h^2/2)*Real.exp (-(V (j+1)-V j)/2):=by
      rw [←Real.exp_add]
      apply Real.exp_le_exp.mpr
      rw [show j+1+1=j+2 by omega]
      linarith
    have hm:=mul_le_mul_of_nonneg_left he (by positivity : 0≤1/h^2)
    linarith [show (1/h^2)*(Real.exp (-lam*h^2/2)*Real.exp (-(V (j+1)-V j)/2))=
      Real.exp (-lam*h^2/2)*((1/h^2)*Real.exp (-(V (j+1)-V j)/2)) by ring]
  · have hn:j+1=n:=by omega
    rw [hn]
    have h0:sA n h V n=0:=by simp [sA]
    rw [h0]
    have hp:=source_rateA_pos n h V j hh hj
    nlinarith [mul_nonneg (Real.exp_nonneg (-lam*h^2/2)) hp.le]

theorem source_eta_excess (n:ℕ) (h lam:ℝ) (V:ℕ→ℝ) (j:ℕ) (hh:0<h) (_hl:0≤lam)
    (hj:j<n) (hcurv:∀i<n-1,lam*h^2≤V (i+2)-2*V (i+1)+V i) :
    0≤eta (sB n h V) j-st h lam*sB n h V (j+1) := by
  unfold eta st
  by_cases hp:0<j
  · unfold sB
    rw [if_pos (by omega:0<j+1 ∧ j+1≤n),if_pos (by omega:0<j ∧ j≤n),show j+1-1=j by omega]
    have hc:=hcurv (j-1) (by omega)
    rw [show j-1+2=j+1 by omega,show j-1+1=j by omega] at hc
    have he:Real.exp ((V j-V (j-1))/2)≤
        Real.exp (-lam*h^2/2)*Real.exp ((V (j+1)-V j)/2):=by
      rw [←Real.exp_add]
      exact Real.exp_le_exp.mpr (by linarith)
    have hm:=mul_le_mul_of_nonneg_left he (by positivity : 0≤1/h^2)
    linarith [show (1/h^2)*(Real.exp (-lam*h^2/2)*Real.exp ((V (j+1)-V j)/2))=
      Real.exp (-lam*h^2/2)*((1/h^2)*Real.exp ((V (j+1)-V j)/2)) by ring]
  · have hz:j=0:=by omega
    subst j
    have h0:sB n h V 0=0:=by simp [sB]
    rw [h0]
    have hp:=source_rateB_pos n h V 0 hh hj
    nlinarith [mul_nonneg (Real.exp_nonneg (-lam*h^2/2)) hp.le]

theorem source_rateA_lower (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (lo hi:ℝ) (j:ℕ)
    (hh:0<h) (hj:j<n) (hV:∀i≤n,lo≤V i ∧ V i≤hi) :
    (1/h^2)*Real.exp (-(hi-lo)/2)≤sA n h V j := by
  unfold sA
  rw [if_pos hj]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have h1:=(hV j hj.le).1
  have h2:=(hV (j+1) (by omega)).2
  linarith

theorem source_rateB_lower (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (lo hi:ℝ) (j:ℕ)
    (hh:0<h) (hj:j<n) (hV:∀i≤n,lo≤V i ∧ V i≤hi) :
    (1/h^2)*Real.exp (-(hi-lo)/2)≤sB n h V (j+1) := by
  unfold sB
  rw [if_pos (by omega:0<j+1 ∧ j+1≤n),show j+1-1=j by omega]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have h1:=(hV j hj.le).2
  have h2:=(hV (j+1) (by omega)).1
  linarith

theorem source_C_lower (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (lo hi:ℝ) (j:ℕ)
    (hh:0<h) (hW:0<W) (hj:j<n) (hV:∀i≤n,lo≤V i ∧ V i≤hi) :
    W/h*Real.exp (-hi)≤sC h W V j := by
  unfold sC
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have h1:=(hV j hj.le).2
  have h2:=(hV (j+1) (by omega)).2
  linarith

theorem source_C_upper (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (lo hi:ℝ) (j:ℕ)
    (hh:0<h) (hW:0<W) (hj:j<n) (hV:∀i≤n,lo≤V i ∧ V i≤hi) :
    sC h W V j≤sCap h W lo := by
  unfold sC sCap
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have h1:=(hV j hj.le).1
  have h2:=(hV (j+1) (by omega)).1
  linarith

theorem source_Q_product_bound {h W lo hi lam C A:ℝ}
    (hh:0<h) (hW:0<W) (hl:0≤lam)
    (hc:W/h*Real.exp (-hi)≤C) (ha:1/h^2*Real.exp (-(hi-lo)/2)≤A) :
    sQ h W lo hi lam≤C*A := by
  have hprod:=mul_le_mul hc ha (by positivity : 0≤1/h^2*Real.exp (-(hi-lo)/2))
    (by linarith [show 0≤W/h*Real.exp (-hi) by positivity])
  calc
    _ ≤ W/h^3*Real.exp (-hi-(hi-lo)/2):=by
      unfold sQ
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact Real.exp_le_exp.mpr (by linarith)
    _ = (W/h*Real.exp (-hi))*(1/h^2*Real.exp (-(hi-lo)/2)):=by
      rw [show -hi-(hi-lo)/2= -hi+(-(hi-lo)/2) by ring,Real.exp_add]
      ring
    _ ≤ _:=hprod

theorem source_Q_endpoint_bound {h W lo hi lam C A:ℝ}
    (hh:0<h) (hh1:h≤1) (hW:0<W) (hl:0≤lam)
    (hc:W/h*Real.exp (-hi)≤C) (ha:1/h^2*Real.exp (-(hi-lo)/2)≤A) :
    sQ h W lo hi lam≤C*(Real.exp (-lam*h^2/2)*A) := by
  have hpos:0≤W/h*Real.exp (-hi):=by positivity
  have hpos2:0≤1/h^2*Real.exp (-(hi-lo)/2):=by positivity
  have hl2 : lam*h^2≤lam:=by
    have he:h^2≤1:=by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left he hl]
  have he:Real.exp (-lam/2)≤Real.exp (-lam*h^2/2):=Real.exp_le_exp.mpr (by linarith)
  have h1:=mul_le_mul he ha hpos2 (Real.exp_nonneg _)
  have h2:=mul_le_mul hc h1 (mul_nonneg (Real.exp_nonneg _) hpos2) (by linarith)
  calc
    _ = (W/h*Real.exp (-hi))*(Real.exp (-lam/2)*(1/h^2*Real.exp (-(hi-lo)/2))):=by
      unfold sQ
      rw [show -hi-(hi-lo)/2-lam/2= -hi+(-lam/2+(-(hi-lo)/2)) by ring,Real.exp_add,Real.exp_add]
      ring
    _ ≤ _:=h2

theorem source_left_excess (n:ℕ) (h lam:ℝ) (V:ℕ→ℝ) :
    eta (sB n h V) 0-st h lam*sB n h V 1 =
      Real.exp (-lam*h^2/2)*sB n h V 1 := by
  unfold eta st
  have h0:sB n h V 0=0:=by simp [sB]
  rw [h0]
  norm_num
  ring

theorem source_right_excess (n:ℕ) (h lam:ℝ) (V:ℕ→ℝ) (hn:1≤n) :
    gamma (sA n h V) (n-1)-st h lam*sA n h V (n-1)=
      Real.exp (-lam*h^2/2)*sA n h V (n-1) := by
  unfold gamma st
  rw [Nat.sub_add_cancel hn]
  have h0:sA n h V n=0:=by simp [sA]
  rw [h0]
  ring

theorem exact_source_mesh_CDI (n:ℕ) (W lo hi lam:ℝ) (V f:ℕ→ℝ)
    (hn:1≤n) (hW:0<W) (hl:0≤lam) (hf:∀j≤n,0<f j)
    (hV:∀j≤n,lo≤V j ∧ V j≤hi)
    (hcurv:∀j<n-1,lam*(1/(n+1:ℝ))^2≤V (j+2)-2*V (j+1)+V j) :
    let h:=1/(n+1:ℝ)
    let t:=st h lam
    let a:=sA n h V
    let b:=sB n h V
    let c:=sC h W V
    (4*t/h^2+Real.exp (-3*(hi-lo)/2-lam/2)/1458)*weightedInfo n c f≤rawJ n a b c f := by
  dsimp only
  let h:=1/(n+1:ℝ)
  let t:=st h lam
  let a:=sA n h V
  let b:=sB n h V
  let c:=sC h W V
  let q:=sQ h W lo hi lam
  let C:=sCap h W lo
  have hh:0<h:=by dsimp [h];positivity
  have hh1:h≤1:=by
    dsimp [h]
    apply (div_le_iff₀ (by positivity)).mpr
    linarith [Nat.cast_nonneg (α:=ℝ) n]
  have hq:0≤q:=by unfold q sQ;positivity
  have hC:0<C:=by unfold C sCap;positivity
  have ht:0≤t:=st_nonnegative hl hh
  have ha (j:ℕ) (hj:j<n):0<a j:=source_rateA_pos n h V j hh hj
  have hb (j:ℕ) (hj:j<n):0<b (j+1):=source_rateB_pos n h V j hh hj
  have hc (j:ℕ) (hj:j<n):0≤c j:=by unfold c sC;positivity
  have hab (j:ℕ) (hj:j<n):a j*b (j+1)=1/h^4:=source_ab_product n h V j hh hj
  have hg (j:ℕ) (hj:j<n):0≤gamma a j-t*a j:=source_gamma_excess n h lam V j hh hl hj hcurv
  have he (j:ℕ) (hj:j<n):0≤eta b j-t*b (j+1):=source_eta_excess n h lam V j hh hl hj hcurv
  have hcap (j:ℕ) (hj:j<n):c j≤C:=source_C_upper n h W V lo hi j hh hW hj hV
  have hshift (j:ℕ) (hj:j<n-1):q≤c j*a (j+1):=
    source_Q_product_bound hh hW hl (source_C_lower n h W V lo hi j hh hW (by omega) hV)
      (source_rateA_lower n h V lo hi (j+1) hh (by omega) hV)
  have hleft:q≤c 0*(eta b 0-t*b 1):=by
    change q≤c 0*(eta (sB n h V) 0-st h lam*sB n h V 1)
    rw [source_left_excess]
    exact source_Q_endpoint_bound hh hh1 hW hl (source_C_lower n h W V lo hi 0 hh hW (by omega) hV)
      (source_rateB_lower n h V lo hi 0 hh (by omega) hV)
  have hright:q≤c (n-1)*(gamma a (n-1)-t*a (n-1)):=by
    change q≤c (n-1)*(gamma (sA n h V) (n-1)-st h lam*sA n h V (n-1))
    rw [source_right_excess n h lam V hn]
    exact source_Q_endpoint_bound hh hh1 hW hl (source_C_lower n h W V lo hi (n-1) hh hW (by omega) hV)
      (source_rateA_lower n h V lo hi (n-1) hh (by omega) hV)
  have ha0:a n=0:=by simp [a,sA]
  have hb0:b 0=0:=by simp [b,sB]
  have hdb (j:ℕ) (hj:j<n-1):c j*a (j+1)=c (j+1)*b (j+1):=source_shift_balance n h W V j hh hj
  have hCDI:=actual_weighted_CDI n a b c f h t q C hn hh ht hq hC hf ha hb hc hab hg he hshift hleft hright hcap ha0 hb0 hdb
  have heq : q/(1458*(n+1:ℝ)^2*C)=Real.exp (-3*(hi-lo)/2-lam/2)/1458 := by
    unfold q C sQ sCap h
    rw [show -hi-(hi-lo)/2-lam/2= -lo+(-3*(hi-lo)/2-lam/2) by ring,Real.exp_add]
    field_simp
  rw [heq] at hCDI
  exact hCDI

def sourceNormalizer (n:ℕ) (h:ℝ) (V:ℕ→ℝ) :=
  1/(h*∑j∈Finset.range (n+1),Real.exp (-V j))

theorem sourceNormalizer_positive (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (hh:0<h) :
    0<sourceNormalizer n h V := by
  unfold sourceNormalizer
  have hs : 0<∑j∈Finset.range (n+1),Real.exp (-V j):=
    Finset.sum_pos (fun j hj=>Real.exp_pos _) ⟨0,by simp⟩
  positivity

theorem source_normalized_mass (n:ℕ) (h:ℝ) (V:ℕ→ℝ) (hh:0<h) :
    (∑j∈Finset.range (n+1),sPi h (sourceNormalizer n h V) V j)=1 := by
  have hs : 0<∑j∈Finset.range (n+1),Real.exp (-V j):=
    Finset.sum_pos (fun j hj=>Real.exp_pos _) ⟨0,by simp⟩
  unfold sPi sourceNormalizer
  rw [←Finset.mul_sum]
  field_simp

def cellAverage (h:ℝ) (V:ℝ→ℝ) (j:ℕ) :=
  (1/h)*(∫ x in (0:ℝ)..h,V ((j:ℝ)*h+x))

theorem cell_point_in_unit (n:ℕ) (h x:ℝ) (j:ℕ) (hh:0<h) (hhN:h*(n+1:ℝ)=1)
    (hj:j≤n) (hx:x∈Set.Icc 0 h) :
    (j:ℝ)*h+x∈Set.Icc (0:ℝ) 1 := by
  constructor
  · exact add_nonneg (mul_nonneg (Nat.cast_nonneg _) hh.le) hx.1
  · have hcast : (j:ℝ)≤n:=by exact_mod_cast hj
    have hm:=mul_le_mul_of_nonneg_right hcast hh.le
    nlinarith [hx.2]

theorem cell_integrable (n:ℕ) (h:ℝ) (V:ℝ→ℝ) (j:ℕ)
    (hh:0<h) (hhN:h*(n+1:ℝ)=1) (hj:j≤n)
    (hcont:ContinuousOn V (Set.Icc 0 1)) :
    IntervalIntegrable (fun x=>V ((j:ℝ)*h+x)) MeasureTheory.volume 0 h := by
  have hc:ContinuousOn (fun x:ℝ=> (j:ℝ)*h+x) (Set.Icc 0 h):=(by fun_prop)
  exact (hcont.comp hc (fun x hx=>cell_point_in_unit n h x j hh hhN hj hx)).intervalIntegrable_of_Icc hh.le

theorem cell_average_oscillation (n:ℕ) (h lo hi:ℝ) (V:ℝ→ℝ) (j:ℕ)
    (hh:0<h) (hhN:h*(n+1:ℝ)=1) (hj:j≤n)
    (hcont:ContinuousOn V (Set.Icc 0 1))
    (hbounds:∀x∈Set.Icc (0:ℝ) 1,lo≤V x ∧ V x≤hi) :
    lo≤cellAverage h V j ∧ cellAverage h V j≤hi := by
  let F:=fun x:ℝ=>V ((j:ℝ)*h+x)
  have hF:IntervalIntegrable F MeasureTheory.volume 0 h:=cell_integrable n h V j hh hhN hj hcont
  have h1:=intervalIntegral.integral_mono_on hh.le (intervalIntegrable_const (μ:=MeasureTheory.volume) (c:=lo)) hF
    (fun x hx=>(hbounds _ (cell_point_in_unit n h x j hh hhN hj hx)).1)
  have h2:=intervalIntegral.integral_mono_on hh.le hF (intervalIntegrable_const (μ:=MeasureTheory.volume) (c:=hi))
    (fun x hx=>(hbounds _ (cell_point_in_unit n h x j hh hhN hj hx)).2)
  rw [intervalIntegral.integral_const] at h1 h2
  have he (r:ℝ): (h-0) • r=h*r:=by simp [smul_eq_mul]
  rw [he] at h1 h2
  have h3:=mul_le_mul_of_nonneg_left h1 (by positivity : 0≤1/h)
  have h4:=mul_le_mul_of_nonneg_left h2 (by positivity : 0≤1/h)
  have he2 (r:ℝ):(1/h)*(h*r)=r:=by field_simp
  rw [he2] at h3 h4
  exact ⟨h3,h4⟩

theorem cell_average_curvature (n:ℕ) (h lam:ℝ) (V:ℝ→ℝ) (j:ℕ)
    (hh:0<h) (hhN:h*(n+1:ℝ)=1) (hj:j<n-1)
    (hcont:ContinuousOn V (Set.Icc 0 1))
    (hconv:ConvexOn ℝ (Set.Icc 0 1) (fun x=>V x-lam*x^2/2)) :
    lam*h^2≤cellAverage h V (j+2)-2*cellAverage h V (j+1)+cellAverage h V j := by
  let F0:=fun x:ℝ=>V ((j:ℝ)*h+x)
  let F1:=fun x:ℝ=>V (((j+1:ℕ):ℝ)*h+x)
  let F2:=fun x:ℝ=>V (((j+2:ℕ):ℝ)*h+x)
  have hF0:IntervalIntegrable F0 MeasureTheory.volume 0 h:=cell_integrable n h V j hh hhN (by omega) hcont
  have hF1:IntervalIntegrable F1 MeasureTheory.volume 0 h:=cell_integrable n h V (j+1) hh hhN (by omega) hcont
  have hF2:IntervalIntegrable F2 MeasureTheory.volume 0 h:=cell_integrable n h V (j+2) hh hhN (by omega) hcont
  have hpoint (x:ℝ) (hx:x∈Set.Icc 0 h):lam*h^2≤F2 x-2*F1 x+F0 x:=by
    have h0:=cell_point_in_unit n h x j hh hhN (by omega) hx
    have h2:=cell_point_in_unit n h x (j+2) hh hhN (by omega) hx
    have hmid:=hconv.2 h0 h2 (by norm_num : (0:ℝ)≤1/2) (by norm_num : (0:ℝ)≤1/2) (by norm_num : (1/2:ℝ)+1/2=1)
    simp only [smul_eq_mul] at hmid
    have hm : (1/2:ℝ)*((j:ℝ)*h+x)+(1/2)*(((j+2:ℕ):ℝ)*h+x)=((j+1:ℕ):ℝ)*h+x := by push_cast;ring
    rw [hm] at hmid
    dsimp [F0,F1,F2]
    push_cast at hmid ⊢
    nlinarith
  have hM:=intervalIntegral.integral_mono_on hh.le (intervalIntegrable_const (μ:=MeasureTheory.volume) (c:=lam*h^2))
    ((hF2.sub (hF1.const_mul 2)).add hF0) hpoint
  rw [intervalIntegral.integral_const,intervalIntegral.integral_add (hF2.sub (hF1.const_mul 2)) hF0,
      intervalIntegral.integral_sub hF2 (hF1.const_mul 2),intervalIntegral.integral_const_mul] at hM
  simp only [sub_zero,smul_eq_mul] at hM
  have hm:=mul_le_mul_of_nonneg_left hM (by positivity : 0≤1/h)
  have hleft:(1/h)*(h*(lam*h^2))=lam*h^2:=by field_simp
  rw [hleft] at hm
  unfold cellAverage
  change lam*h^2≤(1/h)*(∫x in 0..h,F2 x)-2*((1/h)*(∫x in 0..h,F1 x))+(1/h)*(∫x in 0..h,F0 x)
  linarith [show (1/h)*((∫x in 0..h,F2 x)-2*(∫x in 0..h,F1 x)+(∫x in 0..h,F0 x))=
    (1/h)*(∫x in 0..h,F2 x)-2*((1/h)*(∫x in 0..h,F1 x))+(1/h)*(∫x in 0..h,F0 x) by ring]

theorem actual_unit_interval_cell_average_CDI (n:ℕ) (lo hi lam:ℝ) (V:ℝ→ℝ) (f:ℕ→ℝ)
    (hn:1≤n) (hl:0≤lam) (hf:∀j≤n,0<f j)
    (hcont:ContinuousOn V (Set.Icc 0 1))
    (hconv:ConvexOn ℝ (Set.Icc 0 1) (fun x=>V x-lam*x^2/2))
    (hbounds:∀x∈Set.Icc (0:ℝ) 1,lo≤V x ∧ V x≤hi) :
    let h:=1/(n+1:ℝ)
    let Vh:=cellAverage h V
    let W:=sourceNormalizer n h Vh
    let t:=st h lam
    let a:=sA n h Vh
    let b:=sB n h Vh
    let c:=sC h W Vh
    (4*t/h^2+Real.exp (-3*(hi-lo)/2-lam/2)/1458)*weightedInfo n c f≤rawJ n a b c f := by
  let h:=1/(n+1:ℝ)
  have hh:0<h:=by dsimp [h];positivity
  have hhN:h*(n+1:ℝ)=1:=by dsimp [h];field_simp
  exact exact_source_mesh_CDI n _ lo hi lam (cellAverage h V) f hn
    (sourceNormalizer_positive n h _ hh) hl hf
    (fun j hj=>cell_average_oscillation n h lo hi V j hh hhN hj hcont hbounds)
    (fun j hj=>cell_average_curvature n h lam V j hh hhN hj hcont hconv)

#print axioms Psi_nonnegative
#print axioms log_sinh_bound
#print axioms Psi_geom_order
#print axioms Psi_geom
#print axioms coalescence_lower
#print axioms paired_shift
#print axioms local_identity
#print axioms actual_weighted_edge_identity
#print axioms pairedB_nonnegative
#print axioms actual_weighted_remainder
#print axioms Psi_line_derivative
#print axioms actual_Fisher_derivative
#print axioms actual_weighted_CDI
#print axioms source_rateA_pos
#print axioms source_rateB_pos
#print axioms source_ab_product
#print axioms source_conductance_left
#print axioms source_conductance_right
#print axioms source_shift_balance
#print axioms st_nonnegative
#print axioms source_gamma_excess
#print axioms source_eta_excess
#print axioms source_rateA_lower
#print axioms source_rateB_lower
#print axioms source_C_lower
#print axioms source_C_upper
#print axioms source_Q_product_bound
#print axioms source_Q_endpoint_bound
#print axioms source_left_excess
#print axioms source_right_excess
#print axioms exact_source_mesh_CDI
#print axioms sourceNormalizer_positive
#print axioms source_normalized_mass
#print axioms cell_point_in_unit
#print axioms cell_integrable
#print axioms cell_average_oscillation
#print axioms cell_average_curvature
#print axioms actual_unit_interval_cell_average_CDI

end
end WeightedCDI

