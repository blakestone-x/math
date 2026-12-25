import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace MaillardPaquette
noncomputable section
open MeasureTheory intervalIntegral Set Filter
open scoped BigOperators

/-- Normalized single-gap potential and mass, threshold equal to one. -/
def pot (x : ℝ) : ℝ := if 1≤x then 2*x-1 else 0
def mass (x : ℝ) : ℝ := if 1≤x then x else 0

def drop (a b : ℝ) : ℝ := pot (a+b)-pot a-pot b

theorem pot_nonneg (x : ℝ) : 0≤pot x := by unfold pot; split <;> linarith
theorem mass_nonneg (x : ℝ) : 0≤mass x := by unfold mass; split <;> linarith

theorem pot_le_mass (x : ℝ) : pot x≤2*mass x := by unfold pot mass; split <;> simp_all <;> linarith

theorem mass_le_length {x : ℝ} (hx : 0≤x) : mass x≤x := by unfold mass; split <;> linarith

theorem drop_short {a b : ℝ} (ha : 0≤a) (hb : 0≤b) (h : a+b<1) :
    drop a b=0 := by
  unfold drop pot
  have h1 : ¬1≤a := by linarith
  have h2 : ¬1≤b := by linarith
  simp [not_le.mpr h,h1,h2]

theorem drop_long {a b : ℝ} (ha : 0≤a) (hb : 0≤b) (h : 1≤a+b) :
    0≤drop a b ∧ drop a b≤3 := by
  unfold drop pot
  rw [if_pos h]
  by_cases h1 : 1≤a <;> by_cases h2 : 1≤b <;>
    simp [h1,h2] <;> constructor <;> linarith

theorem drop_bounds {a b : ℝ} (ha : 0≤a) (hb : 0≤b) : 0≤drop a b ∧ drop a b≤3 := by
  by_cases h : 1≤a+b
  · exact drop_long ha hb h
  · rw [drop_short ha hb (lt_of_not_ge h)]; norm_num

theorem mass_drop_bounds {a b : ℝ} (ha : 0≤a) (hb : 0≤b) :
    0≤mass (a+b)-mass a-mass b ∧ mass (a+b)-mass a-mass b≤2 := by
  unfold mass
  by_cases h : 1≤a+b
  · by_cases h1 : 1≤a <;> by_cases h2 : 1≤b <;>
      simp [h,h1,h2] <;> constructor <;> linarith
  · have h1 : ¬1≤a := by linarith
    have h2 : ¬1≤b := by linarith
    simp [h,h1,h2]

theorem pot_ae_zero_on_low :
    pot =ᶠ[ae (volume.restrict (uIoc (0:ℝ) 1))] (fun _ => (0:ℝ)) := by
  change ∀ᵐ (x : ℝ) ∂volume.restrict (uIoc 0 1), pot x=0
  rw [ae_restrict_iff' measurableSet_uIoc]
  have hneq : ∀ᵐ x : ℝ ∂volume, x≠1 := by
    rw [ae_iff]; simp
  filter_upwards [hneq] with x hx hxmem
  rw [uIoc_of_le (by norm_num : (0:ℝ)≤1)] at hxmem
  have hlt : x<1 := lt_of_le_of_ne hxmem.2 hx
  simp [pot,not_le.mpr hlt]

theorem pot_low_integrable : IntervalIntegrable pot volume 0 1 :=
  (continuous_const.intervalIntegrable 0 1 : IntervalIntegrable (fun _ : ℝ => (0:ℝ)) volume 0 1).congr pot_ae_zero_on_low.symm

theorem pot_high_integrable {x : ℝ} (hx : 1≤x) : IntervalIntegrable pot volume 1 x := by
  have hc : Continuous (fun y : ℝ => 2*y-1) := by fun_prop
  apply (hc.intervalIntegrable 1 x).congr
  filter_upwards [ae_restrict_mem (μ:=volume) measurableSet_uIoc] with y hy
  rw [uIoc_of_le hx] at hy
  simp [pot,hy.1.le]

theorem pot_integrable {x : ℝ} (hx : 1≤x) : IntervalIntegrable pot volume 0 x :=
  pot_low_integrable.trans (pot_high_integrable hx)

theorem pot_high_integral {x : ℝ} (hx : 1≤x) :
    (∫ y in (1:ℝ)..x, pot y) = x^2-x := by
  have hEq : EqOn pot (fun y : ℝ => 2*y-1) (uIcc 1 x) := by
    intro y hy
    rw [uIcc_of_le hx] at hy
    simp [pot,hy.1]
  rw [intervalIntegral.integral_congr hEq]
  have hc : Continuous (fun y : ℝ => 2*y-1) := by fun_prop
  have hD : ∀ y ∈ uIcc 1 x, HasDerivAt (fun y : ℝ => y^2-y) (2*y-1) y := by
    intro y _
    convert ((hasDerivAt_id y).pow 2).sub (hasDerivAt_id y) using 1 <;> simp [id] <;> ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hD (hc.intervalIntegrable 1 x)]
  ring

