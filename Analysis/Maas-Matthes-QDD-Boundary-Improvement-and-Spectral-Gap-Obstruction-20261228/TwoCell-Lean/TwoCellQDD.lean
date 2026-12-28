import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic
open scoped Interval
namespace TwoCellQDD
noncomputable section

theorem log_one_add_upper3 {x : ℝ} (hx:0 ≤ x) :
    Real.log (1+x) ≤ x-x^2/2+x^3/3 := by
  let f := fun z:ℝ=>z-z^2/2+z^3/3-Real.log (1+z)
  have hd (z : ℝ) (hz : 0 ≤ z) : HasDerivAt f (z^3/(1+z)) z := by
    have hne : 1+z≠0 := by linarith
    have h := ((((hasDerivAt_id z).sub (((hasDerivAt_id z).pow 2).div_const 2)).add
      (((hasDerivAt_id z).pow 3).div_const 3)).sub
      ((Real.hasDerivAt_log hne).comp z ((hasDerivAt_id z).const_add 1)))
    convert h using 1
    simp only [id_eq]
    field_simp
    ring
  have hc : ContinuousOn f (Set.Icc 0 x) :=
    fun z hz=>(hd z hz.1).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Set.Icc 0 x)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hd z hz.1.le).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Icc 0 x) hc hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    have hz0 : 0 < z := hz.1
    rw [(hd z hz0.le).deriv]
    positivity)
  have h:=hm (show (0:ℝ)∈Set.Icc 0 x from ⟨le_rfl,hx⟩) (show x∈Set.Icc 0 x from ⟨hx,le_rfl⟩) hx
  have h0 : f 0=0 := by simp [f]
  rw [h0] at h
  change 0 ≤ x-x^2/2+x^3/3-Real.log (1+x) at h
  linarith

theorem log_one_add_lower4 {x : ℝ} (hx:0 ≤ x) :
    x-x^2/2+x^3/3-x^4/4≤Real.log (1+x) := by
  let f := fun z:ℝ=>Real.log (1+z)-(z-z^2/2+z^3/3-z^4/4)
  have hd (z : ℝ) (hz : 0 ≤ z) : HasDerivAt f (z^4/(1+z)) z := by
    have hne : 1+z≠0 := by linarith
    have h := ((Real.hasDerivAt_log hne).comp z ((hasDerivAt_id z).const_add 1)).sub
      ((((hasDerivAt_id z).sub (((hasDerivAt_id z).pow 2).div_const 2)).add
      (((hasDerivAt_id z).pow 3).div_const 3)).sub (((hasDerivAt_id z).pow 4).div_const 4))
    convert h using 1
    simp only [id_eq]
    field_simp
    ring
  have hc : ContinuousOn f (Set.Icc 0 x) :=
    fun z hz=>(hd z hz.1).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Set.Icc 0 x)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hd z hz.1.le).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Icc 0 x) hc hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    have hz0 : 0 < z := hz.1
    rw [(hd z hz0.le).deriv]
    positivity)
  have h:=hm (show (0:ℝ)∈Set.Icc 0 x from ⟨le_rfl,hx⟩) (show x∈Set.Icc 0 x from ⟨hx,le_rfl⟩) hx
  have h0 : f 0=0 := by simp [f]
  rw [h0] at h
  change 0≤Real.log (1+x)-(x-x^2/2+x^3/3-x^4/4) at h
  linarith

