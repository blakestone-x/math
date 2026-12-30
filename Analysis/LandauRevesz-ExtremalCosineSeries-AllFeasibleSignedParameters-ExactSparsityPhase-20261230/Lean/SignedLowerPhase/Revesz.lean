import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic

open scoped BigOperators Topology
open Filter
namespace Revesz

theorem sin_mul_bound (n : ℕ) (t : ℝ) : |Real.sin (n*t)| ≤ n * |Real.sin t| := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ,add_mul,one_mul,Real.sin_add]
    calc
      _ ≤ |Real.sin (n*t)*Real.cos t|+|Real.cos (n*t)*Real.sin t| := abs_add_le _ _
      _ ≤ |Real.sin (n*t)|+|Real.sin t| := by
        rw [abs_mul,abs_mul]
        have h1 := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one t) (abs_nonneg (Real.sin (n*t)))
        have h2 := mul_le_mul_of_nonneg_right (Real.abs_cos_le_one (n*t)) (abs_nonneg (Real.sin t))
        linarith
      _ ≤ _ := by rw [add_mul,one_mul]; linarith

theorem deficit_identity (t : ℝ) : 1-Real.cos t=2*(Real.sin (t/2))^2 := by
  have h := Real.cos_two_mul (t/2)
  rw [show 2*(t/2)=t by ring] at h
  nlinarith [Real.sin_sq_add_cos_sq (t/2)]

theorem deficit_nonneg (t : ℝ) : 0≤1-Real.cos t := by rw [deficit_identity]; positivity

theorem deficit_mul_bound (n : ℕ) (t : ℝ) : 1-Real.cos (n*t)≤(n : ℝ)^2*(1-Real.cos t) := by
  rw [deficit_identity,deficit_identity,show (n*t)/2=(n : ℝ)*(t/2) by ring]
  have h := sin_mul_bound n (t/2)
  have h2 := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs,mul_pow,sq_abs] at h2
  nlinarith

noncomputable def deficit (c : ℕ→ℝ) (t : ℝ) : ℕ→ℝ :=
  fun k => c k*(1-Real.cos (k*t))

noncomputable def moment (c : ℕ→ℝ) (k : ℕ) : ℝ := c k*(k : ℝ)^2

theorem deficit_nonneg_terms (c : ℕ→ℝ) (hc : ∀ k, 0≤c k) (t : ℝ) :
    ∀ k, 0≤deficit c t k := fun k => mul_nonneg (hc k) (deficit_nonneg _)

theorem deficit_summable (c : ℕ→ℝ) (hc : ∀ k, 0≤c k) (hs : Summable c) (t : ℝ) :
    Summable (deficit c t) := by
  apply Summable.of_nonneg_of_le (deficit_nonneg_terms c hc t) _ (hs.mul_left 2)
  intro k
  have h := Real.neg_one_le_cos (k*t)
  unfold deficit
  nlinarith [mul_le_mul_of_nonneg_left (show 1-Real.cos (k*t)≤2 by linarith) (hc k)]

theorem sine_ratio_limit (k : ℕ) :
    Tendsto (fun t : ℝ => Real.sin (k*t)/t) (nhdsWithin 0 ({0}ᶜ)) (nhds (k : ℝ)) := by
  have h := (Real.hasDerivAt_sin ((k : ℝ)*0)).comp 0
    ((hasDerivAt_id 0).const_mul (k : ℝ))
  have h' : HasDerivAt (fun t : ℝ => Real.sin (k*t)) (k : ℝ) 0 := by
    simpa [Function.comp_def] using h
  convert h'.tendsto_slope using 1
  funext t
  simp [slope_def_field,Real.sin_zero,mul_zero]