theorem pot_integral {x : ℝ} (hx : 1≤x) :
    (∫ y in (0:ℝ)..x, pot y)=x^2-x := by
  rw [← intervalIntegral.integral_add_adjacent_intervals pot_low_integrable (pot_high_integrable hx)]
  rw [intervalIntegral.integral_congr_ae_restrict pot_ae_zero_on_low,intervalIntegral.integral_zero,pot_high_integral hx,zero_add]

theorem scaled_integrable {x : ℝ} (hx : 1≤x) :
    IntervalIntegrable (fun u => pot (x*u)) volume 0 1 := by
  have h0 : x≠0 := by linarith
  simpa [h0] using (pot_integrable hx).comp_mul_left x

theorem reflected_integrable {x : ℝ} (hx : 1≤x) :
    IntervalIntegrable (fun u => pot (x*(1-u))) volume 0 1 := by
  have hh := ((scaled_integrable hx).comp_sub_left 1).symm
  norm_num at hh
  exact hh

/-- Exact single-child expected potential for uniform splitting. -/
theorem child_integral {x : ℝ} (hx : 1≤x) :
    (∫ u in (0:ℝ)..1, pot (x*u)) = x-1 := by
  have h0 : x≠0 := by linarith
  rw [intervalIntegral.integral_comp_mul_left pot h0, mul_zero,mul_one,pot_integral hx]
  simp only [smul_eq_mul]
  field_simp
  ring

theorem reflected_integral {x : ℝ} (hx : 1≤x) :
    (∫ u in (0:ℝ)..1, pot (x*(1-u))) = x-1 := by
  have hh := intervalIntegral.integral_comp_sub_left (a:=0) (b:=1) (fun u => pot (x*u)) 1
  norm_num at hh
  rw [hh,child_integral hx]

/-- Both children together have exact expected potential 2x−2. -/
theorem split_integral {x : ℝ} (hx : 1≤x) :
    (∫ u in (0:ℝ)..1, pot (x*u)+pot (x*(1-u))) = 2*x-2 := by
  rw [intervalIntegral.integral_add (scaled_integrable hx) (reflected_integrable hx),
    child_integral hx,reflected_integral hx]
  ring

def splitDrop (x u : ℝ) : ℝ := pot x-pot (x*u)-pot (x*(1-u))

theorem splitDrop_integrable {x : ℝ} (hx : 1≤x) :
    IntervalIntegrable (splitDrop x) volume 0 1 := by
  exact ((continuous_const.intervalIntegrable 0 1 : IntervalIntegrable (fun _ => pot x) volume 0 1).sub
    (scaled_integrable hx)).sub (reflected_integrable hx)

theorem splitDrop_mean {x : ℝ} (hx : 1≤x) :
    (∫ u in (0:ℝ)..1, splitDrop x u)=1 := by
  unfold splitDrop
  rw [intervalIntegral.integral_sub
    ((continuous_const.intervalIntegrable 0 1 : IntervalIntegrable (fun _ => pot x) volume 0 1).sub (scaled_integrable hx))
    (reflected_integrable hx),
    intervalIntegral.integral_sub (continuous_const.intervalIntegrable 0 1) (scaled_integrable hx),
    intervalIntegral.integral_const,child_integral hx,reflected_integral hx]
  simp [pot,hx,smul_eq_mul]
  ring

