import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

noncomputable section
open Set Filter
open scoped Topology
namespace CriticalChord

/-- Scalar viscosity supersolution tested by twice differentiable lower tests. -/
def Super (k : ℝ) (w : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∀ x ∈ Ioo a b, ∀ (φ φ' : ℝ → ℝ) (q : ℝ),
    ContDiff ℝ 2 φ →
    IsLocalMin (fun s => w s - φ s) x →
    (∀ᶠ s in 𝓝 x, HasDerivAt φ (φ' s) s) →
    HasDerivAt φ' q x → q + k^2 * w x ≤ 0

theorem comparison {k a b : ℝ} {w v v' : ℝ → ℝ}
    (hk : 0 < k) (hab : a < b) (hlen : k*(b-a) < Real.pi)
    (hw : ContinuousOn w (Icc a b)) (hs : Super k w a b)
    (hv : ContDiff ℝ 2 v)
    (hvd : ∀ x, HasDerivAt v (v' x) x)
    (hvdd : ∀ x, HasDerivAt v' (-k^2*v x) x)
    (ha : v a ≤ w a) (hb : v b ≤ w b) :
    ∀ x ∈ Icc a b, v x ≤ w x := by
  let ν := (k + Real.pi/(b-a))/2
  have hlen' : k < Real.pi/(b-a) := (lt_div_iff₀ (sub_pos.mpr hab)).2 hlen
  have hν : k < ν := by dsimp [ν]; linarith
  have hνpos : 0 < ν := lt_trans hk hν
  have hνlen : ν*(b-a) < Real.pi := by
    apply (lt_div_iff₀ (sub_pos.mpr hab)).1
    dsimp [ν]; linarith
  let g := fun x : ℝ => Real.cos (ν*(x-(a+b)/2))
  have hg : ∀ x ∈ Icc a b, 0 < g x := by
    intro x hx
    apply Real.cos_pos_of_mem_Ioo
    have h1 := mul_nonneg hνpos.le (sub_nonneg.mpr hx.1)
    have h2 := mul_nonneg hνpos.le (sub_nonneg.mpr hx.2)
    constructor <;> dsimp [g] <;> nlinarith
  have hgc : Continuous g := by fun_prop
  let ratio := fun x => (w x - v x)/g x
  have hrc : ContinuousOn ratio (Icc a b) :=
    (hw.sub hv.continuous.continuousOn).div hgc.continuousOn (fun x hx => ne_of_gt (hg x hx))
  obtain ⟨y, hy, hmin⟩ := isCompact_Icc.exists_isMinOn ⟨a,le_rfl,hab.le⟩ hrc
  intro x hx
  by_contra! hbad
  have hrx : ratio x < 0 := div_neg_of_neg_of_pos (sub_neg.mpr hbad) (hg x hx)
  have hm : ratio y < 0 := lt_of_le_of_lt (hmin hx) hrx
  have hya : a < y := by
    rcases lt_or_eq_of_le hy.1 with h|h
    · exact h
    · subst y
      exact False.elim ((not_lt_of_ge (div_nonneg (sub_nonneg.mpr ha) (hg a ⟨le_rfl,hab.le⟩).le)) hm)
  have hyb : y < b := by
    rcases lt_or_eq_of_le hy.2 with h|h
    · exact h
    · subst y
      exact False.elim ((not_lt_of_ge (div_nonneg (sub_nonneg.mpr hb) (hg b ⟨hab.le,le_rfl⟩).le)) hm)
  let m := ratio y
  let φ := fun x => v x + m*g x
  let g' := fun x : ℝ => -Real.sin (ν*(x-(a+b)/2))*ν
  let φ' := fun x => v' x + m*g' x
  have hφy : φ y = w y := by
    dsimp [φ,m,ratio]
    rw [div_mul_cancel₀ _ (ne_of_gt (hg y hy))]
    ring
  have hφmin : IsLocalMin (fun s => w s - φ s) y := by
    apply IsMinOn.isLocalMin (s := Icc a b) _ (Icc_mem_nhds hya hyb)
    intro z hz
    have hz' : m * g z ≤ w z - v z := (le_div_iff₀ (hg z hz)).mp (hmin hz)
    change w y - φ y ≤ w z - φ z
    rw [hφy,sub_self]
    dsimp [φ]
    linarith
  have hinner (x : ℝ) : HasDerivAt (fun s => ν*(s-(a+b)/2)) ν x := by
    simpa using ((hasDerivAt_id x).sub_const ((a+b)/2)).const_mul ν
  have hgd (x : ℝ) : HasDerivAt g (g' x) x :=
    (Real.hasDerivAt_cos _).comp x (hinner x)
  have hgdd (x : ℝ) : HasDerivAt g' (-ν^2*g x) x := by
    convert ((((Real.hasDerivAt_sin _).comp x (hinner x)).neg).mul_const ν) using 1
    dsimp [g]
    ring
  have hφd : ∀ᶠ x in 𝓝 y, HasDerivAt φ (φ' x) x :=
    Filter.Eventually.of_forall fun x => (hvd x).add ((hgd x).const_mul m)
  have hφdd : HasDerivAt φ' (-k^2*v y + m*(-ν^2*g y)) y :=
    (hvdd y).add ((hgdd y).const_mul m)
  have hφsmooth : ContDiff ℝ 2 φ := by dsimp [φ,g]; fun_prop
  have hineq := hs y ⟨hya,hyb⟩ φ φ' _ hφsmooth hφmin hφd hφdd
  rw [← hφy] at hineq
  dsimp [φ] at hineq
  have hνsq : 0 < ν^2-k^2 := by nlinarith
  have hprod := mul_neg_of_pos_of_neg hνsq (mul_neg_of_neg_of_pos hm (hg y hy))
  change (ν^2-k^2)*(m*g y) < 0 at hprod
  nlinarith

#print axioms comparison

theorem Super.mono {k a b c d : ℝ} {w : ℝ → ℝ}
    (hs : Super k w a b) (hac : a ≤ c) (hdb : d ≤ b) : Super k w c d := by
  intro x hx φ φ' q
  exact hs x ⟨lt_of_le_of_lt hac hx.1,lt_of_lt_of_le hx.2 hdb⟩ φ φ' q

theorem sine_left {k a b : ℝ} {w : ℝ → ℝ}
    (hk : 0 < k) (hab : a < b) (hlen : k*(b-a) < Real.pi)
    (hw : ContinuousOn w (Icc a b)) (hs : Super k w a b)
    (ha : 0 ≤ w a) :
    ∀ x ∈ Icc a b, w b * Real.sin (k*(x-a))/Real.sin (k*(b-a)) ≤ w x := by
  have hsin : 0 < Real.sin (k*(b-a)) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos hk (sub_pos.mpr hab)) hlen
  let c := w b / Real.sin (k*(b-a))
  let v := fun x : ℝ => c * Real.sin (k*(x-a))
  let v' := fun x : ℝ => c * (Real.cos (k*(x-a))*k)
  have hinner (x : ℝ) : HasDerivAt (fun s => k*(s-a)) k x := by
    simpa using ((hasDerivAt_id x).sub_const a).const_mul k
  have hvd (x : ℝ) : HasDerivAt v (v' x) x :=
    ((Real.hasDerivAt_sin _).comp x (hinner x)).const_mul c
  have hvdd (x : ℝ) : HasDerivAt v' (-k^2*v x) x := by
    convert (((Real.hasDerivAt_cos _).comp x (hinner x)).mul_const k |>.const_mul c) using 1
    dsimp [v]; ring
  have hvs : ContDiff ℝ 2 v := by dsimp [v]; fun_prop
  have hva : v a ≤ w a := by simpa [v] using ha
  have hvb : v b ≤ w b := by
    dsimp [v,c]
    rw [div_mul_cancel₀ _ (ne_of_gt hsin)]
  intro x hx
  have h := comparison hk hab hlen hw hs hvs hvd hvdd hva hvb x hx
  dsimp [v,c] at h
  rw [div_mul_eq_mul_div] at h
  exact h

theorem sine_right {k a b : ℝ} {w : ℝ → ℝ}
    (hk : 0 < k) (hab : a < b) (hlen : k*(b-a) < Real.pi)
    (hw : ContinuousOn w (Icc a b)) (hs : Super k w a b)
    (hb : 0 ≤ w b) :
    ∀ x ∈ Icc a b, w a * Real.sin (k*(b-x))/Real.sin (k*(b-a)) ≤ w x := by
  have hsin : 0 < Real.sin (k*(b-a)) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos hk (sub_pos.mpr hab)) hlen
  let c := w a / Real.sin (k*(b-a))
  let v := fun x : ℝ => c * Real.sin (k*(b-x))
  let v' := fun x : ℝ => c * (Real.cos (k*(b-x))*(-k))
  have hinner (x : ℝ) : HasDerivAt (fun s => k*(b-s)) (-k) x := by
    simpa using ((hasDerivAt_id x).const_sub b).const_mul k
  have hvd (x : ℝ) : HasDerivAt v (v' x) x :=
    ((Real.hasDerivAt_sin _).comp x (hinner x)).const_mul c
  have hvdd (x : ℝ) : HasDerivAt v' (-k^2*v x) x := by
    convert (((Real.hasDerivAt_cos _).comp x (hinner x)).mul_const (-k) |>.const_mul c) using 1
    dsimp [v]; ring
  have hvs : ContDiff ℝ 2 v := by dsimp [v]; fun_prop
  have hvb : v b ≤ w b := by simpa [v] using hb
  have hva : v a ≤ w a := by
    dsimp [v,c]
    rw [div_mul_cancel₀ _ (ne_of_gt hsin)]
  intro x hx
  have h := comparison hk hab hlen hw hs hvs hvd hvdd hva hvb x hx
  dsimp [v,c] at h
  rw [div_mul_eq_mul_div] at h
  exact h

theorem two_ratios {k L a b : ℝ} {w : ℝ → ℝ}
    (hk : 0 < k) (ha : 0 < a) (hab : a < b) (hb : b < L)
    (hlen : k*L < Real.pi)
    (hw : ContinuousOn w (Icc 0 L)) (hs : Super k w 0 L)
    (hpos : ∀ x ∈ Icc 0 L, 0 < w x) :
    Real.sin (k*(L-b))/Real.sin (k*(L-a)) ≤ w b / w a ∧
    w b / w a ≤ Real.sin (k*b)/Real.sin (k*a) := by
  have hwa := hpos a ⟨ha.le,(lt_trans hab hb).le⟩
  have hwb := hpos b ⟨(lt_trans ha hab).le,hb.le⟩
  have hL := (lt_trans ha (lt_trans hab hb)).le
  have h1 : k*(L-a) < Real.pi := by nlinarith
  have h2 : k*(b-0) < Real.pi := by nlinarith
  have hsin1 := Real.sin_pos_of_pos_of_lt_pi (mul_pos hk (sub_pos.mpr (lt_trans hab hb))) h1
  have hsin2 := Real.sin_pos_of_pos_of_lt_pi (mul_pos hk ha) (by nlinarith : k*a<Real.pi)
  have hsinb := Real.sin_pos_of_pos_of_lt_pi (mul_pos hk (lt_trans ha hab)) (by nlinarith : k*b<Real.pi)
  have hr := sine_right hk (lt_trans hab hb) h1
    (hw.mono (Icc_subset_Icc_left ha.le)) (hs.mono ha.le le_rfl)
    (hpos L ⟨hL,le_rfl⟩).le b ⟨hab.le,hb.le⟩
  have hl := sine_left hk (lt_trans ha hab) h2
    (hw.mono (Icc_subset_Icc_right hb.le)) (hs.mono le_rfl hb.le)
    (hpos 0 ⟨le_rfl,hL⟩).le a ⟨ha.le,hab.le⟩
  simp only [sub_zero] at hl
  constructor
  · apply (div_le_div_iff₀ hsin1 hwa).2
    simpa [mul_comm (w a)] using (div_le_iff₀ hsin1).1 hr
  · apply (div_le_div_iff₀ hwa hsin2).2
    simpa [mul_comm (w a)] using (div_le_iff₀ hsinb).1 hl

#print axioms Super.mono
#print axioms sine_left
#print axioms sine_right
#print axioms two_ratios

theorem log_abs_le_of_lower {x y c : ℝ} (hc : 0 < c)
    (hx : c ≤ x) (hy : c ≤ y) :
    |Real.log x - Real.log y| ≤ |x-y|/c := by
  have hx0 := lt_of_lt_of_le hc hx
  have hy0 := lt_of_lt_of_le hc hy
  have h₁ := Real.log_le_sub_one_of_pos (div_pos hx0 hy0)
  have h₂ := Real.log_le_sub_one_of_pos (div_pos hy0 hx0)
  rw [Real.log_div (ne_of_gt hx0) (ne_of_gt hy0)] at h₁
  rw [Real.log_div (ne_of_gt hy0) (ne_of_gt hx0)] at h₂
  have h₃ : x/y-1 ≤ |x-y|/c := by
    calc
      x/y-1 = (x-y)/y := by rw [sub_div,div_self (ne_of_gt hy0)]
      _ ≤ |x-y|/y := div_le_div_of_nonneg_right (le_abs_self _) hy0.le
      _ ≤ |x-y|/c := div_le_div_of_nonneg_left (abs_nonneg _) hc hy
  have h₄ : y/x-1 ≤ |x-y|/c := by
    calc
      y/x-1 = (y-x)/x := by rw [sub_div,div_self (ne_of_gt hx0)]
      _ ≤ |y-x|/x := div_le_div_of_nonneg_right (le_abs_self _) hx0.le
      _ = |x-y|/x := by rw [abs_sub_comm]
      _ ≤ |x-y|/c := div_le_div_of_nonneg_left (abs_nonneg _) hc hx
  exact abs_le.mpr ⟨by linarith,by linarith⟩

/-- Two reference angles with the same positive sine give a uniform log
    ratio estimate, provided both angles are close to their references. -/
theorem log_sine_pair {p q p₀ q₀ ε : ℝ} (_hε : 0 ≤ ε)
    (hbase : 0 < Real.sin p₀) (heq : Real.sin p₀ = Real.sin q₀)
    (hsmall : ε ≤ Real.sin p₀/2)
    (hp : |p-p₀| ≤ ε) (hq : |q-q₀| ≤ ε) :
    0 < Real.sin p ∧ 0 < Real.sin q ∧
    |Real.log (Real.sin p)-Real.log (Real.sin q)| ≤ 4*ε/Real.sin p₀ := by
  have ha := (Real.abs_sin_sub_sin_le p p₀).trans hp
  have hb := (Real.abs_sin_sub_sin_le q q₀).trans hq
  have hlp : Real.sin p₀/2 ≤ Real.sin p := by linarith [(abs_le.mp ha).1]
  have hlq : Real.sin p₀/2 ≤ Real.sin q := by linarith [(abs_le.mp hb).1]
  have hpc : 0 < Real.sin p₀/2 := by positivity
  refine ⟨lt_of_lt_of_le hpc hlp,lt_of_lt_of_le hpc hlq,?_⟩
  have hd : |Real.sin p-Real.sin q| ≤ 2*ε := by
    calc
      |Real.sin p-Real.sin q| = |(Real.sin p-Real.sin p₀)+(Real.sin q₀-Real.sin q)| := by rw [← heq]; ring_nf
      _ ≤ |Real.sin p-Real.sin p₀|+|Real.sin q₀-Real.sin q| := abs_add_le _ _
      _ ≤ 2*ε := by rw [abs_sub_comm (Real.sin q₀)]; linarith
  calc
    _ ≤ |Real.sin p-Real.sin q|/(Real.sin p₀/2) := log_abs_le_of_lower hpc hlp hlq
    _ ≤ (2*ε)/(Real.sin p₀/2) := div_le_div_of_nonneg_right hd hpc.le
    _ = 4*ε/Real.sin p₀ := by ring

theorem critical_log_comparison {L a b ε : ℝ} {w : ℝ → ℝ}
    (ha : 0 < a) (hab : a < b) (hb : b < L) (hL : L < 2)
    (hw : ContinuousOn w (Icc 0 L)) (hs : Super (Real.pi/2) w 0 L)
    (hpos : ∀ x ∈ Icc 0 L, 0 < w x)
    (hε : 0 ≤ ε) (hsmall : ε ≤ Real.sin (Real.pi/4)/2)
    (h1 : |(Real.pi/2)*(L-b)-Real.pi/4| ≤ ε)
    (h2 : |(Real.pi/2)*(L-a)-3*Real.pi/4| ≤ ε)
    (h3 : |(Real.pi/2)*a-Real.pi/4| ≤ ε)
    (h4 : |(Real.pi/2)*b-3*Real.pi/4| ≤ ε) :
    |Real.log (w b)-Real.log (w a)| ≤ 4*ε/Real.sin (Real.pi/4) := by
  have hk : 0 < Real.pi/2 := by positivity
  have hlen : (Real.pi/2)*L < Real.pi := by nlinarith [Real.pi_pos]
  have hbase : 0 < Real.sin (Real.pi/4) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have heq : Real.sin (Real.pi/4) = Real.sin (3*Real.pi/4) := by
    rw [show 3*Real.pi/4=Real.pi-Real.pi/4 by ring,Real.sin_pi_sub]
  obtain ⟨hp,hq,hr⟩ := log_sine_pair hε hbase heq hsmall h1 h2
  obtain ⟨hp',hq',hr'⟩ := log_sine_pair hε hbase heq hsmall h3 h4
  obtain ⟨hl,hu⟩ := two_ratios hk ha hab hb hlen hw hs hpos
  have hwa := hpos a ⟨ha.le,(lt_trans hab hb).le⟩
  have hwb := hpos b ⟨(lt_trans ha hab).le,hb.le⟩
  have hlogl := Real.strictMonoOn_log.monotoneOn
    (show Real.sin ((Real.pi/2)*(L-b))/Real.sin ((Real.pi/2)*(L-a)) ∈ Ioi 0 from div_pos hp hq)
    (show w b/w a ∈ Ioi 0 from div_pos hwb hwa) hl
  have hlogu := Real.strictMonoOn_log.monotoneOn
    (show w b/w a ∈ Ioi 0 from div_pos hwb hwa)
    (show Real.sin ((Real.pi/2)*b)/Real.sin ((Real.pi/2)*a) ∈ Ioi 0 from div_pos hq' hp') hu
  rw [Real.log_div (ne_of_gt hp) (ne_of_gt hq),Real.log_div (ne_of_gt hwb) (ne_of_gt hwa)] at hlogl
  rw [Real.log_div (ne_of_gt hq') (ne_of_gt hp'),Real.log_div (ne_of_gt hwb) (ne_of_gt hwa)] at hlogu
  exact abs_le.mpr ⟨by linarith [(abs_le.mp hr).1],by linarith [(abs_le.mp hr').1]⟩

#print axioms log_abs_le_of_lower
#print axioms log_sine_pair
#print axioms critical_log_comparison

theorem chord_angle_error {t m M r : ℝ} (ht : 0 ≤ t) (hm : 0 ≤ m)
    (hm2 : m ≤ 2) (hM : 0 ≤ M) (hd : |m-1| ≤ M*t)
    (hr : 0 ≤ r) (hr2 : r ≤ 2) :
    |(Real.pi/2)*((r-2*t)*m)-(Real.pi/2)*r| ≤
      (Real.pi/2)*(2*M+4)*t := by
  have hk : 0 ≤ Real.pi/2 := by positivity
  rw [show (Real.pi/2)*((r-2*t)*m)-(Real.pi/2)*r =
    (Real.pi/2)*(r*(m-1)-2*t*m) by ring,abs_mul,abs_of_nonneg hk]
  have h : |r*(m-1)-2*t*m| ≤ (2*M+4)*t := by
    calc
      _ ≤ |r*(m-1)|+|2*t*m| := abs_sub _ _
      _ = r*|m-1|+2*t*m := by rw [abs_mul,abs_of_nonneg hr,abs_of_nonneg (by positivity : 0≤2*t*m)]
      _ ≤ r*(M*t)+2*t*m := add_le_add (mul_le_mul_of_nonneg_left hd hr) le_rfl
      _ ≤ (2*M+4)*t := by nlinarith [mul_nonneg (sub_nonneg.mpr hr2) (mul_nonneg hM ht),mul_nonneg ht (sub_nonneg.mpr hm2)]
  calc
    _ ≤ (Real.pi/2)*((2*M+4)*t) := mul_le_mul_of_nonneg_left h hk
    _ = _ := by ring

def scaleError (M t : ℝ) := (Real.pi/2)*(2*M+4)*t

/-- Actual source near-critical chord arclengths with common scale m. -/
theorem near_diameter_chord {t m M : ℝ} {w : ℝ → ℝ}
    (ht : 0 < t) (ht4 : t < 1/4) (hm : 0 < m) (hm2 : m ≤ 2)
    (hM : 0 ≤ M) (hd : |m-1| ≤ M*t)
    (hL : (2-4*t)*m < 2)
    (hsmall : scaleError M t ≤ Real.sin (Real.pi/4)/2)
    (hw : ContinuousOn w (Icc 0 ((2-4*t)*m)))
    (hs : Super (Real.pi/2) w 0 ((2-4*t)*m))
    (hpos : ∀ x ∈ Icc 0 ((2-4*t)*m), 0 < w x) :
    |Real.log (w ((3/2-2*t)*m))-Real.log (w ((1/2-2*t)*m))| ≤
      4*scaleError M t/Real.sin (Real.pi/4) := by
  let L := (2-4*t)*m
  let a := (1/2-2*t)*m
  let b := (3/2-2*t)*m
  have ha : 0 < a := mul_pos (by linarith) hm
  have hab : a < b := by dsimp [a,b]; nlinarith
  have hb : b < L := by dsimp [b,L]; nlinarith [mul_pos (by linarith : 0<1/2-2*t) hm]
  have e1 := chord_angle_error ht.le hm.le hm2 hM hd (by norm_num : 0≤(1/2:ℝ)) (by norm_num : (1/2:ℝ)≤2)
  have e2 := chord_angle_error ht.le hm.le hm2 hM hd (by norm_num : 0≤(3/2:ℝ)) (by norm_num : (3/2:ℝ)≤2)
  have h1 : |(Real.pi/2)*(L-b)-Real.pi/4| ≤ scaleError M t := by
    dsimp [L,b,scaleError]; convert e1 using 2; ring
  have h2 : |(Real.pi/2)*(L-a)-3*Real.pi/4| ≤ scaleError M t := by
    dsimp [L,a,scaleError]; convert e2 using 2; ring
  have h3 : |(Real.pi/2)*a-Real.pi/4| ≤ scaleError M t := by
    dsimp [a,scaleError]; convert e1 using 2; ring
  have h4 : |(Real.pi/2)*b-3*Real.pi/4| ≤ scaleError M t := by
    dsimp [b,scaleError]; convert e2 using 2; ring
  exact critical_log_comparison ha hab hb hL hw hs hpos
    (by unfold scaleError; positivity) hsmall h1 h2 h3 h4

theorem dyadic_log_lower (f : ℕ → ℝ) (C τ : ℝ)
    (hC : 0 ≤ C) (hτ : 0 ≤ τ) (hf : ∀ n, 0 < f n)
    (hstep : ∀ n, |Real.log (f (n+1))-Real.log (f n)| ≤ C*τ*(1/2:ℝ)^n) :
    ∀ n, Real.exp (Real.log (f 0)-2*C*τ) ≤ f n := by
  have hlog (n : ℕ) : Real.log (f 0)-2*C*τ*(1-(1/2:ℝ)^n) ≤ Real.log (f n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hs := (abs_le.mp (hstep n)).1
      rw [pow_succ]
      linarith
  intro n
  have hl : Real.log (f 0)-2*C*τ ≤ Real.log (f n) := by
    apply le_trans _ (hlog n)
    nlinarith [mul_nonneg (mul_nonneg hC hτ) (pow_nonneg (by norm_num : 0≤(1/2:ℝ)) n)]
  rw [← Real.exp_log (hf n)]
  exact Real.exp_le_exp.mpr hl

#print axioms chord_angle_error
#print axioms near_diameter_chord
#print axioms dyadic_log_lower

/-- All actual source parameterized points and arclength restrictions. -/
def P {E : Type*} [AddCommGroup E] [Module ℝ E]
    (e C : E) (x t : ℝ) : E := x • e + t • C

def horizontal {E : Type*} [AddCommGroup E] [Module ℝ E]
    (u : E → ℝ) (e C : E) (t : ℝ) : ℝ → ℝ :=
  fun s => u (P e C (s-1+2*t) (t/2))

def oblique {E : Type*} [AddCommGroup E] [Module ℝ E]
    (u : E → ℝ) (e C : E) (t m : ℝ) : ℝ → ℝ :=
  fun s => let x := s/m-1+2*t; u (P e C x (t*(3/4+x/2)))

theorem horizontal_points {E : Type*} [AddCommGroup E] [Module ℝ E]
    (u : E → ℝ) (e C : E) (t : ℝ) :
    horizontal u e C t (1/2-2*t) = u (P e C (-1/2) (t/2)) ∧
    horizontal u e C t (3/2-2*t) = u (P e C (1/2) (t/2)) := by
  constructor <;> unfold horizontal <;> congr 2 <;> ring

theorem oblique_points {E : Type*} [AddCommGroup E] [Module ℝ E]
    (u : E → ℝ) (e C : E) (t m : ℝ) (hm : m ≠ 0) :
    oblique u e C t m ((1/2-2*t)*m) = u (P e C (-1/2) (t/2)) ∧
    oblique u e C t m ((3/2-2*t)*m) = u (P e C (1/2) t) := by
  unfold oblique
  simp only [mul_div_cancel_right₀ _ hm]
  constructor <;> congr 2 <;> ring

theorem source_transport {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (u : E → ℝ) (e C : E) (he : ‖e‖ = 1)
    (t : ℝ) (ht : 0 < t) (ht4 : t < 1/4)
    (hscale : t*(‖C‖/2) < 1)
    (hsmall : scaleError (‖C‖/2) t ≤ Real.sin (Real.pi/4)/2)
    (hL : (2-4*t)*‖e+(t/2) • C‖ < 2)
    (hwH : ContinuousOn (horizontal u e C t) (Icc 0 (2-4*t)))
    (hsH : Super (Real.pi/2) (horizontal u e C t) 0 (2-4*t))
    (hpH : ∀ x ∈ Icc 0 (2-4*t), 0 < horizontal u e C t x)
    (hwO : ContinuousOn (oblique u e C t ‖e+(t/2) • C‖) (Icc 0 ((2-4*t)*‖e+(t/2) • C‖)))
    (hsO : Super (Real.pi/2) (oblique u e C t ‖e+(t/2) • C‖) 0 ((2-4*t)*‖e+(t/2) • C‖))
    (hpO : ∀ x ∈ Icc 0 ((2-4*t)*‖e+(t/2) • C‖), 0 < oblique u e C t ‖e+(t/2) • C‖ x) :
    |Real.log (u (P e C (1/2) t))-Real.log (u (P e C (1/2) (t/2)))| ≤
      8*scaleError (‖C‖/2) t/Real.sin (Real.pi/4) := by
  let m := ‖e+(t/2) • C‖
  let M := ‖C‖/2
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hn : ‖(t/2) • C‖ = M*t := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity : 0≤t/2)]; dsimp [M]; ring
  have hupper : m ≤ 1+M*t := by
    calc
      _ ≤ ‖e‖+‖(t/2) • C‖ := norm_add_le _ _
      _ = _ := by rw [he,hn]
  have hlower : 1 ≤ m+M*t := by
    calc
      1 = ‖(e+(t/2) • C)-(t/2) • C‖ := by rw [add_sub_cancel_right,he]
      _ ≤ ‖e+(t/2) • C‖+‖(t/2) • C‖ := norm_sub_le _ _
      _ = _ := by rw [hn]
  have hd : |m-1| ≤ M*t := abs_le.mpr ⟨by linarith,by linarith⟩
  have hm : 0 < m := by dsimp [M] at hlower; nlinarith
  have hm2 : m ≤ 2 := by dsimp [M] at hupper; nlinarith
  have hO := near_diameter_chord ht ht4 hm hm2 hM hd hL hsmall hwO hsO hpO
  have hH := near_diameter_chord (m:=1) (M:=M) ht ht4 (by norm_num) (by norm_num)
    hM (by simp; positivity) (by simp; linarith) hsmall
    (by simpa using hwH) (by simpa using hsH) (by simpa using hpH)
  obtain ⟨hO1,hO2⟩ := oblique_points u e C t m (ne_of_gt hm)
  obtain ⟨hH1,hH2⟩ := horizontal_points u e C t
  rw [hO1,hO2] at hO
  simp only [mul_one] at hH
  rw [hH1,hH2] at hH
  calc
    _ = |(Real.log (u (P e C (1/2) t))-Real.log (u (P e C (-1/2) (t/2))))+
      (Real.log (u (P e C (-1/2) (t/2)))-Real.log (u (P e C (1/2) (t/2))))| := by ring_nf
    _ ≤ _ := abs_add_le _ _
    _ = |Real.log (u (P e C (1/2) t))-Real.log (u (P e C (-1/2) (t/2)))|+
        |Real.log (u (P e C (1/2) (t/2)))-Real.log (u (P e C (-1/2) (t/2)))| := by rw [abs_sub_comm (Real.log (u (P e C (-1/2) (t/2))))]
    _ ≤ _ := by
      calc
        _ ≤ 4*scaleError M t/Real.sin (Real.pi/4)+4*scaleError M t/Real.sin (Real.pi/4) := add_le_add hO hH
        _ = _ := by dsimp [M]; ring

#print axioms horizontal_points
#print axioms oblique_points
#print axioms source_transport

/-- The actual two arclength chord restrictions needed for the
    source's critical boundary-diameter obstruction. -/
def Chords {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (u : E → ℝ) (e C : E) (t : ℝ) : Prop :=
  let m := ‖e+(t/2) • C‖
  (2-4*t)*m < 2 ∧
  ContinuousOn (horizontal u e C t) (Icc 0 (2-4*t)) ∧
  Super (Real.pi/2) (horizontal u e C t) 0 (2-4*t) ∧
  (∀ x ∈ Icc 0 (2-4*t), 0 < horizontal u e C t x) ∧
  ContinuousOn (oblique u e C t m) (Icc 0 ((2-4*t)*m)) ∧
  Super (Real.pi/2) (oblique u e C t m) 0 ((2-4*t)*m) ∧
  (∀ x ∈ Icc 0 ((2-4*t)*m), 0 < oblique u e C t m x)

theorem critical_chord_nonvanishing {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (u : E → ℝ) (e C : E) (he : ‖e‖ = 1)
    (τ : ℝ) (hτ : 0 < τ) (hτ4 : τ < 1/4)
    (hscale : τ*(‖C‖/2) < 1)
    (hsmall : scaleError (‖C‖/2) τ ≤ Real.sin (Real.pi/4)/2)
    (hch : ∀ t ∈ Ioc 0 τ, Chords u e C t)
    (hcont : ContinuousAt u (P e C (1/2) 0)) :
    0 < u (P e C (1/2) 0) := by
  let t := fun n : ℕ => τ*(1/2:ℝ)^n
  let f := fun n => u (P e C (1/2) (t n))
  let K := 8*scaleError (‖C‖/2) 1/Real.sin (Real.pi/4)
  have hbase : 0 < Real.sin (Real.pi/4) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have hK : 0 ≤ K := by dsimp [K,scaleError]; positivity
  have ht (n : ℕ) : t n ∈ Ioc 0 τ := by
    refine ⟨by dsimp [t]; positivity,?_⟩
    dsimp [t]
    have hpow := pow_le_one₀ (by norm_num : 0≤(1/2:ℝ)) (by norm_num : (1/2:ℝ)≤1) (n:=n)
    nlinarith
  have hstepT (n : ℕ) : t (n+1) = t n/2 := by dsimp [t]; rw [pow_succ]; ring
  have hscaleT (n : ℕ) : t n*(‖C‖/2) < 1 :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_right (ht n).2 (by positivity)) hscale
  have hsmallT (n : ℕ) : scaleError (‖C‖/2) (t n) ≤ Real.sin (Real.pi/4)/2 :=
    le_trans (mul_le_mul_of_nonneg_left (ht n).2 (by positivity : 0≤(Real.pi/2)*(2*(‖C‖/2)+4))) hsmall
  have hM (n : ℕ) : 0 < ‖e+(t n/2) • C‖ := by
    have h := norm_sub_le (e+(t n/2) • C) ((t n/2) • C)
    rw [add_sub_cancel_right,he,norm_smul,Real.norm_eq_abs,
      abs_of_nonneg (by have := (ht n).1; positivity : 0≤t n/2)] at h
    nlinarith [hscaleT n]
  have hf (n : ℕ) : 0 < f n := by
    obtain ⟨hL,hwH,hsH,hpH,hwO,hsO,hpO⟩ := hch (t n) (ht n)
    have hb : (3/2-2*t n)*‖e+(t n/2) • C‖ ∈ Icc 0 ((2-4*t n)*‖e+(t n/2) • C‖) := by
      constructor
      · exact mul_nonneg (by linarith [(ht n).2]) (hM n).le
      · apply mul_le_mul_of_nonneg_right _ (hM n).le
        linarith [(ht n).2]
    have h := hpO _ hb
    rw [(oblique_points u e C (t n) _ (ne_of_gt (hM n))).2] at h
    exact h
  have hstep (n : ℕ) : |Real.log (f (n+1))-Real.log (f n)| ≤ K*τ*(1/2:ℝ)^n := by
    obtain ⟨hL,hwH,hsH,hpH,hwO,hsO,hpO⟩ := hch (t n) (ht n)
    have h := source_transport u e C he (t n) (ht n).1 (lt_of_le_of_lt (ht n).2 hτ4)
      (hscaleT n) (hsmallT n) hL hwH hsH hpH hwO hsO hpO
    dsimp [f]
    rw [hstepT,abs_sub_comm]
    calc
      _ ≤ _ := h
      _ = _ := by dsimp [scaleError,K,t]; ring
  have hbound := dyadic_log_lower f K τ hK hτ.le hf hstep
  have hpow : Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have htlim : Tendsto t atTop (𝓝 0) := by simpa [t] using (tendsto_const_nhds (x:=τ)).mul hpow
  have hP : Continuous (fun x : ℝ => P e C (1/2) x) := by unfold P; fun_prop
  have hPlim := (hP.continuousAt (x:=0)).tendsto.comp htlim
  have hflim : Tendsto f atTop (𝓝 (u (P e C (1/2) 0))) := hcont.tendsto.comp hPlim
  exact lt_of_lt_of_le (Real.exp_pos _) (ge_of_tendsto hflim (Eventually.of_forall hbound))

#print axioms critical_chord_nonvanishing
end CriticalChord
