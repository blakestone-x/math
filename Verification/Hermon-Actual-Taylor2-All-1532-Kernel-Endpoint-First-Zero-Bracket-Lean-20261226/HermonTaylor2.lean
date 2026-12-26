import HermonEuler
open MeasureTheory Set
open scoped Topology
namespace Hermon
set_option linter.unnecessarySeqFocus false
noncomputable def C3 (x : ℝ) (p : ℝ×ℝ) : ℝ×ℝ :=
  (-Real.exp (-x)*p.2,Real.exp (-x)*(1+x-x^2/2)*p.1)
noncomputable def D3 (x : ℝ) (p : ℝ×ℝ) : ℝ×ℝ := B3 x p+A3 x (A3 x p)
theorem D3_norm_le (x : ℝ) (hx : x∈Icc (0:ℝ) 2) (p : ℝ×ℝ) : ‖D3 x p‖ ≤ 2*‖p‖ := by
  exact (norm_add_le _ _).trans (by linarith [B3_norm_le x hx p,A3_norm_le x hx.1 p,A3_norm_le x hx.1 (A3 x p)])
theorem C3_norm_le (x : ℝ) (hx : x∈Icc (0:ℝ) 2) (p : ℝ×ℝ) : ‖C3 x p‖ ≤ 2*‖p‖ := by
  have he := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx.1)
  have hp := (Real.exp_pos (-x)).le
  have hq : |1+x-x^2/2| ≤ 2 := by
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg (x-1),mul_nonneg hx.1 (show 0≤2-x by linarith [hx.2])]
  simp only [C3,Prod.norm_def,Real.norm_eq_abs,abs_mul,abs_neg,abs_of_nonneg hp]
  apply max_le
  · have h1 := (mul_le_of_le_one_left (abs_nonneg p.2) he).trans (le_max_right |p.1| |p.2|)
    have h0 : 0≤ max |p.1| |p.2| := le_trans (abs_nonneg _) (le_max_left _ _)
    linarith
  · have hm : Real.exp (-x)*|1+x-x^2/2|≤2 := (mul_le_of_le_one_left (abs_nonneg _) he).trans hq
    have h1 := mul_le_mul_of_nonneg_right hm (abs_nonneg p.1)
    exact h1.trans (mul_le_mul_of_nonneg_left (le_max_left _ _) (by norm_num))