theorem splitDrop_bounds {x u : ℝ} (hx : 1≤x) (hu : u∈Icc (0:ℝ) 1) :
    0≤splitDrop x u ∧ splitDrop x u≤3 := by
  have hu0 : 0≤x*u := mul_nonneg (by linarith) hu.1
  have hu1 : 0≤x*(1-u) := mul_nonneg (by linarith) (sub_nonneg.mpr hu.2)
  have hh := drop_bounds hu0 hu1
  unfold drop at hh
  rw [show x*u+x*(1-u)=x by ring] at hh
  exact hh


theorem pot_measurable : Measurable pot := by
  unfold pot
  apply Measurable.ite (measurableSet_le measurable_const measurable_id)
  · fun_prop
  · exact measurable_const

theorem splitDrop_measurable (x : ℝ) : Measurable (splitDrop x) := by
  unfold splitDrop
  exact (measurable_const.sub (pot_measurable.comp (by fun_prop))).sub
    (pot_measurable.comp (by fun_prop))

def bigDrop (x : ℝ) : ℝ→ℝ :=
  {u : ℝ | 1/2≤splitDrop x u}.indicator (fun _ => 1)

theorem bigDrop_integrable (x : ℝ) : IntervalIntegrable (bigDrop x) volume 0 1 := by
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num : (0:ℝ)≤1)]
  unfold bigDrop
  have h := (continuous_const.intervalIntegrable 0 1 :
    IntervalIntegrable (fun _ : ℝ => (1:ℝ)) volume 0 1)
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num : (0:ℝ)≤1)] at h
  exact h.indicator (measurableSet_le measurable_const (splitDrop_measurable x))

/-- Exact continuous uniform-split probability bound for drop ≥1/2. -/
theorem bigDrop_probability {x : ℝ} (hx : 1≤x) :
    (1/6:ℝ)≤∫ u in (0:ℝ)..1, bigDrop x u := by
  have hI : IntervalIntegrable (fun u => (1/2:ℝ)+3*bigDrop x u) volume 0 1 :=
    (continuous_const.intervalIntegrable 0 1).add ((bigDrop_integrable x).const_mul 3)
  have hp : ∀ u∈Icc (0:ℝ) 1, splitDrop x u≤1/2+3*bigDrop x u := by
    intro u hu
    have hb := (splitDrop_bounds hx hu).2
    by_cases h : 1/2≤splitDrop x u
    · have hm : u∈{u : ℝ | 1/2≤splitDrop x u} := h
      unfold bigDrop
      rw [Set.indicator_of_mem hm]
      linarith
    · have hm : u∉{u : ℝ | 1/2≤splitDrop x u} := h
      unfold bigDrop
      rw [Set.indicator_of_not_mem hm]
      linarith
  have h := intervalIntegral.integral_mono_on (by norm_num : (0:ℝ)≤1) (splitDrop_integrable hx) hI hp
  rw [splitDrop_mean hx,intervalIntegral.integral_add (continuous_const.intervalIntegrable 0 1)
    ((bigDrop_integrable x).const_mul 3),intervalIntegral.integral_const,intervalIntegral.integral_const_mul] at h
  norm_num [smul_eq_mul] at h
  linarith

def W (xs : List ℝ) : ℝ := (xs.map pot).sum
def S (xs : List ℝ) : ℝ := (xs.map mass).sum
def K (xs : List ℝ) : ℕ := ⌈2*W xs⌉₊

theorem W_nonneg (xs : List ℝ) : 0≤W xs := by
  apply List.sum_nonneg
  intro a ha
  obtain ⟨b,_,rfl⟩ := List.mem_map.mp ha
  exact pot_nonneg b

theorem S_nonneg (xs : List ℝ) : 0≤S xs := by
  apply List.sum_nonneg
  intro a ha
  obtain ⟨b,_,rfl⟩ := List.mem_map.mp ha
  exact mass_nonneg b

theorem W_le_S (xs : List ℝ) : W xs≤2*S xs := by
  induction xs with
  | nil => simp [W,S]
  | cons x xs ih =>
    unfold W S at *
    simp only [List.map_cons,List.sum_cons]
    linarith [pot_le_mass x]

theorem S_le_total (xs : List ℝ) (hx : ∀ a∈xs, 0≤a) : S xs≤xs.sum := by
  induction xs with
  | nil => simp [S]
  | cons a xs ih =>
    have h1 := mass_le_length (hx a (by simp))
    have h2 := ih (fun b hb => hx b (by simp [hb]))
    simp only [S,List.map_cons,List.sum_cons] at *
    linarith

