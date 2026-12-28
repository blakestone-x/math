import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace LorenzPath
open Set Filter Topology
noncomputable section

def ODEOn (a b c : ℝ) (G u v w : ℝ→ℝ) (T : ℝ) : Prop :=
  ∀ t∈Icc 0 T,
    HasDerivAt u (a*(v t-u t)) t ∧
    HasDerivAt v ((b-G t*w t)*u t-v t) t ∧
    HasDerivAt w (G t*u t*v t-c*w t) t

def energy (u v w : ℝ→ℝ) (t : ℝ) : ℝ := (u t)^2+(v t)^2+(w t)^2

def weighted (s : ℝ) (u v : ℝ→ℝ) (t : ℝ) : ℝ := (u t)^2+(v t/s)^2

theorem scalar_exp_upper {f f' : ℝ→ℝ} {T C : ℝ}
    (hd : ∀ t∈Icc 0 T,HasDerivAt f (f' t) t)
    (hu : ∀ t∈Icc 0 T,f' t≤C*f t) :
    ∀ t∈Icc 0 T,f t≤f 0*Real.exp (C*t) := by
  let g : ℝ→ℝ := fun x=> f x*Real.exp (-C*x)
  have hg (x : ℝ) (hx : x∈Icc 0 T) :
      HasDerivAt g ((f' x-C*f x)*Real.exp (-C*x)) x := by
    have he : HasDerivAt (fun t : ℝ=>Real.exp (-C*t))
        (Real.exp (-C*x)*(-C)) x := by
      simpa only [id_eq, mul_one] using (((hasDerivAt_id x).const_mul (-C)).exp)
    convert (hd x hx).mul he using 1; ring
  have hanti : AntitoneOn g (Icc 0 T) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact fun x hx=>(hg x hx).continuousAt.continuousWithinAt
    · exact fun x hx=>(hg x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [(hg x (interior_subset hx)).deriv]
      exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (hu x (interior_subset hx))) (Real.exp_nonneg _)
  intro t ht
  have h0 : (0:ℝ)∈Icc 0 T := ⟨le_rfl,ht.1.trans ht.2⟩
  have hh := hanti h0 ht ht.1
  change f t*Real.exp (-C*t)≤f 0*Real.exp (-C*0) at hh
  simp only [mul_zero,Real.exp_zero,mul_one] at hh
  have hpos := Real.exp_pos (C*t)
  have hmul := mul_le_mul_of_nonneg_right hh hpos.le
  rwa [mul_assoc,←Real.exp_add,show -C*t+C*t=0 by ring,Real.exp_zero,mul_one] at hmul

theorem lorenz_energy_derivative {a b c T : ℝ} {G u v w : ℝ→ℝ}
    (h : ODEOn a b c G u v w T) (t : ℝ) (ht : t∈Icc 0 T) :
    HasDerivAt (energy u v w)
      (2*(a+b)*u t*v t-2*a*(u t)^2-2*(v t)^2-2*c*(w t)^2) t := by
  obtain ⟨hu,hv,hw⟩ := h t ht
  unfold energy
  convert ((hu.pow 2).add (hv.pow 2)).add (hw.pow 2) using 1; ring

theorem lorenz_energy_bound {a b c T : ℝ} {G u v w : ℝ→ℝ}
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (h : ODEOn a b c G u v w T) :
    ∀ t∈Icc 0 T,energy u v w t≤energy u v w 0*Real.exp ((a+b)*t) := by
  apply scalar_exp_upper (fun t ht=>lorenz_energy_derivative h t ht)
  intro t ht
  unfold energy
  have hcross : 2*u t*v t≤(u t)^2+(v t)^2 := by nlinarith [sq_nonneg (u t-v t)]
  have hm := mul_le_mul_of_nonneg_left hcross (show 0≤a+b by positivity)
  nlinarith [mul_nonneg ha (sq_nonneg (u t)),mul_nonneg hc (sq_nonneg (w t)),
    mul_nonneg (show 0≤a+b by positivity) (sq_nonneg (w t))]

theorem weighted_derivative {a b c T s : ℝ} {G u v w : ℝ→ℝ}
    (h : ODEOn a b c G u v w T) (hs : s≠0) (t : ℝ) (ht : t∈Icc 0 T) :
    HasDerivAt (weighted s u v)
      (2*(a*s+(b-G t*w t)/s)*u t*(v t/s)-2*a*(u t)^2-2*(v t/s)^2) t := by
  obtain ⟨hu,hv,hw⟩ := h t ht
  unfold weighted
  convert (hu.pow 2).add ((hv.div_const s).pow 2) using 1
  field_simp [hs]
  ring_nf
  field_simp [hs]

theorem weighted_coefficient {a b R s g w : ℝ} (ha : 0≤a) (hb : 0≤b)
    (_hR : 0≤R) (hs : 1≤s) (hg : 0≤g) (hg' : g≤s^2) (hw : |w|≤R) :
    |a*s+(b-g*w)/s|≤(a+b+R)*s := by
  have hs' : 0<s := by linarith
  have hgw : |g*w|≤s^2*R := by
    rw [abs_mul,abs_of_nonneg hg]
    exact mul_le_mul hg' hw (abs_nonneg _) (sq_nonneg _)
  have hsub : |b-g*w|≤b+s^2*R := by
    calc
      _ ≤ |b|+|g*w| := abs_sub _ _
      _ ≤ _ := by rw [abs_of_nonneg hb]; linarith
  calc
    _ ≤ |a*s|+|(b-g*w)/s| := abs_add_le _ _
    _ ≤ a*s+(b+s^2*R)/s := by
      rw [abs_of_nonneg (mul_nonneg ha hs'.le),abs_div,abs_of_pos hs']
      exact add_le_add_right (div_le_div_of_nonneg_right hsub hs'.le) _
    _ ≤ _ := by
      have hbs : b≤b*s^2 := by
        have hss : 1≤s^2 := by nlinarith
        nlinarith [mul_le_mul_of_nonneg_left hss hb]
      have hh : (b+s^2*R)/s≤(b+R)*s := by
        apply (div_le_iff₀ hs').mpr
        nlinarith
      linarith

theorem weighted_rate {a b c T s R : ℝ} {G u v w : ℝ→ℝ}
    (ha : 0≤a) (hb : 0≤b) (hR : 0≤R) (hs : 1≤s)
    (hG : ∀ t∈Icc 0 T,0≤G t ∧ G t≤s^2)
    (hw : ∀ t∈Icc 0 T,|w t|≤R) (h : ODEOn a b c G u v w T) :
    ∀ t∈Icc 0 T,weighted s u v t≤weighted s u v 0*Real.exp ((a+b+R)*s*t) := by
  have hs' : 0<s := by linarith
  apply scalar_exp_upper (fun t ht=>weighted_derivative h hs'.ne' t ht)
  intro t ht
  have hcoef := weighted_coefficient ha hb hR hs (hG t ht).1 (hG t ht).2 (hw t ht)
  let C := (a+b+R)*s
  let K := a*s+(b-G t*w t)/s
  let x := u t
  let y := v t/s
  have hc : 0≤C := by dsimp [C]; positivity
  have hcoef' : |K|≤C := hcoef
  have hcxy : 2*|x| * |y|≤x^2+y^2 := by nlinarith [sq_nonneg (|x|-|y|),sq_abs x,sq_abs y]
  have hmid : 2*K*x*y≤C*(x^2+y^2) := by
    calc
      _ ≤ |2*K*x*y| := le_abs_self _
      _ = 2*|K| * |x| * |y| := by simp [abs_mul]
      _ ≤ 2*C*|x| * |y| := by gcongr
      _ = C*(2*|x| * |y|) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hcxy hc
  change 2*K*x*y-2*a*x^2-2*y^2≤C*(x^2+y^2)
  nlinarith [mul_nonneg ha (sq_nonneg x),sq_nonneg y]

theorem abs_growth_bound {f f' : ℝ→ℝ} {T L : ℝ}
    (hd : ∀ t∈Icc 0 T,HasDerivAt f (f' t) t)
    (hb : ∀ t∈Icc 0 T,|f' t|≤L) :
    ∀ t∈Icc 0 T,|f t-f 0|≤L*t := by
  intro t ht
  have h0 : (0:ℝ)∈Icc 0 T := ⟨le_rfl,ht.1.trans ht.2⟩
  have hf : ContinuousOn f (Icc 0 T) := fun x hx=>(hd x hx).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Icc 0 T)) :=
    fun x hx=>(hd x (interior_subset hx)).differentiableAt.differentiableWithinAt
  have hpos := (convex_Icc (0:ℝ) T).image_sub_le_mul_sub_of_deriv_le hf hdiff
    (C := L) (fun x hx=>by rw [(hd x (interior_subset hx)).deriv]; exact (le_abs_self _).trans (hb x (interior_subset hx)))
    0 h0 t ht ht.1
  have hneg := (convex_Icc (0:ℝ) T).image_sub_le_mul_sub_of_deriv_le hf.neg hdiff.neg
    (C := L) (fun x hx=>by
      rw [deriv.fun_neg,(hd x (interior_subset hx)).deriv]
      exact (neg_le_abs _).trans (hb x (interior_subset hx))) 0 h0 t ht ht.1
  apply abs_le.mpr
  exact ⟨by linarith,by simpa using hpos⟩

theorem axis_solution (a b c T z : ℝ) (G : ℝ→ℝ) :
    ODEOn a b c G (fun _=>0) (fun _=>0) (fun t=>-z*Real.exp (-c*t)) T := by
  intro t ht
  refine ⟨?_,?_,?_⟩
  · simpa using hasDerivAt_const t (0:ℝ)
  · simpa using hasDerivAt_const t (0:ℝ)
  · have he : HasDerivAt (fun x : ℝ=>Real.exp (-c*x)) (Real.exp (-c*t)*(-c)) t := by
      simpa only [id_eq,mul_one] using (((hasDerivAt_id t).const_mul (-c)).exp)
    convert he.const_mul (-z) using 1
    ring

theorem weighted_transverse_bounds {a b c T s R ε : ℝ} {G u v w : ℝ→ℝ}
    (ha : 0≤a) (hb : 0≤b) (hR : 0≤R) (hs : 1≤s) (he : 0≤ε)
    (hG : ∀ t∈Icc 0 T,0≤G t ∧ G t≤s^2)
    (hw : ∀ t∈Icc 0 T,|w t|≤R) (h : ODEOn a b c G u v w T)
    (hu0 : u 0=ε) (hv0 : v 0=0) :
    ∀ t∈Icc 0 T,
      |u t|≤ε*Real.exp ((a+b+R)*s*T/2) ∧
      |v t|≤s*ε*Real.exp ((a+b+R)*s*T/2) := by
  intro t ht
  let C := a+b+R
  let H := ε*Real.exp (C*s*T/2)
  have hs' : 0<s := by linarith
  have hC : 0≤C := by dsimp [C]; positivity
  have hH : 0≤H := by dsimp [H]; positivity
  have hHsq : H^2=ε^2*Real.exp (C*s*T) := by
    unfold H
    rw [mul_pow,pow_two (Real.exp _),←Real.exp_add]
    congr 2
    ring
  have hwd := weighted_rate ha hb hR hs hG hw h t ht
  have h0 : weighted s u v 0=ε^2 := by simp [weighted,hu0,hv0]
  rw [h0] at hwd
  have hmono : Real.exp (C*s*t)≤Real.exp (C*s*T) := Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_left ht.2 (by positivity))
  have hsqle : weighted s u v t≤H^2 := by
    rw [hHsq]
    exact hwd.trans (mul_le_mul_of_nonneg_left hmono (sq_nonneg _))
  unfold weighted at hsqle
  have hu : (u t)^2≤H^2 := by linarith [sq_nonneg (v t/s)]
  have hv : (v t/s)^2≤H^2 := by linarith [sq_nonneg (u t)]
  have hu' : |u t|≤H := by nlinarith [sq_abs (u t),abs_nonneg (u t)]
  have hv' : |v t/s|≤H := by nlinarith [sq_abs (v t/s),abs_nonneg (v t/s)]
  rw [abs_div,abs_of_pos hs'] at hv'
  exact ⟨hu',by
    have hh := (div_le_iff₀ hs').mp hv'
    calc
      |v t|≤H*s := hh
      _=s*ε*Real.exp (C*s*T/2) := by dsimp [H]; ring⟩

theorem uniform_axis_bound {a b c T z ε : ℝ} {G u v w : ℝ→ℝ}
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hz : 0≤z) (he : 0≤ε) (he1 : ε≤1)
    (h : ODEOn a b c G u v w T) (hu0 : u 0=ε) (hv0 : v 0=0) (hw0 : w 0= -z) :
    ∀ t∈Icc 0 T, |w t|≤(1+z)*Real.exp ((a+b)*T/2) := by
  intro t ht
  let R := (1+z)*Real.exp ((a+b)*T/2)
  have hR : 0≤R := by dsimp [R]; positivity
  have hRsq : R^2=(1+z)^2*Real.exp ((a+b)*T) := by
    unfold R
    rw [mul_pow,pow_two (Real.exp _),←Real.exp_add]
    congr 2
    ring
  have he0 : energy u v w 0=ε^2+z^2 := by simp [energy,hu0,hv0,hw0]
  have henergy := lorenz_energy_bound ha hb hc h t ht
  rw [he0] at henergy
  have hmono : Real.exp ((a+b)*t)≤Real.exp ((a+b)*T) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht.2 (by positivity))
  have hinit : ε^2+z^2≤(1+z)^2 := by nlinarith
  have hsqle : energy u v w t≤R^2 := by
    rw [hRsq]
    exact henergy.trans (mul_le_mul hinit hmono (Real.exp_nonneg _) (sq_nonneg _))
  unfold energy at hsqle
  nlinarith [sq_nonneg (u t),sq_nonneg (v t),sq_abs (w t),abs_nonneg (w t)]

def wDifference (c z : ℝ) (w : ℝ→ℝ) (t : ℝ) : ℝ :=
  w t+z*Real.exp (-c*t)

theorem integrating_factor_derivative {a b c T z : ℝ} {G u v w : ℝ→ℝ}
    (h : ODEOn a b c G u v w T) (t : ℝ) (ht : t∈Icc 0 T) :
    HasDerivAt (fun x=>Real.exp (c*x)*w x+z) (Real.exp (c*t)*G t*u t*v t) t := by
  have he : HasDerivAt (fun x : ℝ=>Real.exp (c*x)) (Real.exp (c*t)*c) t := by
    simpa only [id_eq,mul_one] using (((hasDerivAt_id t).const_mul c).exp)
  convert (he.mul (h t ht).2.2).add_const z using 1
  ring

theorem nonlinear_upper_bound {a b c T s ε z R : ℝ} {G u v w : ℝ→ℝ}
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hR : 0≤R) (hs : 1≤s) (he : 0≤ε)
    (hG : ∀ t∈Icc 0 T,0≤G t ∧ G t≤s^2)
    (hw : ∀ t∈Icc 0 T,|w t|≤R) (h : ODEOn a b c G u v w T)
    (hu0 : u 0=ε) (hv0 : v 0=0) (hw0 : w 0= -z) :
    ∀ t∈Icc 0 T,
      |G t*u t|+|G t*v t|+|G t*wDifference c z w t|≤
      2*s^3*ε*Real.exp ((a+b+R)*s*T/2)+
        T*Real.exp (c*T)*s^5*ε^2*Real.exp ((a+b+R)*s*T) := by
  intro t ht
  let C := a+b+R
  let H := ε*Real.exp (C*s*T/2)
  let L := Real.exp (c*T)*s^3*H^2
  have hs' : 0<s := by linarith
  have hH : 0≤H := by dsimp [H]; positivity
  have hL : 0≤L := by dsimp [L]; positivity
  have hT : 0≤T := ht.1.trans ht.2
  have hbounds := weighted_transverse_bounds ha hb hR hs he hG hw h hu0 hv0
  have huv : ∀ τ∈Icc 0 T,|u τ|≤H ∧ |v τ|≤s*H := by
    intro τ hτ
    obtain ⟨hu,hv⟩ := hbounds τ hτ
    exact ⟨hu,by simpa [H,C,mul_assoc] using hv⟩
  let f : ℝ→ℝ := fun x=>Real.exp (c*x)*w x+z
  have hf0 : f 0=0 := by simp [f,hw0]
  have hder : ∀ τ∈Icc 0 T,HasDerivAt f (Real.exp (c*τ)*G τ*u τ*v τ) τ :=
    fun τ hτ=>integrating_factor_derivative h τ hτ
  have hderb : ∀ τ∈Icc 0 T,|Real.exp (c*τ)*G τ*u τ*v τ|≤L := by
    intro τ hτ
    have hmono := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hτ.2 hc)
    obtain ⟨hu,hv⟩ := huv τ hτ
    have hG0 := (hG τ hτ).1
    have hG1 := (hG τ hτ).2
    simp only [abs_mul,abs_of_pos (Real.exp_pos _),abs_of_nonneg (hG τ hτ).1]
    calc
      _ ≤ Real.exp (c*T)*s^2*H*(s*H) := by gcongr
      _ = L := by dsimp [L]; ring
  have hf := abs_growth_bound hder hderb t ht
  rw [hf0,sub_zero] at hf
  have hf' : |f t|≤L*T := hf.trans (mul_le_mul_of_nonneg_left ht.2 hL)
  have hfactor : wDifference c z w t=Real.exp (-c*t)*f t := by
    unfold wDifference f
    rw [mul_add,←mul_assoc,←Real.exp_add]
    have hh : -c*t+c*t=0 := by ring
    rw [hh,Real.exp_zero,one_mul]
    ring
  have hdw : |wDifference c z w t|≤L*T := by
    rw [hfactor,abs_mul,abs_of_pos (Real.exp_pos _)]
    calc
      _ ≤ 1*|f t| := mul_le_mul_of_nonneg_right (Real.exp_le_one_iff.mpr (by nlinarith [mul_nonneg hc ht.1])) (abs_nonneg _)
      _ ≤ L*T := by simpa using hf'
  obtain ⟨hu,hv⟩ := huv t ht
  simp only [abs_mul,abs_of_nonneg (hG t ht).1]
  have h1 := mul_le_mul (hG t ht).2 hu (abs_nonneg _) (sq_nonneg _)
  have h2 := mul_le_mul (hG t ht).2 hv (abs_nonneg _) (sq_nonneg _)
  have h3 := mul_le_mul (hG t ht).2 hdw (abs_nonneg _) (sq_nonneg _)
  have hHsq : H^2=ε^2*Real.exp (C*s*T) := by
    unfold H
    rw [mul_pow,pow_two (Real.exp _),←Real.exp_add]
    congr 2
    ring
  have hfinal : s^2*H+s^2*(s*H)+s^2*(L*T) ≤
      2*s^3*H+T*Real.exp (c*T)*s^5*H^2 := by
    dsimp [L]
    have hsq : s^2*H≤s^3*H := by
      apply mul_le_mul_of_nonneg_right _ hH
      nlinarith [mul_nonneg (sq_nonneg s) (show 0≤s-1 by linarith)]
    nlinarith
  calc
    _ ≤ s^2*H+s^2*(s*H)+s^2*(L*T) := by linarith
    _ ≤ _ := hfinal
    _ = _ := by rw [hHsq]; dsimp [H,C]; ring

def negSquare (x : ℝ) : ℝ := (min x 0)^2

theorem negSquare_deriv (x : ℝ) : HasDerivAt negSquare (2*min x 0) x := by
  by_cases hx : x<0
  · rw [min_eq_left hx.le]
    have he : (fun y : ℝ=>y^2) =ᶠ[𝓝 x] negSquare := by
      filter_upwards [Iio_mem_nhds hx] with y hy
      exact (congrArg (fun z : ℝ=>z^2) (min_eq_left hy.le)).symm
    have hp : HasDerivAt (fun y : ℝ=>y^2) (2*x) x := by simpa using hasDerivAt_pow 2 x
    exact hp.congr_of_eventuallyEq he.symm
  · by_cases hx' : 0<x
    · rw [min_eq_right hx'.le,mul_zero]
      have he : (fun _ : ℝ=>(0:ℝ)) =ᶠ[𝓝 x] negSquare := by
        filter_upwards [Ioi_mem_nhds hx'] with y hy
        have hy' : 0<y := hy
        simp [negSquare,min_eq_right hy'.le]
      exact (hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq he.symm
    · have hz : x=0 := by linarith
      subst x
      simp only [min_self,mul_zero]
      rw [hasDerivAt_iff_tendsto_slope_zero]
      simp only [zero_add,negSquare,min_self,smul_eq_mul]
      norm_num only [zero_pow,sub_zero]
      have hlim : Tendsto (fun t : ℝ=>|t|) (𝓝[≠] (0:ℝ)) (𝓝 0) := by
        have hc : ContinuousAt (fun t : ℝ=>|t|) 0 := continuous_abs.continuousAt
        have hh := hc.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ 𝓝 0)
        simpa using hh
      apply squeeze_zero_norm _ hlim
      intro t
      by_cases ht : t≤0
      · rw [min_eq_left ht]
        by_cases he : t=0
        · simp [he]
        · rw [show t⁻¹*t^2=t by field_simp]
          rw [Real.norm_eq_abs]
      · have ht' : 0<t := lt_of_not_ge ht
        simp [min_eq_right ht'.le]

theorem min_zero_mul_self (x : ℝ) : min x 0*x=(min x 0)^2 := by
  by_cases h : x≤0
  · rw [min_eq_left h,pow_two]
  · rw [min_eq_right (le_of_not_ge h),zero_mul,zero_pow (by decide)]

theorem cooperative_nonnegative {a T Q : ℝ} {q u v : ℝ→ℝ}
    (ha : 0≤a) (hQ : 0≤Q) (hq : ∀ t∈Icc 0 T,0≤q t ∧ q t≤Q)
    (hu : ∀ t∈Icc 0 T,HasDerivAt u (a*(v t-u t)) t)
    (hv : ∀ t∈Icc 0 T,HasDerivAt v (q t*u t-v t) t)
    (hu0 : 0≤u 0) (hv0 : 0≤v 0) :
    ∀ t∈Icc 0 T,0≤u t ∧ 0≤v t := by
  let E : ℝ→ℝ := fun t=>negSquare (u t)+negSquare (v t)
  let E' : ℝ→ℝ := fun t=>2*min (u t) 0*(a*(v t-u t))+2*min (v t) 0*(q t*u t-v t)
  have hder (t : ℝ) (ht : t∈Icc 0 T) : HasDerivAt E (E' t) t := by
    exact ((negSquare_deriv (u t)).comp t (hu t ht)).add ((negSquare_deriv (v t)).comp t (hv t ht))
  have hrate (t : ℝ) (ht : t∈Icc 0 T) : E' t≤(a+Q)*E t := by
    let x := min (u t) 0
    let y := min (v t) 0
    have hx : x≤0 := min_le_right _ _
    have hy : y≤0 := min_le_right _ _
    have hxu : x≤u t := min_le_left _ _
    have hyv : y≤v t := min_le_left _ _
    have h1 : x*v t≤x*y := mul_le_mul_of_nonpos_left hyv hx
    have h2 : y*u t≤y*x := mul_le_mul_of_nonpos_left hxu hy
    have h3 : x*u t=x^2 := min_zero_mul_self _
    have h4 : y*v t=y^2 := min_zero_mul_self _
    have hq0 := (hq t ht).1
    have hqQ := (hq t ht).2
    have hxy : 0≤x*y := mul_nonneg_of_nonpos_of_nonpos hx hy
    have hcross : 2*x*y≤x^2+y^2 := by nlinarith [sq_nonneg (x-y)]
    have h5 := mul_le_mul_of_nonneg_left h1 ha
    have h6 := mul_le_mul_of_nonneg_left h2 hq0
    have h7 := mul_le_mul_of_nonneg_right hqQ hxy
    have h8 := mul_le_mul_of_nonneg_left hcross (show 0≤a+Q by positivity)
    change 2*x*(a*(v t-u t))+2*y*(q t*u t-v t)≤(a+Q)*(x^2+y^2)
    nlinarith [congrArg (fun z=>a*z) h3,congrArg (fun z : ℝ=>z) h4,
      mul_nonneg ha (sq_nonneg x),sq_nonneg y]
  have hE0 : E 0=0 := by simp [E,negSquare,min_eq_right hu0,min_eq_right hv0]
  intro t ht
  have hh := scalar_exp_upper hder hrate t ht
  rw [hE0,zero_mul] at hh
  change (min (u t) 0)^2+(min (v t) 0)^2≤0 at hh
  have hu' : min (u t) 0=0 := by nlinarith [sq_nonneg (min (u t) 0),sq_nonneg (min (v t) 0)]
  have hv' : min (v t) 0=0 := by nlinarith [sq_nonneg (min (u t) 0),sq_nonneg (min (v t) 0)]
  exact ⟨by simpa [hu'] using min_le_left (u t) 0,by simpa [hv'] using min_le_left (v t) 0⟩

theorem scalar_exp_lower {f f' : ℝ→ℝ} {T C : ℝ}
    (hd : ∀ t∈Icc 0 T,HasDerivAt f (f' t) t)
    (hl : ∀ t∈Icc 0 T,C*f t≤f' t) :
    ∀ t∈Icc 0 T,f 0*Real.exp (C*t)≤f t := by
  have h := scalar_exp_upper (f := fun x=>-f x) (f' := fun x=>-f' x)
    (C := C) (fun x hx=>(hd x hx).neg) (fun x hx=>by linarith [hl x hx])
  intro t ht
  have hh := h t ht
  linarith

theorem shifted_exp_lower {f f' : ℝ→ℝ} {t0 T C : ℝ} (ht0 : t0≤T)
    (hd : ∀ t∈Icc t0 T,HasDerivAt f (f' t) t)
    (hl : ∀ t∈Icc t0 T,C*f t≤f' t) :
    f t0*Real.exp (C*(T-t0))≤f T := by
  let g : ℝ→ℝ := fun x=>f (x+t0)
  let g' : ℝ→ℝ := fun x=>f' (x+t0)
  have hmem (x : ℝ) (hx : x∈Icc 0 (T-t0)) : x+t0∈Icc t0 T := by
    exact ⟨by linarith [hx.1],by linarith [hx.2]⟩
  have hg (x : ℝ) (hx : x∈Icc 0 (T-t0)) : HasDerivAt g (g' x) x := by
    simpa only [g,g',mul_one] using (hd (x+t0) (hmem x hx)).comp x ((hasDerivAt_id x).add_const t0)
  have h := scalar_exp_lower hg (fun x hx=>hl (x+t0) (hmem x hx)) (T-t0) ⟨by linarith,le_rfl⟩
  simpa [g] using h

theorem first_coordinate_lower {a T ε : ℝ} {u v : ℝ→ℝ}
    (ha : 0≤a) (hv : ∀ t∈Icc 0 T,0≤v t)
    (hu : ∀ t∈Icc 0 T,HasDerivAt u (a*(v t-u t)) t) (hu0 : u 0=ε) :
    ∀ t∈Icc 0 T,ε*Real.exp (-a*t)≤u t := by
  intro t ht
  rw [←hu0]
  exact scalar_exp_lower hu (C := -a) (fun x hx=>by nlinarith [mul_nonneg ha (hv x hx)]) t ht

theorem cooperative_amplification {a Q m t0 T ε ell : ℝ} {q u v : ℝ→ℝ}
    (ha : 0<a) (_hm : 0<m) (hell : 0<ell) (hellsq : ell^2=a*m)
    (ht0 : 0≤t0) (htT : t0≤T) (hε : 0≤ε) (hQ : 0≤Q)
    (hq : ∀ t∈Icc 0 T,0≤q t ∧ q t≤Q)
    (hqlow : ∀ t∈Icc t0 T,m≤q t)
    (hu : ∀ t∈Icc 0 T,HasDerivAt u (a*(v t-u t)) t)
    (hv : ∀ t∈Icc 0 T,HasDerivAt v (q t*u t-v t) t)
    (hu0 : u 0=ε) (hv0 : v 0=0) :
    ε*Real.exp (-a*t0+(ell-max a 1)*(T-t0))≤u T+(a/ell)*v T := by
  have hnon := cooperative_nonnegative ha.le hQ hq hu hv (by rwa [hu0]) (by rw [hv0])
  have hfirst := first_coordinate_lower ha.le (fun t ht=>(hnon t ht).2) hu hu0 t0 ⟨ht0,htT⟩
  let d := max a 1
  let H : ℝ→ℝ := fun t=>u t+(a/ell)*v t
  let H' : ℝ→ℝ := fun t=>a*(v t-u t)+(a/ell)*(q t*u t-v t)
  have hder (t : ℝ) (ht : t∈Icc t0 T) : HasDerivAt H (H' t) t := by
    have ht' : t∈Icc 0 T := ⟨ht0.trans ht.1,ht.2⟩
    exact (hu t ht').add ((hv t ht').const_mul _)
  have hrate (t : ℝ) (ht : t∈Icc t0 T) : (ell-d)*H t≤H' t := by
    have ht' : t∈Icc 0 T := ⟨ht0.trans ht.1,ht.2⟩
    obtain ⟨hup,hvp⟩ := hnon t ht'
    have hd1 : a≤d := le_max_left _ _
    have hd2 : 1≤d := le_max_right _ _
    have hcoeff : ell=(a/ell)*m := by
      field_simp
      nlinarith
    have hcoeff' : ell*(a/ell)=a := by field_simp
    have h1 := mul_le_mul_of_nonneg_left (hqlow t ht) (show 0≤a/ell*u t by positivity)
    have h2 := mul_le_mul_of_nonneg_right hd1 hup
    have h3 := mul_le_mul_of_nonneg_right hd2 (show 0≤a/ell*v t by positivity)
    unfold H H'
    nlinarith [congrArg (fun z=>z*u t) hcoeff,congrArg (fun z=>z*v t) hcoeff']
  have hlow := shifted_exp_lower htT hder hrate
  have hH0 : ε*Real.exp (-a*t0)≤H t0 := by
    unfold H
    have hvp := (hnon t0 ⟨ht0,htT⟩).2
    have hp : 0≤a/ell*v t0 := by positivity
    linarith
  have hmul := mul_le_mul_of_nonneg_right hH0 (Real.exp_nonneg ((ell-d)*(T-t0)))
  have hh := hmul.trans hlow
  rw [mul_assoc,←Real.exp_add] at hh
  exact hh

theorem feedback_axis_negative {a b c T z g0 r : ℝ} {G u v w : ℝ→ℝ}
    (hc : 0≤c) (_hz : 0<z) (hg0 : 0<g0) (_hr : 0≤r)
    (hG : ∀ t∈Icc 0 T,g0≤G t)
    (hphysical : ∀ t∈Icc 0 T,(G t*u t)^2+(G t*v t)^2≤r^2)
    (hsmall : Real.exp (c*T)*r^2/(2*g0)*T≤z/2)
    (h : ODEOn a b c G u v w T) (hw0 : w 0= -z) :
    ∀ t∈Icc 0 T,w t≤-(z/2)*Real.exp (-c*t) := by
  intro t ht
  let L := Real.exp (c*T)*r^2/(2*g0)
  let f : ℝ→ℝ := fun x=>Real.exp (c*x)*w x+z
  have hf0 : f 0=0 := by simp [f,hw0]
  have hder : ∀ τ∈Icc 0 T,HasDerivAt f (Real.exp (c*τ)*G τ*u τ*v τ) τ :=
    fun τ hτ=>integrating_factor_derivative h τ hτ
  have hderb : ∀ τ∈Icc 0 T,|Real.exp (c*τ)*G τ*u τ*v τ|≤L := by
    intro τ hτ
    have hGt : 0<G τ := hg0.trans_le (hG τ hτ)
    have hphys := hphysical τ hτ
    let x := G τ*u τ
    let y := G τ*v τ
    have hxy : |x*y|≤r^2/2 := by
      rw [abs_mul]
      have hh : 2*|x| * |y|≤x^2+y^2 := by nlinarith [sq_nonneg (|x|-|y|),sq_abs x,sq_abs y]
      change x^2+y^2≤r^2 at hphys
      linarith
    have he : Real.exp (c*τ)*G τ*u τ*v τ=Real.exp (c*τ)*(x*y)/G τ := by
      dsimp [x,y]
      field_simp
    rw [he,abs_div,abs_mul,abs_of_pos (Real.exp_pos _),abs_of_pos hGt]
    have hmono := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hτ.2 hc)
    calc
      _ ≤ Real.exp (c*T)*(r^2/2)/g0 := by
        exact (div_le_div_of_nonneg_right (mul_le_mul hmono hxy (abs_nonneg _) (Real.exp_nonneg _)) hGt.le).trans
          (div_le_div_of_nonneg_left (by positivity) hg0 (hG τ hτ))
      _ = L := by dsimp [L]; ring
  have hb := abs_growth_bound hder hderb t ht
  rw [hf0,sub_zero] at hb
  have hL : 0≤L := by dsimp [L]; positivity
  have hL' : L*T≤z/2 := hsmall
  have hh : f t≤z/2 := (le_abs_self _).trans (hb.trans ((mul_le_mul_of_nonneg_left ht.2 hL).trans hL'))
  have hfw : Real.exp (c*t)*w t≤-(z/2) := by dsimp [f] at hh; linarith
  have hmul := mul_le_mul_of_nonneg_left hfw (Real.exp_nonneg (-c*t))
  rw [←mul_assoc,←Real.exp_add,show -c*t+c*t=0 by ring,Real.exp_zero,one_mul] at hmul
  linarith

theorem nonlinear_threshold_reached {a b c T t0 z ε g0 r S M ell : ℝ}
    {G u v w : ℝ→ℝ}
    (ha : 0<a) (hb : 0≤b) (hc : 0≤c) (hz : 0<z) (he : 0<ε) (he1 : ε≤1)
    (hg0 : 0<g0) (hr : 0≤r) (ht0 : 0≤t0) (htT : t0≤T) (hM : 0<M)
    (hG : ∀ t∈Icc 0 T,g0≤G t ∧ G t≤S)
    (hhigh : ∀ t∈Icc t0 T,M≤G t)
    (hsmall : Real.exp (c*T)*r^2/(2*g0)*T≤z/2)
    (hell : 0<ell) (hellsq : ell^2=a*((z/2)*Real.exp (-c*T))*M)
    (h : ODEOn a b c G u v w T)
    (hu0 : u 0=ε) (hv0 : v 0=0) (hw0 : w 0= -z)
    (hamplify : r*(1+a/ell)<M*ε*Real.exp (-a*t0+(ell-max a 1)*(T-t0))) :
    ∃ t∈Icc 0 T,r^2≤(G t*u t)^2+(G t*v t)^2 := by
  by_contra! hn
  have hT : 0≤T := ht0.trans htT
  have hTmem : T∈Icc 0 T := ⟨hT,le_rfl⟩
  have hS : 0≤S := (hg0.trans_le ((hG T hTmem).1.trans (hG T hTmem).2)).le
  let k := (z/2)*Real.exp (-c*T)
  let q : ℝ→ℝ := fun t=>b-G t*w t
  let R := (1+z)*Real.exp ((a+b)*T/2)
  have hk : 0<k := by dsimp [k]; positivity
  have hR : 0≤R := by dsimp [R]; positivity
  have hwneg := feedback_axis_negative hc hz hg0 hr (fun t ht=>(hG t ht).1)
    (fun t ht=>(hn t ht).le) hsmall h hw0
  have hwk (t : ℝ) (ht : t∈Icc 0 T) : w t≤ -k := by
    have hm : Real.exp (-c*T)≤Real.exp (-c*t) :=
      Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left ht.2 (by linarith))
    have hh := mul_le_mul_of_nonneg_left hm (show 0≤z/2 by positivity)
    dsimp [k]
    linarith [hwneg t ht]
  have hwb := uniform_axis_bound ha.le hb hc hz.le he.le he1 h hu0 hv0 hw0
  have hq : ∀ t∈Icc 0 T,0≤q t ∧ q t≤b+S*R := by
    intro t ht
    have hGt : 0≤G t := (hg0.trans_le (hG t ht).1).le
    have hlow := hwk t ht
    have hG' := (hG t ht).2
    have hw' : |w t|≤R := hwb t ht
    have hlow' := mul_le_mul_of_nonneg_left hlow hGt
    have hupper := mul_le_mul hG' hw' (abs_nonneg _) hS
    have hwabs := mul_le_mul_of_nonneg_left (neg_le_abs (w t)) hGt
    unfold q
    constructor
    · nlinarith
    · nlinarith
  have hqlow : ∀ t∈Icc t0 T,k*M≤q t := by
    intro t ht
    have ht' : t∈Icc 0 T := ⟨ht0.trans ht.1,ht.2⟩
    have hGt : 0≤G t := (hg0.trans_le (hG t ht').1).le
    have hlow := mul_le_mul_of_nonneg_left (hwk t ht') hGt
    have hhigh' := mul_le_mul_of_nonneg_left (hhigh t ht) hk.le
    unfold q
    nlinarith
  have hu : ∀ t∈Icc 0 T,HasDerivAt u (a*(v t-u t)) t := fun t ht=>(h t ht).1
  have hv : ∀ t∈Icc 0 T,HasDerivAt v (q t*u t-v t) t := fun t ht=>(h t ht).2.1
  have heq : ell^2=a*(k*M) := by dsimp [k]; rw [←mul_assoc]; exact hellsq
  have hamp := cooperative_amplification ha (mul_pos hk hM) hell heq ht0 htT he.le
    (show 0≤b+S*R by positivity) hq hqlow hu hv hu0 hv0
  have hexp : 0≤ε*Real.exp (-a*t0+(ell-max a 1)*(T-t0)) := by positivity
  have hGT : 0≤G T := (hg0.trans_le (hG T hTmem).1).le
  have hmul := mul_le_mul (hhigh T ⟨htT,le_rfl⟩) hamp hexp hGT
  have hphys := hn T hTmem
  have h1 : G T*u T≤r := by nlinarith [sq_nonneg (G T*v T)]
  have h2 : G T*v T≤r := by nlinarith [sq_nonneg (G T*u T)]
  have h2' := mul_le_mul_of_nonneg_left h2 (show 0≤a/ell by positivity)
  nlinarith

#print axioms scalar_exp_upper
#print axioms lorenz_energy_derivative
#print axioms lorenz_energy_bound
#print axioms weighted_derivative
#print axioms weighted_coefficient
#print axioms weighted_rate
#print axioms abs_growth_bound
#print axioms axis_solution
#print axioms weighted_transverse_bounds
#print axioms uniform_axis_bound
#print axioms integrating_factor_derivative
#print axioms nonlinear_upper_bound
#print axioms negSquare_deriv
#print axioms min_zero_mul_self
#print axioms cooperative_nonnegative
#print axioms scalar_exp_lower
#print axioms shifted_exp_lower
#print axioms first_coordinate_lower
#print axioms cooperative_amplification
#print axioms feedback_axis_negative
#print axioms nonlinear_threshold_reached

end
end LorenzPath
