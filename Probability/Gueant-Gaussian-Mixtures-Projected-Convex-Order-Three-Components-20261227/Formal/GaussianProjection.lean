import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Convex.Function
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

open MeasureTheory ProbabilityTheory
namespace GaussianProjection
noncomputable section

def slope (t : ℝ) : ℝ := (2*t)/(1-t^2)
def kappa (t : ℝ) : ℝ := (1-t^2)/(2*t)
def support (t x y : ℝ) : ℝ :=
  t*|x|+(|kappa t*x+y|+|kappa t*x-y|)/2

theorem abs_pair (u v : ℝ) : (|u+v|+|u-v|)/2 = max |u| |v| := by
  rcases le_total 0 u with hu|hu <;> rcases le_total 0 v with hv|hv <;>
    rcases le_total 0 (u+v) with hp|hp <;> rcases le_total 0 (u-v) with hm|hm <;>
      simp [abs_of_nonneg,abs_of_nonpos,hu,hv,hp,hm,max_def] <;> (try split) <;> (try intro h) <;> linarith

theorem positive_kappa {t : ℝ} (ht : 0<t) (ht' : t<1) : 0<kappa t := by
  unfold kappa
  apply div_pos
  · nlinarith
  · positivity

theorem kappa_identity {t : ℝ} (ht : 0<t) : 2*t*kappa t = 1-t^2 := by
  unfold kappa
  field_simp

theorem support_ge_norm {t : ℝ} (ht : 0<t) (ht' : t<1) (x y : ℝ) :
    Real.sqrt (x^2+y^2) ≤ support t x y := by
  have hk := positive_kappa ht ht'
  have he := kappa_identity ht
  have hu := abs_nonneg x
  have hv := abs_nonneg y
  have hxx : |x|^2=x^2 := sq_abs x
  have hyy : |y|^2=y^2 := sq_abs y
  unfold support
  rw [abs_pair,abs_mul,abs_of_pos hk]
  apply (Real.sqrt_le_iff).mpr
  constructor
  · positivity
  · by_cases h : |y| ≤ kappa t*|x|
    · rw [max_eq_left h]
      have hsq := mul_nonneg (sub_nonneg.mpr h) (by positivity : 0≤kappa t*|x|+|y|)
      have hprod := congrArg (fun a : ℝ => a*|x|^2) he
      nlinarith
    · have h' : kappa t*|x| ≤ |y| := le_of_not_ge h
      rw [max_eq_right h']
      have hprod := mul_nonneg (sub_nonneg.mpr h') (by positivity : 0≤2*t*|x|)
      have hbal := congrArg (fun a : ℝ => a*|x|^2) he
      nlinarith

def hinge (b z : ℝ) := max (|z|-b) 0
def test (a x y : ℝ) : ℝ := max |y| (a*|x|-1)

theorem test_nonneg (a x y : ℝ) : 0 ≤ test a x y := le_trans (abs_nonneg y) (le_max_left _ _)

theorem test_upper {a : ℝ} (ha : 0≤a) (x y : ℝ) :
    test a x y ≤ |y|+a*|x| := by
  unfold test
  have hh := mul_nonneg ha (abs_nonneg x)
  exact max_le (by linarith) (by linarith [abs_nonneg y])

theorem test_decompose (a x y : ℝ) : test a x y = |y|+max (a*|x|-1-|y|) 0 := by
  unfold test
  rw [max_def,max_def]
  split <;> split <;> linarith

theorem test_axis {a s : ℝ} (ha : 0<a) (hs : 0<s) (z : ℝ) :
    test a (s*z) 0 = a*s*hinge (1/(a*s)) z := by
  unfold test hinge
  rw [abs_zero,abs_mul,abs_of_pos hs,← mul_assoc,mul_max_of_nonneg _ _ (by positivity),mul_zero]
  have he : a*s*(|z|-(1/(a*s))) = a*s*|z|-1 := by
    field_simp
  rw [he,max_comm]

theorem test_slant {a k : ℝ} (_ha : 0≤a) (hk : 0≤k) (hak : a*k=1) (z : ℝ) :
    test a (k*z) z = |z| := by
  unfold test
  rw [abs_mul,abs_of_nonneg hk,← mul_assoc,hak,one_mul,max_eq_left]
  linarith

theorem test_lipschitz_l1 {a : ℝ} (ha : 0≤a) (ha' : a≤1) (x y u v : ℝ) :
    |test a (x+u) (y+v)-test a x y| ≤ |u|+|v| := by
  have hx := abs_add_le x u
  have hy := abs_add_le y v
  have hx' : |x| ≤ |x+u|+|u| := by
    have h := abs_sub (x+u) u
    simpa using h
  have hy' : |y| ≤ |y+v|+|v| := by
    have h := abs_sub (y+v) v
    simpa using h
  have hu := abs_nonneg u
  have hv := abs_nonneg v
  apply abs_le.mpr
  unfold test
  constructor
  · have h₁ : |y| ≤ max |y+v| (a*|x+u|-1)+(|u|+|v|) :=
      by linarith [le_max_left |y+v| (a*|x+u|-1)]
    have h₂ : a*|x|-1 ≤ max |y+v| (a*|x+u|-1)+(|u|+|v|) := by
      have hm := mul_le_mul_of_nonneg_left hx' ha
      have hm' := mul_le_mul_of_nonneg_right ha' hu
      linarith [le_max_right |y+v| (a*|x+u|-1)]
    have := max_le h₁ h₂
    linarith
  · have h₁ : |y+v| ≤ max |y| (a*|x|-1)+(|u|+|v|) :=
      by linarith [le_max_left |y| (a*|x|-1)]
    have h₂ : a*|x+u|-1 ≤ max |y| (a*|x|-1)+(|u|+|v|) := by
      have hm := mul_le_mul_of_nonneg_left hx ha
      have hm' := mul_le_mul_of_nonneg_right ha' hu
      linarith [le_max_right |y| (a*|x|-1)]
    have := max_le h₁ h₂
    linarith

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

def absMean := ∫ z, |z| ∂μ
def hingeMean (b : ℝ) := ∫ z, hinge b z ∂μ
def sourceMean (a : ℝ) := ∫ p : ℝ×ℝ, test a p.1 p.2 ∂μ.prod μ

theorem hinge_nonneg (b z : ℝ) : 0 ≤ hinge b z := le_max_right _ _

theorem hinge_integrable (hμ : Integrable (fun z : ℝ => |z|) μ) (b : ℝ) :
    Integrable (hinge b) μ := by
  apply (hμ.add (integrable_const |b|)).mono' (by unfold hinge; fun_prop)
  exact ae_of_all _ fun z => by
    rw [Real.norm_eq_abs,abs_of_nonneg (hinge_nonneg _ _)]
    unfold hinge
    change max (|z|-b) 0 ≤ |z|+|b|
    apply max_le
    · linarith [neg_abs_le b]
    · positivity

theorem hingeMean_mono (hμ : Integrable (fun z : ℝ => |z|) μ) {b c : ℝ} (h : b≤c) :
    hingeMean μ c ≤ hingeMean μ b := by
  apply integral_mono (hinge_integrable μ hμ _) (hinge_integrable μ hμ _)
  intro z
  exact max_le_max (by linarith : |z|-c≤|z|-b) le_rfl

omit [IsProbabilityMeasure μ] in
theorem absMean_nonneg : 0 ≤ absMean μ := integral_nonneg fun z => abs_nonneg z

theorem test_integrable_section (hμ : Integrable (fun z : ℝ => |z|) μ) (a x : ℝ) :
    Integrable (test a x) μ := by
  apply (hμ.add (integrable_const |a*|x|-1|)).mono' (by unfold test; fun_prop)
  exact ae_of_all _ fun z => by
    rw [Real.norm_eq_abs,abs_of_nonneg (test_nonneg _ _ _)]
    unfold test
    change max |z| (a*|x|-1) ≤ |z|+|a*|x|-1|
    apply max_le
    · linarith [abs_nonneg (a*|x|-1)]
    · linarith [le_abs_self (a*|x|-1),abs_nonneg z]

theorem test_integrable_prod (hμ : Integrable (fun z : ℝ => |z|) μ) {a : ℝ} (ha : 0≤a) :
    Integrable (fun p : ℝ×ℝ => test a p.1 p.2) (μ.prod μ) := by
  have h1 : Integrable (fun p : ℝ×ℝ => |p.1|) (μ.prod μ) := hμ.comp_fst μ
  have h2 : Integrable (fun p : ℝ×ℝ => |p.2|) (μ.prod μ) := hμ.comp_snd μ
  have hk := h2.add (h1.const_mul a)
  apply hk.mono' (by unfold test; fun_prop)
  exact ae_of_all _ fun p => by
    rw [Real.norm_eq_abs,abs_of_nonneg (test_nonneg _ _ _)]
    exact test_upper ha _ _

theorem sourceMean_lower (hμ : Integrable (fun z : ℝ => |z|) μ)
    {a : ℝ} (ha : 0<a) (hc : absMean μ≤1) :
    absMean μ+a*hingeMean μ (2/a) ≤ sourceMean μ a := by
  have hs : Integrable (fun p : ℝ×ℝ => test a p.1 p.2) (μ.prod μ) := test_integrable_prod μ hμ ha.le
  unfold sourceMean
  rw [integral_prod _ hs]
  have hsec (x : ℝ) : max (absMean μ) (a*|x|-1) ≤ ∫ y, test a x y ∂μ := by
    apply max_le
    · exact integral_mono hμ (test_integrable_section μ hμ a x) (fun _ => le_max_left _ _)
    · simpa using integral_mono (integrable_const (a*|x|-1)) (test_integrable_section μ hμ a x)
        (fun _ => le_max_right _ _)
  have hpt (x : ℝ) : absMean μ + a*hinge (2/a) x ≤ ∫ y, test a x y ∂μ := by
    have hh : a*hinge (2/a) x = max (a*|x|-2) 0 := by
      unfold hinge
      rw [mul_max_of_nonneg _ _ ha.le,mul_zero]
      congr 1
      field_simp
    rw [hh]
    by_cases h : 0≤a*|x|-2
    · rw [max_eq_left h]
      linarith [hsec x,le_max_right (absMean μ) (a*|x|-1)]
    · rw [max_eq_right (le_of_not_ge h)]
      linarith [hsec x,le_max_left (absMean μ) (a*|x|-1)]
  have hi : Integrable (fun x => absMean μ+a*hinge (2/a) x) μ :=
    (integrable_const _).add ((hinge_integrable μ hμ _).const_mul a)
  have hh := integral_mono hi hs.integral_prod_left hpt
  rw [integral_add (integrable_const _) ((hinge_integrable μ hμ _).const_mul a),integral_const_mul] at hh
  simpa [hingeMean] using hh

def eqA : ℝ := 12/35
def singularMean :=
    (∫ z, test eqA (z/2) 0 ∂μ)/3 +
    (∫ z, test eqA (35/8*z) (12/8*z) ∂μ)/3 +
    (∫ z, test eqA (35/8*z) (-12/8*z) ∂μ)/3

omit [IsProbabilityMeasure μ] in
theorem singularMean_formula :
    singularMean μ = absMean μ + (2/35)*hingeMean μ (35/6) := by
  have haxis (z : ℝ) : test eqA (z/2) 0 = (6/35)*hinge (35/6) z := by
    have h := test_axis (a:=eqA) (s:=1/2) (by norm_num [eqA]) (by norm_num) z
    norm_num [eqA] at h
    rw [← h]
    congr 1
    ring
  have hplus (z : ℝ) : test eqA (35/8*z) (12/8*z) = (12/8)*|z| := by
    have h : test eqA ((35/12)*(12/8*z)) (12/8*z) = |12/8*z| :=
      test_slant (a:=eqA) (k:=35/12) (by norm_num [eqA]) (by norm_num) (by norm_num [eqA]) _
    convert h using 1
    · congr 1
      ring
    · rw [abs_mul,abs_of_nonneg (by norm_num : 0≤(12:ℝ)/8)]
  have hminus (z : ℝ) : test eqA (35/8*z) (-12/8*z) = (12/8)*|z| := by
    rw [← hplus]
    unfold test
    congr 1
    rw [show (-12:ℝ)/8*z=-(12/8*z) by ring,abs_neg]
  unfold singularMean
  simp_rw [haxis,hplus,hminus,integral_const_mul]
  unfold hingeMean absMean
  ring

theorem equal_weight_gap (hμ : Integrable (fun z : ℝ => |z|) μ)
    (hc : absMean μ≤1) :
    (2/7)*hingeMean μ (35/6) ≤ sourceMean μ eqA - singularMean μ := by
  have h := sourceMean_lower μ hμ (a:=eqA) (by norm_num [eqA]) hc
  rw [singularMean_formula]
  norm_num [eqA] at h ⊢
  linarith

theorem equal_support (x y : ℝ) :
    Real.sqrt (x*x+y*y) ≤ (|x/2|+|35/8*x+12/8*y|+|35/8*x-12/8*y|)/3 := by
  have h := support_ge_norm (t:=1/6) (by norm_num) (by norm_num) x y
  unfold support kappa at h
  norm_num at h
  have he : (|x/2|+|35/8*x+12/8*y|+|35/8*x-12/8*y|)/3 =
    1/6*|x|+(|35/12*x+y|+|35/12*x-y|)/2 := by
    rw [abs_div,abs_of_pos (by norm_num : 0<(2:ℝ))]
    have hp : (35:ℝ)/8*x+12/8*y = (3/2)*(35/12*x+y) := by ring
    have hm : (35:ℝ)/8*x-12/8*y = (3/2)*(35/12*x-y) := by ring
    rw [hp,hm,abs_mul,abs_mul,abs_of_pos (by norm_num : 0<(3:ℝ)/2)]
    ring
  rw [he]
  convert h using 1
  ring_nf

def std : Measure ℝ := gaussianReal 0 1

instance : IsProbabilityMeasure std := by unfold std; infer_instance

theorem std_abs_integrable : Integrable (fun z : ℝ => |z|) std := by
  exact ((memLp_id_gaussianReal (μ:=0) (v:=1) 1).integrable (by norm_num)).abs

theorem std_sq_integral : ∫ z, z^2 ∂std = 1 := by
  have hv := variance_fun_id_gaussianReal (μ:=0) (v:=1)
  rw [variance_eq_integral measurable_id'.aemeasurable,integral_id_gaussianReal] at hv
  simpa [std] using hv

theorem std_absMean_le_one : absMean std≤1 := by
  have hs : Integrable (fun z : ℝ => z^2) std := by
    exact ((memLp_id_gaussianReal (μ:=0) (v:=1) 2).integrable_sq)
  have hpt (z : ℝ) : 2*|z|≤z^2+1 := by nlinarith only [sq_nonneg (|z|-1),sq_abs z]
  have h := integral_mono (std_abs_integrable.const_mul 2) (hs.add (integrable_const (1:ℝ))) hpt
  change (∫ z, 2*|z| ∂std) ≤ ∫ z, z^2+1 ∂std at h
  rw [integral_const_mul,integral_add hs (integrable_const 1),std_sq_integral,integral_const] at h
  simp at h
  unfold absMean
  linarith

theorem pdf_lower (z : ℝ) (hz : z∈Set.Icc (6:ℝ) 7) :
    1/(3*3^25 : ℝ) ≤ gaussianPDFReal 0 1 z := by
  have hs : 0<Real.sqrt (2*Real.pi) := Real.sqrt_pos.mpr (by positivity)
  have hs' : Real.sqrt (2*Real.pi) ≤ 3 := by
    apply Real.sqrt_le_iff.mpr
    constructor
    · norm_num
    · linarith [Real.pi_lt_four]
  have h1 : (1:ℝ)/3 ≤ (Real.sqrt (2*Real.pi))⁻¹ := by
    rw [← one_div]
    exact div_le_div_of_nonneg_left (by norm_num) hs hs'
  have hz6 := hz.1
  have hz7 := hz.2
  have hzsq : z^2≤49 := by nlinarith [mul_nonneg (sub_nonneg.mpr hz7) (by linarith : 0≤z+7)]
  have he : Real.exp (-25) ≤ Real.exp (-z^2/2) := Real.exp_le_exp.mpr (by linarith)
  have he' : (1:ℝ)/3^25 ≤ Real.exp (-25) := by
    rw [Real.exp_neg,show Real.exp (25:ℝ)=Real.exp 1 ^ 25 by rw [← Real.exp_nat_mul]; norm_num,← one_div]
    exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (pow_le_pow_left₀ (by positivity) Real.exp_one_lt_three.le 25)
  rw [gaussianPDFReal]
  norm_num
  have hm := mul_le_mul h1 (he'.trans he) (by positivity : 0≤(1:ℝ)/3^25)
    (by positivity : 0≤(Real.sqrt (2*Real.pi))⁻¹)
  norm_num at hm ⊢
  exact hm

theorem std_interval_lower :
    1/(3*3^25 : ℝ) ≤ std.real (Set.Icc (6:ℝ) 7) := by
  let I := Set.Icc (6:ℝ) 7
  have hI : MeasurableSet I := measurableSet_Icc
  have h := setIntegral_mono_on (μ:=volume) (s:=I)
    (integrable_const (1/(3*3^25 : ℝ)) : Integrable _ (volume.restrict I))
    (integrable_gaussianPDFReal 0 1).restrict hI (fun z hz => pdf_lower z hz)
  rw [setIntegral_const] at h
  have hv : volume.real I = 1 := by norm_num [I,Measure.real,Real.volume_Icc]
  simp [hv] at h
  have hnon : 0 ≤ ∫ z in I, gaussianPDFReal 0 1 z := integral_nonneg (fun z => gaussianPDFReal_nonneg 0 1 z)
  unfold Measure.real std
  rw [gaussianReal_apply_eq_integral 0 (by norm_num) I,ENNReal.toReal_ofReal hnon]
  simpa [div_eq_mul_inv,mul_comm] using h

theorem std_hinge_lower :
    1/(18*3^25 : ℝ) ≤ hingeMean std (35/6) := by
  let I := Set.Icc (6:ℝ) 7
  have hI : MeasurableSet I := measurableSet_Icc
  have hpt (z : ℝ) : I.indicator (fun _ => (1:ℝ)/6) z ≤ hinge (35/6) z := by
    by_cases hz : z∈I
    · rw [Set.indicator_of_mem hz]
      unfold hinge
      have h6 : 6≤z := hz.1
      rw [abs_of_nonneg (by linarith)]
      linarith [le_max_left (z-35/6) 0]
    · rw [Set.indicator_of_notMem hz]
      exact hinge_nonneg _ _
  have hi : Integrable (I.indicator (fun _ => (1:ℝ)/6)) std :=
    (integrable_const _).indicator hI
  have h := integral_mono hi (hinge_integrable std std_abs_integrable _) hpt
  rw [integral_indicator_const _ hI,smul_eq_mul] at h
  have hv := std_interval_lower
  change 1/(3*3^25 : ℝ) ≤ std.real I at hv
  unfold hingeMean
  norm_num at hv h ⊢
  linarith

def convexTest (p : ℝ×ℝ) := test eqA p.1 p.2

theorem convexTest_convex : ConvexOn ℝ Set.univ convexTest := by
  constructor
  · exact convex_univ
  · intro p _ q _ a b ha hb hab
    have hx : |a*p.1+b*q.1| ≤ a*|p.1|+b*|q.1| := by
      have h := abs_add_le (a*p.1) (b*q.1)
      rwa [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb] at h
    have hy : |a*p.2+b*q.2| ≤ a*|p.2|+b*|q.2| := by
      have h := abs_add_le (a*p.2) (b*q.2)
      rwa [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb] at h
    change test eqA (a*p.1+b*q.1) (a*p.2+b*q.2) ≤ a*test eqA p.1 p.2+b*test eqA q.1 q.2
    have hxa := mul_le_mul_of_nonneg_left hx (by norm_num [eqA] : 0≤eqA)
    unfold test
    apply max_le
    · exact hy.trans (add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ _) ha)
        (mul_le_mul_of_nonneg_left (le_max_left _ _) hb))
    · have h := add_le_add (mul_le_mul_of_nonneg_left (le_max_right |p.2| (eqA*|p.1|-1)) ha)
        (mul_le_mul_of_nonneg_left (le_max_right |q.2| (eqA*|q.1|-1)) hb)
      nlinarith only [hxa,h,hab]

def quad (σ α β x y : ℝ) := (α*x+β*y)^2+σ^2*(x^2+y^2)
def sd (σ α β x y : ℝ) := Real.sqrt (quad σ α β x y)

theorem quad_pos {σ : ℝ} (hσ : 0<σ) (α β x y : ℝ) (hn : x≠0 ∨ y≠0) :
    0<quad σ α β x y := by
  unfold quad
  rcases hn with hx|hy
  · have h : 0<x^2 := sq_pos_of_ne_zero hx
    positivity
  · have h : 0<y^2 := sq_pos_of_ne_zero hy
    positivity

theorem sd_ge_linear (σ α β x y : ℝ) : |α*x+β*y| ≤ sd σ α β x y := by
  unfold sd quad
  rw [← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt (le_add_of_nonneg_right (by positivity))

theorem noisy_projected_support (σ x y : ℝ) :
    Real.sqrt (x^2+y^2) ≤
      (sd σ (1/2) 0 x y + sd σ (35/8) (12/8) x y + sd σ (35/8) (-12/8) x y)/3 := by
  have h := equal_support x y
  have h₁ := sd_ge_linear σ (1/2) 0 x y
  have h₂ := sd_ge_linear σ (35/8) (12/8) x y
  have h₃ := sd_ge_linear σ (35/8) (-12/8) x y
  rw [show (1:ℝ)/2*x+0*y=x/2 by ring] at h₁
  rw [show (35:ℝ)/8*x+(-12)/8*y=35/8*x-12/8*y by ring] at h₃
  rw [← pow_two,← pow_two] at h
  linarith

def noiseMean (σ α β : ℝ) :=
    ∫ p : ℝ×(ℝ×ℝ), test eqA (α*p.1+σ*p.2.1) (β*p.1+σ*p.2.2) ∂std.prod (std.prod std)

theorem noiseMean_upper (σ α β : ℝ) (hσ : 0≤σ) :
    noiseMean σ α β ≤ (∫ z, test eqA (α*z) (β*z) ∂std) + 2*σ*absMean std := by
  let ν := std.prod std
  let ξ := std.prod ν
  have hZ : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.1|) ξ := std_abs_integrable.comp_fst ν
  have hU : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.2.1|) ξ :=
    (std_abs_integrable.comp_fst std).comp_snd std
  have hV : Integrable (fun p : ℝ×(ℝ×ℝ) => |p.2.2|) ξ :=
    (std_abs_integrable.comp_snd std).comp_snd std
  have h0 : Integrable (fun z : ℝ => test eqA (α*z) (β*z)) std := by
    apply (std_abs_integrable.const_mul (|β|+eqA*|α|)).mono' (by unfold test; fun_prop)
    exact ae_of_all _ fun z => by
      rw [Real.norm_eq_abs,abs_of_nonneg (test_nonneg _ _ _)]
      have h := test_upper (a:=eqA) (by norm_num [eqA]) (α*z) (β*z)
      rw [abs_mul,abs_mul] at h
      change _ ≤ (|β|+eqA*|α|)*|z|
      convert h using 1
      ring
  have hI := (h0.comp_fst ν).add ((hU.add hV).const_mul σ)
  have hP (p : ℝ×(ℝ×ℝ)) :
      test eqA (α*p.1+σ*p.2.1) (β*p.1+σ*p.2.2) ≤
        test eqA (α*p.1) (β*p.1)+σ*(|p.2.1|+|p.2.2|) := by
    have h := test_lipschitz_l1 (a:=eqA) (by norm_num [eqA]) (by norm_num [eqA])
      (α*p.1) (β*p.1) (σ*p.2.1) (σ*p.2.2)
    rw [abs_mul,abs_mul,abs_of_nonneg hσ] at h
    have h' := (abs_le.mp h).2
    linarith
  have hJ : Integrable (fun p : ℝ×(ℝ×ℝ) =>
      test eqA (α*p.1+σ*p.2.1) (β*p.1+σ*p.2.2)) ξ := by
    apply hI.mono' (by unfold test; fun_prop)
    exact ae_of_all _ fun p => by
      rw [Real.norm_eq_abs,abs_of_nonneg (test_nonneg _ _ _)]
      exact hP p
  have h := integral_mono hJ hI hP
  change noiseMean σ α β ≤ ∫ p : ℝ×(ℝ×ℝ), test eqA (α*p.1) (β*p.1)+σ*(|p.2.1|+|p.2.2|) ∂ξ at h
  have hi1 : Integrable (fun p : ℝ×(ℝ×ℝ) => test eqA (α*p.1) (β*p.1)) ξ := h0.comp_fst ν
  have hi2 : Integrable (fun p : ℝ×(ℝ×ℝ) => σ*(|p.2.1|+|p.2.2|)) ξ := (hU.add hV).const_mul σ
  rw [integral_add hi1 hi2,integral_const_mul,integral_add hU hV] at h
  have hz : (∫ p : ℝ×(ℝ×ℝ), test eqA (α*p.1) (β*p.1) ∂ξ) =
      ∫ z, test eqA (α*z) (β*z) ∂std := by
    unfold ξ
    rw [integral_prod _ (h0.comp_fst ν)]
    simp
  have hu : (∫ p : ℝ×(ℝ×ℝ), |p.2.1| ∂ξ) = absMean std := by
    unfold ξ ν absMean
    rw [integral_prod _ hU]
    change (∫ _ : ℝ, (∫ p : ℝ×ℝ, |p.1| ∂std.prod std) ∂std)=_
    rw [integral_prod _ (std_abs_integrable.comp_fst std)]
    simp
  have hv : (∫ p : ℝ×(ℝ×ℝ), |p.2.2| ∂ξ) = absMean std := by
    unfold ξ ν absMean
    rw [integral_prod _ hV]
    change (∫ _ : ℝ, (∫ p : ℝ×ℝ, |p.2| ∂std.prod std) ∂std)=_
    rw [integral_prod _ (std_abs_integrable.comp_snd std)]
    simp
  rw [hz,hu,hv] at h
  linarith

def noisyMixture (σ : ℝ) :=
    noiseMean σ (1/2) 0 / 3 + noiseMean σ (35/8) (12/8)/3 +
      noiseMean σ (35/8) (-12/8)/3

theorem noisyMixture_upper (σ : ℝ) (hσ : 0≤σ) :
    noisyMixture σ ≤ singularMean std+2*σ*absMean std := by
  have h1 := noiseMean_upper σ (1/2) 0 hσ
  have h2 := noiseMean_upper σ (35/8) (12/8) hσ
  have h3 := noiseMean_upper σ (35/8) (-12/8) hσ
  unfold noisyMixture singularMean
  have he : (fun z : ℝ => test eqA ((1/2)*z) (0*z)) = fun z => test eqA (z/2) 0 := by
    funext z
    congr 1 <;> ring
  rw [he] at h1
  linarith

theorem actual_strict_gap :
    noisyMixture (1/(10^15 : ℝ)) < sourceMean std eqA := by
  have hgap := equal_weight_gap std std_abs_integrable std_absMean_le_one
  have hn := noisyMixture_upper (1/(10^15 : ℝ)) (by positivity)
  have hh := std_hinge_lower
  have hc := std_absMean_le_one
  norm_num at hgap hn hh hc ⊢
  linarith

theorem rational_covariance_fixture :
    let σ : ℝ := 1/10^15
    (∀ x y : ℝ, x≠0 ∨ y≠0 →
      0<quad σ (1/2) 0 x y ∧
      0<quad σ (35/8) (12/8) x y ∧
      0<quad σ (35/8) (-12/8) x y) ∧
    (∀ x y : ℝ, Real.sqrt (x^2+y^2) ≤
      (sd σ (1/2) 0 x y+sd σ (35/8) (12/8) x y+sd σ (35/8) (-12/8) x y)/3) ∧
    ConvexOn ℝ Set.univ convexTest ∧ noisyMixture σ<sourceMean std eqA := by
  dsimp only
  refine ⟨?_,noisy_projected_support _,convexTest_convex,actual_strict_gap⟩
  intro x y hn
  exact ⟨quad_pos (by positivity) _ _ _ _ hn,quad_pos (by positivity) _ _ _ _ hn,
    quad_pos (by positivity) _ _ _ _ hn⟩

def projMean (f : ℝ→ℝ) (s : ℝ) := ∫ z, f (s*z) ∂std

theorem std_map_neg : std.map (fun z=>-z)=std := by
  unfold std
  rw [gaussianReal_map_neg,neg_zero]

theorem projMean_even {f : ℝ→ℝ} (s : ℝ)
    (hfs : Integrable (fun z => f (s*z)) std) :
    projMean f (-s)=projMean f s := by
  unfold projMean
  have hm : AEStronglyMeasurable (fun z => f (s*z)) (std.map fun z=>-z) := by
    rw [std_map_neg]
    exact hfs.aestronglyMeasurable
  have h := integral_map (μ:=std) (φ:=fun z : ℝ => -z) (f:=fun z : ℝ => f (s*z))
    (by fun_prop : AEMeasurable (fun z : ℝ => -z) std) hm
  rw [std_map_neg] at h
  rw [h]
  congr 1
  funext z
  congr 1
  ring

theorem projMean_neg_integrable {f : ℝ→ℝ} (s : ℝ)
    (hfs : Integrable (fun z => f (s*z)) std) :
    Integrable (fun z=>f ((-s)*z)) std := by
  have hm : Integrable (fun z => f (s*z)) (std.map fun z=>-z) := by rwa [std_map_neg]
  have hh := hm.comp_aemeasurable (by fun_prop : AEMeasurable (fun z : ℝ => -z) std)
  convert hh using 1
  ext z
  congr 1
  ring

theorem convex_three {f : ℝ→ℝ} (hf : ConvexOn ℝ Set.univ f) (x y z : ℝ) :
    f ((x+y+z)/3) ≤ (f x+f y+f z)/3 := by
  have hconv := hf.2
  have h₁ := hconv (x:=x) (y:=y) (Set.mem_univ _) (Set.mem_univ _)
    (a:=(1/2:ℝ)) (b:=1/2) (by norm_num) (by norm_num) (by norm_num)
  have h₂ := hconv (x:=(x+y)/2) (y:=z) (Set.mem_univ _) (Set.mem_univ _)
    (a:=(2/3:ℝ)) (b:=1/3) (by norm_num) (by norm_num) (by norm_num)
  simp only [smul_eq_mul] at h₁ h₂
  rw [show (1:ℝ)/2*x+1/2*y=(x+y)/2 by ring] at h₁
  rw [show (2:ℝ)/3*((x+y)/2)+1/3*z=(x+y+z)/3 by ring] at h₂
  linarith

theorem actual_scalar_three_convex_order {f : ℝ→ℝ} (hf : ConvexOn ℝ Set.univ f)
    (s a b c : ℝ) (hs : 0≤s) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c)
    (h : s≤(a+b+c)/3)
    (hfs : Integrable (fun z=>f (s*z)) std)
    (hfa : Integrable (fun z=>f (a*z)) std)
    (hfb : Integrable (fun z=>f (b*z)) std)
    (hfc : Integrable (fun z=>f (c*z)) std) :
    projMean f s ≤ (projMean f a+projMean f b+projMean f c)/3 := by
  let T := (a+b+c)/3
  by_cases hT : T=0
  · have hs0 : s=0 := by dsimp [T] at hT; linarith
    have ha0 : a=0 := by dsimp [T] at hT; linarith
    have hb0 : b=0 := by dsimp [T] at hT; linarith
    have hc0 : c=0 := by dsimp [T] at hT; linarith
    rw [hs0,ha0,hb0,hc0]
    ring_nf
    exact le_rfl
  · have hTp : 0<T := lt_of_le_of_ne (by dsimp [T]; linarith) (Ne.symm hT)
    let l := (1+s/T)/2
    have hl : 0≤l := by dsimp [l]; positivity
    have hl' : 0≤1-l := by
      have hd : s/T≤1 := (div_le_one hTp).mpr h
      dsimp [l]; linarith
    have hcoef : l*T+(1-l)*(-T)=s := by
      dsimp [l]
      field_simp
      ring
    have hpt (z : ℝ) : f (s*z) ≤
      l*((f (a*z)+f (b*z)+f (c*z))/3)+(1-l)*((f ((-a)*z)+f ((-b)*z)+f ((-c)*z))/3) := by
      have hconv := hf.2
      have hh := hconv (x:=T*z) (y:=(-T)*z) (Set.mem_univ _) (Set.mem_univ _)
        (a:=l) (b:=1-l) hl hl' (by ring)
      simp only [smul_eq_mul] at hh
      rw [← mul_assoc,← mul_assoc,← add_mul,hcoef] at hh
      have hp := convex_three hf (a*z) (b*z) (c*z)
      have hn := convex_three hf ((-a)*z) ((-b)*z) ((-c)*z)
      have hp' : f (T*z) ≤ (f (a*z)+f (b*z)+f (c*z))/3 := by
        convert hp using 1
        congr 1
        dsimp [T]; ring
      have hn' : f ((-T)*z) ≤ (f ((-a)*z)+f ((-b)*z)+f ((-c)*z))/3 := by
        convert hn using 1
        congr 1
        dsimp [T]; ring
      exact hh.trans (add_le_add (mul_le_mul_of_nonneg_left hp' hl)
        (mul_le_mul_of_nonneg_left hn' hl'))
    have hna := projMean_neg_integrable a hfa
    have hnb := projMean_neg_integrable b hfb
    have hnc := projMean_neg_integrable c hfc
    have hp : Integrable (fun z => (f (a*z)+f (b*z)+f (c*z))/3) std := (hfa.add hfb |>.add hfc).div_const 3
    have hn : Integrable (fun z => (f ((-a)*z)+f ((-b)*z)+f ((-c)*z))/3) std := (hna.add hnb |>.add hnc).div_const 3
    have hi1 : Integrable (fun z=>l*((f (a*z)+f (b*z)+f (c*z))/3)) std := hp.const_mul l
    have hi2 : Integrable (fun z=>(1-l)*((f ((-a)*z)+f ((-b)*z)+f ((-c)*z))/3)) std := hn.const_mul (1-l)
    have hh := integral_mono hfs (hi1.add hi2) hpt
    change (∫ z, f (s*z) ∂std) ≤ ∫ z, l*((f (a*z)+f (b*z)+f (c*z))/3)+(1-l)*((f ((-a)*z)+f ((-b)*z)+f ((-c)*z))/3) ∂std at hh
    have hpa : Integrable (fun z=> f (a*z)+f (b*z)) std := hfa.add hfb
    have hna' : Integrable (fun z=> f ((-a)*z)+f ((-b)*z)) std := hna.add hnb
    rw [integral_add hi1 hi2,integral_const_mul,integral_const_mul,integral_div,integral_div,
      integral_add hpa hfc,integral_add hfa hfb,integral_add hna' hnc,
      integral_add hna hnb] at hh
    change projMean f s ≤ l*((projMean f a+projMean f b+projMean f c)/3)+
      (1-l)*((projMean f (-a)+projMean f (-b)+projMean f (-c))/3) at hh
    rw [projMean_even a hfa,projMean_even b hfb,projMean_even c hfc] at hh
    nlinarith only [hh]

theorem actual_equal_weight_scalar_order (x y : ℝ) {f : ℝ→ℝ} (hf : ConvexOn ℝ Set.univ f)
    (h0 : Integrable (fun z=>f (Real.sqrt (x^2+y^2)*z)) std)
    (h1 : Integrable (fun z=>f (sd (1/10^15) (1/2) 0 x y*z)) std)
    (h2 : Integrable (fun z=>f (sd (1/10^15) (35/8) (12/8) x y*z)) std)
    (h3 : Integrable (fun z=>f (sd (1/10^15) (35/8) (-12/8) x y*z)) std) :
    projMean f (Real.sqrt (x^2+y^2)) ≤
      (projMean f (sd (1/10^15) (1/2) 0 x y) +
       projMean f (sd (1/10^15) (35/8) (12/8) x y) +
       projMean f (sd (1/10^15) (35/8) (-12/8) x y))/3 := by
  exact actual_scalar_three_convex_order hf _ _ _ _ (by positivity) (by unfold sd; positivity)
    (by unfold sd; positivity) (by unfold sd; positivity) (noisy_projected_support _ x y)
    h0 h1 h2 h3

end
end GaussianProjection

#print axioms GaussianProjection.abs_pair
#print axioms GaussianProjection.positive_kappa
#print axioms GaussianProjection.kappa_identity
#print axioms GaussianProjection.support_ge_norm
#print axioms GaussianProjection.test_nonneg
#print axioms GaussianProjection.test_upper
#print axioms GaussianProjection.test_decompose
#print axioms GaussianProjection.test_axis
#print axioms GaussianProjection.test_slant
#print axioms GaussianProjection.test_lipschitz_l1
#print axioms GaussianProjection.hinge_nonneg
#print axioms GaussianProjection.hinge_integrable
#print axioms GaussianProjection.hingeMean_mono
#print axioms GaussianProjection.absMean_nonneg
#print axioms GaussianProjection.test_integrable_section
#print axioms GaussianProjection.test_integrable_prod
#print axioms GaussianProjection.sourceMean_lower
#print axioms GaussianProjection.singularMean_formula
#print axioms GaussianProjection.equal_weight_gap
#print axioms GaussianProjection.equal_support
#print axioms GaussianProjection.std_abs_integrable
#print axioms GaussianProjection.std_sq_integral
#print axioms GaussianProjection.std_absMean_le_one
#print axioms GaussianProjection.pdf_lower
#print axioms GaussianProjection.std_interval_lower
#print axioms GaussianProjection.std_hinge_lower
#print axioms GaussianProjection.convexTest_convex
#print axioms GaussianProjection.quad_pos
#print axioms GaussianProjection.sd_ge_linear
#print axioms GaussianProjection.noisy_projected_support
#print axioms GaussianProjection.noiseMean_upper
#print axioms GaussianProjection.noisyMixture_upper
#print axioms GaussianProjection.actual_strict_gap
#print axioms GaussianProjection.rational_covariance_fixture
#print axioms GaussianProjection.std_map_neg
#print axioms GaussianProjection.projMean_even
#print axioms GaussianProjection.projMean_neg_integrable
#print axioms GaussianProjection.convex_three
#print axioms GaussianProjection.actual_scalar_three_convex_order
#print axioms GaussianProjection.actual_equal_weight_scalar_order