theorem no_long_W0 (xs : List ℝ) (hx : ∀ a∈xs, a<1) : W xs=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have h1 := hx a (by simp)
    have h2 := ih (fun b hb => hx b (by simp [hb]))
    simp [W,pot,not_le.mpr h1] at *
    exact h2

theorem long_S_ge_one (xs : List ℝ) {a : ℝ} (ha : a∈xs) (ha1 : 1≤a) : 1≤S xs := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    simp only [S,List.map_cons,List.sum_cons]
    rcases ha with rfl|ha
    · rw [mass,if_pos ha1]
      have h := S_nonneg xs
      unfold S at h
      linarith
    · have h := ih ha
      unfold S at h
      linarith [mass_nonneg x]

theorem positive_K_long (xs : List ℝ) (hK : 0<K xs) : ∃ a∈xs, 1≤a := by
  by_contra hh
  have hshort : ∀ a∈xs, a<1 := by
    intro a ha; by_contra h
    exact hh ⟨a,ha,le_of_not_gt h⟩
  have h := no_long_W0 xs hshort
  simp [K,h] at hK

theorem normalized_coupon_bound (xs : List ℝ) (hK : 0<K xs) :
    (K xs:ℝ)/8≤S xs := by
  have hW := W_nonneg xs
  have hS := W_le_S xs
  by_cases h : 2≤K xs
  · have hK2 : (2:ℝ)≤K xs := by exact_mod_cast h
    have hc := Nat.ceil_lt_add_one (show 0≤2*W xs by linarith)
    change (K xs:ℝ)<2*W xs+1 at hc
    linarith
  · have hK1 : K xs=1 := by omega
    obtain ⟨a,ha,ha1⟩ := positive_K_long xs hK
    rw [hK1,Nat.cast_one]
    linarith [long_S_ge_one xs ha ha1]

theorem coupon_cap (xs : List ℝ) {r : ℝ} (hr : 0<r)
    (hx : ∀ a∈xs, 0≤a) (ht : xs.sum≤1/r) :
    K xs≤⌈4/r⌉₊ := by
  unfold K
  apply Nat.ceil_le_ceil
  have h1 := W_le_S xs
  have h2 := S_le_total xs hx
  rw [show 4/r=4*(1/r) by ring]
  linarith

/-- Replacing one normalized gap a+b with its children preserves total mass
and decreases both threshold potential and long mass, with long mass drop
at most two. -/
theorem partition_split (xs ys : List ℝ) {a b : ℝ} (ha : 0≤a) (hb : 0≤b) :
    W (xs++(a::b::ys))≤W (xs++((a+b)::ys)) ∧
    0≤S (xs++((a+b)::ys))-S (xs++(a::b::ys)) ∧
    S (xs++((a+b)::ys))-S (xs++(a::b::ys))≤2 := by
  have hd := drop_bounds ha hb
  have hm := mass_drop_bounds ha hb
  unfold drop at hd
  simp only [W,S,List.map_append,List.sum_append,List.map_cons,List.sum_cons]
  constructor
  · linarith [hd.1]
  constructor <;> linarith [hm.1,hm.2]

/-- A drop at least 1/2 decreases the integer ceiling potential by at least 1. -/
theorem coupon_step {x y : ℝ} (hy : 0≤y) (hd : 1/2≤x-y) :
    ⌈2*y⌉₊+1≤⌈2*x⌉₊ := by
  have h : 2*y+1≤2*x := by linarith
  have hh := Nat.ceil_le_ceil h
  rwa [Nat.ceil_add_one (show 0≤2*y by linarith)] at hh


/-- Left-continuous size-biased quantile: first cumulative length that
reaches u, so equality belongs to the shorter-prefix endpoint. -/
def chooseLength : List ℝ→ℝ→Option ℝ
  | [], _ => none
  | a::as,u => if u≤a then some a else chooseLength as (u-a)

