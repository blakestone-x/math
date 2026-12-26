import HermonHierarchy
open MeasureTheory Set
set_option linter.unnecessarySeqFocus false
open scoped Topology
namespace Hermon
noncomputable def A3 (x : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (-Real.exp (-x)*p.2,(1-Real.exp (-x)*(x+x^2/2))*p.1)
theorem A3_norm_le (x : ℝ) (hx : 0 ≤ x) (p : ℝ × ℝ) : ‖A3 x p‖ ≤ ‖p‖ := by
  have he := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx)
  have hp := (Real.exp_pos (-x)).le
  have hq := (w3_coefficient_pos x hx).le
  have hq1 : 1-Real.exp (-x)*(x+x^2/2) ≤ 1 := by
    have := mul_nonneg hp (by positivity : 0 ≤ x+x^2/2)
    linarith
  simp only [A3, Prod.norm_def, Real.norm_eq_abs, abs_mul, abs_neg, abs_of_nonneg hp, abs_of_nonneg hq]
  exact max_le (le_trans (mul_le_of_le_one_left (abs_nonneg p.2) he) (le_max_right _ _))
    (le_trans (mul_le_of_le_one_left (abs_nonneg p.1) hq1) (le_max_left _ _))
theorem A3_sub (x : ℝ) (p q : ℝ × ℝ) : A3 x p - A3 x q = A3 x (p-q) := by
  ext <;> simp [A3] <;> ring
theorem c3_solution_norm (u v : ℝ→ℝ) (hODE : ODE 0 u v) :
    ∀ x ∈ Icc (0:ℝ) 2, ‖(v x,w3 u v x)‖ ≤ Real.exp 2 := by
  let y : ℝ→ℝ×ℝ := fun x => (v x,w3 u v x)
  have hd : ∀ x ≥ 0, HasDerivAt y (A3 x (y x)) x := by
    intro x hx
    exact (w3_derivatives u v hODE x hx).1.prodMk (w3_derivatives u v hODE x hx).2
  have hy : Continuous y := hODE.2.2.2.1.prodMk
    (hODE.2.2.1.add ((continuous_const.add continuous_id).mul hODE.2.2.2.1))
  have hz : ‖y 0‖ ≤ (1:ℝ) := by simp [y,hODE.2.1,w3_initial u v hODE,Prod.norm_def]
  have hh := norm_le_gronwallBound_of_norm_deriv_right_le
    (a:=0) (b:=2) (K:=1) (ε:=0) hy.continuousOn
    (fun x hx => (hd x hx.1).hasDerivWithinAt) hz
    (fun x hx => by simpa using A3_norm_le x hx.1 (y x))
  intro x hx
  have h := hh x hx
  rw [gronwallBound_ε0] at h
  simp only [one_mul,sub_zero] at h
  exact h.trans (Real.exp_le_exp.mpr hx.2)
