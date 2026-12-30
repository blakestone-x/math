import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open scoped Interval
open MeasureTheory
namespace HilbertSquare
structure Term where
  i : ℕ
  j : ℕ
  c : ℚ
deriving DecidableEq

noncomputable def evalTerm (a : Term) (x y : ℝ) : ℝ := (a.c : ℝ)*x^a.i*y^a.j
noncomputable def eval (p : List Term) (x y : ℝ) : ℝ :=
  (p.map (fun a => evalTerm a x y)).sum

def addTerm (a : Term) : List Term → List Term
  | [] => [a]
  | b::bs =>
    if a.i=b.i ∧ a.j=b.j then ⟨b.i,b.j,a.c+b.c⟩::bs
    else b::addTerm a bs

def normalize : List Term → List Term
  | [] => []
  | a::as => addTerm a (normalize as)

theorem eval_nil (x y : ℝ) : eval [] x y=0 := rfl
theorem eval_cons (a : Term) (p : List Term) (x y : ℝ) :
    eval (a::p) x y=evalTerm a x y+eval p x y := rfl
theorem eval_append (p q : List Term) (x y : ℝ) :
    eval (p++q) x y=eval p x y+eval q x y := by simp [eval]
theorem eval_addTerm (a : Term) (p : List Term) (x y : ℝ) :
    eval (addTerm a p) x y=evalTerm a x y+eval p x y := by
  induction p with
  | nil => simp [addTerm,eval_cons,eval_nil]
  | cons b bs ih =>
    rw [addTerm]
    split
    · rename_i h
      simp only [eval_cons,evalTerm,Rat.cast_add,h.1,h.2]
      ring
    · rw [eval_cons,ih,eval_cons]
      ring
theorem eval_normalize (p : List Term) (x y : ℝ) : eval (normalize p) x y=eval p x y := by
  induction p with
  | nil => rfl
  | cons a as ih => rw [normalize,eval_addTerm,ih,eval_cons]

def mulTerm (a b : Term) : Term := ⟨a.i+b.i,a.j+b.j,a.c*b.c⟩

def mulPoly (p q : List Term) : List Term :=
  normalize (p.flatMap (fun a => q.map (mulTerm a)))

theorem eval_mulTerm (a b : Term) (x y : ℝ) :
    evalTerm (mulTerm a b) x y = evalTerm a x y*evalTerm b x y := by
  simp [mulTerm,evalTerm,pow_add,Rat.cast_mul]
  ring
theorem eval_mulTerm_map (a : Term) (p : List Term) (x y : ℝ) :
    eval (p.map (mulTerm a)) x y=evalTerm a x y*eval p x y := by
  induction p with
  | nil => simp [eval_nil]
  | cons b bs ih => simp [eval_cons,eval_mulTerm,ih,mul_add]
theorem eval_flatMap (p q : List Term) (x y : ℝ) :
    eval (p.flatMap (fun a => q.map (mulTerm a))) x y=eval p x y*eval q x y := by
  induction p with
  | nil => simp [eval_nil]
  | cons a as ih =>
    rw [List.flatMap_cons,eval_append,eval_mulTerm_map,ih,eval_cons,add_mul]
theorem eval_mulPoly (p q : List Term) (x y : ℝ) :
    eval (mulPoly p q) x y=eval p x y*eval q x y := by
  rw [mulPoly,eval_normalize,eval_flatMap]

def zPoly : List Term := [⟨2,0,3/2⟩,⟨3,0,-1/2⟩,⟨0,2,3/2⟩,⟨1,2,-3/2⟩]
noncomputable def z (x y : ℝ) : ℝ := (3*x^2-x^3+3*(1-x)*y^2)/2

theorem eval_zPoly (x y : ℝ) : eval zPoly x y=z x y := by
  simp [zPoly,eval_cons,eval_nil,evalTerm,z]
  ring

def power : ℕ → List Term
  | 0 => [⟨0,0,1⟩]
  | n+1 => mulPoly (power n) zPoly

theorem eval_power (k : ℕ) (x y : ℝ) : eval (power k) x y=(z x y)^k := by
  induction k with
  | zero => simp [power,eval_cons,eval_nil,evalTerm]
  | succ k ih => rw [power,eval_mulPoly,ih,eval_zPoly,pow_succ]

def series : ℕ → List Term
  | 0 => []
  | n+1 => series n ++ power n

theorem eval_series (k : ℕ) (x y : ℝ) :
    eval (series k) x y=∑ n ∈ Finset.range k,(z x y)^n := by
  induction k with
  | zero => simp [series,eval_nil]
  | succ k ih => rw [series,eval_append,ih,eval_power,Finset.sum_range_succ]

