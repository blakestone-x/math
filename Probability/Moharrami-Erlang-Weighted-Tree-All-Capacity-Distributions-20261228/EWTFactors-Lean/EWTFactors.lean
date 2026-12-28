import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Data.List.MinMax
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace EWTFactors

/-- Exact scalar offspring survival function. -/
def F (m : ℕ) (t : ℝ) : ℝ := 1-(1-t)^m

theorem F_zero (t : ℝ) : F 0 t=0 := by simp [F]

theorem F_one (t : ℝ) : F 1 t=t := by simp [F]

theorem F_nonneg (m : ℕ) {t : ℝ} (ht : 0≤t) (ht' : t≤1) :
    0≤F m t := by
  unfold F
  have h := pow_le_one₀ (show 0≤1-t by linarith) (show 1-t≤1 by linarith) (n:=m)
  linarith

theorem F_le_one (m : ℕ) {t : ℝ} (ht : t≤1) : F m t≤1 := by
  unfold F
  have h : 0≤(1-t)^m := pow_nonneg (by linarith) _
  linarith

theorem F_add (a b : ℕ) (t : ℝ) :
    F (a+b) t = F a t + F b t - F a t * F b t := by
  unfold F
  rw [pow_add]
  ring

theorem F_succ (m : ℕ) (t : ℝ) :
    F (m+1) t = t + (1-t)*F m t := by
  unfold F
  rw [pow_succ]
  ring

theorem F_monotone (m : ℕ) {s t : ℝ} (_hs : 0≤s) (hst : s≤t) (ht : t≤1) :
    F m s≤F m t := by
  unfold F
  have h : (1-t)^m ≤ (1-s)^m :=
    pow_le_pow_left₀ (by linarith) (by linarith) m
  linarith

/-- Concavity along a radial segment from zero, for all offspring counts. -/
theorem F_scale (m : ℕ) {r t : ℝ} (hr : 0≤r) (hr' : r≤1)
    (ht : 0≤t) (ht' : t≤1) : r*F m t ≤ F m (r*t) := by
  induction m with
  | zero => simp [F]
  | succ m ih =>
    rw [F_succ,F_succ]
    have hrt : r*t≤t := by nlinarith
    have hm := F_nonneg m ht ht'
    have hh := mul_le_mul_of_nonneg_left ih (show 0≤1-r*t by nlinarith)
    have hg := mul_nonneg (mul_nonneg hr hm) (show 0≤t-r*t by linarith)
    nlinarith

theorem union_mono {a b A B : ℝ} (ha : a≤A) (hb : b≤B)
    (hA : A≤1) (hb' : b≤1) :
    a+b-a*b ≤ A+B-A*B := by
  have h1 := mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb')
  have h2 := mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr hA)
  nlinarith

/-- Exact two-block lower bound for the strict concavity gap. -/
theorem F_scale_gap (a b : ℕ) {r t : ℝ} (hr : 0≤r) (hr' : r≤1)
    (ht : 0≤t) (ht' : t≤1) :
    r*(1-r)*F a t*F b t ≤ F (a+b) (r*t)-r*F (a+b) t := by
  have hrt : r*t≤1 := by nlinarith
  have h1 := F_scale a hr hr' ht ht'
  have h2 := F_scale b hr hr' ht ht'
  have h3 : r*F b t≤1 := by
    have h := F_nonneg b ht ht'
    have h' := F_le_one b ht'
    nlinarith
  have h := union_mono h1 h2 (F_le_one a hrt) h3
  rw [F_add,F_add]
  nlinarith

theorem F_exp_lower (m : ℕ) {t : ℝ} (ht' : t≤1) :
    1-Real.exp (-(m:ℝ)*t) ≤ F m t := by
  have h : 1-t≤Real.exp (-t) := by linarith [Real.add_one_le_exp (-t)]
  have hpow := pow_le_pow_left₀ (show 0≤1-t by linarith) h m
  rw [←Real.exp_nat_mul] at hpow
  rw [show (m:ℝ)*(-t)=-(m:ℝ)*t by ring] at hpow
  unfold F
  linarith

theorem split_thirds (m : ℕ) (hm : 2≤m) :
    m/2 + (m-m/2)=m ∧ m≤3*(m/2) ∧ m≤3*(m-m/2) := by omega

/-- Uniform strict concavity precisely in the heavy sector m*t≥b>0,
independent of the integer offspring count m≥2. -/
theorem uniform_F_gap (m : ℕ) {r t b : ℝ} (hm : 2≤m)
    (hr : 0≤r) (hr' : r≤1) (ht : 0≤t) (ht' : t≤1)
    (hb : 0≤b) (hmt : b≤(m:ℝ)*t) :
    r*(1-r)*(1-Real.exp (-b/3))^2 ≤ F m (r*t)-r*F m t := by
  let a := m/2
  let c := m-a
  have hs := split_thirds m hm
  have hac : a+c=m := hs.1
  have ha : (m:ℝ)≤3*(a:ℝ) := by exact_mod_cast hs.2.1
  have hc : (m:ℝ)≤3*(c:ℝ) := by exact_mod_cast hs.2.2
  have hat : b/3≤(a:ℝ)*t := by nlinarith [mul_le_mul_of_nonneg_right ha ht]
  have hct : b/3≤(c:ℝ)*t := by nlinarith [mul_le_mul_of_nonneg_right hc ht]
  have hA : 1-Real.exp (-b/3)≤ F a t := by
    have h := Real.exp_le_exp.mpr (show -(a:ℝ)*t≤ -b/3 by linarith)
    linarith [F_exp_lower a ht']
  have hC : 1-Real.exp (-b/3)≤ F c t := by
    have h := Real.exp_le_exp.mpr (show -(c:ℝ)*t≤ -b/3 by linarith)
    linarith [F_exp_lower c ht']
  have hz : 0≤1-Real.exp (-b/3) := by
    have h := Real.exp_le_exp.mpr (show -b/3≤0 by linarith)
    rw [Real.exp_zero] at h
    linarith
  have hp := mul_le_mul hA hC hz (F_nonneg a ht ht')
  have hh := mul_le_mul_of_nonneg_left hp (mul_nonneg hr (sub_nonneg.mpr hr'))
  have hg := F_scale_gap a c hr hr' ht ht'
  rw [hac] at hg
  nlinarith

theorem uniform_F_gap_pos {r b : ℝ} (hr : 0<r) (hr' : r<1) (hb : 0<b) :
    0<r*(1-r)*(1-Real.exp (-b/3))^2 := by
  have h := Real.exp_lt_exp.mpr (show -b/3<0 by linarith)
  rw [Real.exp_zero] at h
  have hpos : 0 < 1-Real.exp (-b/3) := by linarith
  exact mul_pos (mul_pos hr (sub_pos.mpr hr')) (pow_pos hpos _)

/-- Actual list of dyadic factor indices: starting with a boundary height p,
record max across each successive gap, and the final gap to height zero.
For p=0 this gives exactly the two endpoint factors and adjacent maxima. -/
def pathFactors (p : ℕ) : List ℕ → List ℕ
  | [] => [p]
  | r::l => max p r :: pathFactors r l

def rises (p : ℕ) : List ℕ → ℕ
  | [] => 0
  | r::l => (r-p)+rises r l

theorem pathFactors_length (p : ℕ) (l : List ℕ) :
    (pathFactors p l).length=l.length+1 := by
  induction l generalizing p with
  | nil => rfl
  | cons r l ih => simp [pathFactors,ih]

/-- Exact alternative to the level-set component identity:
sum of all touching-factor heights = initial height + vertex heights
+ total positive rises. -/
theorem pathFactors_sum (p : ℕ) (l : List ℕ) :
    (pathFactors p l).sum=p+l.sum+rises p l := by
  induction l generalizing p with
  | nil => simp [pathFactors,rises]
  | cons r l ih =>
    simp only [pathFactors,List.sum_cons,ih,rises]
    omega

theorem rises_reaches (p : ℕ) (l : List ℕ) {R : ℕ} (hm : R∈l) :
    R≤p+rises p l := by
  induction l generalizing p with
  | nil => simp at hm
  | cons r l ih =>
    simp only [List.mem_cons] at hm
    simp only [rises]
    rcases hm with rfl|hm
    · omega
    · have h := ih r hm
      omega

theorem sum_upper (l : List ℕ) (R : ℕ) (hR : ∀ r∈l, r≤R) :
    l.sum≤l.length*R := by
  induction l with
  | nil => simp
  | cons r l ih =>
    have hr := hR r (by simp)
    have hl := ih (fun x hx => hR x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,one_mul]
    omega

theorem sum_upper_deficit (l : List ℕ) (R m : ℕ)
    (hR : ∀ r∈l, r≤R) (hm : m∈l) :
    l.sum+(R-m)≤l.length*R := by
  induction l with
  | nil => simp at hm
  | cons r l ih =>
    have hl : ∀ x∈l, x≤R := fun x hx => hR x (by simp [hx])
    have hr := hR r (by simp)
    simp only [List.mem_cons] at hm
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,one_mul]
    rcases hm with rfl|hm
    · have hh := sum_upper l R hl
      omega
    · have hh := ih hl hm
      omega

/-- Precisely the exponent of 2 in the fixed-generation dyadic integral
summand, with l+1 probability-tail factors for l vertex levels. -/
def score (α : ℝ) (l : List ℕ) : ℝ :=
  (l.sum:ℝ)-α*((pathFactors 0 l).sum:ℝ)

theorem score_formula (α : ℝ) (l : List ℕ) :
    score α l=(1-α)*(l.sum:ℝ)-α*(rises 0 l:ℝ) := by
  unfold score
  rw [pathFactors_sum]
  push_cast
  ring

theorem score_upper_le_one (α : ℝ) (l : List ℕ) (R : ℕ)
    (hα : 0≤α) (hα' : α≤1) (hR : ∀ r∈l, r≤R) (hm : R∈l) :
    score α l≤((1-α)*(l.length:ℝ)-α)*R := by
  have hs : (l.sum:ℝ)≤(l.length:ℝ)*R := by exact_mod_cast sum_upper l R hR
  have hr : (R:ℝ)≤(rises 0 l:ℝ) := by
    exact_mod_cast (show R≤rises 0 l by simpa using rises_reaches 0 l hm)
  have h1 := mul_le_mul_of_nonneg_left hs (show 0≤1-α by linarith)
  have h2 := mul_le_mul_of_nonneg_left hr hα
  rw [score_formula]
  nlinarith

theorem score_upper_ge_one (α : ℝ) (l : List ℕ) (R : ℕ)
    (hα : 1≤α) (hm : R∈l) :
    score α l≤ -α*R := by
  have hr : (R:ℝ)≤(rises 0 l:ℝ) := by
    exact_mod_cast (show R≤rises 0 l by simpa using rises_reaches 0 l hm)
  have h1 := mul_nonpos_of_nonpos_of_nonneg (show 1-α≤0 by linarith) (show 0≤(l.sum:ℝ) by positivity)
  have h2 := mul_le_mul_of_nonneg_left hr (show 0≤α by linarith)
  rw [score_formula]
  linarith

/-- Exact strict off-diagonal critical decay, with the full (R−m)/(l+1)
coefficient needed in the dyadic regular-variation argument. It holds
for all lists of levels, not only monotone or diagonal lists. -/
theorem score_critical (l : List ℕ) (R m : ℕ)
    (hR : ∀ r∈l, r≤R) (hmax : R∈l) (hmin : m∈l) :
    score ((l.length:ℝ)/(l.length+1)) l≤ -((R:ℝ)-m)/(l.length+1) := by
  have hm := hR m hmin
  have hs : (l.sum:ℝ)+((R:ℝ)-m)≤(l.length:ℝ)*R := by
    have h := sum_upper_deficit l R m hR hmin
    exact_mod_cast (show l.sum+(R-m)≤l.length*R from h)
  have hr : (R:ℝ)≤(rises 0 l:ℝ) := by
    exact_mod_cast (show R≤rises 0 l by simpa using rises_reaches 0 l hmax)
  rw [score_formula]
  have hpos : 0<(l.length:ℝ)+1 := by positivity
  apply (le_div_iff₀ hpos).2
  field_simp [hpos.ne']
  nlinarith [mul_le_mul_of_nonneg_left hr (show 0≤(l.length:ℝ) by positivity)]

theorem rises_constant (p R n : ℕ) (hp : R≤p) :
    rises p (List.replicate n R)=0 := by
  induction n generalizing p with
  | zero => simp [rises]
  | succ n ih => simp [rises,List.replicate_succ,Nat.sub_eq_zero_of_le hp,ih R le_rfl]

theorem rises_diagonal (n R : ℕ) :
    rises 0 (List.replicate (n+1) R)=R := by
  simp [rises,List.replicate_succ,rises_constant]

theorem score_diagonal (α : ℝ) (n R : ℕ) :
    score α (List.replicate (n+1) R)=((n+1:ℝ)-α*(n+2))*R := by
  rw [score_formula,rises_diagonal]
  simp [List.sum_replicate]
  ring

def level (j r : ℕ) : ℕ := if j≤r then 1 else 0

theorem level_max (j p r : ℕ) : level j (max p r)=max (level j p) (level j r) := by
  unfold level
  by_cases hp : j≤p <;> by_cases hr : j≤r <;> simp [hp,hr]

theorem level_pathFactors (j p : ℕ) (l : List ℕ) :
    (pathFactors p l).map (level j)=pathFactors (level j p) (l.map (level j)) := by
  induction l generalizing p with
  | nil => simp [pathFactors]
  | cons r l ih => simp [pathFactors,level_max,ih]

/-- Number of maximal nonempty runs at level j, with the predecessor p
provided explicitly. -/
def runs (j p : ℕ) : List ℕ → ℕ
  | [] => 0
  | r::l => (if p<j ∧ j≤r then 1 else 0)+runs j r l

theorem rises_level_runs (j p : ℕ) (l : List ℕ) :
    rises (level j p) (l.map (level j)) = runs j p l := by
  induction l generalizing p with
  | nil => rfl
  | cons r l ih =>
    simp only [List.map_cons,rises,runs,ih]
    unfold level
    by_cases hp : j≤p <;> by_cases hr : j≤r <;> simp [hp,hr]

/-- Source's exact finite level identity: each run contributes one more
touching factor than the number of selected edge-cost levels in it. -/
theorem touching_factor_count (j : ℕ) (hj : 0<j) (l : List ℕ) :
    ((pathFactors 0 l).map (level j)).sum =
      (l.map (level j)).sum+runs j 0 l := by
  rw [level_pathFactors,pathFactors_sum,rises_level_runs]
  simp [level,show ¬j≤0 by omega]

theorem score_strict_subcritical (α : ℝ) (l : List ℕ) (R : ℕ)
    (hα : (l.length:ℝ)/(l.length+1)<α)
    (hR : ∀ r∈l, r≤R) (hm : R∈l) :
    ∃ η : ℝ, 0<η ∧ score α l≤ -η*R := by
  by_cases h : α≤1
  · let η := α*((l.length:ℝ)+1)-l.length
    have hp : 0<(l.length:ℝ)+1 := by positivity
    have hh := (div_lt_iff₀ hp).1 hα
    have hα0 : 0≤α := by
      have h0 : 0≤(l.length:ℝ)/(l.length+1) := by positivity
      linarith
    refine ⟨η,by dsimp [η]; linarith,?_⟩
    have hsc := score_upper_le_one α l R hα0 h hR hm
    dsimp [η]
    nlinarith
  · exact ⟨α,by linarith,score_upper_ge_one α l R (by linarith) hm⟩

theorem score_diagonal_positive_coefficient (α : ℝ) (n R : ℕ)
    (hα : α < (n+1:ℝ)/(n+2)) :
    ∃ η:ℝ, 0<η ∧ score α (List.replicate (n+1) R)=η*R := by
  refine ⟨(n+1:ℝ)-α*(n+2),?_,score_diagonal α n R⟩
  have h := (lt_div_iff₀ (show 0<(n:ℝ)+2 by positivity)).1 hα
  linarith

/-- Poisson probability mass as real-valued expression. -/
noncomputable def poissonMass (t : ℝ) (n : ℕ) : ℝ :=
  Real.exp (-t)*t^n/(n.factorial:ℝ)

theorem poissonMass_nonneg {t : ℝ} (ht : 0≤t) (n : ℕ) :
    0≤poissonMass t n := by
  unfold poissonMass
  positivity

theorem poissonMass_tsum (t : ℝ) : ∑' n : ℕ, poissonMass t n = 1 := by
  have hsum : (∑' n : ℕ, t^n/(n.factorial:ℝ))=Real.exp t := by
    rw [Real.exp_eq_exp_ℝ,NormedSpace.exp_eq_tsum_div]
  simp only [poissonMass,mul_div_assoc,tsum_mul_left,hsum]
  rw [←Real.exp_add,neg_add_cancel,Real.exp_zero]

/-- Exact harmonic-tail Erlang mixture using its Poisson representation. -/
noncomputable def harmonicMix (c t : ℝ) : ℝ :=
  ∑' n : ℕ, poissonMass t n * (c/(n+1:ℝ))

theorem poisson_reciprocal_identity {t : ℝ} (ht : t≠0) :
    t*(∑' n : ℕ, poissonMass t n/(n+1:ℝ))=1-Real.exp (-t) := by
  have hsum := Real.summable_pow_div_factorial t
  have htotal : (∑' n : ℕ, t^n/(n.factorial:ℝ))=Real.exp t := by
    rw [Real.exp_eq_exp_ℝ,NormedSpace.exp_eq_tsum_div]
  have hh := hsum.tsum_eq_zero_add
  rw [htotal] at hh
  simp only [pow_zero,Nat.factorial_zero,Nat.cast_one,div_one] at hh
  have hshift : (∑' n : ℕ, t^(n+1)/((n+1).factorial:ℝ))=Real.exp t-1 := by linarith
  calc
    t*(∑' n : ℕ, poissonMass t n/(n+1:ℝ))
        = ∑' n : ℕ, Real.exp (-t)*(t^(n+1)/((n+1).factorial:ℝ)) := by
          rw [←tsum_mul_left]
          apply tsum_congr
          intro n
          unfold poissonMass
          rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one,pow_succ]
          have hF : (n.factorial:ℝ) ≠ 0 := by positivity
          have hn : (n+1:ℝ) ≠ 0 := by positivity
          field_simp
    _ = Real.exp (-t)*(Real.exp t-1) := by rw [tsum_mul_left,hshift]
    _ = 1-Real.exp (-t) := by
      rw [mul_sub,←Real.exp_add,neg_add_cancel,Real.exp_zero,mul_one]

theorem harmonicMix_formula (c : ℝ) {t : ℝ} (ht : t≠0) :
    harmonicMix c t=c*(1-Real.exp (-t))/t := by
  have h := poisson_reciprocal_identity ht
  unfold harmonicMix
  have hh : (∑' n : ℕ, poissonMass t n*(c/(n+1:ℝ))) =
      c*(∑' n : ℕ, poissonMass t n/(n+1:ℝ)) := by
    rw [←tsum_mul_left]
    apply tsum_congr
    intro n
    ring
  rw [hh,eq_div_iff ht]
  linear_combination c*h

theorem harmonicMix_scaled (c : ℝ) {t : ℝ} (ht : t≠0) :
    t*harmonicMix c t=c*(1-Real.exp (-t)) := by
  rw [harmonicMix_formula c ht]
  field_simp

theorem harmonicMix_scaled_bounds {c t : ℝ} (hc : 0<c) (ht : 0<t) :
    0<t*harmonicMix c t ∧ t*harmonicMix c t<c := by
  rw [harmonicMix_scaled c ht.ne']
  have h1 : Real.exp (-t)<1 := by simpa using Real.exp_lt_exp.mpr (show -t<0 by linarith)
  have h2 := Real.exp_pos (-t)
  constructor <;> nlinarith

theorem poissonMass_summable (t : ℝ) : Summable (poissonMass t) := by
  have h := (Real.summable_pow_div_factorial t).mul_left (Real.exp (-t))
  exact h.congr (fun n => by simp [poissonMass,mul_div_assoc])

theorem harmonicMix_summable {c t : ℝ} (hc : 0≤c) (ht : 0≤t) :
    Summable (fun n : ℕ => poissonMass t n*(c/(n+1:ℝ))) := by
  refine Summable.of_nonneg_of_le (fun n => mul_nonneg (poissonMass_nonneg ht n) (by positivity))
    (fun n => ?_) ((poissonMass_summable t).mul_right c)
  apply mul_le_mul_of_nonneg_left _ (poissonMass_nonneg ht n)
  have h : 0≤(n:ℝ) := by positivity
  exact div_le_self hc (by linarith)

open Filter Topology in
theorem harmonicMix_limit (c : ℝ) :
    Tendsto (fun t : ℝ => t*harmonicMix c t) atTop (𝓝 c) := by
  have h : Tendsto (fun t : ℝ => Real.exp (-t)) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot
  have hh := (h.const_sub 1).const_mul c
  simp only [sub_zero,mul_one] at hh
  apply hh.congr'
  filter_upwards [eventually_ne_atTop (0:ℝ)] with t ht
  exact (harmonicMix_scaled c ht).symm

theorem F_linear_upper (m : ℕ) {u : ℝ} (hu : 0≤u) (hu' : u≤1) :
    F m u ≤ (m:ℝ)*u := by
  induction m with
  | zero => simp [F]
  | succ m ih =>
    rw [F_succ]
    have h := F_nonneg m hu hu'
    have hh := mul_nonneg hu h
    push_cast
    nlinarith

theorem F_pos {m : ℕ} (hm : 0<m) {u : ℝ} (hu : 0<u) (hu' : u≤1) :
    0<F m u := by
  have h := F_exp_lower m hu'
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have hh : Real.exp (-(m:ℝ)*u)<1 := by
    have hp := mul_pos hm' hu
    have hlt := Real.exp_lt_exp.mpr (show -(m:ℝ)*u<0 by linarith)
    rwa [Real.exp_zero] at hlt
  linarith

theorem F_linear_strict {m : ℕ} (hm : 2≤m) {u : ℝ} (hu : 0<u) (hu' : u≤1) :
    F m u < (m:ℝ)*u := by
  obtain ⟨n,rfl⟩ : ∃ n : ℕ, m=n+1 := ⟨m-1,by omega⟩
  have hn : 0<n := by omega
  have h := F_pos hn hu hu'
  have hh := F_linear_upper n hu.le hu'
  rw [F_succ]
  push_cast
  nlinarith [mul_pos hu h]

theorem poissonMass_succ_scale (m : ℕ) {z : ℝ} (hz : z≠0) :
    (m+1:ℝ)*poissonMass z (m+1)=z*poissonMass z m := by
  unfold poissonMass
  rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one,pow_succ]
  have hF : (m.factorial:ℝ)≠0 := by positivity
  have hn : (m+1:ℝ)≠0 := by positivity
  field_simp

/-- Exact termwise linearization of EWT survival map. Its gamma density
with shape m+2 is poissonMass z (m+1), and dividing by the threshold
converts the offspring coefficient to the min-kernel gamma density. -/
theorem gamma_linearization (m : ℕ) {z u : ℝ} (hz : 0<z)
    (hu : 0≤u) (hu' : u≤1) :
    poissonMass z (m+1)*F (m+1) u ≤ poissonMass z m*(z*u) := by
  have h := mul_le_mul_of_nonneg_left (F_linear_upper (m+1) hu hu') (poissonMass_nonneg hz.le (m+1))
  push_cast at h
  have hh := poissonMass_succ_scale m hz.ne'
  nlinarith

theorem gamma_linearization_strict (m : ℕ) (hm : 1≤m) {z u : ℝ} (hz : 0<z)
    (hu : 0<u) (hu' : u≤1) :
    poissonMass z (m+1)*F (m+1) u < poissonMass z m*(z*u) := by
  have hp : 0<poissonMass z (m+1) := by unfold poissonMass; positivity
  have h := mul_lt_mul_of_pos_left (F_linear_strict (show 2≤m+1 by omega) hu hu') hp
  push_cast at h
  have hh := poissonMass_succ_scale m hz.ne'
  nlinarith

end EWTFactors
#print axioms EWTFactors.F
#print axioms EWTFactors.F_zero
#print axioms EWTFactors.F_one
#print axioms EWTFactors.F_nonneg
#print axioms EWTFactors.F_le_one
#print axioms EWTFactors.F_add
#print axioms EWTFactors.F_succ
#print axioms EWTFactors.F_monotone
#print axioms EWTFactors.F_scale
#print axioms EWTFactors.union_mono
#print axioms EWTFactors.F_scale_gap
#print axioms EWTFactors.F_exp_lower
#print axioms EWTFactors.split_thirds
#print axioms EWTFactors.uniform_F_gap
#print axioms EWTFactors.uniform_F_gap_pos
#print axioms EWTFactors.pathFactors
#print axioms EWTFactors.rises
#print axioms EWTFactors.pathFactors_length
#print axioms EWTFactors.pathFactors_sum
#print axioms EWTFactors.rises_reaches
#print axioms EWTFactors.sum_upper
#print axioms EWTFactors.sum_upper_deficit
#print axioms EWTFactors.score
#print axioms EWTFactors.score_formula
#print axioms EWTFactors.score_upper_le_one
#print axioms EWTFactors.score_upper_ge_one
#print axioms EWTFactors.score_critical
#print axioms EWTFactors.rises_constant
#print axioms EWTFactors.rises_diagonal
#print axioms EWTFactors.score_diagonal
#print axioms EWTFactors.level
#print axioms EWTFactors.level_max
#print axioms EWTFactors.level_pathFactors
#print axioms EWTFactors.runs
#print axioms EWTFactors.rises_level_runs
#print axioms EWTFactors.touching_factor_count
#print axioms EWTFactors.score_strict_subcritical
#print axioms EWTFactors.score_diagonal_positive_coefficient
#print axioms EWTFactors.poissonMass
#print axioms EWTFactors.poissonMass_nonneg
#print axioms EWTFactors.poissonMass_tsum
#print axioms EWTFactors.harmonicMix
#print axioms EWTFactors.poisson_reciprocal_identity
#print axioms EWTFactors.harmonicMix_formula
#print axioms EWTFactors.harmonicMix_scaled
#print axioms EWTFactors.harmonicMix_scaled_bounds
#print axioms EWTFactors.poissonMass_summable
#print axioms EWTFactors.harmonicMix_summable
#print axioms EWTFactors.harmonicMix_limit
#print axioms EWTFactors.F_linear_upper
#print axioms EWTFactors.F_pos
#print axioms EWTFactors.F_linear_strict
#print axioms EWTFactors.poissonMass_succ_scale
#print axioms EWTFactors.gamma_linearization
#print axioms EWTFactors.gamma_linearization_strict