theorem log_one_sub_lower4 {b x : ℝ} (hx:0 ≤ x) (hxb:x ≤ b) (hb:b < 1) :
    -x-x^2/2-x^3/3-x^4/(4*(1-b))≤Real.log (1-x) := by
  let f := fun z:ℝ=>Real.log (1-z)+z+z^2/2+z^3/3+z^4/(4*(1-b))
  have hd (z : ℝ) (hz : 0 ≤ z) (hzb:z ≤ b) :
      HasDerivAt f (z^3/(1-b)-z^3/(1-z)) z := by
    have hne : 1-z≠0 := by linarith
    have h := (((( (Real.hasDerivAt_log hne).comp z ((hasDerivAt_id z).const_sub 1)).add
      (hasDerivAt_id z)).add (((hasDerivAt_id z).pow 2).div_const 2)).add
      (((hasDerivAt_id z).pow 3).div_const 3)).add (((hasDerivAt_id z).pow 4).div_const (4*(1-b)))
    convert h using 1
    simp only [id_eq]
    field_simp [hne,show 1-b≠0 by linarith]
    ring
  have hc : ContinuousOn f (Set.Icc 0 x) :=
    fun z hz=>(hd z hz.1 (hz.2.trans hxb)).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ f (interior (Set.Icc 0 x)) := by
    intro z hz
    rw [interior_Icc] at hz
    exact (hd z hz.1.le (hz.2.le.trans hxb)).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Icc 0 x) hc hdiff (by
    intro z hz
    rw [interior_Icc] at hz
    have hz0 : 0 < z := hz.1
    have hzb := hz.2.le.trans hxb
    rw [(hd z hz0.le hzb).deriv]
    exact sub_nonneg.mpr (div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)))
  have h:=hm (show (0:ℝ)∈Set.Icc 0 x from ⟨le_rfl,hx⟩) (show x∈Set.Icc 0 x from ⟨hx,le_rfl⟩) hx
  have h0 : f 0=0 := by simp [f]
  rw [h0] at h
  change 0≤Real.log (1-x)+x+x^2/2+x^3/3+x^4/(4*(1-b)) at h
  linarith

def f1 (e : ℝ) := 1+e
def f2 (e : ℝ) := 1-2*e
def entropy (e : ℝ) :=
   (2/3:ℝ)*f1 e*Real.log (f1 e)+(1/3:ℝ)*f2 e*Real.log (f2 e)
def fisher (L e : ℝ) := (2/3:ℝ)*L*e*(Real.log (f1 e)-Real.log (f2 e))
def entropySlope (e : ℝ) := Real.log (f1 e)-Real.log (f2 e)
def fisherSlope (L e : ℝ) := (2/3:ℝ)*L*(entropySlope e+e*(1/f1 e+2/f2 e))
def J (L e : ℝ) := L*e*fisherSlope L e
def theta (e : ℝ) := (f1 e-f2 e)/entropySlope e
def fisherQDD (L e : ℝ) := (2/9:ℝ)*L*theta e*((3/2:ℝ)*fisherSlope L e)^2
def entropyQDD (L e : ℝ) := (2/9:ℝ)*L*theta e*entropySlope e*((3/2:ℝ)*fisherSlope L e)