theorem A3_coeff_deriv (x : ℝ) :
 HasDerivAt (fun z : ℝ => 1-Real.exp (-z)*(z+z^2/2)) (-Real.exp (-x)*(1-x^2/2)) x := by
  convert (hasDerivAt_const x (1:ℝ)).sub (((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg).mul ((hasDerivAt_id x).add (((hasDerivAt_id x).pow 2).div_const 2))) using 1 <;> simp <;> ring
noncomputable def B3 (x : ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (Real.exp (-x)*p.2,-Real.exp (-x)*(1-x^2/2)*p.1)
theorem B3_norm_le (x : ℝ) (hx : x ∈ Icc (0:ℝ) 2) (p : ℝ×ℝ) : ‖B3 x p‖ ≤ ‖p‖ := by
  have he := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx.1)
  have hp := (Real.exp_pos (-x)).le
  have hx2 : x^2 ≤ 4 := by nlinarith [mul_nonneg hx.1 (show 0≤2-x by linarith [hx.2])]
  have hq : |1-x^2/2| ≤ 1 := abs_le.mpr ⟨by linarith,by nlinarith⟩
  simp only [B3,Prod.norm_def,Real.norm_eq_abs,abs_mul,abs_neg,abs_of_nonneg hp]
  refine max_le (le_trans (mul_le_of_le_one_left (abs_nonneg p.2) he) (le_max_right _ _)) ?_
  exact le_trans (mul_le_of_le_one_left (abs_nonneg p.1) (mul_le_one₀ he (abs_nonneg _) hq)) (le_max_left _ _)
theorem c3_derivative_bound (u v : ℝ→ℝ) (hODE : ODE 0 u v) :
    ∀ x ∈ Icc (0:ℝ) 2, ‖deriv (fun z=>A3 z (v z,w3 u v z)) x‖ ≤ 2*Real.exp 2 := by
  intro x hx
  have hd := w3_derivatives u v hODE x hx.1
  have he : HasDerivAt (fun z : ℝ => -Real.exp (-z)) (Real.exp (-x)) x := by
    convert ((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg).neg using 1 <;> simp
  have h := (he.mul hd.2).prodMk ((A3_coeff_deriv x).mul hd.1)
  have heq : HasDerivAt (fun z=>A3 z (v z,w3 u v z)) (B3 x (v x,w3 u v x)+A3 x (A3 x (v x,w3 u v x))) x := by
    convert h using 1
  rw [heq.deriv]
  have hy := c3_solution_norm u v hODE x hx
  exact (norm_add_le _ _).trans (by linarith [B3_norm_le x hx (v x,w3 u v x),A3_norm_le x hx.1 (A3 x (v x,w3 u v x)),A3_norm_le x hx.1 (v x,w3 u v x)])
theorem c3_derivative_lipschitz (u v : ℝ→ℝ) (hODE : ODE 0 u v) (a b : ℝ)
    (ha : a∈Icc (0:ℝ) 2) (hb : b∈Icc (0:ℝ) 2) :
 ‖A3 b (v b,w3 u v b)-A3 a (v a,w3 u v a)‖ ≤ 2*Real.exp 2*‖b-a‖ := by
  apply Convex.norm_image_sub_le_of_norm_deriv_le _ (c3_derivative_bound u v hODE) (convex_Icc _ _) ha hb
  intro x hx
  have hd := w3_derivatives u v hODE x hx.1
  unfold A3
  exact (((Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg).neg.mul hd.2).prodMk
      ((A3_coeff_deriv x).mul hd.1) |>.differentiableAt
theorem c3_euler_local (u v : ℝ→ℝ) (hODE : ODE 0 u v) (a b : ℝ)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 2) :
 ‖(v b,w3 u v b)-(v a,w3 u v a)-(b-a) • A3 a (v a,w3 u v a)‖ ≤ Real.exp 2*(b-a)^2 := by
  let F : ℝ→ℝ×ℝ := fun x => A3 x (v x,w3 u v x)
  have hcont : Continuous F := by
    unfold F A3
    have hw : Continuous (w3 u v) := hODE.2.2.1.add ((continuous_const.add continuous_id).mul hODE.2.2.2.1)
    have hv := hODE.2.2.2.1
    fun_prop
  have hi : IntervalIntegrable F volume a b := hcont.intervalIntegrable a b
  have hf := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f:=fun x => (v x,w3 u v x)) (f':=F)
    (fun x hx => by
      rw [uIcc_of_le hab] at hx
      exact (w3_derivatives u v hODE x (ha.trans hx.1)).1.prodMk
        (w3_derivatives u v hODE x (ha.trans hx.1)).2) hi
  rw [← hf,←intervalIntegral.integral_const,←intervalIntegral.integral_sub hi intervalIntegrable_const]
  have hfi : Continuous (fun x=>F x-F a) := hcont.sub continuous_const
  have hli : Continuous (fun x : ℝ=>2*Real.exp 2*(x-a)) := by fun_prop
  refine (intervalIntegral.norm_integral_le_integral_norm hab).trans ?_
  have hbound := intervalIntegral.integral_mono_on (μ:=volume) hab (hfi.norm.intervalIntegrable a b) (hli.intervalIntegrable a b)
    (fun x hx => by
      have hh := c3_derivative_lipschitz u v hODE a x ⟨ha,hab.trans hb⟩ ⟨ha.trans hx.1,hx.2.trans hb⟩
      simpa [F,Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hx.1)] using hh)
  apply hbound.trans
  have he := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f:=fun x : ℝ=>Real.exp 2*(x-a)^2) (f':=fun x=>2*Real.exp 2*(x-a))
    (fun x _ => by
      convert (((hasDerivAt_id x).sub_const a).pow 2).const_mul (Real.exp 2) using 1 <;> simp <;> ring)
    (hli.intervalIntegrable a b)
  rw [he]
  simp
noncomputable def euler3 (h : ℝ) : ℕ → ℝ×ℝ
| 0 => (1,1)
| n+1 => euler3 h n+h • A3 (n*h) (euler3 h n)

theorem c3_euler_global (u v : ℝ→ℝ) (hODE : ODE 0 u v) (h : ℝ) (hh : 0 ≤ h) (n : ℕ)
    (hn : (n:ℝ)*h ≤ 2) :
 ‖(v (n*h),w3 u v (n*h))-euler3 h n‖ ≤ h*Real.exp 2*((1+h)^n-1) := by
  induction n with
  | zero => simp [euler3,hODE.2.1,w3_initial u v hODE]
  | succ n ih =>
    let a : ℝ := n*h
    let b : ℝ := (n+1)*h
    let y : ℝ→ℝ×ℝ := fun x => (v x,w3 u v x)
    let e := y a-euler3 h n
    have ha : 0≤a := by unfold a; positivity
    have hb : b≤2 := by simpa [b,Nat.cast_succ] using hn
    have hab : b=a+h := by unfold a b; ring
    have hba : b-a=h := by linarith
    have hatb : a≤b := by linarith
    have he : ‖e‖ ≤ h*Real.exp 2*((1+h)^n-1) := ih (hatb.trans hb)
    have hlocal := c3_euler_local u v hODE a b ha hatb hb
    rw [hba] at hlocal
    change ‖y b-y a-h • A3 a (y a)‖ ≤ Real.exp 2*h^2 at hlocal
    have hcalc : y b-euler3 h (n+1) =
      (y b-y a-h • A3 a (y a))+(e+h • A3 a e) := by
      rw [euler3, ← A3_sub]
      dsimp [a,e]
      module
    have hdelta : ‖e+h • A3 a e‖ ≤ (1+h)*‖e‖ := by
      have hnorm := A3_norm_le a ha e
      calc
       _ ≤ ‖e‖+‖h • A3 a e‖ := norm_add_le _ _
       _ = ‖e‖+h*‖A3 a e‖ := by rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hh]
       _ ≤ (1+h)*‖e‖ := by nlinarith [mul_le_mul_of_nonneg_left hnorm hh]
    change ‖y ((↑(n+1):ℝ)*h)-euler3 h (n+1)‖ ≤ _
    rw [Nat.cast_succ]
    change ‖y b-euler3 h (n+1)‖ ≤ _
    rw [hcalc]
    calc
      _ ≤ ‖y b-y a-h • A3 a (y a)‖+‖e+h • A3 a e‖ := norm_add_le _ _
      _ ≤ Real.exp 2*h^2+(1+h)*‖e‖ := add_le_add hlocal hdelta
      _ ≤ Real.exp 2*h^2+(1+h)*(h*Real.exp 2*((1+h)^n-1)) :=
        add_le_add_right (mul_le_mul_of_nonneg_left he (show 0≤1+h by linarith)) _
      _ = _ := by rw [pow_succ]; ring