theorem chooseLength_exists {xs : List ℝ} {u : ℝ} (h0 : 0<u) (h1 : u≤xs.sum) :
    ∃ a∈xs, chooseLength xs u=some a := by
  induction xs generalizing u with
  | nil => simp at h1; linarith
  | cons a xs ih =>
    by_cases h : u≤a
    · exact ⟨a,by simp,by simp [chooseLength,h]⟩
    · have hn : 0<u-a := by linarith
      have hs : u-a≤xs.sum := by simp only [List.sum_cons] at h1; linarith
      obtain ⟨b,hb,hsel⟩ := ih hn hs
      exact ⟨b,by simp [hb],by simpa [chooseLength,h] using hsel⟩

theorem choose_after_prefix {xs ys : List ℝ} {u : ℝ}
    (hx : ∀ a∈xs,0≤a) (hu : xs.sum<u) :
    chooseLength (xs++ys) u=chooseLength ys (u-xs.sum) := by
  induction xs generalizing u with
  | nil => simp
  | cons a xs ih =>
    have ht : 0≤xs.sum := List.sum_nonneg (fun b hb => hx b (by simp [hb]))
    simp only [List.sum_cons] at hu
    have h : ¬u≤a := by linarith
    have hh : xs.sum<u-a := by linarith
    simp only [List.cons_append,chooseLength,if_neg h,List.sum_cons]
    rw [ih (fun b hb => hx b (by simp [hb])) hh]
    congr 1
    ring

theorem choose_before_prefix {xs ys : List ℝ} {u : ℝ}
    (h0 : 0<u) (hu : u≤xs.sum) :
    ∃ a∈xs, chooseLength (xs++ys) u=some a := by
  induction xs generalizing u with
  | nil => simp at hu; linarith
  | cons a xs ih =>
    by_cases h : u≤a
    · exact ⟨a,by simp,by simp [chooseLength,h]⟩
    · have hh : u-a≤xs.sum := by simp only [List.sum_cons] at hu; linarith
      obtain ⟨b,hb,hsel⟩ := ih (show 0<u-a by linarith) hh
      exact ⟨b,by simp [hb],by simpa [chooseLength,h] using hsel⟩

def S_at (r : ℝ) (xs : List ℝ) : ℝ :=
  (xs.map (fun a => if r≤a then a else 0)).sum

theorem short_mass_zero {xs : List ℝ} {r : ℝ} (hx : ∀ a∈xs,a<r) :
    S_at r xs=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have hh := ih (fun b hb => hx b (by simp [hb]))
    simp [S_at,not_le.mpr (hx a (by simp))] at *
    exact hh

theorem long_mass_total {xs : List ℝ} {r : ℝ} (hx : ∀ a∈xs,r≤a) :
    S_at r xs=xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [S_at,hx a (by simp)] at *
    exact ih (fun b hb => hx b (by simp [hb]))

theorem split_mass_at {xs ys : List ℝ} {r : ℝ}
    (hx : ∀ a∈xs,a<r) (hy : ∀ a∈ys,r≤a) : S_at r (xs++ys)=ys.sum := by
  have h1 := short_mass_zero hx
  have h2 := long_mass_total hy
  unfold S_at at *
  rw [List.map_append,List.sum_append,h1,h2,zero_add]

/-- Exact rank event identity for any size-sorted partition represented by
short prefix and long suffix. Holds for each rank including atoms at the
boundary. The mass sum is the original (unnormalized) circle length one. -/
theorem exact_rank_event {xs ys : List ℝ} {r u : ℝ}
    (hx0 : ∀ a∈xs,0≤a) (hx : ∀ a∈xs,a<r) (hy : ∀ a∈ys,r≤a)
    (ht : xs.sum+ys.sum=1) (h0 : 0<u) (h1 : u≤1) :
    (∃ a, chooseLength (xs++ys) u=some a ∧ r≤a) ↔
    1-S_at r (xs++ys)<u := by
  rw [split_mass_at hx hy]
  constructor
  · rintro ⟨a,hsel,ha⟩
    by_contra hh
    have hu : u≤xs.sum := by linarith
    obtain ⟨b,hb,hbsel⟩ := choose_before_prefix (ys:=ys) h0 hu
    have hab : a=b := Option.some.inj (hsel.symm.trans hbsel)
    rw [hab] at ha
    linarith [hx b hb]
  · intro h
    have hu : xs.sum<u := by linarith
    rw [choose_after_prefix hx0 hu]
    have h0' : 0<u-xs.sum := by linarith
    have h1' : u-xs.sum≤ys.sum := by linarith
    obtain ⟨a,ha,hsel⟩ := chooseLength_exists h0' h1'
    exact ⟨a,hsel,hy a ha⟩