theorem finite_moment_bound (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k)
    (hs : Summable c) (h : ∀ t, (∑' k, deficit c t k) ≤ s*(1-Real.cos t))
    (T : Finset ℕ) : ∑ k∈T, moment c k≤s := by
  have hlim (k : ℕ) : Tendsto (fun t : ℝ => c k*(Real.sin (k*t)/t)^2)
      (nhdsWithin 0 ({0}ᶜ)) (nhds (moment c k)) := by
    exact tendsto_const_nhds.mul ((sine_ratio_limit k).pow 2)
  have hr : Tendsto (fun t : ℝ => s*(Real.sin t/t)^2)
      (nhdsWithin 0 ({0}ᶜ)) (nhds s) := by
    simpa using tendsto_const_nhds.mul ((sine_ratio_limit 1).pow 2)
  have ht : Tendsto (fun t : ℝ => ∑ k∈T,c k*(Real.sin (k*t)/t)^2)
      (nhdsWithin 0 ({0}ᶜ)) (nhds (∑ k∈T,moment c k)) := by
    exact tendsto_finset_sum _ fun i _ => hlim i
  apply le_of_tendsto_of_tendsto ht hr
  filter_upwards [self_mem_nhdsWithin] with t ht0
  have htne : t≠0 := ht0
  have hfin := (deficit_summable c hc hs (2*t)).sum_le_tsum T (fun k _ => deficit_nonneg_terms c hc (2*t) k)
  have hbound := h (2*t)
  have hf : (∑ k∈T,c k*(Real.sin (k*t))^2)≤s*(Real.sin t)^2 := by
    have hd (k : ℕ) : deficit c (2*t) k=2*(c k*Real.sin (k*t)^2) := by
      unfold deficit
      rw [deficit_identity,show (k*(2*t))/2=(k : ℝ)*t by ring]
      ring
    simp_rw [hd,←Finset.mul_sum] at hfin
    simp_rw [hd] at hbound
    rw [deficit_identity,show 2*t/2=t by ring] at hbound
    linarith
  have hdpos : 0<t^2 := sq_pos_of_ne_zero htne
  have hdiv := div_le_div_of_nonneg_right hf (le_of_lt hdpos)
  rw [Finset.sum_div] at hdiv
  simp_rw [div_pow, ←mul_div_assoc] 
  exact hdiv

theorem moment_iff (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k)
    (hs : Summable c) :
    (∀ t, (∑' k, deficit c t k) ≤ s*(1-Real.cos t)) ↔
    Summable (moment c) ∧ (∑' k, moment c k)≤s := by
  constructor
  · intro h
    have hfin := finite_moment_bound c s hc hs h
    have hm : Summable (moment c) := summable_of_sum_le (fun k => mul_nonneg (hc k) (sq_nonneg _)) hfin
    refine ⟨hm,?_⟩
    exact le_of_tendsto hm.hasSum (Eventually.of_forall hfin)
  · rintro ⟨hm,hm'⟩ t
    calc
      _ ≤ ∑' k, (1-Real.cos t)*moment c k := by
        apply Summable.tsum_le_tsum _ (deficit_summable c hc hs t) (hm.mul_left _)
        intro k
        unfold deficit moment
        have h := mul_le_mul_of_nonneg_left (deficit_mul_bound k t) (hc k)
        linarith
      _ = (1-Real.cos t)*(∑' k,moment c k) := hm.tsum_mul_left _
      _ ≤ _ := by
        rw [mul_comm s]
        exact mul_le_mul_of_nonneg_left hm' (deficit_nonneg t)

noncomputable def tailSeries (c : ℕ→ℝ) (t : ℝ) : ℝ := ∑' k, c k*Real.cos (k*t)
noncomputable def g (a : ℝ) (c : ℕ→ℝ) (t : ℝ) : ℝ := 1+a*Real.cos t+tailSeries c t
noncomputable def mass (c : ℕ→ℝ) : ℝ := ∑' k,c k

def admissible (a : ℝ) (c : ℕ→ℝ) : Prop :=
  ∀ t,0≤g a c t

theorem cos_summable (c : ℕ→ℝ) (hc : ∀ k,0≤c k) (hs : Summable c) (t : ℝ) :
    Summable (fun k => c k*Real.cos (k*t)) := by
  apply Summable.of_norm_bounded hs
  intro k
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (hc k)]
  simpa using mul_le_mul_of_nonneg_left (Real.abs_cos_le_one (k*t)) (hc k)

theorem deficit_tsum (c : ℕ→ℝ) (hc : ∀ k,0≤c k) (hs : Summable c) (t : ℝ) :
    (∑' k,deficit c t k)=mass c-tailSeries c t := by
  unfold mass tailSeries
  rw [←hs.tsum_sub (cos_summable c hc hs t)]
  apply tsum_congr
  intro k
  unfold deficit
  ring

theorem tailSeries_zero (c : ℕ→ℝ) : tailSeries c 0=mass c := by simp [tailSeries,mass]

theorem tailSeries_le_mass (c : ℕ→ℝ) (hc : ∀ k,0≤c k) (hs : Summable c) (t : ℝ) :
    tailSeries c t≤mass c := by
  have h : 0 ≤ ∑' k, deficit c t k := tsum_nonneg (deficit_nonneg_terms c hc t)
  rw [deficit_tsum c hc hs t] at h
  linarith

theorem neg_mass_lower (c : ℕ→ℝ) (s : ℝ) (h : admissible (-s) c) : s-1≤mass c := by
  have hh := h 0
  unfold g at hh
  rw [Real.cos_zero,tailSeries_zero] at hh
  linarith

theorem pos_mass_lower (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k) (hs : Summable c)
    (h : admissible s c) : s-1≤mass c := by
  have hh := h Real.pi
  unfold g at hh
  rw [Real.cos_pi] at hh
  linarith [tailSeries_le_mass c hc hs Real.pi]

theorem neg_mass_exact_iff (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k) (hs : Summable c)
    (hm : mass c=s-1) :
    admissible (-s) c ↔ Summable (moment c) ∧ (∑' k,moment c k)≤s := by
  rw [←moment_iff c s hc hs]
  unfold admissible
  constructor <;> intro h t
  · have hh := h t
    unfold g at hh
    rw [deficit_tsum c hc hs t,hm]
    linarith
  · have hh := h t
    rw [deficit_tsum c hc hs t,hm] at hh
    unfold g
    linarith

theorem parity_forced (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k) (hs : Summable c)
    (hm : mass c=s-1) (h : admissible s c) :
    ∀ k, Odd k → c k=0 := by
  have hh := h Real.pi
  unfold g at hh
  rw [Real.cos_pi] at hh
  have hz : (∑' k,deficit c Real.pi k)=0 := by
    have hnon : 0 ≤ ∑' k, deficit c Real.pi k := tsum_nonneg (deficit_nonneg_terms c hc Real.pi)
    rw [deficit_tsum c hc hs _,hm] at hnon ⊢
    linarith
  intro k hk
  have hk' := (deficit_summable c hc hs Real.pi).sum_le_tsum {k} (fun j _ => deficit_nonneg_terms c hc Real.pi j)
  rw [Finset.sum_singleton,hz] at hk'
  unfold deficit at hk'
  rw [Real.cos_nat_mul_pi,hk.neg_one_pow] at hk'
  linarith [hc k]

theorem tailSeries_pi_period (c : ℕ→ℝ) (hp : ∀ k, Odd k → c k=0) (t : ℝ) :
    tailSeries c (Real.pi+t)=tailSeries c t := by
  unfold tailSeries
  apply tsum_congr
  intro k
  rcases Nat.even_or_odd k with he|ho
  · rw [mul_add,Real.cos_add,Real.cos_nat_mul_pi,Real.sin_nat_mul_pi,he.neg_one_pow]
    ring
  · rw [hp k ho]
    simp

theorem shift_signed (c : ℕ→ℝ) (s : ℝ) (hp : ∀ k, Odd k → c k=0) (t : ℝ) :
    g s c (Real.pi+t)=g (-s) c t := by
  unfold g
  rw [tailSeries_pi_period c hp,Real.cos_add,Real.cos_pi,Real.sin_pi]
  ring

theorem pos_mass_exact_iff (c : ℕ→ℝ) (s : ℝ) (hc : ∀ k,0≤c k) (hs : Summable c)
    (hm : mass c=s-1) :
    admissible s c ↔ (∀ k, Odd k → c k=0) ∧ Summable (moment c) ∧ (∑' k,moment c k)≤s := by
  constructor
  · intro h
    have hp := parity_forced c s hc hs hm h
    refine ⟨hp,(neg_mass_exact_iff c s hc hs hm).1 ?_⟩
    intro t
    rw [←shift_signed c s hp]
    exact h _
  · rintro ⟨hp,h⟩ t
    have hn := (neg_mass_exact_iff c s hc hs hm).2 h (t-Real.pi)
    rw [←shift_signed c s hp,show Real.pi+(t-Real.pi)=t by ring] at hn
    exact hn

noncomputable def quadraticTail (s : ℝ) (k : ℕ) : ℝ := if k=2 then s-1 else 0

theorem quadratic_summable (s : ℝ) : Summable (quadraticTail s) := by
  unfold quadraticTail
  exact (hasSum_ite_eq 2 (s-1)).summable

theorem quadratic_mass (s : ℝ) : mass (quadraticTail s)=s-1 := by
  unfold mass quadraticTail
  exact (hasSum_ite_eq (2:ℕ) (s-1)).tsum_eq

theorem quadratic_moment (s : ℝ) :
    Summable (moment (quadraticTail s)) ∧ (∑' k,moment (quadraticTail s) k)=4*(s-1) := by
  have h : moment (quadraticTail s)=fun k => if k=2 then 4*(s-1) else 0 := by
    funext k
    unfold moment quadraticTail
    split
    · rename_i hk
      subst k
      norm_num
      ring
    · simp
  rw [h]
  exact ⟨(hasSum_ite_eq (2:ℕ) (4*(s-1))).summable,(hasSum_ite_eq (2:ℕ) (4*(s-1))).tsum_eq⟩

theorem quadratic_attains (s : ℝ) (hs : 1≤s) (hs' : s≤4/3) :
    admissible s (quadraticTail s) ∧ admissible (-s) (quadraticTail s) := by
  have hc : ∀ k, 0≤quadraticTail s k := fun k => by unfold quadraticTail; split <;> linarith
  have hm := quadratic_moment s
  have hh : (∑' k,moment (quadraticTail s) k)≤s := by rw [hm.2]; linarith
  refine ⟨(pos_mass_exact_iff _ _ hc (quadratic_summable s) (quadratic_mass s)).2 ⟨?_,hm.1,hh⟩,
    (neg_mass_exact_iff _ _ hc (quadratic_summable s) (quadratic_mass s)).2 ⟨hm.1,hh⟩⟩
  intro k hk
  have hne : k≠2 := by
    intro h; subst k; norm_num at hk
  simp [quadraticTail,hne]

def tailOK (c : ℕ→ℝ) : Prop :=
  Summable c ∧ (∀ k,0≤c k) ∧ c 0=0 ∧ c 1=0

def minimizes (a : ℝ) (c : ℕ→ℝ) : Prop :=
  tailOK c ∧ admissible a c ∧ ∀ d, tailOK d → admissible a d → mass c≤mass d

theorem quadraticOK (s : ℝ) (hs : 1≤s) : tailOK (quadraticTail s) := by
  refine ⟨quadratic_summable s,fun k=>?_,?_,?_⟩
  · unfold quadraticTail; split <;> linarith
  · simp [quadraticTail]
  · simp [quadraticTail]

theorem positive_all_minimizers (c : ℕ→ℝ) (s : ℝ) (hs : 1≤s) (hs' : s≤4/3) :
    minimizes s c ↔ tailOK c ∧ mass c=s-1 ∧
      (∀ k, Odd k → c k=0) ∧ Summable (moment c) ∧ (∑' k,moment c k)≤s := by
  constructor
  · rintro ⟨hOK,ha,hmin⟩
    have hl := pos_mass_lower c s hOK.2.1 hOK.1 ha
    have hu := hmin (quadraticTail s) (quadraticOK s hs) (quadratic_attains s hs hs').1
    rw [quadratic_mass] at hu
    have he : mass c=s-1 := le_antisymm hu hl
    exact ⟨hOK,he,(pos_mass_exact_iff c s hOK.2.1 hOK.1 he).1 ha⟩
  · rintro ⟨hOK,he,h⟩
    refine ⟨hOK,(pos_mass_exact_iff c s hOK.2.1 hOK.1 he).2 h,?_⟩
    intro d hd hg
    rw [he]
    exact pos_mass_lower d s hd.2.1 hd.1 hg

theorem negative_all_minimizers (c : ℕ→ℝ) (s : ℝ) (hs : 1≤s) (hs' : s≤4/3) :
    minimizes (-s) c ↔ tailOK c ∧ mass c=s-1 ∧
      Summable (moment c) ∧ (∑' k,moment c k)≤s := by
  constructor
  · rintro ⟨hOK,ha,hmin⟩
    have hl := neg_mass_lower c s ha
    have hu := hmin (quadraticTail s) (quadraticOK s hs) (quadratic_attains s hs hs').2
    rw [quadratic_mass] at hu
    have he : mass c=s-1 := le_antisymm hu hl
    exact ⟨hOK,he,(neg_mass_exact_iff c s hOK.2.1 hOK.1 he).1 ha⟩
  · rintro ⟨hOK,he,h⟩
    refine ⟨hOK,(neg_mass_exact_iff c s hOK.2.1 hOK.1 he).2 h,?_⟩
    intro d _ hg
    rw [he]
    exact neg_mass_lower d s hg

theorem small_unique (c : ℕ→ℝ) (a : ℝ) (ha : |a|≤1) :
    minimizes a c ↔ c=0 := by
  have hzero : tailOK (0 : ℕ→ℝ) := by
    refine ⟨?_,by simp,by simp,by simp⟩
    exact summable_zero
  have hzeroa : admissible a (0 : ℕ→ℝ) := by
    intro t
    have h : |a*Real.cos t|≤1 := by
      rw [abs_mul]
      have hh := mul_le_mul ha (Real.abs_cos_le_one t) (abs_nonneg _) (by norm_num : (0:ℝ)≤1)
      simpa using hh
    have h' := neg_abs_le (a*Real.cos t)
    simp [g,tailSeries]
    linarith
  constructor
  · rintro ⟨hOK,_,hm⟩
    have hb := hm 0 hzero hzeroa
    have hz : mass (0 : ℕ→ℝ)=0 := by simp [mass]
    rw [hz] at hb
    funext k
    have h := hOK.1.sum_le_tsum {k} (fun j _ => hOK.2.1 j)
    rw [Finset.sum_singleton] at h
    unfold mass at hb
    exact le_antisymm (h.trans hb) (hOK.2.1 k)
  · rintro rfl
    refine ⟨hzero,hzeroa,?_⟩
    intro d hd _
    simp [mass]
    exact tsum_nonneg hd.2.1

theorem endpoint_unique (c : ℕ→ℝ) (hOK : tailOK c) (hm : mass c=4/3-1)
    (hs : Summable (moment c)) (hbound : (∑' k,moment c k)≤4/3) :
    c=quadraticTail (4/3) := by
  have hdiff : Summable (fun k=>moment c k-4*c k) := hs.sub (hOK.1.mul_left 4)
  have hnon (k : ℕ) : 0≤moment c k-4*c k := by
    rcases k with _|k
    · simp [moment,hOK.2.2.1]
    rcases k with _|k
    · simp [moment,hOK.2.2.2]
    have hk : (2:ℝ)≤(↑(k+1+1) : ℝ) := by exact_mod_cast (by omega : 2≤k+1+1)
    unfold moment
    have hsq : 4≤(↑(k+1+1) : ℝ)^2 := by nlinarith
    exact sub_nonneg.mpr (by nlinarith [mul_le_mul_of_nonneg_left hsq (hOK.2.1 (k+1+1))])
  have hsum : (∑' k, (moment c k - 4*c k))≤0 := by
    rw [hs.tsum_sub (hOK.1.mul_left 4),hOK.1.tsum_mul_left]
    unfold mass at hm
    linarith
  have hz (k : ℕ) (hk : k≠2) : c k=0 := by
    rcases k with _|k
    · exact hOK.2.2.1
    rcases k with _|k
    · exact hOK.2.2.2
    have hh : (2:ℝ)<(↑(k+1+1) : ℝ) := by exact_mod_cast (by omega : 2<k+1+1)
    have hsq : 0 < (↑(k+1+1) : ℝ)^2-4 := by nlinarith
    have h := hdiff.sum_le_tsum {k+1+1} (fun j _ => hnon j)
    rw [Finset.sum_singleton] at h
    have h1 := h.trans hsum
    unfold moment at h1
    by_contra hn
    have hp := mul_pos (lt_of_le_of_ne (hOK.2.1 (k+1+1)) (Ne.symm hn)) hsq
    nlinarith
  have h2 : mass c=c 2 := tsum_eq_single 2 hz
  funext k
  by_cases hk : k=2
  · subst k
    simp [quadraticTail,←h2,hm]
  · simp [quadraticTail,hk,hz k hk]

theorem positive_endpoint_unique (c : ℕ→ℝ) :
    minimizes (4/3) c ↔ c=quadraticTail (4/3) := by
  constructor
  · intro h
    obtain ⟨hOK,hm,_,hs,hbound⟩ := (positive_all_minimizers c (4/3) (by norm_num) (by norm_num)).1 h
    exact endpoint_unique c hOK hm hs hbound
  · rintro rfl
    refine ⟨quadraticOK _ (by norm_num),(quadratic_attains _ (by norm_num) (by norm_num)).1,?_⟩
    intro d hd hg
    rw [quadratic_mass]
    exact pos_mass_lower d _ hd.2.1 hd.1 hg

theorem negative_endpoint_unique (c : ℕ→ℝ) :
    minimizes (-(4/3)) c ↔ c=quadraticTail (4/3) := by
  constructor
  · intro h
    obtain ⟨hOK,hm,hs,hbound⟩ := (negative_all_minimizers c (4/3) (by norm_num) (by norm_num)).1 h
    exact endpoint_unique c hOK hm hs hbound
  · rintro rfl
    refine ⟨quadraticOK _ (by norm_num),(quadratic_attains _ (by norm_num) (by norm_num)).2,?_⟩
    intro d _ hg
    rw [quadratic_mass]
    exact neg_mass_lower d _ hg

theorem mass_moment_lower (c : ℕ→ℝ) (hOK : tailOK c) (hs : Summable (moment c)) :
    4*mass c ≤ ∑' k,moment c k := by
  rw [mass,←hOK.1.tsum_mul_left]
  apply Summable.tsum_le_tsum _ (hOK.1.mul_left 4) hs
  intro k
  rcases k with _|k
  · simp [moment,hOK.2.2.1]
  rcases k with _|k
  · simp [moment,hOK.2.2.2]
  have hk : (2:ℝ)≤(↑(k+1+1) : ℝ) := by exact_mod_cast (by omega : 2≤k+1+1)
  have hsq : 4≤(↑(k+1+1) : ℝ)^2 := by nlinarith
  unfold moment
  nlinarith [mul_le_mul_of_nonneg_left hsq (hOK.2.1 (k+1+1))]

theorem positive_strict_gap (c : ℕ→ℝ) (s : ℝ) (hOK : tailOK c) (hs : 4/3<s)
    (ha : admissible s c) : s-1<mass c := by
  have hl := pos_mass_lower c s hOK.2.1 hOK.1 ha
  by_contra! h
  have he := le_antisymm h hl
  obtain ⟨_,hm,hb⟩ := (pos_mass_exact_iff c s hOK.2.1 hOK.1 he).1 ha
  have h' := mass_moment_lower c hOK hm
  rw [he] at h'
  linarith

theorem negative_strict_gap (c : ℕ→ℝ) (s : ℝ) (hOK : tailOK c) (hs : 4/3<s)
    (ha : admissible (-s) c) : s-1<mass c := by
  have hl := neg_mass_lower c s ha
  by_contra! h
  have he := le_antisymm h hl
  obtain ⟨hm,hb⟩ := (neg_mass_exact_iff c s hOK.2.1 hOK.1 he).1 ha
  have h' := mass_moment_lower c hOK hm
  rw [he] at h'
  linarith

end Revesz

#print axioms Revesz.sin_mul_bound
#print axioms Revesz.deficit_identity
#print axioms Revesz.deficit_nonneg
#print axioms Revesz.deficit_mul_bound
#print axioms Revesz.deficit_nonneg_terms
#print axioms Revesz.deficit_summable
#print axioms Revesz.sine_ratio_limit
#print axioms Revesz.finite_moment_bound
#print axioms Revesz.moment_iff
#print axioms Revesz.cos_summable
#print axioms Revesz.deficit_tsum
#print axioms Revesz.tailSeries_zero
#print axioms Revesz.tailSeries_le_mass
#print axioms Revesz.neg_mass_lower
#print axioms Revesz.pos_mass_lower
#print axioms Revesz.neg_mass_exact_iff
#print axioms Revesz.parity_forced
#print axioms Revesz.tailSeries_pi_period
#print axioms Revesz.shift_signed
#print axioms Revesz.pos_mass_exact_iff
#print axioms Revesz.quadratic_summable
#print axioms Revesz.quadratic_mass
#print axioms Revesz.quadratic_moment
#print axioms Revesz.quadratic_attains
#print axioms Revesz.quadraticOK
#print axioms Revesz.positive_all_minimizers
#print axioms Revesz.negative_all_minimizers
#print axioms Revesz.small_unique
#print axioms Revesz.endpoint_unique
#print axioms Revesz.positive_endpoint_unique
#print axioms Revesz.negative_endpoint_unique
#print axioms Revesz.mass_moment_lower
#print axioms Revesz.positive_strict_gap
#print axioms Revesz.negative_strict_gap