theorem c3_euler_error_1e5 (u v : ℝ→ℝ) (hODE : ODE 0 u v) (n : ℕ) (hn : n ≤ 200000) :
 ‖(v (n/100000:ℝ),w3 u v (n/100000:ℝ))-euler3 (1/100000) n‖ < 0.000474 := by
  have hn' : (n:ℝ) ≤ 200000 := by exact_mod_cast hn
  have h := c3_euler_global u v hODE (1/100000) (by norm_num) n (by linarith)
  have he : (1+(1/100000:ℝ))^n ≤ Real.exp 2 := by
    have hex := Real.add_one_le_exp (1/100000:ℝ)
    have hp := pow_le_pow_left₀ (by norm_num : 0≤1+(1/100000:ℝ)) (by linarith : 1+(1/100000:ℝ)≤Real.exp (1/100000)) n
    rw [←Real.exp_nat_mul] at hp
    exact hp.trans (Real.exp_le_exp.mpr (by linarith))
  have hE : Real.exp 2 < 7.39 := by
    rw [show (2:ℝ)=1+1 by norm_num, Real.exp_add]
    nlinarith [Real.exp_one_lt_d9,Real.exp_pos 1]
  have hEE : Real.exp 2*(Real.exp 2-1) < 47.4 := by
    have hp := Real.exp_pos 2
    nlinarith
  have hx : (n:ℝ)/100000 = n*(1/100000) := by ring
  rw [hx]
  refine h.trans_lt ?_
  have hle := mul_le_mul_of_nonneg_left (sub_le_sub_right he 1) (show 0≤(1/100000:ℝ)*Real.exp 2 by positivity)
  calc
   _ ≤ 1/100000*Real.exp 2*(Real.exp 2-1) := hle
   _ < _ := by nlinarith
