import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

open Finset Filter Set
open scoped Topology BigOperators
namespace ActiveDisk

/-- Folded angle scan condition; previous and next headings have opposite signs.
The skipped chord has angular offset max(0,2(r+r')−π). -/
theorem crossing_fold (a r r' : ℝ) (ha : 0≤a) (hr : a<r) (hr' : a<r')
    :
    (r+r'<Real.pi ∧ max 0 (2*(r+r')-Real.pi)<r+a) ↔
      r'-a<(max 0 (Real.pi-2*a)-(r-a))/2 := by
  constructor
  · rintro ⟨_,h⟩
    have h1 := (le_max_right 0 (2*(r+r')-Real.pi)).trans_lt h
    have hB := le_max_right 0 (Real.pi-2*a)
    linarith
  · intro h
    have hp : 0<Real.pi-2*a := by
      by_contra! hn
      rw [max_eq_left hn] at h
      linarith
    rw [max_eq_right hp.le] at h
    have h1 : r+r'<Real.pi := by linarith
    refine ⟨h1,max_lt_iff.mpr ⟨by linarith,by linarith⟩⟩

/-- Coefficients of the source deformed exponential, with the triangular exponent
represented by a finite sum. -/
noncomputable def coeff (n : ℕ) : ℝ := (-1/2:ℝ)^(∑ i ∈ range n,i)

theorem coeff_zero : coeff 0=1 := by simp [coeff]

theorem coeff_succ (n : ℕ) : coeff (n+1)=(-1/2:ℝ)^n*coeff n := by
  rw [coeff,coeff,sum_range_succ,pow_add,mul_comm]

theorem coeff_abs (n : ℕ) : |coeff n|≤1 := by
  rw [coeff,abs_pow]
  norm_num
  exact pow_le_one₀ (by norm_num) (by norm_num)

noncomputable def term (n : ℕ) (w : ℝ) : ℝ := coeff n*w^n/(n.factorial:ℝ)
noncomputable def dexp (w : ℝ) : ℝ := ∑' n,term n w

theorem term_summable (w : ℝ) : Summable (fun n=>term n w) := by
  apply Summable.of_norm_bounded (Real.summable_pow_div_factorial |w|)
  intro n
  rw [Real.norm_eq_abs,term,abs_div,abs_mul,abs_pow,abs_of_nonneg (by positivity : 0≤(n.factorial:ℝ))]
  apply div_le_div_of_nonneg_right _ (by positivity)
  simpa using mul_le_mul_of_nonneg_right (coeff_abs n) (show 0≤|w|^n by positivity)

theorem dexp_zero : dexp 0=1 := by
  rw [dexp,tsum_eq_single 0]
  · simp [term,coeff_zero]
  · intro n hn
    simp [term,zero_pow hn]

theorem term_derivative (n : ℕ) (w : ℝ) :
    HasDerivAt (term (n+1)) (term n (-w/2)) w := by
  have hd := ((hasDerivAt_pow (n+1) w).const_mul (coeff (n+1))).div_const ((n+1).factorial:ℝ)
  convert hd using 1
  rw [term,coeff_succ,Nat.factorial_succ,Nat.add_sub_cancel]
  push_cast
  have hn : (n:ℝ)+1≠0 := by positivity
  have hf : (n.factorial:ℝ)≠0 := by positivity
  rw [div_pow]
  field_simp
  rw [mul_assoc (coeff n),←mul_pow]
  norm_num
  rw [←neg_one_mul w,mul_pow]
  ring

theorem derivative_bound (R : ℝ) (hR : 0≤R) (n : ℕ) (w : ℝ) (hw : |w|≤R) :
    ‖term n (-w/2)‖≤R^n/(n.factorial:ℝ) := by
  have h : |-w/2|≤R := by
    rw [abs_div,abs_neg,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith [abs_nonneg w]
  rw [Real.norm_eq_abs,term,abs_div,abs_mul,abs_pow,abs_of_nonneg (by positivity : 0≤(n.factorial:ℝ))]
  apply div_le_div_of_nonneg_right _ (by positivity)
  calc
    _ ≤ 1*|-w/2|^n := mul_le_mul_of_nonneg_right (coeff_abs n) (by positivity)
    _ ≤ _ := by rw [one_mul]; exact pow_le_pow_left₀ (abs_nonneg _) h _

theorem dexp_tail (w : ℝ) : dexp w=1+∑' n,term (n+1) w := by
  rw [dexp,←(term_summable w).sum_add_tsum_nat_add 1]
  simp [term,coeff_zero]

theorem dexp_derivative (w : ℝ) : HasDerivAt dexp (dexp (-w/2)) w := by
  let R := |w|+1
  have hR : 0≤R := by dsimp [R]; positivity
  have hmem : w∈Ioo (-R) R := by
    dsimp [R]
    constructor <;> linarith [le_abs_self w,neg_abs_le w]
  have h0 : (0:ℝ)∈Ioo (-R) R := by dsimp [R]; constructor <;> linarith [abs_nonneg w]
  have hg : ∀ n y,y∈Ioo (-R) R→HasDerivAt (term (n+1)) (term n (-y/2)) y :=
    fun n y _=>term_derivative n y
  have hb : ∀ n y,y∈Ioo (-R) R→‖term n (-y/2)‖≤R^n/(n.factorial:ℝ) := by
    intro n y hy
    exact derivative_bound R hR n y (abs_le.mpr ⟨hy.1.le,hy.2.le⟩)
  have hs : Summable (fun n=>term (n+1) (0:ℝ)) := by
    exact (summable_nat_add_iff 1).mpr (term_summable 0)
  have hd := hasDerivAt_tsum_of_isPreconnected (Real.summable_pow_div_factorial R) isOpen_Ioo
    (convex_Ioo (-R) R).isPreconnected hg hb h0 hs hmem
  have h := hd.const_add 1
  convert h using 1
  · funext v; exact dexp_tail v

theorem dexp_continuous : Continuous dexp := continuous_iff_continuousAt.mpr (fun _=>(dexp_derivative _).continuousAt)

end ActiveDisk

namespace ActiveDisk

theorem dexp_near_one (w : ℝ) (hw : |w|≤1/6) : |dexp w-1|≤1/5 := by
  rw [dexp_tail,add_sub_cancel_left,←Real.norm_eq_abs]
  have hs : Summable (fun n=>term (n+1) w) := (summable_nat_add_iff 1).mpr (term_summable w)
  have hgeom : Summable (fun n : ℕ=>(1/6:ℝ)^(n+1)) :=
    (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (by norm_num) (by norm_num))
  have hb : ∀ n : ℕ,‖term (n+1) w‖≤(1/6:ℝ)^(n+1) := by
    intro n
    rw [Real.norm_eq_abs,term,abs_div,abs_mul,abs_pow,abs_of_nonneg (by positivity : 0≤((n+1).factorial:ℝ))]
    have hn : (1:ℝ)≤((n+1).factorial:ℝ) := by exact_mod_cast Nat.factorial_pos (n+1)
    calc
      _ ≤ |coeff (n+1)| *|w|^(n+1)/1 :=
        div_le_div_of_nonneg_left (by positivity) (by norm_num) hn
      _ ≤ (1/6:ℝ)^(n+1) := by
        rw [div_one]
        calc
          _ ≤ 1*|w|^(n+1) := mul_le_mul_of_nonneg_right (coeff_abs _) (by positivity)
          _ ≤ _ := by rw [one_mul]; exact pow_le_pow_left₀ (abs_nonneg _) hw _
  calc
    _ ≤ ∑' n, ‖term (n+1) w‖ := norm_tsum_le_tsum_norm (Summable.of_nonneg_of_le (fun _=>norm_nonneg _) hb hgeom)
    _ ≤ ∑' n : ℕ,(1/6:ℝ)^(n+1) :=
      Summable.tsum_le_tsum hb (Summable.of_nonneg_of_le (fun _=>norm_nonneg _) hb hgeom) hgeom
    _ = _ := by
      simp_rw [pow_succ]
      rw [tsum_mul_right,tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      norm_num

theorem dexp_positive (w : ℝ) (hw : |w|≤1/6) : 0<dexp w := by
  have h := abs_le.mp (dexp_near_one w hw)
  linarith

/-- Exact continuous solution on the active subinterval, extended as one beyond B. -/
noncomputable def g (z B x : ℝ) : ℝ :=
  if x≤B then dexp (z*(x-B/3)/(4*Real.pi))/dexp (z*B/(6*Real.pi)) else 1

theorem denominator_positive {z B : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi) :
    0<dexp (z*B/(6*Real.pi)) := by
  apply dexp_positive
  rw [abs_of_nonneg (div_nonneg (mul_nonneg hz.1 hB.1) (by positivity))]
  have h : z*B≤Real.pi := (mul_le_of_le_one_left hB.1 hz.2).trans hB.2
  apply (div_le_iff₀ (by positivity : 0<6*Real.pi)).2
  linarith

theorem g_boundary {z B : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi) :
    g z B B=1 := by
  have h : z*(B-B/3)/(4*Real.pi)=z*B/(6*Real.pi) := by ring
  simp only [g,le_refl,if_true,h]
  exact div_self (denominator_positive hz hB).ne'

theorem g_positive {z B x : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hx : 0≤x) : 0<g z B x := by
  by_cases h : x≤B
  · rw [g,if_pos h]
    apply div_pos _ (denominator_positive hz hB)
    apply dexp_positive
    have he : |x-B/3|≤2*B/3 := abs_le.mpr ⟨by linarith [hB.1],by linarith⟩
    rw [abs_div,abs_mul,abs_of_nonneg hz.1,abs_of_pos (by positivity : 0<4*Real.pi)]
    have hh : z*|x-B/3|≤2*Real.pi/3 :=
      (mul_le_of_le_one_left (abs_nonneg _) hz.2).trans (he.trans (by linarith [hB.2]))
    apply (div_le_iff₀ (by positivity : 0<4*Real.pi)).2
    linarith
  · simp [g,h]

end ActiveDisk

namespace ActiveDisk
open MeasureTheory
open scoped Interval

noncomputable def raw (z B x : ℝ) : ℝ :=
  dexp (z*(x-B/3)/(4*Real.pi))/dexp (z*B/(6*Real.pi))

theorem raw_boundary {z B : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi) :
    raw z B B=1 := by simpa [g,raw] using g_boundary hz hB

theorem raw_derivative (z B x : ℝ) :
    HasDerivAt (raw z B) (z/(4*Real.pi)*raw z B ((B-x)/2)) x := by
  have hi : HasDerivAt (fun x : ℝ=>z*(x-B/3)/(4*Real.pi)) (z/(4*Real.pi)) x :=
    (((hasDerivAt_id x).sub_const (B/3)).const_mul z).div_const (4*Real.pi) |>.congr_deriv (by ring)
  have h := ((dexp_derivative (z*(x-B/3)/(4*Real.pi))).comp x hi).div_const (dexp (z*B/(6*Real.pi)))
  convert h using 1
  rw [raw,show z*((B-x)/2-B/3)/(4*Real.pi)= -(z*(x-B/3)/(4*Real.pi))/2 by ring]
  ring

theorem raw_continuous (z B : ℝ) : Continuous (raw z B) :=
  continuous_iff_continuousAt.mpr fun x=>(raw_derivative z B x).continuousAt

theorem g_eq_raw {z B x : ℝ} (hx : x≤B) : g z B x=raw z B x := by simp [g,raw,hx]

theorem g_continuous {z B : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi) :
    Continuous (g z B) := by
  exact (raw_continuous z B).if_le continuous_const continuous_id continuous_const
    (fun x h=>by rw [h]; exact raw_boundary hz hB)

theorem g_integral_equation {z B x : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hx : 0≤x) :
    g z B x=1-z/(2*Real.pi)*∫ y in (0:ℝ)..(max 0 (B-x)/2),g z B y := by
  by_cases h : x≤B
  · rw [max_eq_right (by linarith),g_eq_raw h]
    let u := (B-x)/2
    have hu : 0≤u := by dsimp [u]; linarith
    have huB : u≤B := by dsimp [u]; linarith [hB.1]
    have hraw : (∫ y in (0:ℝ)..u,g z B y)=∫ y in (0:ℝ)..u,raw z B y := by
      apply intervalIntegral.integral_congr
      intro y hy
      rw [uIcc_of_le hu] at hy
      exact g_eq_raw (hy.2.trans huB)
    change raw z B x=1-z/(2*Real.pi)*∫ y in (0:ℝ)..u,g z B y
    rw [hraw]
    have hd : ∀ y∈uIcc (0:ℝ) u,
        HasDerivAt (fun y=>raw z B (B-2*y)) (-(z/(2*Real.pi))*raw z B y) y := by
      intro y hy
      have hi : HasDerivAt (fun y : ℝ=>B-2*y) (-2) y := by
        simpa using (((hasDerivAt_id y).const_mul (2:ℝ)).const_sub B)
      have hh := (raw_derivative z B (B-2*y)).comp y hi
      convert hh using 1
      rw [show (B-(B-2*y))/2=y by ring]
      ring
    have hi : IntervalIntegrable (fun y=>-(z/(2*Real.pi))*raw z B y) volume 0 u :=
      (continuous_const.mul (raw_continuous z B)).intervalIntegrable _ _
    have hf := intervalIntegral.integral_eq_sub_of_hasDerivAt hd hi
    rw [intervalIntegral.integral_const_mul,show B-2*u=x by dsimp [u]; ring, mul_zero,sub_zero,
      raw_boundary hz hB] at hf
    linarith
  · rw [g,if_neg h,max_eq_left (by linarith),zero_div,intervalIntegral.integral_same,mul_zero,sub_zero]

end ActiveDisk

namespace ActiveDisk
open MeasureTheory
open scoped Interval

theorem g_le_one {z B x : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi) (hx : 0≤x) :
    g z B x≤1 := by
  rw [g_integral_equation hz hB hx]
  have hi : 0≤∫ y in (0:ℝ)..(max 0 (B-x)/2),g z B y :=
    intervalIntegral.integral_nonneg (by positivity) (fun y hy=>(g_positive hz hB hy.1).le)
  exact sub_le_self _ (mul_nonneg (div_nonneg hz.1 (by positivity)) hi)

theorem g_lt_one {z B x : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hz0 : 0<z) (hx : 0≤x) (hxB : x<B) :
    g z B x<1 := by
  rw [g_integral_equation hz hB hx,max_eq_right (by linarith)]
  have hhi : 0<(B-x)/2 := by linarith
  have hi : 0<∫ y in (0:ℝ)..((B-x)/2),g z B y :=
    intervalIntegral.intervalIntegral_pos_of_pos_on ((g_continuous hz hB).intervalIntegrable _ _)
      (fun y hy=>g_positive hz hB hy.1.le) hhi
  exact sub_lt_self _ (mul_pos (div_pos hz0 (by positivity)) hi)

theorem integral_solution_unique {z B L : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hBL : B≤L) (f : ℝ→ℝ) (hf : Continuous f)
    (heq : ∀ x∈Icc (0:ℝ) L,f x=1-z/(2*Real.pi)*∫ y in (0:ℝ)..(max 0 (B-x)/2), f y) :
    ∀ x∈Icc (0:ℝ) L, f x=g z B x := by
  let D (x : ℝ) := |f x-g z B x|
  obtain ⟨w,hw,hmax⟩ := isCompact_Icc.exists_isMaxOn
    (show (Icc (0:ℝ) L).Nonempty from ⟨0,le_rfl,hB.1.trans hBL⟩)
    (show ContinuousOn D (Icc (0:ℝ) L) from (hf.sub (g_continuous hz hB)).abs.continuousOn)
  let u := max 0 (B-w)/2
  have hu : 0≤u := by dsimp [u]; positivity
  have huB : u≤B/2 := by
    dsimp [u]
    have hh : max 0 (B-w)≤B := max_le hB.1 (by linarith [hw.1])
    linarith
  have hpi : 0<Real.pi := Real.pi_pos
  have hInt : |∫ y in (0:ℝ)..u, (f y-g z B y)|≤D w*u := by
    have hh := intervalIntegral.norm_integral_le_of_norm_le_const (a:=0) (b:=u) (C:=D w)
      (f:=fun y=>f y-g z B y) (fun y hy=>by
        rw [uIoc_of_le hu] at hy
        simpa [D,Real.norm_eq_abs] using hmax (show y∈Icc 0 L from ⟨hy.1.le,by linarith [hy.2]⟩))
    simpa [Real.norm_eq_abs,abs_of_nonneg hu] using hh
  have hdelta : f w-g z B w= -(z/(2*Real.pi))*(∫ y in (0:ℝ)..u, (f y-g z B y)) := by
    rw [heq w hw,g_integral_equation hz hB hw.1]
    rw [intervalIntegral.integral_sub (hf.intervalIntegrable _ _) ((g_continuous hz hB).intervalIntegrable _ _)]
    ring
  have hD : D w≤D w/4 := by
    dsimp only [D] at *
    conv_lhs => rw [hdelta,abs_mul,abs_neg,abs_of_nonneg (div_nonneg hz.1 (by positivity))]
    calc
      _ ≤ z/(2*Real.pi)*(|f w-g z B w| *u) := mul_le_mul_of_nonneg_left hInt (div_nonneg hz.1 (by positivity))
      _ ≤ 1/(2*Real.pi)*(|f w-g z B w| *(Real.pi/2)) := by
        gcongr
        · exact hz.2
        · linarith [hB.2]
      _ = _ := by field_simp; ring
  have hzero : D w=0 := by have := abs_nonneg (f w-g z B w); dsimp [D] at *; linarith
  intro x hx
  have hh := hmax hx
  change D x≤D w at hh
  rw [hzero] at hh
  exact sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm hh (abs_nonneg _)))

noncomputable def J (z B L : ℝ) : ℝ := (∫ y in (0:ℝ)..L,g z B y)/Real.pi

theorem J_bounds {z B L : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hBL : B≤L) :
    0≤J z B L ∧ J z B L≤L/Real.pi := by
  have hL0 := hB.1.trans hBL
  refine ⟨div_nonneg (intervalIntegral.integral_nonneg hL0
    (fun x hx=>(g_positive hz hB hx.1).le)) Real.pi_pos.le,?_⟩
  unfold J
  apply div_le_div_of_nonneg_right _ Real.pi_pos.le
  have hh := intervalIntegral.integral_mono_on (μ:=volume) hL0 ((g_continuous hz hB).intervalIntegrable _ _)
    ((continuous_const : Continuous (fun _ : ℝ=>(1:ℝ))).intervalIntegrable _ _) (fun x hx=>g_le_one hz hB hx.1)
  simpa using hh

theorem J_strict {z B L : ℝ} (hz : z∈Icc (0:ℝ) 1) (hB : B∈Icc (0:ℝ) Real.pi)
    (hBL : B≤L) (hz0 : 0<z) (hB0 : 0<B) :
    J z B L<L/Real.pi := by
  unfold J
  apply div_lt_div_of_pos_right _ Real.pi_pos
  have hh := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (hB0.trans_le hBL) (g_continuous hz hB).continuousOn continuous_const.continuousOn
    (fun x hx=>g_le_one hz hB hx.1.le)
    ⟨0,⟨le_rfl,hB.1.trans hBL⟩,g_lt_one hz hB hz0 le_rfl hB0⟩
  simpa using hh

end ActiveDisk

namespace ActiveDisk
open MeasureTheory
open scoped Interval

noncomputable def capB (a : ℝ) : ℝ := max 0 (Real.pi-2*a)
noncomputable def capL (a : ℝ) : ℝ := Real.pi-a

theorem cap_bounds {a : ℝ} (ha : a∈Icc (0:ℝ) Real.pi) :
    capB a ∈ Icc (0:ℝ) Real.pi ∧ capB a≤capL a ∧ capL a≤Real.pi := by
  unfold capB capL
  refine ⟨⟨le_max_left _ _,max_le Real.pi_pos.le (by linarith [ha.1])⟩,
    max_le (by linarith [ha.2]) (by linarith [ha.1]),by linarith [ha.1]⟩

theorem cap_denominator {z a : ℝ} (hz : z∈Icc (0:ℝ) 1) (ha : a∈Icc (0:ℝ) Real.pi) :
    0<1-z*J z (capB a) (capL a) := by
  obtain ⟨hB,hBL,hL⟩ := cap_bounds ha
  have hJ := J_bounds hz hB hBL
  by_cases hzero : z=0
  · simp [hzero]
  have hJlt : J z (capB a) (capL a)<1 := by
    by_cases ha0 : a=0
    · have hBp : 0<capB a := by simp [capB,ha0,Real.pi_pos]
      have hh := J_strict hz hB hBL (lt_of_le_of_ne hz.1 (Ne.symm hzero)) hBp
      simpa [capL,ha0,Real.pi_pos.ne'] using hh
    · have hh : capL a/Real.pi<1 := by
        apply (div_lt_one Real.pi_pos).2
        dsimp [capL]
        exact sub_lt_self _ (lt_of_le_of_ne ha.1 (Ne.symm ha0))
      exact hJ.2.trans_lt hh
  have h := mul_le_of_le_one_left hJ.1 hz.2
  linarith

/-- Folded sub-Markov integral kernel exactly as in the source proof (Eq.1). -/
noncomputable def killedKernel (a : ℝ) (f : ℝ→ℝ) (x : ℝ) : ℝ :=
  (∫ y in (0:ℝ)..capL a,f y)/Real.pi -
    (∫ y in (0:ℝ)..(max 0 (capB a-x)/2),f y)/(2*Real.pi)

noncomputable def resolved (z a x : ℝ) : ℝ :=
  g z (capB a) x/(1-z*J z (capB a) (capL a))

theorem resolved_positive {z a x : ℝ} (hz : z∈Icc (0:ℝ) 1) (ha : a∈Icc (0:ℝ) Real.pi)
    (hx : 0≤x) : 0<resolved z a x :=
  div_pos (g_positive hz (cap_bounds ha).1 hx) (cap_denominator hz ha)

theorem resolved_equation {z a x : ℝ} (hz : z∈Icc (0:ℝ) 1) (ha : a∈Icc (0:ℝ) Real.pi)
    (hx : 0≤x) :
    resolved z a x=1+z*killedKernel a (resolved z a) x := by
  let B := capB a
  let L := capL a
  let C := 1-z*J z B L
  have hC : C≠0 := (cap_denominator hz ha).ne'
  change g z B x/C=1+z*((∫ y in (0:ℝ)..L,g z B y/C)/Real.pi-
    (∫ y in (0:ℝ)..(max 0 (B-x)/2),g z B y/C)/(2*Real.pi))
  simp_rw [intervalIntegral.integral_div]
  have he := g_integral_equation hz (cap_bounds ha).1 hx
  rw [he]
  have hp : Real.pi≠0 := Real.pi_pos.ne'
  field_simp
  dsimp [C,J]
  field_simp
  ring

theorem resolved_total {z a : ℝ} :
    (∫ x in (0:ℝ)..capL a,resolved z a x)/Real.pi =
      J z (capB a) (capL a)/(1-z*J z (capB a) (capL a)) := by
  simp only [resolved]
  rw [intervalIntegral.integral_div,J]
  ring

end ActiveDisk

namespace ActiveDisk
open MeasureTheory
open scoped Interval

theorem resolved_unique {z a : ℝ} (hz : z∈Icc (0:ℝ) 1) (ha : a∈Icc (0:ℝ) Real.pi)
    (f : ℝ→ℝ) (hf : Continuous f) (hf0 : ∀ x∈Icc (0:ℝ) (capL a),0≤f x)
    (heq : ∀ x∈Icc (0:ℝ) (capL a), f x=1+z*killedKernel a f x) :
    ∀ x∈Icc (0:ℝ) (capL a),f x=resolved z a x := by
  let B := capB a
  let L := capL a
  obtain ⟨hB,hBL,hL⟩ := cap_bounds ha
  let C := 1+z*((∫ y in (0:ℝ)..L,f y)/Real.pi)
  have hC : 0<C := by
    dsimp [C]
    have h := intervalIntegral.integral_nonneg (μ:=volume) (hB.1.trans hBL) hf0
    have h1 := mul_nonneg hz.1 (div_nonneg h Real.pi_pos.le)
    linarith
  let v (x : ℝ) := f x/C
  have hv : Continuous v := hf.div_const _
  have hvEq : ∀ x∈Icc (0:ℝ) L, v x=1-z/(2*Real.pi)*∫ y in (0:ℝ)..(max 0 (B-x)/2),v y := by
    intro x hx
    change f x/C=1-z/(2*Real.pi)*∫ y in (0:ℝ)..(max 0 (B-x)/2),f y/C
    rw [intervalIntegral.integral_div,heq x hx,killedKernel]
    change (1+z*((∫ y in (0:ℝ)..L,f y)/Real.pi-
      (∫ y in (0:ℝ)..(max 0 (B-x)/2),f y)/(2*Real.pi)))/C=_
    have hC' : 1+z*((∫ y in (0:ℝ)..L,f y)/Real.pi)=C := rfl
    have hp := Real.pi_pos.ne'
    field_simp
    dsimp [C]
    field_simp
    ring
  have hg : ∀ x∈Icc (0:ℝ) L,v x=g z B x := integral_solution_unique hz hB hBL v hv hvEq
  have hInt : (∫ x in (0:ℝ)..L,v x)=(∫ x in (0:ℝ)..L,g z B x) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le (hB.1.trans hBL)] at hx
    exact hg x hx
  change (∫ x in (0:ℝ)..L,f x/C)=(∫ x in (0:ℝ)..L,g z B x) at hInt
  rw [intervalIntegral.integral_div] at hInt
  have hI : (∫ x in (0:ℝ)..L,f x)= (∫ x in (0:ℝ)..L,g z B x)*C := (div_eq_iff hC.ne').mp hInt
  have hCEq : C=1+z*(J z B L)*C := by
    conv_lhs => rw [show C=1+z*((∫ y in (0:ℝ)..L,f y)/Real.pi) from rfl,hI]
    rw [J]
    ring
  have hden := cap_denominator hz ha
  have hCfinal : C=1/(1-z*J z B L) := by
    apply (eq_div_iff hden.ne').mpr
    linarith [hCEq]
  intro x hx
  have hh := hg x hx
  exact (calc
    f x = g z B x*C := (div_eq_iff hC.ne').mp hh
    _ = _ := by rw [hCfinal,resolved]; change _ = g z B x/(1-z*J z B L); ring)

noncomputable def laplaceLaw (z a : ℝ) : ℝ :=
  (1-J z (capB a) (capL a))/(1-z*J z (capB a) (capL a))

theorem laplace_from_resolvent {z a : ℝ} (hz : z∈Icc (0:ℝ) 1) (ha : a∈Icc (0:ℝ) Real.pi) :
    1-(1-z)*((∫ x in (0:ℝ)..capL a,resolved z a x)/Real.pi)=laplaceLaw z a := by
  rw [resolved_total,laplaceLaw]
  have h := (cap_denominator hz ha).ne'
  field_simp
  ring

noncomputable def meanLaw (a : ℝ) : ℝ :=
  J 1 (capB a) (capL a)/(1-J 1 (capB a) (capL a))

theorem mean_from_resolvent (a : ℝ) :
    (∫ x in (0:ℝ)..capL a,resolved 1 a x)/Real.pi=meanLaw a := by
  rw [resolved_total,meanLaw,one_mul]

theorem point_mean_pos : 0<meanLaw 0 := by
  have hz : (1:ℝ)∈Icc (0:ℝ) 1 := ⟨by norm_num,le_rfl⟩
  have ha : (0:ℝ)∈Icc (0:ℝ) Real.pi := ⟨le_rfl,Real.pi_pos.le⟩
  have hp := cap_denominator hz ha
  rw [one_mul] at hp
  unfold meanLaw
  apply div_pos _ hp
  unfold J
  apply div_pos _ Real.pi_pos
  exact intervalIntegral.intervalIntegral_pos_of_pos_on
    ((g_continuous hz (cap_bounds ha).1).intervalIntegrable _ _)
    (fun x hx=>g_positive hz (cap_bounds ha).1 hx.1.le) (by simpa [capL] using Real.pi_pos)

end ActiveDisk

namespace ActiveDisk
open MeasureTheory
open scoped Interval

theorem wide_cap_mean {a : ℝ} (ha : a∈Icc (Real.pi/2) Real.pi) :
    meanLaw a=Real.pi/a-1 := by
  have ha' : a∈Icc (0:ℝ) Real.pi := ⟨by linarith [ha.1,Real.pi_pos],ha.2⟩
  have hb : capB a=0 := by unfold capB; rw [max_eq_left (by linarith [ha.1])]
  have hL : 0≤capL a := by dsimp [capL]; linarith [ha.2]
  have hJ : J 1 (capB a) (capL a)=capL a/Real.pi := by
    rw [J,hb]
    have he : (∫ x in (0:ℝ)..capL a,g 1 0 x)=(∫ x in (0:ℝ)..capL a,(1:ℝ)) := by
      apply intervalIntegral.integral_congr
      intro x hx
      rw [uIcc_of_le hL] at hx
      by_cases hx0 : x=0
      · subst x; simp [g,dexp_zero]
      · rw [g,if_neg (by linarith [hx.1,lt_of_le_of_ne hx.1 (Ne.symm hx0)])]
    rw [he]
    simp
  rw [meanLaw,hJ,capL]
  have ha0 : a≠0 := by linarith [ha.1,Real.pi_pos]
  have hp := Real.pi_pos.ne'
  have hd : 1-(Real.pi-a)/Real.pi=a/Real.pi := by field_simp; ring
  rw [hd]
  field_simp [ha0,hp]

theorem narrow_cap_strict_mean {a : ℝ} (ha : 0<a) (ha₂ : a<Real.pi/2) :
    meanLaw a<Real.pi/a-1 := by
  have ha' : a∈Icc (0:ℝ) Real.pi := ⟨ha.le,by linarith [Real.pi_pos]⟩
  have hz : (1:ℝ)∈Icc (0:ℝ) 1 := ⟨by norm_num,le_rfl⟩
  obtain ⟨hB,hBL,hL⟩ := cap_bounds ha'
  have hB0 : 0<capB a := by unfold capB; exact lt_max_of_lt_right (by linarith)
  have hJ := J_strict hz hB hBL (by norm_num) hB0
  have hden := cap_denominator hz ha'
  rw [one_mul] at hden
  unfold meanLaw
  have hp := Real.pi_pos
  have he : Real.pi/a-1=(capL a/Real.pi)/(1-capL a/Real.pi) := by
    dsimp [capL]
    have hd : 1-(Real.pi-a)/Real.pi≠0 := by
      have he : 1-(Real.pi-a)/Real.pi=a/Real.pi := by field_simp; ring
      rw [he]; exact (div_pos ha hp).ne'
    have hde : 1-(Real.pi-a)/Real.pi=a/Real.pi := by field_simp; ring
    rw [hde]
    field_simp [ha.ne',hp.ne']
  rw [he]
  apply (div_lt_div_iff₀ hden _).2
  · nlinarith
  · dsimp [capL]
    have hh : (Real.pi-a)/Real.pi<1 := (div_lt_one hp).mpr (sub_lt_self _ ha)
    linarith

end ActiveDisk

#print axioms ActiveDisk.crossing_fold
#print axioms ActiveDisk.coeff_zero
#print axioms ActiveDisk.coeff_succ
#print axioms ActiveDisk.coeff_abs
#print axioms ActiveDisk.term_summable
#print axioms ActiveDisk.dexp_zero
#print axioms ActiveDisk.term_derivative
#print axioms ActiveDisk.derivative_bound
#print axioms ActiveDisk.dexp_tail
#print axioms ActiveDisk.dexp_derivative
#print axioms ActiveDisk.dexp_continuous
#print axioms ActiveDisk.dexp_near_one
#print axioms ActiveDisk.dexp_positive
#print axioms ActiveDisk.denominator_positive
#print axioms ActiveDisk.g_boundary
#print axioms ActiveDisk.g_positive
#print axioms ActiveDisk.raw_boundary
#print axioms ActiveDisk.raw_derivative
#print axioms ActiveDisk.raw_continuous
#print axioms ActiveDisk.g_eq_raw
#print axioms ActiveDisk.g_continuous
#print axioms ActiveDisk.g_integral_equation
#print axioms ActiveDisk.g_le_one
#print axioms ActiveDisk.g_lt_one
#print axioms ActiveDisk.integral_solution_unique
#print axioms ActiveDisk.J_bounds
#print axioms ActiveDisk.J_strict
#print axioms ActiveDisk.cap_bounds
#print axioms ActiveDisk.cap_denominator
#print axioms ActiveDisk.resolved_positive
#print axioms ActiveDisk.resolved_equation
#print axioms ActiveDisk.resolved_total
#print axioms ActiveDisk.resolved_unique
#print axioms ActiveDisk.laplace_from_resolvent
#print axioms ActiveDisk.mean_from_resolvent
#print axioms ActiveDisk.point_mean_pos
#print axioms ActiveDisk.wide_cap_mean
#print axioms ActiveDisk.narrow_cap_strict_mean