noncomputable def innerTerm (a : Term) (x : ℝ) : ℝ :=
  (a.c:ℝ)*x^(a.i+a.j+1)/(a.j+1:ℕ)
noncomputable def innerEval (p : List Term) (x : ℝ) : ℝ :=
  (p.map (fun a => innerTerm a x)).sum

theorem term_continuous_y (a : Term) (x : ℝ) : Continuous (fun y => evalTerm a x y) := by
  unfold evalTerm
  fun_prop
theorem eval_continuous_y (p : List Term) (x : ℝ) : Continuous (fun y => eval p x y) := by
  induction p with
  | nil => simp [eval_nil,continuous_const]
  | cons a as ih => simp only [eval_cons]; exact (term_continuous_y a x).add ih

theorem innerTerm_continuous (a : Term) : Continuous (innerTerm a) := by
  unfold innerTerm
  fun_prop
theorem innerEval_continuous (p : List Term) : Continuous (innerEval p) := by
  induction p with
  | nil => exact continuous_const
  | cons a as ih => exact (innerTerm_continuous a).add ih

theorem integral_term_y (a : Term) (x : ℝ) :
    (∫ y in (0:ℝ)..x,evalTerm a x y)=innerTerm a x := by
  unfold evalTerm innerTerm
  rw [intervalIntegral.integral_const_mul,integral_pow]
  simp [pow_add]
  ring

theorem integral_poly_y (p : List Term) (x : ℝ) :
    (∫ y in (0:ℝ)..x, eval p x y)=innerEval p x := by
  induction p with
  | nil => simp [eval_nil,innerEval]
  | cons a as ih =>
    simp only [eval_cons]
    rw [intervalIntegral.integral_add ((term_continuous_y a x).intervalIntegrable 0 x)
      ((eval_continuous_y as x).intervalIntegrable 0 x),integral_term_y,ih]
    rfl

def weight (a : Term) (t : ℚ) : ℚ :=
  a.c*t^(a.i+a.j+2)/((a.j+1:ℕ):ℚ)/((a.i+a.j+2:ℕ):ℚ)

def certificate (p : List Term) (t : ℚ) : ℚ := (p.map (fun a => weight a t)).sum

theorem integral_innerTerm (a : Term) (t : ℚ) :
    (∫ x in (0:ℝ)..(t:ℝ),innerTerm a x)=(weight a t:ℝ) := by
  unfold innerTerm weight
  rw [show (fun x : ℝ => (a.c:ℝ)*x^(a.i+a.j+1)/(a.j+1:ℕ)) =
      fun x => ((a.c:ℝ)/(a.j+1:ℕ))*x^(a.i+a.j+1) by funext x; ring]
  rw [intervalIntegral.integral_const_mul,integral_pow]
  push_cast
  simp
  ring

theorem integral_innerEval (p : List Term) (t : ℚ) :
    (∫ x in (0:ℝ)..(t:ℝ),innerEval p x)=(certificate p t:ℝ) := by
  induction p with
  | nil => simp [innerEval,certificate]
  | cons a as ih =>
    change (∫ x in (0:ℝ)..(t:ℝ),innerTerm a x+innerEval as x)=
      ((weight a t+certificate as t:ℚ):ℝ)
    rw [intervalIntegral.integral_add ((innerTerm_continuous a).intervalIntegrable 0 (t:ℝ))
      ((innerEval_continuous as).intervalIntegrable 0 (t:ℝ)),integral_innerTerm,ih,Rat.cast_add]

theorem triangle_integral (p : List Term) (t : ℚ) :
    (∫ x in (0:ℝ)..(t:ℝ), ∫ y in (0:ℝ)..x,eval p x y)=(certificate p t:ℝ) := by
  simp_rw [integral_poly_y]
  exact integral_innerEval p t

def exactValue : ℚ := 2*certificate (series 8) (19/25)
theorem exactValue_check :
    exactValue = 8508773029999201900606994889674057406607 / 7786800892972678411751985549926757812500 := by
  decide +kernel

noncomputable def denom (x y : ℝ) : ℝ := (1-x)*(2+2*x-x^2-3*y^2)
noncomputable def density (x y : ℝ) : ℝ := 4/denom x y

theorem denom_lower (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    (1-x)^2*(2+4*x) ≤ denom x y := by
  have hx0 : 0≤x := hy.trans hyx
  have hsq : y^2≤x^2 := by nlinarith
  have hh := mul_nonneg (sub_nonneg.mpr hx.le) (show 0≤3*(x^2-y^2) by linarith)
  unfold denom
  nlinarith
theorem denom_pos (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) : 0<denom x y := by
  have hx0 := hy.trans hyx
  exact (mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr (Ne.symm hx.ne))) (by linarith : 0<2+4*x)).trans_le
    (denom_lower x y hy hyx hx)