/-- The finite stopped-drift summation used in each dyadic band.
No optional-stopping assumption is hidden: the inequality is on finite
expected potentials and active probabilities. -/
theorem finite_drift_bound (v a : ℕ→ℝ) {d : ℝ} (hd : 0<d)
    (hv : ∀ n, 0≤v n) (hstep : ∀ n, v (n+1)≤v n-d*a n) (N : ℕ) :
    (∑ n ∈ Finset.range N, a n)≤v 0/d := by
  have h : d*(∑ n ∈ Finset.range N,a n)≤v 0-v N := by
    induction N with
    | zero => simp
    | succ N ih =>
      rw [Finset.sum_range_succ,mul_add]
      linarith [hstep N]
  apply (le_div_iff₀ hd).2
  linarith [hv N]

theorem geometric_bound {ρ : ℝ} (hρ : 0≤ρ) (hρ1 : ρ<1) (N : ℕ) :
    (∑ j ∈ Finset.range N, ρ^j)≤1/(1-ρ) := by
  apply (le_div_iff₀ (sub_pos.mpr hρ1)).2
  rw [geom_sum_mul_neg]
  linarith [pow_nonneg hρ N]

/-- Dyadic dimensions reparameterized as R=r^κ and A=2^κ. The exact band
bound 2^(j+2)/(c R A^j) is summable for A>2 uniformly in band count. -/
theorem dyadic_sum_bound {c R A : ℝ} (hc : 0<c) (hR : 0<R) (hA : 2<A)
    (N : ℕ) :
    (∑ j ∈ Finset.range N, (2:ℝ)^(j+2)/(c*R*A^j))≤
      (4/(c*R))/(1-2/A) := by
  have hA0 : 0<A := by linarith
  have hρ0 : 0≤2/A := by positivity
  have hρ1 : 2/A<1 := by apply (div_lt_iff₀ hA0).2; linarith
  have hsum := geometric_bound hρ0 hρ1 N
  have heq : (∑ j ∈ Finset.range N, (2:ℝ)^(j+2)/(c*R*A^j)) =
    (4/(c*R))*(∑ j ∈ Finset.range N, (2/A)^j) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    rw [pow_add,div_pow]
    norm_num
    have hAn : A^j≠0 := pow_ne_zero j hA0.ne'
    field_simp
    ring
  rw [heq]
  have h := mul_le_mul_of_nonneg_left hsum (show 0≤4/(c*R) by positivity)
  convert h using 1 <;> ring

/-- Endpoint κ=1 (A=2): exactly one copy of 4/(cR) per band. -/
theorem dyadic_sum_endpoint {c R : ℝ} (hc : 0<c) (hR : 0<R) (N : ℕ) :
    (∑ j ∈ Finset.range N, (2:ℝ)^(j+2)/(c*R*2^j))=(N:ℝ)*4/(c*R) := by
  have heq : (∑ j ∈ Finset.range N, (2:ℝ)^(j+2)/(c*R*2^j)) =
      ∑ _ ∈ Finset.range N, 4/(c*R) := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [pow_add]
    norm_num
    field_simp
    ring
  rw [heq,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  ring

/-- An expectation-only coupon comparison; the count is nonnegative and
the conditional chance of one decrement gives the linear expected loss.
No coupling is needed for this numerical step. -/
theorem coupon_expectation_bound (v p : ℕ→ℝ) {a M : ℝ}
    (ha : 0≤a ∧ a≤1) (hM : 0≤M) (h0 : v 0≤M)
    (hstep : ∀ n, v (n+1)≤(1-a)*v n) (hp : ∀ n, p n≤v n)
    (N : ℕ) :
    p N≤M*Real.exp (-a*(N:ℝ)) := by
  have hv : v N≤M*(1-a)^N := by
    induction N with
    | zero => simpa using h0
    | succ N ih =>
      calc
        v (N+1) ≤ (1-a)*v N := hstep N
        _ ≤ (1-a)*(M*(1-a)^N) := mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr ha.2)
        _ = M*(1-a)^(N+1) := by rw [pow_succ]; ring
  have he : 1-a≤Real.exp (-a) := by linarith [Real.add_one_le_exp (-a)]
  have hpow := pow_le_pow_left₀ (sub_nonneg.mpr ha.2) he N
  have hprod := mul_le_mul_of_nonneg_left hpow hM
  have hE : Real.exp (-a*(N:ℝ))=(Real.exp (-a))^N := by
    rw [mul_comm,Real.exp_nat_mul]
  rw [hE]
  exact (hp N).trans (hv.trans hprod)