theorem c3_negative_after_firstZero_short (u v : ℝ→ℝ) (hODE : ODE 0 u v) (r a : ℝ)
    (hr : FirstZero v r) (hra : r<a) (ha : a-r ≤ 2/3) : v a < 0 := by
  let y : ℝ→ℝ×ℝ := fun x => (v x,w3 u v x)
  have hw : Continuous (w3 u v) := hODE.2.2.1.add ((continuous_const.add continuous_id).mul hODE.2.2.2.1)
  have hy : Continuous y := hODE.2.2.2.1.prodMk hw
  have hu : 0 < u r := u_pos_before_zero 0 u v hODE r hr.1 hr.2.2 r ⟨hr.1,le_rfl⟩
  have hwr : 0 < w3 u v r := by simpa [w3,hr.2.1] using hu
  have hy0 : ‖y r‖=w3 u v r := by simp [y,hr.2.1,Prod.norm_def,Real.norm_eq_abs,abs_of_pos hwr,hwr.le]
  let z : ℝ→ℝ×ℝ := fun x=>y x-y r
  have hz : Continuous z := hy.sub continuous_const
  have hd : ∀ x ∈ Ico r a, HasDerivWithinAt z (A3 x (y x)) (Ici x) x := by
    intro x hx
    have hh := w3_derivatives u v hODE x (hr.1.le.trans hx.1)
    exact ((hh.1.prodMk hh.2).sub_const (y r)).hasDerivWithinAt
  have hb : ∀ x ∈ Ico r a, ‖A3 x (y x)‖ ≤ 1*‖z x‖+w3 u v r := by
    intro x hx
    have h := A3_norm_le x (hr.1.le.trans hx.1) (y x)
    have h2 := norm_add_le (z x) (y r)
    have heq : z x+y r=y x := by simp [z]
    rw [heq,hy0] at h2
    simpa using h.trans h2
  have hh := norm_le_gronwallBound_of_norm_deriv_right_le (δ:=0) hz.continuousOn hd
    (by simp [z]) hb
  have hpos : ∀ x ∈ Icc r a, 0 < w3 u v x := by
    intro x hx
    have hzbound := hh x hx
    rw [gronwallBound_of_K_ne_0 (by norm_num : (1:ℝ)≠0)] at hzbound
    simp only [zero_mul,div_one,one_mul,zero_add] at hzbound
    have hExp : Real.exp (x-r)<2 := by
      have he := Real.exp_le_exp.mpr (show 3*(x-r)≤2 by linarith [hx.2])
      have heq : Real.exp (3*(x-r))=Real.exp (x-r)^3 := by
        exact Real.exp_nat_mul (x-r) 3
      rw [heq] at he
      have hE : Real.exp 2<8 := by
        rw [show (2:ℝ)=1+1 by norm_num,Real.exp_add]
        nlinarith [Real.exp_one_lt_d9,Real.exp_pos 1]
      by_contra! hbad
      have hpow := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤2) hbad 3
      norm_num at hpow
      linarith
    have hu : ‖z x‖ < w3 u v r := hzbound.trans_lt (by nlinarith [mul_lt_mul_of_pos_left (show Real.exp (x-r)-1<1 by linarith) hwr])
    have h2 : |w3 u v x-w3 u v r| ≤ ‖z x‖ := by
      change _ ≤ ‖y x-y r‖
      rw [Prod.norm_def]
      exact le_max_right _ _
    have h3 := neg_le_of_abs_le (h2.trans hu.le)
    have h4 := abs_lt.mp (h2.trans_lt hu)
    linarith [h4.1]
  have hmono : StrictAntiOn v (Icc r a) := by
    apply strictAntiOn_of_deriv_neg (convex_Icc _ _) hODE.2.2.2.1.continuousOn
    intro x hx
    rw [interior_Icc] at hx
    rw [(w3_derivatives u v hODE x (hr.1.le.trans hx.1.le)).1.deriv]
    have hwp := hpos x ⟨hx.1.le,hx.2.le⟩
    exact mul_neg_of_neg_of_pos (by linarith [Real.exp_pos (-x)]) hwp
  have h := hmono ⟨le_rfl,hra.le⟩ ⟨hra.le,le_rfl⟩ hra
  simpa [hr.2.1] using h