theorem z_bounds (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    0≤z x y ∧ z x y<1 := by
  have hx0 := hy.trans hyx
  have h1 := mul_nonneg (sq_nonneg x) (show 0≤3-x by linarith)
  have h2 := mul_nonneg (sub_nonneg.mpr hx.le) (sq_nonneg y)
  have hd := denom_pos x y hy hyx hx
  unfold z denom at *
  constructor <;> nlinarith

theorem denom_z (x y : ℝ) : denom x y=2*(1-z x y) := by unfold denom z; ring

theorem geometric_identity (v : ℝ) (n : ℕ) :
    (∑ k ∈ Finset.range n,v^k)*(1-v)=1-v^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ,add_mul,ih,pow_succ]; ring

theorem lower_pointwise (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    2*eval (series 8) x y≤density x y := by
  have hz := z_bounds x y hy hyx hx
  unfold density
  rw [denom_z,eval_series]
  apply (le_div_iff₀ (by linarith : 0<2*(1-z x y))).mpr
  have h := geometric_identity (z x y) 8
  have hp := pow_nonneg hz.1 8
  nlinarith

-- Exact tangent-area expression for the four clipped corners.
theorem tangent_area_identity (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    4*(1-x^2)*(1-y^2) - (x-y)^2 / ((1/(1-x))*(1/(1+y))) -
      (x+y)^2 / ((1/(1-x))*(1/(1-y))) = 2*denom x y := by
  have hx0 := hy.trans hyx
  have h1 : 1-x≠0 := by linarith
  have h2 : 1+y≠0 := by linarith
  have h3 : 1-y≠0 := by linarith
  unfold denom
  field_simp [h1,h2,h3]
  ring

theorem polar_pair_excesses (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    (1/(1-x))*(1-x^2)+(1/(1+y))*(1-y^2)-2=x-y ∧
    (1/(1-x))*(1-x^2)+(1/(1-y))*(1-y^2)-2=x+y ∧
    (1/(1+x))*(1-x^2)+(1/(1-y))*(1-y^2)≤2 ∧
    (1/(1+x))*(1-x^2)+(1/(1+y))*(1-y^2)≤2 := by
  have hx0 := hy.trans hyx
  have h1 : 1-x≠0 := by linarith
  have h2 : 1+y≠0 := by linarith
  have h3 : 1-y≠0 := by linarith
  have h4 : 1+x≠0 := by linarith
  have ha : (1/(1-x))*(1-x^2)=1+x := by field_simp [h1]; ring
  have hb : (1/(1-y))*(1-y^2)=1+y := by field_simp [h3]; ring
  have hc : (1/(1+x))*(1-x^2)=1-x := by field_simp [h4]; ring
  have hd : (1/(1+y))*(1-y^2)=1-y := by field_simp [h2]; ring
  rw [ha,hb,hc,hd]
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem polynomial_integral_lower :
    (109/100 : ℝ) < 2*(∫ x in (0:ℝ)..(19/25:ℝ),∫ y in (0:ℝ)..x,eval (series 8) x y) := by
  have he := triangle_integral (series 8) (19/25)
  push_cast at he
  rw [he,← Rat.cast_ofNat (α:=ℝ) 2,← Rat.cast_mul]
  change (109/100 : ℝ) < (exactValue:ℝ)
  rw [exactValue_check]
  norm_num

theorem exp_one_bounds : (2718/1000 : ℝ) < Real.exp 1 ∧ Real.exp 1 < 2719/1000 := by
  have hL := Real.sum_le_exp_of_nonneg (show (0:ℝ)≤1 by norm_num) 7
  have hU := Real.exp_bound' (x:=1) (by norm_num) (by norm_num) (n:=7) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at hL hU
  constructor <;> linarith

theorem tanh_one_lower : (19/25:ℝ)<Real.tanh 1 := by
  have h := exp_one_bounds.1
  have hE : 0<Real.exp 1 := Real.exp_pos _
  rw [Real.tanh_eq,Real.exp_neg]
  apply (lt_div_iff₀ (add_pos hE (inv_pos.mpr hE))).mpr
  have hh : (22/3:ℝ)<(Real.exp 1)^2 := by nlinarith
  apply (mul_lt_mul_iff_right₀ hE).mp
  field_simp [hE.ne']
  nlinarith

theorem tanh_one_lt_one : Real.tanh 1<1 := by
  rw [Real.tanh_eq,Real.exp_neg]
  have hE := Real.exp_pos 1
  apply (div_lt_iff₀ (add_pos hE (inv_pos.mpr hE))).mpr
  linarith [inv_pos.mpr hE]

theorem hyperbolic_unit_upper : 2*(Real.cosh 1-1)<(109/100:ℝ) := by
  rw [Real.cosh_eq,Real.exp_neg]
  have hh := exp_one_bounds
  have hinv : (Real.exp 1)⁻¹ < (2718/1000:ℝ)⁻¹ :=
    inv_strictAnti₀ (by norm_num) hh.1
  norm_num at hinv
  linarith [hh.2]

open Set Filter
theorem density_nonneg (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    0≤density x y := div_nonneg (by norm_num) (denom_pos x y hy hyx hx).le

theorem denom_uniform (t x y : ℝ) (ht : t<1) (hxt : x≤t) (hy : 0≤y) (hyx : y≤x) :
    2*(1-t)^2≤denom x y := by
  have hx0 := hy.trans hyx
  have hx1 : x<1 := hxt.trans_lt ht
  have hsq : (1-t)^2≤(1-x)^2 := by nlinarith
  have h1 : 2*(1-x)^2≤(1-x)^2*(2+4*x) := by
    nlinarith [mul_nonneg (sq_nonneg (1-x)) hx0]
  exact (by linarith : 2*(1-t)^2≤2*(1-x)^2).trans (h1.trans (denom_lower x y hy hyx hx1))

theorem density_bound (t x y : ℝ) (ht : t<1) (hxt : x≤t) (hy : 0≤y) (hyx : y≤x) :
    ‖density x y‖ ≤ 4/(2*(1-t)^2) := by
  rw [Real.norm_eq_abs,abs_of_nonneg (density_nonneg x y hy hyx (hxt.trans_lt ht))]
  unfold density
  apply div_le_div_of_nonneg_left (by norm_num) (mul_pos (by norm_num) (sq_pos_of_ne_zero (by linarith : 1-t≠0)))
  exact denom_uniform t x y ht hxt hy hyx

theorem density_integrable_y (x : ℝ) (hx0 : 0≤x) (hx : x<1) :
    IntervalIntegrable (density x) volume 0 x := by
  apply ContinuousOn.intervalIntegrable
  rw [uIcc_of_le hx0]
  unfold density
  apply continuousOn_const.div
  · unfold denom; fun_prop
  · intro y hy
    exact (denom_pos x y hy.1 hy.2 hx).ne'

theorem density_integral_continuous (t : ℝ) (_ht0 : 0≤t) (ht1 : t<1) :
    ContinuousOn (fun x => ∫ y in (0:ℝ)..x,density x y) (Icc 0 t) := by
  let F : Icc (0:ℝ) t → ℝ → ℝ := fun x u => density x.val (x.val*u)
  have hy0 (x : Icc (0:ℝ) t) (u : ℝ) (hu : u ∈ Icc (0:ℝ) 1) :
      0≤x.val*u := mul_nonneg x.property.1 hu.1
  have hyx (x : Icc (0:ℝ) t) (u : ℝ) (hu : u ∈ Icc (0:ℝ) 1) :
      x.val*u≤x.val := by nlinarith [mul_nonneg x.property.1 (sub_nonneg.mpr hu.2)]
  have hcont : Continuous fun x : Icc (0:ℝ) t => ∫ u in (0:ℝ)..1,F x u := by
    apply intervalIntegral.continuous_of_dominated_interval (bound:=fun _ => 4/(2*(1-t)^2)) (μ:=volume)
    · intro x
      apply ContinuousOn.aestronglyMeasurable
      · have hh : ContinuousOn (F x) (Icc (0:ℝ) 1) := by
          unfold F density
          apply continuousOn_const.div
          · unfold denom; fun_prop
          · intro u hu
            exact (denom_pos x.val _ (hy0 x u hu) (hyx x u hu) (x.property.2.trans_lt ht1)).ne'
        rw [uIoc_of_le (by norm_num : (0:ℝ)≤1)]
        exact hh.mono Ioc_subset_Icc_self
      · exact measurableSet_uIoc
    · intro x
      apply Filter.Eventually.of_forall
      intro u hu
      have hu' : u ∈ Icc (0:ℝ) 1 := by
        rw [uIoc_of_le (by norm_num : (0:ℝ)≤1)] at hu
        exact Ioc_subset_Icc_self hu
      exact density_bound t x.val _ ht1 x.property.2 (hy0 x u hu') (hyx x u hu')
    · exact intervalIntegrable_const
    · apply Filter.Eventually.of_forall
      intro u hu
      have hu' : u ∈ Icc (0:ℝ) 1 := by
        rw [uIoc_of_le (by norm_num : (0:ℝ)≤1)] at hu
        exact Ioc_subset_Icc_self hu
      unfold F density
      apply continuous_const.div
      · unfold denom; fun_prop
      · intro x
        exact (denom_pos x.val _ (hy0 x u hu') (hyx x u hu') (x.property.2.trans_lt ht1)).ne'
  rw [continuousOn_iff_continuous_restrict]
  change Continuous (fun x : Icc (0:ℝ) t => ∫ y in (0:ℝ)..x.val,density x.val y)
  have he : (fun x : Icc (0:ℝ) t => ∫ y in (0:ℝ)..x.val,density x.val y) =
      fun x : Icc (0:ℝ) t => x.val*(∫ u in (0:ℝ)..1,F x u) := by
    funext x
    by_cases hx : x.val=0
    · simp [hx]
    · unfold F
      rw [intervalIntegral.integral_comp_mul_left (density x.val) hx,mul_zero,mul_one]
      simp only [smul_eq_mul]
      rw [← mul_assoc,mul_inv_cancel₀ hx,one_mul]
  rw [he]
  exact continuous_subtype_val.mul hcont

theorem density_integrable_outer (t : ℝ) (ht0 : 0≤t) (ht1 : t<1) :
    IntervalIntegrable (fun x => ∫ y in (0:ℝ)..x,density x y) volume 0 t := by
  apply ContinuousOn.intervalIntegrable
  rw [uIcc_of_le ht0]
  exact density_integral_continuous t ht0 ht1

theorem inner_lower (x : ℝ) (hx0 : 0≤x) (hx1 : x<1) :
    2*(∫ y in (0:ℝ)..x,eval (series 8) x y)≤∫ y in (0:ℝ)..x,density x y := by
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_mono_on hx0
  · exact ((eval_continuous_y (series 8) x).const_mul 2).intervalIntegrable 0 x
  · exact density_integrable_y x hx0 hx1
  · intro y hy
    exact lower_pointwise x y hy.1 hy.2 hx1

theorem density_t0_lower :
    (109/100:ℝ)<∫ x in (0:ℝ)..(19/25:ℝ),∫ y in (0:ℝ)..x,density x y := by
  apply polynomial_integral_lower.trans_le
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_mono_on (by norm_num : (0:ℝ)≤19/25)
  · simp_rw [integral_poly_y]
    exact ((innerEval_continuous (series 8)).const_mul 2).intervalIntegrable 0 (19/25)
  · exact density_integrable_outer (19/25) (by norm_num) (by norm_num)
  · intro x hx
    exact inner_lower x hx.1 (hx.2.trans_lt (by norm_num))

theorem density_outer_nonneg (x : ℝ) (hx0 : 0≤x) (hx1 : x<1) :
    0≤∫ y in (0:ℝ)..x,density x y := by
  apply intervalIntegral.integral_nonneg hx0
  intro y hy
  exact density_nonneg x y hy.1 hy.2 hx1

theorem density_unit_lower :
    (109/100:ℝ)<∫ x in (0:ℝ)..Real.tanh 1,∫ y in (0:ℝ)..x,density x y := by
  apply density_t0_lower.trans_le
  apply intervalIntegral.integral_mono_interval (le_refl 0) (by norm_num) tanh_one_lower.le
  · filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    exact density_outer_nonneg x hx.1.le (hx.2.trans_lt tanh_one_lt_one)
  · exact density_integrable_outer (Real.tanh 1) (by linarith [tanh_one_lower]) tanh_one_lt_one

theorem square_unit_integral_counterexample :
    2*(Real.cosh 1-1)<∫ x in (0:ℝ)..Real.tanh 1,∫ y in (0:ℝ)..x,density x y :=
  hyperbolic_unit_upper.trans density_unit_lower

theorem clipped_linear_integral (a d X Y : ℝ) (ha : 0<a) (hd : 0<d)
    (h0 : d*Y≤2) (hX : 2≤a*X+d*Y) :
    (∫ u in (0:ℝ)..X,min Y ((2-a*u)/d)) =
      X*Y-(a*X+d*Y-2)^2/(2*a*d) := by
  let T := (2-d*Y)/a
  have hT0 : 0≤T := div_nonneg (by linarith) ha.le
  have hTX : T≤X := (div_le_iff₀ ha).mpr (by linarith)
  have hcont : Continuous (fun u : ℝ => min Y ((2-a*u)/d)) := by fun_prop
  have hleft : ∫ u in (0:ℝ)..T,min Y ((2-a*u)/d) = T*Y := by
    calc
      _ = ∫ u in (0:ℝ)..T,Y := by
        apply intervalIntegral.integral_congr
        rw [Set.uIcc_of_le hT0]
        intro u hu
        apply min_eq_left
        apply (le_div_iff₀ hd).mpr
        have hh := mul_le_mul_of_nonneg_left hu.2 ha.le
        have he : a*T=2-d*Y := by dsimp [T]; field_simp
        linarith
      _ = _ := by simp [intervalIntegral.integral_const]
  have hright : ∫ u in T..X,min Y ((2-a*u)/d) =
      (2*(X-T)-a*(X^2-T^2)/2)/d := by
    calc
      _ = ∫ u in T..X,(2-a*u)/d := by
        apply intervalIntegral.integral_congr
        rw [Set.uIcc_of_le hTX]
        intro u hu
        apply min_eq_right
        apply (div_le_iff₀ hd).mpr
        have hh := mul_le_mul_of_nonneg_left hu.1 ha.le
        have he : a*T=2-d*Y := by dsimp [T]; field_simp
        linarith
      _ = _ := by
        rw [show (fun u : ℝ => (2-a*u)/d) = fun u => d⁻¹*(2-a*u) by funext u; ring]
        rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_sub]
        · rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const,integral_id]
          simp
          ring
        · exact intervalIntegrable_const
        · exact (continuous_id.const_mul a).intervalIntegrable T X
  rw [← intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable 0 T)
    (hcont.intervalIntegrable T X),hleft,hright]
  dsimp [T]
  field_simp [ha.ne',hd.ne']
  ring

noncomputable def a (x : ℝ) := 1/(1-x)
noncomputable def b (y : ℝ) := 1/(1-y)
noncomputable def c (x : ℝ) := 1/(1+x)
noncomputable def d (y : ℝ) := 1/(1+y)
noncomputable def X (x : ℝ) := 1-x^2
noncomputable def Y (y : ℝ) := 1-y^2

def tangentBox (x y u v : ℝ) : Prop :=
  |u|≤X x ∧ |v|≤Y y ∧ |a x*u+d y*v|≤2 ∧ |-a x*u+b y*v|≤2

theorem box_slice (x y u v : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1)
    (hu0 : 0≤u) (huX : u≤X x) :
    tangentBox x y u v ↔
      -min (Y y) ((2-a x*u)/b y) ≤ v ∧ v≤min (Y y) ((2-a x*u)/d y) := by
  have hx0 := hy.trans hyx
  have ha : 0<a x := by unfold a; exact div_pos (by norm_num) (by linarith)
  have hb : 0<b y := by unfold b; exact div_pos (by norm_num) (by linarith)
  have hd : 0<d y := by unfold d; exact div_pos (by norm_num) (by linarith)
  have haX : a x*X x=1+x := by unfold a X; field_simp [show 1-x≠0 by linarith]; ring
  have hbY : b y*Y y=1+y := by unfold b Y; field_simp [show 1-y≠0 by linarith]; ring
  have hdY : d y*Y y=1-y := by unfold d Y; field_simp [show 1+y≠0 by linarith]; ring
  have hax : 0≤a x*u := mul_nonneg ha.le hu0
  have hbYlt : b y*Y y<2 := by linarith
  have hdYlt : d y*Y y<2 := by linarith
  constructor
  · rintro ⟨_,hv,h1,h2⟩
    have hv' := abs_le.mp hv
    have h1' := abs_le.mp h1
    have h2' := abs_le.mp h2
    constructor
    · apply neg_le.mpr
      apply le_min
      · linarith [hv'.1]
      · apply (le_div_iff₀ hb).mpr
        linarith [h2'.1]
    · apply le_min hv'.2
      apply (le_div_iff₀ hd).mpr
      linarith
  · rintro ⟨hlo,hhi⟩
    have hlo0 := neg_le.mp hlo
    have hloY := hlo0.trans (min_le_left _ _)
    have hloB := hlo0.trans (min_le_right _ _)
    have hlo' : -((2-a x*u)/b y)≤v := neg_le.mpr hloB
    rw [← neg_div] at hlo'
    have hvlo := (div_le_iff₀ hb).mp hlo'
    have hvhi := (le_div_iff₀ hd).mp (le_trans hhi (min_le_right _ _))
    have hY : -Y y≤v ∧ v≤Y y := ⟨by linarith,hhi.trans (min_le_left _ _)⟩
    have hh1 := mul_le_mul_of_nonneg_left hY.1 hd.le
    have hh2 := mul_le_mul_of_nonneg_left hY.2 hb.le
    refine ⟨by rwa [abs_of_nonneg hu0],abs_le.mpr hY,abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩⟩
    all_goals linarith

theorem tangentBox_symmetry (x y u v : ℝ) :
    tangentBox x y (-u) (-v) ↔ tangentBox x y u v := by
  unfold tangentBox
  have h1 : a x * (-u) + d y*(-v) = -(a x*u+d y*v) := by ring
  have h2 : -a x * (-u) + b y*(-v) = -(-a x*u+b y*v) := by ring
  rw [h1,h2]
  simp only [abs_neg]

theorem redundant_cross_pairs (x y u v : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1)
    (hu : |u|≤X x) (hv : |v|≤Y y) :
    |c x*u+b y*v|≤2 ∧ |c x*u-d y*v|≤2 := by
  have hx0 := hy.trans hyx
  have hc : 0<c x := by unfold c; exact div_pos (by norm_num) (by linarith)
  have hb : 0<b y := by unfold b; exact div_pos (by norm_num) (by linarith)
  have hd : 0<d y := by unfold d; exact div_pos (by norm_num) (by linarith)
  have hcX : c x*X x=1-x := by unfold c X; field_simp [show 1+x≠0 by linarith]; ring
  have hbY : b y*Y y=1+y := by unfold b Y; field_simp [show 1-y≠0 by linarith]; ring
  have hdY : d y*Y y=1-y := by unfold d Y; field_simp [show 1+y≠0 by linarith]; ring
  constructor
  · calc
      _ ≤ |c x*u|+|b y*v| := abs_add_le _ _
      _ ≤ c x*X x+b y*Y y := by rw [abs_mul,abs_mul,abs_of_pos hc,abs_of_pos hb]; exact add_le_add (mul_le_mul_of_nonneg_left hu hc.le) (mul_le_mul_of_nonneg_left hv hb.le)
      _ ≤ 2 := by rw [hcX,hbY]; linarith
  · calc
      _ ≤ |c x*u|+|d y*v| := abs_sub _ _
      _ ≤ c x*X x+d y*Y y := by rw [abs_mul,abs_mul,abs_of_pos hc,abs_of_pos hd]; exact add_le_add (mul_le_mul_of_nonneg_left hu hc.le) (mul_le_mul_of_nonneg_left hv hd.le)
      _ ≤ 2 := by rw [hcX,hdY]; linarith

-- The doubled right-half slice integral is the area of the centrally symmetric tangent polygon.
theorem tangent_slice_area (x y : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    2*(∫ u in (0:ℝ)..X x,
      min (Y y) ((2-a x*u)/d y) + min (Y y) ((2-a x*u)/b y)) = 2*denom x y := by
  have ha : 0<a x := by unfold a; exact div_pos (by norm_num) (by linarith)
  have hb : 0<b y := by unfold b; exact div_pos (by norm_num) (by linarith)
  have hd : 0<d y := by unfold d; exact div_pos (by norm_num) (by linarith)
  have haX : a x*X x=1+x := by unfold a X; field_simp [show 1-x≠0 by linarith]; ring
  have hbY : b y*Y y=1+y := by unfold b Y; field_simp [show 1-y≠0 by linarith]; ring
  have hdY : d y*Y y=1-y := by unfold d Y; field_simp [show 1+y≠0 by linarith]; ring
  have hc1 : Continuous (fun u : ℝ => min (Y y) ((2-a x*u)/d y)) := by fun_prop
  have hc2 : Continuous (fun u : ℝ => min (Y y) ((2-a x*u)/b y)) := by fun_prop
  rw [intervalIntegral.integral_add (hc1.intervalIntegrable 0 (X x)) (hc2.intervalIntegrable 0 (X x)),
    clipped_linear_integral _ _ _ _ ha hd (by rw [hdY]; linarith) (by rw [haX,hdY]; linarith),
    clipped_linear_integral _ _ _ _ ha hb (by rw [hbY]; linarith) (by rw [haX,hbY]; linarith)]
  rw [haX,hbY,hdY]
  have he := tangent_area_identity x y hy hyx hx
  unfold a b d X Y
  rw [← he]
  ring

def polarHalfDiffBox (x y u v : ℝ) : Prop :=
  |(a x+c x)*u|≤2 ∧ |(b y+d y)*v|≤2 ∧
  |a x*u+d y*v|≤2 ∧ |-a x*u+b y*v|≤2 ∧
  |c x*u+b y*v|≤2 ∧ |c x*u-d y*v|≤2

theorem polar_box_exact (x y u v : ℝ) (hy : 0≤y) (hyx : y≤x) (hx : x<1) :
    polarHalfDiffBox x y u v ↔ tangentBox x y u v := by
  have ha : 0<a x := by unfold a; exact div_pos (by norm_num) (by linarith)
  have hc : 0<c x := by unfold c; exact div_pos (by norm_num) (by linarith)
  have hb : 0<b y := by unfold b; exact div_pos (by norm_num) (by linarith)
  have hd : 0<d y := by unfold d; exact div_pos (by norm_num) (by linarith)
  have hxE : (a x+c x)*X x=2 := by
    unfold a c X
    field_simp [show 1-x≠0 by linarith,show 1+x≠0 by linarith]
    ring
  have hyE : (b y+d y)*Y y=2 := by
    unfold b d Y
    field_simp [show 1-y≠0 by linarith,show 1+y≠0 by linarith]
    ring
  have hxiff : |(a x+c x)*u|≤2 ↔ |u|≤X x := by
    rw [abs_mul,abs_of_pos (add_pos ha hc),← hxE,mul_le_mul_iff_right₀ (add_pos ha hc)]
  have hyiff : |(b y+d y)*v|≤2 ↔ |v|≤Y y := by
    rw [abs_mul,abs_of_pos (add_pos hb hd),← hyE,mul_le_mul_iff_right₀ (add_pos hb hd)]
  unfold polarHalfDiffBox tangentBox
  rw [hxiff,hyiff]
  constructor
  · rintro ⟨hu,hv,h1,h2,_,_⟩; exact ⟨hu,hv,h1,h2⟩
  · rintro ⟨hu,hv,h1,h2⟩
    exact ⟨hu,hv,h1,h2,redundant_cross_pairs x y u v hy hyx hx hu hv⟩

end HilbertSquare





#print axioms HilbertSquare.eval_nil
#print axioms HilbertSquare.eval_cons
#print axioms HilbertSquare.eval_append
#print axioms HilbertSquare.eval_addTerm
#print axioms HilbertSquare.eval_normalize
#print axioms HilbertSquare.eval_mulTerm
#print axioms HilbertSquare.eval_mulTerm_map
#print axioms HilbertSquare.eval_flatMap
#print axioms HilbertSquare.eval_mulPoly
#print axioms HilbertSquare.eval_zPoly
#print axioms HilbertSquare.eval_power
#print axioms HilbertSquare.eval_series
#print axioms HilbertSquare.term_continuous_y
#print axioms HilbertSquare.eval_continuous_y
#print axioms HilbertSquare.innerTerm_continuous
#print axioms HilbertSquare.innerEval_continuous
#print axioms HilbertSquare.integral_term_y
#print axioms HilbertSquare.integral_poly_y
#print axioms HilbertSquare.integral_innerTerm
#print axioms HilbertSquare.integral_innerEval
#print axioms HilbertSquare.triangle_integral
#print axioms HilbertSquare.exactValue_check
#print axioms HilbertSquare.denom_lower
#print axioms HilbertSquare.denom_pos
#print axioms HilbertSquare.z_bounds
#print axioms HilbertSquare.denom_z
#print axioms HilbertSquare.geometric_identity
#print axioms HilbertSquare.lower_pointwise
#print axioms HilbertSquare.tangent_area_identity
#print axioms HilbertSquare.polar_pair_excesses
#print axioms HilbertSquare.polynomial_integral_lower
#print axioms HilbertSquare.exp_one_bounds
#print axioms HilbertSquare.tanh_one_lower
#print axioms HilbertSquare.tanh_one_lt_one
#print axioms HilbertSquare.hyperbolic_unit_upper
#print axioms HilbertSquare.density_nonneg
#print axioms HilbertSquare.denom_uniform
#print axioms HilbertSquare.density_bound
#print axioms HilbertSquare.density_integrable_y
#print axioms HilbertSquare.density_integral_continuous
#print axioms HilbertSquare.density_integrable_outer
#print axioms HilbertSquare.inner_lower
#print axioms HilbertSquare.density_t0_lower
#print axioms HilbertSquare.density_outer_nonneg
#print axioms HilbertSquare.density_unit_lower
#print axioms HilbertSquare.square_unit_integral_counterexample
#print axioms HilbertSquare.clipped_linear_integral
#print axioms HilbertSquare.box_slice
#print axioms HilbertSquare.tangentBox_symmetry
#print axioms HilbertSquare.redundant_cross_pairs
#print axioms HilbertSquare.tangent_slice_area
#print axioms HilbertSquare.polar_box_exact