/-- Last step before extinction is necessarily a positive state of mass at
most twice the threshold. This strengthens the source's 3r crossing
argument; the numerical stochastic union bound remains separate. -/
theorem last_positive_before_extinction (s : ℕ→ℝ) {r : ℝ} (hr : 0<r)
    (h0 : 0<s 0) (hnonneg : ∀ n, 0≤s n)
    (hdrop : ∀ n, s n-s (n+1)≤2*r) {N : ℕ} (hN : s N=0) :
    ∃ j<N, 0<s j ∧ s j≤2*r ∧ s (j+1)=0 := by
  have hex : ∃ n, s n=0 := ⟨N,hN⟩
  let t := Nat.find hex
  have ht : s t=0 := Nat.find_spec hex
  have htn : t≤N := Nat.find_min' hex hN
  have ht0 : 0<t := by
    by_contra hh
    have he : t=0 := by omega
    rw [he] at ht
    linarith
  let j:=t-1
  have hj : j+1=t := by dsimp [j]; omega
  have hjt : j<t := by omega
  have hne : s j≠0 := Nat.find_min hex hjt
  refine ⟨j,by omega,lt_of_le_of_ne (hnonneg j) (Ne.symm hne),?_,?_⟩
  · have h := hdrop j
    rw [hj,ht] at h
    linarith
  · rw [hj,ht]

theorem short_split_zero {x : ℝ} (h0 : 0≤x) (hx : x<1) {u : ℝ} (hu : u∈Icc (0:ℝ) 1) :
    splitDrop x u=0 := by
  have hu0 : 0≤x*u := mul_nonneg h0 hu.1
  have hu1 : 0≤x*(1-u) := mul_nonneg h0 (sub_nonneg.mpr hu.2)
  have h : x*u+x*(1-u)=x := by ring
  have hh := drop_short hu0 hu1 (by rw [h]; exact hx)
  unfold drop at hh
  rwa [h] at hh

theorem all_split_mean {x : ℝ} (h0 : 0≤x) :
    (∫ u in (0:ℝ)..1, splitDrop x u) = if 1≤x then 1 else 0 := by
  by_cases hx : 1≤x
  · rw [if_pos hx,splitDrop_mean hx]
  · rw [if_neg hx]
    have he : EqOn (splitDrop x) (fun _ => (0:ℝ)) (uIcc 0 1) := by
      intro u hu
      rw [uIcc_of_le (by norm_num : (0:ℝ)≤1)] at hu
      exact short_split_zero h0 (lt_of_not_ge hx) hu
    rw [intervalIntegral.integral_congr he,intervalIntegral.integral_zero]

/-- Exact expected decrement averaged over any finite conditional law of
chosen normalized gap lengths. The sum of long-gap selection masses is
the only term remaining. Combine with exact_rank_event. -/
theorem finite_mix_mean {ι : Type*} (s : Finset ι) (p x : ι→ℝ)
    (hx : ∀ i∈s,0≤x i) :
    (∑ i ∈ s, p i*(∫ u in (0:ℝ)..1, splitDrop (x i) u)) =
    ∑ i ∈ s.filter (fun i => 1≤x i), p i := by
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro i hi
  rw [all_split_mean (hx i hi)]
  split <;> simp

#print axioms finite_mix_mean
#print axioms coupon_expectation_bound
#print axioms last_positive_before_extinction
#print axioms finite_drift_bound
#print axioms dyadic_sum_bound
#print axioms dyadic_sum_endpoint
#print axioms exact_rank_event
#print axioms splitDrop_mean
#print axioms splitDrop_bounds
#print axioms bigDrop_probability
#print axioms partition_split
#print axioms normalized_coupon_bound
#print axioms coupon_cap
#print axioms coupon_step
end
end MaillardPaquette