theorem c3_bracket_of_euler_endpoint_intervals (u v : ℝ→ℝ) (hODE : ODE 0 u v)
    (hlo : 587206610528687/10^18 ≤ (euler3 (1/100000) 152800).1)
    (hhi : (euler3 (1/100000) 153200).1 ≤ -649629427934579/10^18)
    (r : ℝ) (hr : FirstZero v r) : 1.528 < r ∧ r < 1.532 := by
  have h1 : ‖(v 1.528,w3 u v 1.528)-euler3 (1/100000) 152800‖ < 0.000474 := by
    convert c3_euler_error_1e5 u v hODE 152800 (by norm_num) using 1 <;> norm_num
  have h2 : ‖(v 1.532,w3 u v 1.532)-euler3 (1/100000) 153200‖ < 0.000474 := by
    convert c3_euler_error_1e5 u v hODE 153200 (by norm_num) using 1 <;> norm_num
  have h1' : |v 1.528-(euler3 (1/100000) 152800).1| < 0.000474 := by
    apply lt_of_le_of_lt _ h1
    rw [Prod.norm_def]
    exact le_max_left _ _
  have h2' : |v 1.532-(euler3 (1/100000) 153200).1| < 0.000474 := by
    apply lt_of_le_of_lt _ h2
    rw [Prod.norm_def]
    exact le_max_left _ _
  have h1pos : 0<v 1.528 := by
    have hh := (abs_lt.mp h1').1
    linarith
  have h2neg : v 1.532<0 := by
    have hh := (abs_lt.mp h2').2
    linarith
  have hgt := firstZero_gt_one 0 u v hODE r hr
  constructor
  · by_contra! hn
    rcases eq_or_lt_of_le hn with he|hl
    · rw [←he,hr.2.1] at h1pos; linarith
    · have hh := c3_negative_after_firstZero_short u v hODE r 1.528 hr hl (by linarith)
      linarith
  · by_contra! hn
    rcases eq_or_lt_of_le hn with he|hl
    · rw [he,hr.2.1] at h2neg; linarith
    · have hh := hr.2.2 1.532 ⟨by norm_num,hl⟩
      linarith
#print axioms c3_bracket_of_euler_endpoint_intervals
#print axioms c3_negative_after_firstZero_short
#print axioms c3_euler_error_1e5
#print axioms c3_euler_global
#print axioms c3_euler_local
#print axioms c3_solution_norm
#print axioms c3_derivative_bound
#print axioms c3_derivative_lipschitz
end Hermon