theorem fisher_derivative (L e : ℝ) (h1:0 < f1 e) (h2:0 < f2 e) :
    HasDerivAt (fisher L) (fisherSlope L e) e := by
  have h1' : 1+e≠0 := h1.ne'
  have h2' : 1-2*e≠0 := h2.ne'
  have hlog1 := (Real.hasDerivAt_log h1').comp e ((hasDerivAt_id e).const_add 1)
  have hlog2 := (Real.hasDerivAt_log h2').comp e (((hasDerivAt_id e).const_mul 2).const_sub 1)
  have h := (((hasDerivAt_id e).const_mul ((2/3:ℝ)*L)).mul (hlog1.sub hlog2))
  convert h using 1
  unfold fisherSlope entropySlope f1 f2
  simp only [Pi.sub_apply,Function.comp_apply,id_eq]
  ring

theorem entropy_derivative (e : ℝ) (h1:0 < f1 e) (h2:0 < f2 e) :
    HasDerivAt entropy ((2/3:ℝ)*entropySlope e) e := by
  have h1' : 1+e≠0 := h1.ne'
  have h2' : 1-2*e≠0 := h2.ne'
  have hF1:= (hasDerivAt_id e).const_add 1
  have hF2:= ((hasDerivAt_id e).const_mul 2).const_sub 1
  have hlog1 := (Real.hasDerivAt_log h1').comp e hF1
  have hlog2 := (Real.hasDerivAt_log h2').comp e hF2
  have h:=((hF1.mul hlog1).const_mul (2/3:ℝ)).add ((hF2.mul hlog2).const_mul (1/3:ℝ))
  convert h using 1
  · funext x
    unfold entropy f1 f2
    simp only [Pi.add_apply,Pi.mul_apply,Function.comp_apply,id_eq]
    ring
  · unfold entropySlope f1 f2
    simp only [Function.comp_apply,id_eq]
    field_simp
    ring

theorem actual_FP_entropy (L e : ℝ) (h1:0 < f1 e) (h2:0 < f2 e) :
    L*e*deriv entropy e=fisher L e := by
  rw [(entropy_derivative e h1 h2).deriv]
  unfold fisher entropySlope
  ring

theorem actual_FP_fisher (L e : ℝ) (h1:0 < f1 e) (h2:0 < f2 e) :
    L*e*deriv (fisher L) e=J L e := by
  rw [(fisher_derivative L e h1 h2).deriv]
  rfl

theorem actual_QDD_entropy (L e : ℝ) (hs:entropySlope e≠0) :
    entropyQDD L e=J L e := by
  unfold entropyQDD theta J f1 f2
  field_simp
  ring

theorem actual_QDD_fisher (L e : ℝ) (hs:entropySlope e≠0) :
    fisherQDD L e*fisher L e=(J L e)^2 := by
  unfold fisherQDD theta fisher J entropySlope f1 f2 at *
  field_simp
  ring

def witness : ℝ := -1/10

theorem witness_positive : 0 < f1 witness ∧ 0 < f2 witness := by norm_num [f1,f2,witness]

theorem witness_entropy_gap {L : ℝ} (hL:0 < L) :
    fisher L witness < 2*L*entropy witness := by
  have h9 := log_one_sub_lower4 (b:=1/10) (x:=1/10) (by norm_num) (by norm_num) (by norm_num)
  have h12 := log_one_add_lower4 (x:=1/5) (by norm_num)
  have h43 := log_one_add_upper3 (x:=1/3) (by norm_num)
  norm_num at h9 h12 h43
  have he : Real.log (9/10)-Real.log (6/5)=-Real.log (4/3) := by
    rw [←Real.log_div (by norm_num) (by norm_num)]
    rw [show (9/10:ℝ)/(6/5)= (4/3:ℝ)⁻¹ by norm_num,Real.log_inv]
  have hF : fisher L witness=L/15*Real.log (4/3) := by
    unfold fisher witness f1 f2
    norm_num
    rw [he]
    ring
  have hH : entropy witness=(3/5:ℝ)*Real.log (9/10)+(2/5:ℝ)*Real.log (6/5) := by
    unfold entropy witness f1 f2
    norm_num
  rw [hF,hH]
  have h : Real.log (4/3)/15 < 2*((3/5:ℝ)*Real.log (9/10)+(2/5:ℝ)*Real.log (6/5)) := by linarith
  have hh:=mul_lt_mul_of_pos_left h hL
  linarith

theorem witness_cdi_gap {L : ℝ} (hL:0 < L) :
    J L witness < 2*L*fisher L witness := by
  have h43 := log_one_add_lower4 (x:=1/3) (by norm_num)
  norm_num at h43
  have he : Real.log (9/10)-Real.log (6/5)=-Real.log (4/3) := by
    rw [←Real.log_div (by norm_num) (by norm_num)]
    rw [show (9/10:ℝ)/(6/5)= (4/3:ℝ)⁻¹ by norm_num,Real.log_inv]
  have hF : fisher L witness=L/15*Real.log (4/3) := by
    unfold fisher witness f1 f2
    norm_num
    rw [he]
    ring
  have hJ : J L witness=L^2*(Real.log (4/3)/15+1/54) := by
    unfold J fisherSlope entropySlope witness f1 f2
    norm_num
    rw [he]
    ring
  rw [hJ,hF]
  have h : Real.log (4/3)/15+1/54 < 2*(Real.log (4/3)/15) := by linarith
  have hh:=mul_lt_mul_of_pos_left h (sq_pos_of_pos hL)
  linarith

theorem witness_log_ratio : entropySlope witness = -Real.log (4/3) := by
  unfold entropySlope witness f1 f2
  norm_num
  rw [←Real.log_div (by norm_num) (by norm_num)]
  rw [show (9/10:ℝ)/(6/5)= (4/3:ℝ)⁻¹ by norm_num,Real.log_inv]

theorem witness_log_positive : 0 < Real.log (4/3:ℝ) := Real.log_pos (by norm_num)

theorem witness_slope_nonzero : entropySlope witness≠0 := by
  rw [witness_log_ratio]
  exact neg_ne_zero.mpr witness_log_positive.ne'

theorem witness_fisher_positive {L : ℝ} (hL:0 < L) :
    0 < fisher L witness := by
  change 0<(2/3:ℝ)*L*witness*entropySlope witness
  rw [witness_log_ratio]
  unfold witness
  nlinarith [mul_pos hL witness_log_positive]

theorem witness_J_positive {L : ℝ} (hL:0 < L) :
    0 < J L witness := by
  have hJ : J L witness=L^2*(Real.log (4/3)/15+1/54) := by
    unfold J fisherSlope f1 f2
    rw [witness_log_ratio]
    norm_num [witness]
    ring
  rw [hJ]
  have hp := witness_log_positive
  positivity

theorem witness_QDD_entropy {L : ℝ} (hL:0 < L) :
    entropyQDD L witness < 4*L^2*entropy witness := by
  rw [actual_QDD_entropy L witness witness_slope_nonzero]
  have h1:=witness_entropy_gap hL
  have h2:=witness_cdi_gap hL
  have hh:=mul_lt_mul_of_pos_left h1 (show 0 < 2*L by linarith)
  nlinarith

theorem witness_QDD_fisher {L : ℝ} (hL:0 < L) :
    fisherQDD L witness < 4*L^2*fisher L witness := by
  have hI:=witness_fisher_positive hL
  have hJ:=witness_J_positive hL
  have hgap:=witness_cdi_gap hL
  have hEq:=actual_QDD_fisher L witness witness_slope_nonzero
  apply lt_of_mul_lt_mul_right _ hI.le
  rw [hEq]
  nlinarith [mul_lt_mul_of_pos_right hgap hJ,
    mul_lt_mul_of_pos_left hgap (show 0 < 2*L*fisher L witness by positivity)]

def edgeFisher (L x y : ℝ) := (2/9:ℝ)*L*(x-y)*(Real.log x-Real.log y)
def edgeGradientDifference (L e : ℝ) :=
  (3/2:ℝ)*((2/9:ℝ)*L*(entropySlope e+(f1 e-f2 e)/f1 e))-
  3*((2/9:ℝ)*L*(-entropySlope e-(f1 e-f2 e)/f2 e))

theorem fisher_edge_identity (L e : ℝ) :
    edgeFisher L (f1 e) (f2 e)=fisher L e := by
  unfold edgeFisher fisher f1 f2
  ring

theorem edge_gradient_identity (L e : ℝ) (hf1:0 < f1 e) (hf2:0 < f2 e) :
    edgeGradientDifference L e=(3/2:ℝ)*fisherSlope L e := by
  unfold edgeGradientDifference fisherSlope entropySlope f1 f2 at *
  field_simp
  ring

-- Exact source spectral gap for the two-cell reversible generator.
def L0 : ℝ := 6*Real.sqrt 2
def ratesLeft : ℝ := 4/Real.sqrt 2
def ratesRight : ℝ := 4*Real.sqrt 2

theorem source_rates_gap : ratesLeft+ratesRight=L0 := by
  unfold ratesLeft ratesRight L0
  have h := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have hne : Real.sqrt 2≠0 := Real.sqrt_ne_zero'.mpr (by norm_num)
  field_simp
  nlinarith

theorem source_reversible : (2/3:ℝ)*ratesLeft=(1/3:ℝ)*ratesRight := by
  unfold ratesLeft ratesRight
  have h := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have hne : Real.sqrt 2≠0 := Real.sqrt_ne_zero'.mpr (by norm_num)
  field_simp
  nlinarith

theorem source_spectral_eigen :
    ratesLeft*((-2:ℝ)-1)= -L0*1 ∧ ratesRight*(1-(-2:ℝ))= -L0*(-2) := by
  unfold ratesLeft ratesRight L0
  have h := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have hne : Real.sqrt 2≠0 := Real.sqrt_ne_zero'.mpr (by norm_num)
  constructor
  · field_simp; nlinarith
  · ring

theorem source_all_four_fail :
    fisher L0 witness < 2*L0*entropy witness ∧
    J L0 witness < 2*L0*fisher L0 witness ∧
    entropyQDD L0 witness < 4*L0^2*entropy witness ∧
    fisherQDD L0 witness < 4*L0^2*fisher L0 witness := by
  have hL : 0 < L0 := by unfold L0; positivity
  exact ⟨witness_entropy_gap hL,witness_cdi_gap hL,witness_QDD_entropy hL,witness_QDD_fisher hL⟩

def sourcePotential (x:ℝ) : ℝ := x^2+(2*Real.log 2-1)*x
def cellMean (a b:ℝ) : ℝ := 2*(∫ x in a..b, sourcePotential x)

theorem source_integral (a b:ℝ) :
    (∫ x in a..b, sourcePotential x)=(b^3-a^3)/3+(2*Real.log 2-1)*(b^2-a^2)/2 := by
  unfold sourcePotential
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) a b) (Continuous.intervalIntegrable (by fun_prop) a b),
      intervalIntegral.integral_const_mul,integral_pow,integral_id]
  norm_num
  ring

theorem source_cell_difference :
    cellMean (1/2) 1 - cellMean 0 (1/2)=Real.log 2 := by
  unfold cellMean
  rw [source_integral,source_integral]
  ring

theorem source_exp_half : Real.exp (Real.log 2/2)=Real.sqrt 2 := by
  have h : Real.exp (Real.log 2/2)^2=2 := by
    rw [pow_two,←Real.exp_add,show Real.log 2/2+Real.log 2/2=Real.log 2 by ring,
      Real.exp_log (by norm_num)]
  have hs:=Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  nlinarith [Real.exp_pos (Real.log 2/2),Real.sqrt_nonneg 2]

theorem source_rates_match :
    4*Real.exp (-(cellMean (1/2) 1-cellMean 0 (1/2))/2)=ratesLeft ∧
    4*Real.exp ((cellMean (1/2) 1-cellMean 0 (1/2))/2)=ratesRight := by
  rw [source_cell_difference,source_exp_half]
  constructor
  · rw [show -(Real.log 2)/2=-(Real.log 2/2) by ring,Real.exp_neg,source_exp_half]
    unfold ratesLeft
    ring
  · rfl

theorem source_mass_match :
    let m1:=Real.exp (-cellMean 0 (1/2))
    let m2:=Real.exp (-cellMean (1/2) 1)
    m1/(m1+m2)=2/3 ∧ m2/(m1+m2)=1/3 := by
  have he : Real.exp (-cellMean (1/2) 1)=Real.exp (-cellMean 0 (1/2))/2 := by
    rw [show -cellMean (1/2) 1 = -cellMean 0 (1/2)-Real.log 2 by linarith [source_cell_difference],
      Real.exp_sub,Real.exp_log (by norm_num)]
  dsimp
  rw [he]
  have hp:=Real.exp_pos (-cellMean 0 (1/2))
  constructor <;> field_simp <;> ring

theorem source_generator_decomposition (x y:ℝ) :
    ratesLeft*(y-x)= -L0*((x-y)/3) ∧
    ratesRight*(x-y)= -L0*((x-y)/3)*(-2) := by
  have h:=source_spectral_eigen
  constructor <;> nlinarith [congrArg (fun t:ℝ=> t*(x-y)) h.1,congrArg (fun t:ℝ=> t*(x-y)) h.2]

theorem source_normalized_witness :
    (2/3:ℝ)*f1 witness+(1/3:ℝ)*f2 witness=1 := by norm_num [f1,f2,witness]

#print axioms log_one_add_upper3
#print axioms log_one_add_lower4
#print axioms log_one_sub_lower4
#print axioms fisher_derivative
#print axioms entropy_derivative
#print axioms actual_FP_entropy
#print axioms actual_FP_fisher
#print axioms actual_QDD_entropy
#print axioms actual_QDD_fisher
#print axioms witness_positive
#print axioms witness_entropy_gap
#print axioms witness_cdi_gap
#print axioms witness_log_ratio
#print axioms witness_log_positive
#print axioms witness_slope_nonzero
#print axioms witness_fisher_positive
#print axioms witness_J_positive
#print axioms witness_QDD_entropy
#print axioms witness_QDD_fisher
#print axioms fisher_edge_identity
#print axioms edge_gradient_identity
#print axioms source_rates_gap
#print axioms source_reversible
#print axioms source_spectral_eigen
#print axioms source_all_four_fail
#print axioms source_integral
#print axioms source_cell_difference
#print axioms source_exp_half
#print axioms source_rates_match
#print axioms source_mass_match
#print axioms source_generator_decomposition
#print axioms source_normalized_witness

end
end TwoCellQDD