theorem A3_derivative (p : ℝ→ℝ×ℝ) (p' : ℝ×ℝ) (x : ℝ)
    (hp : HasDerivAt p p' x) :
    HasDerivAt (fun t=>A3 t (p t)) (B3 x (p x)+A3 x p') x := by
  have he : HasDerivAt (fun z : ℝ => -Real.exp (-z)) (Real.exp (-x)) x := by
    convert ((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg).neg using 1 <;> simp
  have h1 : HasDerivAt (fun t=>(p t).1) p'.1 x := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x hp
  have h2 : HasDerivAt (fun t=>(p t).2) p'.2 x := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x hp
  exact (he.mul h2).prodMk ((A3_coeff_deriv x).mul h1)
theorem B3_derivative (p : ℝ→ℝ×ℝ) (p' : ℝ×ℝ) (x : ℝ)
    (hp : HasDerivAt p p' x) :
    HasDerivAt (fun t=>B3 t (p t)) (C3 x (p x)+B3 x p') x := by
  have he : HasDerivAt (fun z : ℝ => Real.exp (-z)) (-Real.exp (-x)) x := by
    convert (Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg using 1 <;> simp
  have hb : HasDerivAt (fun z : ℝ => -Real.exp (-z)*(1-z^2/2)) (Real.exp (-x)*(1+x-x^2/2)) x := by
    convert he.neg.mul ((hasDerivAt_const x (1:ℝ)).sub (((hasDerivAt_id x).pow 2).div_const 2)) using 1 <;> simp <;> ring
  have h1 : HasDerivAt (fun t=>(p t).1) p'.1 x := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x hp
  have h2 : HasDerivAt (fun t=>(p t).2) p'.2 x := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x hp
  exact (he.mul h2).prodMk (hb.mul h1)
theorem D3_second_derivative (u v : ℝ→ℝ) (hODE : ODE 0 u v) (x : ℝ) (hx : 0≤x) :
    HasDerivAt (fun t=>A3 t (v t,w3 u v t)) (D3 x (v x,w3 u v x)) x := by
  exact A3_derivative _ _ _ ((w3_derivatives u v hODE x hx).1.prodMk (w3_derivatives u v hODE x hx).2)
theorem D3_third_bound (u v : ℝ→ℝ) (hODE : ODE 0 u v) (x : ℝ) (hx : x∈Icc (0:ℝ) 2) :
    ‖deriv (fun t=>D3 t (v t,w3 u v t)) x‖ ≤ 6*Real.exp 2 := by
  let y : ℝ→ℝ×ℝ := fun t=>(v t,w3 u v t)
  let p := y x
  have hd : HasDerivAt y (A3 x p) x := (w3_derivatives u v hODE x hx.1).1.prodMk (w3_derivatives u v hODE x hx.1).2
  have hh := (B3_derivative y _ x hd).add (A3_derivative (fun t=>A3 t (y t)) _ x (A3_derivative y _ x hd))
  change HasDerivAt (fun t=>D3 t (y t)) _ x at hh
  rw [hh.deriv]
  have hyn : ‖p‖ ≤ Real.exp 2 := c3_solution_norm u v hODE x hx
  have hA := A3_norm_le x hx.1 p
  have hB := B3_norm_le x hx p
  have hC := C3_norm_le x hx p
  have hB2 := B3_norm_le x hx (A3 x p)
  have hAD := A3_norm_le x hx.1 (D3 x p)
  have hD := D3_norm_le x hx p
  apply (norm_add_le _ _).trans
  have h1 := norm_add_le (C3 x p) (B3 x (A3 x p))
  have h2 := norm_add_le (B3 x (A3 x p)) (A3 x (B3 x p+A3 x (A3 x p)))
  change ‖C3 x p+B3 x (A3 x p)‖+‖B3 x (A3 x p)+A3 x (B3 x p+A3 x (A3 x p))‖ ≤ _
  change ‖A3 x (B3 x p+A3 x (A3 x p))‖ ≤ ‖D3 x p‖ at hAD
  linarith
theorem D3_lipschitz (u v : ℝ→ℝ) (hODE : ODE 0 u v) (a b : ℝ)
    (ha : a∈Icc (0:ℝ) 2) (hb : b∈Icc (0:ℝ) 2) :
    ‖D3 b (v b,w3 u v b)-D3 a (v a,w3 u v a)‖ ≤ 6*Real.exp 2*‖b-a‖ := by
  apply Convex.norm_image_sub_le_of_norm_deriv_le _ (D3_third_bound u v hODE) (convex_Icc _ _) ha hb
  intro x hx
  let y : ℝ→ℝ×ℝ := fun t=>(v t,w3 u v t)
  have hd := (w3_derivatives u v hODE x hx.1).1.prodMk (w3_derivatives u v hODE x hx.1).2
  exact ((B3_derivative y _ x hd).add (A3_derivative (fun t=>A3 t (y t)) _ x (A3_derivative y _ x hd))).differentiableAt
theorem integral_bound_power {f f' : ℝ→ℝ×ℝ} (a b C : ℝ) (k : ℕ)
    (hab : a≤b) (hf : Continuous f') (hd : ∀ x∈Icc a b, HasDerivAt f (f' x) x)
    (hbound : ∀ x∈Icc a b, ‖f' x‖≤C*(x-a)^k) :
    ‖f b-f a‖ ≤ C*(b-a)^(k+1)/(k+1) := by
  have he := intervalIntegral.integral_eq_sub_of_hasDerivAt (f:=f) (f':=f')
    (fun x hx => hd x (by simpa [uIcc_of_le hab] using hx)) (hf.intervalIntegrable a b)
  rw [←he]
  refine (intervalIntegral.norm_integral_le_integral_norm hab).trans ?_
  have hg : Continuous (fun x : ℝ=>C*(x-a)^k) := by fun_prop
  have hh := intervalIntegral.integral_mono_on (μ:=volume) hab (hf.norm.intervalIntegrable a b) (hg.intervalIntegrable a b) hbound
  apply hh.trans
  have hp := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f:=fun x : ℝ=>C*(x-a)^(k+1)/(k+1)) (f':=fun x=>C*(x-a)^k)
    (fun x _=>by
      convert ((((hasDerivAt_id x).sub_const a).pow (k+1)).const_mul C).div_const (k+1) using 1
      push_cast
      simp only [id_eq, Nat.add_sub_cancel, mul_one]
      field_simp [show (k:ℝ)+1≠0 by positivity])
    (hg.intervalIntegrable a b)
  rw [hp]
  simp
theorem taylor2_local (u v : ℝ→ℝ) (hODE : ODE 0 u v) (a b : ℝ)
    (ha : 0≤a) (hab : a≤b) (hb : b≤2) :
    ‖(v b,w3 u v b)-(v a,w3 u v a)-(b-a) • A3 a (v a,w3 u v a)-((b-a)^2/2) • D3 a (v a,w3 u v a)‖ ≤ Real.exp 2*(b-a)^3 := by
  let y : ℝ→ℝ×ℝ := fun t=>(v t,w3 u v t)
  let F : ℝ→ℝ×ℝ := fun t=>A3 t (y t)
  let D : ℝ→ℝ×ℝ := fun t=>D3 t (y t)
  have hw : Continuous (w3 u v) := hODE.2.2.1.add ((continuous_const.add continuous_id).mul hODE.2.2.2.1)
  have hy : Continuous y := hODE.2.2.2.1.prodMk hw
  have hf : Continuous F := by unfold F A3; fun_prop
  have hd : Continuous D := by unfold D D3 A3 B3; fun_prop
  let g : ℝ→ℝ×ℝ := fun t=>F t-(t-a) • D a
  let g' : ℝ→ℝ×ℝ := fun t=>D t-D a
  have hg' : Continuous g' := hd.sub continuous_const
  have hgderiv : ∀ x∈Icc a b, HasDerivAt g (g' x) x := by
    intro x hx
    convert (D3_second_derivative u v hODE x (ha.trans hx.1)).sub (((hasDerivAt_id x).sub_const a).smul_const (D a)) using 1
    simp [g',D,y]
  have hbound1 : ∀ t∈Icc a b, ‖F t-F a-(t-a) • D a‖ ≤ 3*Real.exp 2*(t-a)^2 := by
    intro t ht
    have h := integral_bound_power (f:=g) (f':=g') a t (6*Real.exp 2) 1 ht.1 hg'
      (fun x hx=>hgderiv x ⟨hx.1,hx.2.trans ht.2⟩)
      (fun x hx=>by
        have hh := D3_lipschitz u v hODE a x ⟨ha,hab.trans hb⟩ ⟨ha.trans hx.1,hx.2.trans (ht.2.trans hb)⟩
        simpa [g',D,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hx.1)] using hh)
    have he : g t-g a=F t-F a-(t-a) • D a := by unfold g; simp; abel
    rw [he] at h
    exact h.trans (by ring_nf; rfl)
  let z : ℝ→ℝ×ℝ := fun t=>y t-(t-a) • F a-((t-a)^2/2) • D a
  let z' : ℝ→ℝ×ℝ := fun t=>F t-F a-(t-a) • D a
  have hz' : Continuous z' := (hf.sub continuous_const).sub ((continuous_id.sub continuous_const).smul continuous_const)
  have hzderiv : ∀ x∈Icc a b, HasDerivAt z (z' x) x := by
    intro x hx
    have hh := (w3_derivatives u v hODE x (ha.trans hx.1))
    have hpoly : HasDerivAt (fun t : ℝ=>(t-a)^2/2) (x-a) x := by
      convert (((hasDerivAt_id x).sub_const a).pow 2).div_const 2 using 1 <;> simp <;> ring
    convert ((hh.1.prodMk hh.2).sub (((hasDerivAt_id x).sub_const a).smul_const (F a))).sub (hpoly.smul_const (D a)) using 1
    simp [z',F,y,A3]
  have h := integral_bound_power (f:=z) (f':=z') a b (3*Real.exp 2) 2 hab hz' hzderiv hbound1
  have he : z b-z a=y b-y a-(b-a) • F a-((b-a)^2/2) • D a := by unfold z; simp; abel
  rw [he] at h
  exact h.trans (by ring_nf; rfl)
theorem A3_add (x : ℝ) (p q : ℝ×ℝ) : A3 x (p+q)=A3 x p+A3 x q := by ext <;> simp [A3] <;> ring
theorem B3_sub (x : ℝ) (p q : ℝ×ℝ) : B3 x p-B3 x q=B3 x (p-q) := by ext <;> simp [B3] <;> ring
theorem D3_sub (x : ℝ) (p q : ℝ×ℝ) : D3 x p-D3 x q=D3 x (p-q) := by
  unfold D3
  rw [show B3 x p+A3 x (A3 x p)-(B3 x q+A3 x (A3 x q))=(B3 x p-B3 x q)+(A3 x (A3 x p)-A3 x (A3 x q)) by abel]
  rw [B3_sub,A3_sub,A3_sub]
noncomputable def taylorStep (h x : ℝ) (p : ℝ×ℝ) : ℝ×ℝ :=
  p+h • A3 x p+(h^2/2) • D3 x p
noncomputable def taylorAt (h : ℝ) : ℕ→ℝ×ℝ
| 0 => (1,1)
| n+1 => taylorStep h (n*h) (taylorAt h n)
theorem taylorStep_sub (h x : ℝ) (p q : ℝ×ℝ) :
    taylorStep h x p-taylorStep h x q=taylorStep h x (p-q) := by
  unfold taylorStep
  rw [←A3_sub,←D3_sub]
  module
theorem taylorStep_norm (h x : ℝ) (hh : 0≤h) (hx : x∈Icc (0:ℝ) 2) (p : ℝ×ℝ) :
    ‖taylorStep h x p‖ ≤ (1+h+h^2)*‖p‖ := by
  unfold taylorStep
  have h1 := norm_add_le p (h • A3 x p)
  have h2 := norm_add_le (p+h • A3 x p) ((h^2/2) • D3 x p)
  rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hh] at h1
  rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity : 0≤h^2/2)] at h2
  linarith [mul_le_mul_of_nonneg_left (A3_norm_le x hx.1 p) hh,
    mul_le_mul_of_nonneg_left (D3_norm_le x hx p) (by positivity : 0≤h^2/2)]
theorem taylorAt_global_error (u v : ℝ→ℝ) (hODE : ODE 0 u v) (h : ℝ) (hh : 0≤h) (n : ℕ)
    (hn : (n:ℝ)*h≤2) :
    ‖(v (n*h),w3 u v (n*h))-taylorAt h n‖ ≤ h^2*Real.exp 2*((1+h+h^2)^n-1) := by
  induction n with
  | zero => simp [taylorAt,hODE.2.1,w3_initial u v hODE]
  | succ n ih =>
    let a : ℝ := n*h
    let b : ℝ := (n+1)*h
    let y : ℝ→ℝ×ℝ := fun x=>(v x,w3 u v x)
    let e := y a-taylorAt h n
    have ha : 0≤a := by unfold a; positivity
    have hb : b≤2 := by simpa [b,Nat.cast_succ] using hn
    have hab : b=a+h := by unfold a b; ring
    have hba : b-a=h := by linarith
    have hatb : a≤b := by linarith
    have he := ih (hatb.trans hb)
    change ‖e‖≤ _ at he
    have hlocal := taylor2_local u v hODE a b ha hatb hb
    rw [hba] at hlocal
    have hloc : ‖y b-taylorStep h a (y a)‖≤Real.exp 2*h^3 := by
      have heq : y b-taylorStep h a (y a)=y b-y a-h • A3 a (y a)-(h^2/2) • D3 a (y a) := by unfold taylorStep; abel
      rw [heq]
      exact hlocal
    have hcalc : y b-taylorAt h (n+1)=(y b-taylorStep h a (y a))+taylorStep h a e := by
      rw [taylorAt,←taylorStep_sub]
      dsimp [e,a]
      abel
    change ‖y ((↑(n+1):ℝ)*h)-taylorAt h (n+1)‖≤_
    rw [Nat.cast_succ]
    change ‖y b-taylorAt h (n+1)‖≤_
    rw [hcalc]
    calc
      _ ≤ ‖y b-taylorStep h a (y a)‖+‖taylorStep h a e‖ := norm_add_le _ _
      _ ≤ Real.exp 2*h^3+(1+h+h^2)*‖e‖ := add_le_add hloc (taylorStep_norm h a hh ⟨ha,hatb.trans hb⟩ e)
      _ ≤ Real.exp 2*h^3+(1+h+h^2)*(h^2*Real.exp 2*((1+h+h^2)^n-1)) :=
        add_le_add_right (mul_le_mul_of_nonneg_left he (show 0≤1+h+h^2 by positivity)) _
      _ ≤ _ := by
        rw [pow_succ (1+h+h^2) n]
        nlinarith [mul_nonneg (Real.exp_pos 2).le (pow_nonneg hh 4)]
theorem taylorAt_error_1e3 (u v : ℝ→ℝ) (hODE : ODE 0 u v) (n : ℕ) (hn : n≤2000) :
    ‖(v ((n:ℝ)/1000),w3 u v ((n:ℝ)/1000))-taylorAt (1/1000) n‖ < 0.0002 := by
  have hn' : (n:ℝ)≤2000 := by exact_mod_cast hn
  have h := taylorAt_global_error u v hODE (1/1000) (by norm_num) n (by linarith)
  have he : (1+1/1000+(1/1000:ℝ)^2)^n ≤ Real.exp 3 := by
    have hex := Real.add_one_le_exp (1/1000+(1/1000:ℝ)^2)
    have hp := pow_le_pow_left₀ (by norm_num : 0≤1+1/1000+(1/1000:ℝ)^2) (by linarith : 1+1/1000+(1/1000:ℝ)^2≤Real.exp (1/1000+(1/1000:ℝ)^2)) n
    rw [←Real.exp_nat_mul] at hp
    exact hp.trans (Real.exp_le_exp.mpr (by linarith))
  have hE2 : Real.exp 2<8 := by
    rw [show (2:ℝ)=1+1 by norm_num,Real.exp_add]
    nlinarith [Real.exp_one_lt_d9,Real.exp_pos 1]
  have hE3 : Real.exp 3<21 := by
    rw [show (3:ℝ)=2+1 by norm_num,Real.exp_add]
    have hE2' : Real.exp 2<7.39 := by
      rw [show (2:ℝ)=1+1 by norm_num,Real.exp_add]
      nlinarith [Real.exp_one_lt_d9,Real.exp_pos 1]
    nlinarith [Real.exp_one_lt_d9,Real.exp_pos 1,Real.exp_pos 2]
  have hprod : Real.exp 2*(Real.exp 3-1)<160 := by nlinarith [Real.exp_pos 2,Real.exp_pos 3]
  have hx : (n:ℝ)/1000=n*(1/1000) := by ring
  rw [hx]
  refine h.trans_lt ?_
  have hle := mul_le_mul_of_nonneg_left (sub_le_sub_right he 1) (show 0≤(1/1000:ℝ)^2*Real.exp 2 by positivity)
  calc
    _ ≤ (1/1000:ℝ)^2*Real.exp 2*(Real.exp 3-1) := hle
    _ < _ := by nlinarith
#print axioms taylorAt_error_1e3
#print axioms taylorAt_global_error
#print axioms taylor2_local
#print axioms D3_third_bound
end Hermon
