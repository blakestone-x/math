import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace ThermostatFinite

set_option linter.unusedSectionVars false

noncomputable section
variable {ι : Type*} [Fintype ι]

def sign (b : ℝ) : ℝ := if b<0 then -1 else 1
def amplitude (lam b : ι → ℝ) (i : ι) : ℝ := |b i| / lam i
def positiveMass (b : ι → ℝ) : ℝ := ∑ i, max (b i) 0
def negativeMass (b : ι → ℝ) : ℝ := ∑ i, max (-b i) 0
def box (lam b x : ι → ℝ) : Prop :=
  ∀ i, -amplitude lam b i ≤ x i ∧ x i≤amplitude lam b i
def decay (lam : ι → ℝ) (t : ℝ) (i : ι) : ℝ := Real.exp (-lam i*t)
def endpoint (lam b x : ι → ℝ) (t : ℝ) (i : ι) : ℝ :=
  amplitude lam b i + (x i-amplitude lam b i)*decay lam t i
def sensor (lam b x : ι → ℝ) (a t : ℝ) : ℝ :=
  a*t + ∑ i, sign (b i)*(amplitude lam b i-x i)*(1-decay lam t i)
def l1 (x : ι → ℝ) : ℝ := ∑ i, |x i|
def advance (lam b x : ι → ℝ) (s t : ℝ) (i : ι) : ℝ :=
  (amplitude lam b i-x i)*(decay lam s i-decay lam t i)

theorem sign_abs (b : ℝ) : |sign b| = 1 := by
  unfold sign
  split_ifs <;> norm_num

theorem masses_nonneg (b : ι → ℝ) : 0≤positiveMass b ∧ 0≤negativeMass b := by
  constructor <;> apply sum_nonneg <;> intro i hi <;> exact le_max_right _ _

theorem amplitude_mul (lam b : ι → ℝ) (hl : ∀ i, 0<lam i) (i : ι) :
    amplitude lam b i * lam i = |b i| := by
  unfold amplitude
  exact div_mul_cancel₀ _ (ne_of_gt (hl i))

theorem decay_bounds (lam : ι → ℝ) (hl : ∀ i, 0<lam i)
    (t : ℝ) (ht : 0≤t) (i : ι) : 0<decay lam t i ∧ decay lam t i≤1 := by
  exact ⟨Real.exp_pos _, Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by linarith [hl i]) ht)⟩

theorem decay_difference (lam : ι → ℝ) (hl : ∀ i, 0<lam i)
    (s t : ℝ) (hs : 0≤s) (hst : s≤t) (i : ι) :
    0≤decay lam s i-decay lam t i ∧ decay lam s i-decay lam t i≤lam i*(t-s) := by
  have hle : decay lam t i≤decay lam s i :=
    Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (hl i).le (sub_nonneg.mpr hst)])
  have he : decay lam t i=decay lam s i*Real.exp (-lam i*(t-s)) := by
    unfold decay
    rw [← Real.exp_add]
    congr 1
    ring
  have h1 : 1-Real.exp (-lam i*(t-s))≤lam i*(t-s) := by
    linarith [Real.add_one_le_exp (-lam i*(t-s))]
  have h2 : 0≤1-Real.exp (-lam i*(t-s)) := sub_nonneg.mpr
    (Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by linarith [hl i]) (sub_nonneg.mpr hst)))
  constructor
  · linarith
  · rw [he, ← mul_one_sub]
    calc
      _ ≤ 1*(1-Real.exp (-lam i*(t-s))) := mul_le_mul_of_nonneg_right (decay_bounds lam hl s hs i).2 h2
      _ ≤ _ := by simpa using h1

theorem advance_bounds (lam b x : ι → ℝ) (hl : ∀ i, 0<lam i)
    (hx : box lam b x) (s t : ℝ) (hs : 0≤s) (hst : s≤t) (i : ι) :
    0≤advance lam b x s t i ∧
      advance lam b x s t i≤2*|b i| * (t-s) := by
  have h1 : 0≤amplitude lam b i-x i := sub_nonneg.mpr (hx i).2
  have h2 : amplitude lam b i-x i ≤ 2*amplitude lam b i := by linarith [(hx i).1]
  have h3 := decay_difference lam hl s t hs hst i
  have h4 : 0≤lam i*(t-s) := mul_nonneg (hl i).le (sub_nonneg.mpr hst)
  unfold advance
  constructor
  · exact mul_nonneg h1 h3.1
  · calc
      _ ≤ (amplitude lam b i-x i)*(lam i*(t-s)) := mul_le_mul_of_nonneg_left h3.2 h1
      _ ≤ (2*amplitude lam b i)*(lam i*(t-s)) := mul_le_mul_of_nonneg_right h2 h4
      _ = _ := by rw [show 2*amplitude lam b i*(lam i*(t-s))=2*(amplitude lam b i*lam i)*(t-s) by ring, amplitude_mul lam b hl]

/-- Every actual nonconstant sensor increment is signed. -/
theorem signed_advance_bounds (lam b x : ι → ℝ) (hl : ∀ i, 0<lam i)
    (hx : box lam b x) (s t : ℝ) (hs : 0≤s) (hst : s≤t) (i : ι) :
    -2*max (-b i) 0*(t-s) ≤ sign (b i)*advance lam b x s t i ∧
    sign (b i)*advance lam b x s t i ≤ 2*max (b i) 0*(t-s) ∧
    -4*max (-b i) 0*(t-s) ≤ sign (b i)*advance lam b x s t i-advance lam b x s t i := by
  have ha := advance_bounds lam b x hl hx s t hs hst i
  by_cases hb : b i<0
  · rw [sign, if_pos hb, max_eq_left (by linarith : 0≤-b i), max_eq_right hb.le]
    rw [abs_of_neg hb] at ha
    constructor
    · linarith only [ha.2]
    constructor
    · simp
      linarith only [ha.1]
    · linarith only [ha.2]
  · have hb' : 0≤b i := le_of_not_gt hb
    rw [sign, if_neg hb, max_eq_right (by linarith : -b i≤0), max_eq_left hb']
    rw [abs_of_nonneg hb'] at ha
    constructor
    · simp
      exact ha.1
    constructor
    · simpa using ha.2
    · simp

theorem sensor_difference (lam b x : ι → ℝ) (a s t : ℝ) :
    sensor lam b x a t-sensor lam b x a s =
      a*(t-s)+∑ i, sign (b i)*advance lam b x s t i := by
  unfold sensor advance
  rw [show a*t+∑ i, sign (b i)*(amplitude lam b i-x i)*(1-decay lam t i) -
      (a*s+∑ i, sign (b i)*(amplitude lam b i-x i)*(1-decay lam s i)) =
      a*(t-s)+(∑ i, sign (b i)*(amplitude lam b i-x i)*(1-decay lam t i)) -
       ∑ i, sign (b i)*(amplitude lam b i-x i)*(1-decay lam s i) by ring,
    add_sub_assoc, ← sum_sub_distrib]
  congr 1
  apply sum_congr rfl
  intro i hi
  ring

theorem sensor_interval_bounds (lam b x : ι → ℝ) (a s t : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (hs : 0≤s) (hst : s≤t) :
    (a-2*negativeMass b)*(t-s) ≤ sensor lam b x a t-sensor lam b x a s ∧
    sensor lam b x a t-sensor lam b x a s ≤ (a+2*positiveMass b)*(t-s) ∧
    (a-4*negativeMass b)*(t-s) ≤
      sensor lam b x a t-sensor lam b x a s-∑ i, advance lam b x s t i := by
  have h1 := sum_le_sum (fun i (_ : i∈(univ : Finset ι)) => (signed_advance_bounds lam b x hl hx s t hs hst i).1)
  have h2 := sum_le_sum (fun i (_ : i∈(univ : Finset ι)) => (signed_advance_bounds lam b x hl hx s t hs hst i).2.1)
  have h3 := sum_le_sum (fun i (_ : i∈(univ : Finset ι)) => (signed_advance_bounds lam b x hl hx s t hs hst i).2.2)
  rw [← sum_mul, ← mul_sum] at h1 h2 h3
  rw [sum_sub_distrib] at h3
  rw [sensor_difference]
  unfold negativeMass positiveMass
  constructor
  · linarith only [h1]
  constructor
  · linarith only [h2]
  · linarith only [h3]

theorem sensor_zero (lam b x : ι → ℝ) (a : ℝ) : sensor lam b x a 0=0 := by
  simp [sensor,decay]

theorem sensor_continuous (lam b x : ι → ℝ) (a : ℝ) :
    Continuous (sensor lam b x a) := by
  unfold sensor decay
  fun_prop

theorem sensor_strict (lam b x : ι → ℝ) (a : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (ha : 2*negativeMass b<a)
    (s t : ℝ) (hs : 0≤s) (hst : s<t) :
    sensor lam b x a s<sensor lam b x a t := by
  have h := (sensor_interval_bounds lam b x a s t hl hx hs hst.le).1
  have hp : 0<(a-2*negativeMass b)*(t-s) := mul_pos (by linarith) (by linarith)
  linarith

/-- For every positive gap, finite actual hitting time exists uniquely,
without assuming a priori existence or differentiability of a hit map. -/
theorem hit_exists_unique (lam b x : ι → ℝ) (a gap : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (ha : 2*negativeMass b<a) (hg : 0<gap) :
    ∃! t : ℝ, 0≤t ∧ sensor lam b x a t=gap := by
  let tmax := gap/(a-2*negativeMass b)
  have hd : 0<a-2*negativeMass b := by linarith
  have ht : 0<tmax := div_pos hg hd
  have hh := (sensor_interval_bounds lam b x a 0 tmax hl hx le_rfl ht.le).1
  rw [sensor_zero,sub_zero,sub_zero] at hh
  have hm : (a-2*negativeMass b)*tmax=gap := by
    dsimp [tmax]
    field_simp
  rw [hm] at hh
  have hmem : gap∈Set.Icc (sensor lam b x a 0) (sensor lam b x a tmax) := by
    rw [sensor_zero]
    exact ⟨hg.le,hh⟩
  obtain ⟨t,htmem,hteq⟩ := intermediate_value_Icc ht.le (sensor_continuous lam b x a).continuousOn hmem
  refine ⟨t,⟨htmem.1,hteq⟩,?_⟩
  intro u hu
  rcases lt_trichotomy u t with h|h|h
  · have he := sensor_strict lam b x a hl hx ha u t hu.1 h
    rw [hu.2,hteq] at he
    exact False.elim ((lt_irrefl _) he)
  · exact h
  · have he := sensor_strict lam b x a hl hx ha t u htmem.1 h
    rw [hu.2,hteq] at he
    exact False.elim ((lt_irrefl _) he)

theorem hit_bounds (lam b x : ι → ℝ) (a gap t : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (ha : 2*negativeMass b<a) (_hg : 0<gap)
    (ht : 0≤t) (he : sensor lam b x a t=gap) :
    gap/(a+2*positiveMass b)≤t ∧ t≤gap/(a-2*negativeMass b) := by
  have ha0 : 0<a := by linarith [(masses_nonneg b).2]
  have hP : 0<a+2*positiveMass b := by linarith [(masses_nonneg b).1]
  have hd : 0<a-2*negativeMass b := by linarith
  have hh := sensor_interval_bounds lam b x a 0 t hl hx le_rfl ht
  rw [sensor_zero,he,sub_zero,sub_zero] at hh
  constructor
  · apply (div_le_iff₀ hP).mpr
    linarith only [hh.2.1]
  · apply (le_div_iff₀ hd).mpr
    linarith only [hh.1]

theorem endpoint_preserves_box (lam b x : ι → ℝ) (t : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (ht : 0≤t) :
    box lam b (endpoint lam b x t) := by
  intro i
  have hE := decay_bounds lam hl t ht i
  have hc : 0≤amplitude lam b i := div_nonneg (abs_nonneg _) (hl i).le
  have hx' := hx i
  unfold endpoint
  constructor
  · nlinarith [mul_nonneg (by linarith : 0≤x i+amplitude lam b i) hE.1.le,
      mul_nonneg hc (by linarith : 0≤1-decay lam t i)]
  · nlinarith [mul_nonneg (by linarith : 0≤amplitude lam b i-x i) hE.1.le]


/-- Signed sensor difference at a fixed time. -/
theorem sensor_state_difference (lam b x y : ι → ℝ) (a s : ℝ) :
    sensor lam b x a s-sensor lam b y a s =
      ∑ i, sign (b i)*(y i-x i)*(1-decay lam s i) := by
  unfold sensor
  rw [add_sub_add_left_eq_sub, ← sum_sub_distrib]
  apply sum_congr rfl
  intro i hi
  ring

theorem endpoint_state_difference (lam b x y : ι → ℝ) (s t : ℝ) (i : ι) :
    endpoint lam b y t i-endpoint lam b x s i =
      decay lam s i*(y i-x i)+advance lam b y s t i := by
  unfold endpoint advance
  ring

theorem endpoint_ordered_contract (lam b x y : ι → ℝ) (a gap lambda0 s t : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (hx : box lam b x) (hy : box lam b y) (ha : 4*negativeMass b<a)
    (hg : 0<gap) (hs : 0≤s) (hst : s≤t)
    (hxs : sensor lam b x a s=gap) (hyt : sensor lam b y a t=gap) :
    l1 (fun i => endpoint lam b y t i-endpoint lam b x s i) ≤
      (1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))) *
      l1 (fun i=>y i-x i) := by
  let A := fun i => advance lam b y s t i
  let E := decay lam s
  let P := positiveMass b
  let N := negativeMass b
  let U := sensor lam b y a t-sensor lam b y a s
  let D := a+2*P
  let alpha := a-4*N
  let rho := 1-alpha/D
  let e0 := Real.exp (-lambda0*(gap/D))
  have hP : 0≤P := (masses_nonneg b).1
  have hN : 0≤N := (masses_nonneg b).2
  have halpha : 0<alpha := by dsimp [alpha,N]; linarith
  have hD : 0<D := by dsimp [D,alpha] at *; linarith
  have ha' : 2*negativeMass b<a := by dsimp [N] at *; linarith
  have hl' : ∀ i, 0<lam i := fun i => hl0.trans_le (hl i)
  have ht : 0≤t := hs.trans hst
  have h0 : gap/D≤s := (hit_bounds lam b x a gap s hl' hx ha' hg hs hxs).1
  have hU : U≤D*(t-s) := (sensor_interval_bounds lam b y a s t hl' hy hs hst).2.1
  have hS : alpha*(t-s)≤U-∑ i, A i :=
    (sensor_interval_bounds lam b y a s t hl' hy hs hst).2.2
  have hrho : 0≤rho := by
    dsimp [rho]
    apply sub_nonneg.mpr
    apply (div_le_iff₀ hD).mpr
    dsimp [alpha,D]
    linarith
  have hfrac : alpha/D*U≤alpha*(t-s) := by
    calc
      _ ≤ alpha/D*(D*(t-s)) := mul_le_mul_of_nonneg_left hU (div_nonneg halpha.le hD.le)
      _ = _ := by field_simp
  have hSA : (∑ i, A i)≤rho*U := by
    dsimp [rho]
    nlinarith only [hfrac,hS]
  have hUeq : U=∑ i, sign (b i)*(y i-x i)*(1-E i) := by
    dsimp [U,E]
    rw [hyt,← hxs,sensor_state_difference]
  have hE : ∀ i, 0<E i ∧ E i≤1 := fun i => decay_bounds lam hl' s hs i
  have hE0 : ∀ i, E i≤e0 := by
    intro i
    apply Real.exp_le_exp.mpr
    change -lam i*s ≤ -lambda0*(gap/D)
    have h1 := mul_le_mul_of_nonneg_right (hl i) hs
    have h2 := mul_le_mul_of_nonneg_left h0 hl0.le
    linarith
  have hA : ∀ i, 0≤A i := fun i => (advance_bounds lam b y hl' hy s t hs hst i).1
  have hUbound : U≤∑ i, (1-E i)*|y i-x i| := by
    rw [hUeq]
    apply sum_le_sum
    intro i hi
    have hab : |sign (b i)*(y i-x i)| = |y i-x i| := by rw [abs_mul,sign_abs,one_mul]
    have h1 := le_abs_self (sign (b i)*(y i-x i))
    rw [hab] at h1
    calc
      _ ≤ |y i-x i| * (1-E i) := mul_le_mul_of_nonneg_right h1 (sub_nonneg.mpr (hE i).2)
      _ = _ := by ring
  have hnorm : l1 (fun i=>endpoint lam b y t i-endpoint lam b x s i) ≤
      (∑ i, E i*|y i-x i|)+∑ i, A i := by
    unfold l1
    rw [← sum_add_distrib]
    apply sum_le_sum
    intro i hi
    change |endpoint lam b y t i-endpoint lam b x s i| ≤ _
    rw [endpoint_state_difference]
    change |E i*(y i-x i)+A i| ≤ _
    calc
      _ ≤ |E i*(y i-x i)| + |A i| := abs_add_le _ _
      _ = _ := by rw [abs_mul,abs_of_nonneg (hE i).1.le,abs_of_nonneg (hA i)]
  have hsum : (∑ i, E i*|y i-x i|)+∑ i, A i ≤
      ∑ i, (E i+rho*(1-E i))*|y i-x i| := by
    have h := hSA.trans (mul_le_mul_of_nonneg_left hUbound hrho)
    rw [mul_sum] at h
    calc
      _ ≤ (∑ i, E i*|y i-x i|)+∑ i, rho*((1-E i)*|y i-x i|) := add_le_add (le_refl _) h
      _ = _ := by
        rw [← sum_add_distrib]
        apply sum_congr rfl
        intro i hi
        ring
  have hf : ∀ i, E i+rho*(1-E i)≤1-alpha/D*(1-e0) := by
    intro i
    dsimp [rho]
    nlinarith [mul_nonneg (div_nonneg halpha.le hD.le) (sub_nonneg.mpr (hE0 i))]
  change _ ≤ (1-alpha/D*(1-e0))*l1 (fun i=>y i-x i)
  refine hnorm.trans (hsum.trans ?_)
  unfold l1
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  exact mul_le_mul_of_nonneg_right (hf i) (abs_nonneg _)

/-- Global all-pair contraction, no presumed monotonicity of signed map. -/
theorem endpoint_contract (lam b x y : ι → ℝ) (a gap lambda0 s t : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (hx : box lam b x) (hy : box lam b y) (ha : 4*negativeMass b<a)
    (hg : 0<gap) (hs : 0≤s) (ht : 0≤t)
    (hxs : sensor lam b x a s=gap) (hyt : sensor lam b y a t=gap) :
    l1 (fun i => endpoint lam b y t i-endpoint lam b x s i) ≤
      (1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))) *
      l1 (fun i=>y i-x i) := by
  rcases le_total s t with h|h
  · exact endpoint_ordered_contract lam b x y a gap lambda0 s t hl0 hl hx hy ha hg hs h hxs hyt
  · have hp := endpoint_ordered_contract lam b y x a gap lambda0 t s hl0 hl hy hx ha hg ht h hyt hxs
    unfold l1 at *
    simpa only [abs_sub_comm] using hp

theorem contraction_factor (b : ι → ℝ) (a gap lambda0 : ℝ)
    (ha : 4*negativeMass b<a) (hg : 0<gap) (hl0 : 0<lambda0) :
    let eta := 1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))
    0≤eta ∧ eta<1 := by
  dsimp
  have hP := (masses_nonneg b).1
  have hN := (masses_nonneg b).2
  have hD : 0<a+2*positiveMass b := by linarith
  have hA : 0<a-4*negativeMass b := by linarith
  have hfrac : 0<(a-4*negativeMass b)/(a+2*positiveMass b) := div_pos hA hD
  have hfrac1 : (a-4*negativeMass b)/(a+2*positiveMass b)≤1 := by
    apply (div_le_iff₀ hD).mpr
    linarith
  have hE : Real.exp (-lambda0*(gap/(a+2*positiveMass b)))<1 :=
    Real.exp_lt_one_iff.mpr (mul_neg_of_neg_of_pos (by linarith) (div_pos hg hD))
  have hE0 := Real.exp_pos (-lambda0*(gap/(a+2*positiveMass b)))
  have hprod : 0<(a-4*negativeMass b)/(a+2*positiveMass b)*
      (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b)))) :=
    mul_pos hfrac (sub_pos.mpr hE)
  have hprod1 : (a-4*negativeMass b)/(a+2*positiveMass b)*
      (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))≤1 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hfrac1) (sub_nonneg.mpr hE.le)]
  exact ⟨by linarith,by linarith⟩

/-- Total single-valued finite half-switch relation: hitting time exists
uniquely at every positive gap, then invert orientation. -/
def halfSwitch (lam b : ι → ℝ) (a gap : ℝ) (x y : ι → ℝ) : Prop :=
  ∃ t, 0≤t ∧ sensor lam b x a t=gap ∧ y=(fun i=>-endpoint lam b x t i)

theorem halfSwitch_exists_unique (lam b x : ι → ℝ) (a gap : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (ha : 4*negativeMass b<a) (hg : 0<gap) :
    ∃! y, halfSwitch lam b a gap x y := by
  have ha' : 2*negativeMass b<a := by linarith [(masses_nonneg b).2]
  obtain ⟨t,ht,htu⟩ := hit_exists_unique lam b x a gap hl hx ha' hg
  refine ⟨(fun i=>-endpoint lam b x t i), ⟨t,ht.1,ht.2,rfl⟩,?_⟩
  intro y hy
  obtain ⟨s,hs,hse,hy⟩ := hy
  have he := htu s ⟨hs,hse⟩
  subst s
  exact hy

theorem halfSwitch_box (lam b x y : ι → ℝ) (a gap : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x)
    (hh : halfSwitch lam b a gap x y) : box lam b y := by
  obtain ⟨t,ht,he,rfl⟩ := hh
  have h := endpoint_preserves_box lam b x t hl hx ht
  intro i
  constructor <;> linarith [(h i).1,(h i).2]

theorem actual_halfSwitch_contraction (lam b x y x' y' : ι → ℝ) (a gap lambda0 : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (hx : box lam b x) (hy : box lam b y) (ha : 4*negativeMass b<a)
    (hg : 0<gap)
    (hhx : halfSwitch lam b a gap x x') (hhy : halfSwitch lam b a gap y y') :
    l1 (fun i=>y' i-x' i) ≤
      (1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))) *
      l1 (fun i=>y i-x i) := by
  obtain ⟨s,hs,hse,rfl⟩ := hhx
  obtain ⟨t,ht,hte,rfl⟩ := hhy
  have hh := endpoint_contract lam b x y a gap lambda0 s t hl0 hl hx hy ha hg hs ht hse hte
  unfold l1 at *
  have he : ∀ i : ι, abs (-(endpoint lam b y t i)-(-endpoint lam b x s i)) =
      abs (endpoint lam b y t i-endpoint lam b x s i) := by intro i; rw [neg_sub_neg,abs_sub_comm]
  change (∑ i, abs (-(endpoint lam b y t i)-(-endpoint lam b x s i))) ≤ _
  simp_rw [he]
  exact hh

/-- The actual symmetric start-mode formula, expressed without tanh
as an exponential ratio. -/
def symmetricStart (lam b : ι → ℝ) (t : ℝ) (i : ι) : ℝ :=
  -amplitude lam b i * (1-decay lam t i)/(1+decay lam t i)

theorem symmetricStart_box (lam b : ι → ℝ) (t : ℝ) (hl : ∀ i, 0<lam i)
    (ht : 0≤t) : box lam b (symmetricStart lam b t) := by
  intro i
  have he := decay_bounds lam hl t ht i
  have hc : 0≤amplitude lam b i := div_nonneg (abs_nonneg _) (hl i).le
  have hd : 0<1+decay lam t i := by linarith
  unfold symmetricStart
  constructor
  · apply (le_div_iff₀ hd).mpr
    nlinarith [mul_nonneg hc he.1.le]
  · apply (div_le_iff₀ hd).mpr
    nlinarith [mul_nonneg hc (sub_nonneg.mpr he.2),mul_nonneg hc he.1.le]

theorem symmetric_endpoint (lam b : ι → ℝ) (t : ℝ) (i : ι) :
    endpoint lam b (symmetricStart lam b t) t i = -symmetricStart lam b t i := by
  have he : 0<decay lam t i := Real.exp_pos _
  have hd : 1+decay lam t i≠0 := by linarith
  unfold endpoint symmetricStart
  field_simp
  ring

/-- Exact symmetric scalar gap function, using the physical signed residues. -/
def cycleGap (lam b : ι → ℝ) (a t : ℝ) : ℝ :=
  a*t+∑ i, 2*sign (b i)*amplitude lam b i*(1-decay lam t i)/(1+decay lam t i)

theorem symmetric_sensor (lam b : ι → ℝ) (a t : ℝ) :
    sensor lam b (symmetricStart lam b t) a t = cycleGap lam b a t := by
  unfold sensor cycleGap symmetricStart
  congr 1
  apply sum_congr rfl
  intro i hi
  have he : 0<decay lam t i := Real.exp_pos _
  have hd : 1+decay lam t i≠0 := by linarith
  field_simp
  ring

theorem cycleGap_continuous (lam b : ι → ℝ) (a : ℝ) : Continuous (cycleGap lam b a) := by
  unfold cycleGap decay
  apply Continuous.add (by fun_prop)
  apply continuous_finset_sum
  intro i hi
  apply Continuous.div (by fun_prop) (by fun_prop)
  intro t
  have h := Real.exp_pos (-lam i*t)
  linarith

theorem cycleGap_root (lam b : ι → ℝ) (a gap : ℝ)
    (hl : ∀ i, 0<lam i) (ha : 2*negativeMass b<a) (hg : 0<gap) :
    ∃ t, 0<t ∧ cycleGap lam b a t=gap := by
  let T := gap/(a-2*negativeMass b)
  have hd : 0<a-2*negativeMass b := by linarith
  have hT : 0<T := div_pos hg hd
  have hZ : cycleGap lam b a 0=0 := by
    rw [← symmetric_sensor, sensor_zero]
  have hh := (sensor_interval_bounds lam b (symmetricStart lam b T) a 0 T hl
    (symmetricStart_box lam b T hl hT.le) le_rfl hT.le).1
  rw [sensor_zero,sub_zero,sub_zero,symmetric_sensor] at hh
  have he : (a-2*negativeMass b)*T=gap := by
    dsimp [T]
    field_simp
  rw [he] at hh
  have hm : gap∈Set.Icc (cycleGap lam b a 0) (cycleGap lam b a T) := by
    rw [hZ]
    exact ⟨hg.le,hh⟩
  obtain ⟨t,ht,hv⟩ := intermediate_value_Icc hT.le (cycleGap_continuous lam b a).continuousOn hm
  have htn : t≠0 := by
    intro he
    rw [he,hZ] at hv
    linarith
  exact ⟨t,lt_of_le_of_ne ht.1 (Ne.symm htn),hv⟩

theorem l1_nonneg (x : ι → ℝ) : 0≤l1 x := sum_nonneg (fun _ _=>abs_nonneg _)

theorem l1_eq_zero (x : ι → ℝ) (h : l1 x=0) : ∀ i, x i=0 := by
  intro i
  have hi := single_le_sum (f:=fun j => |x j|) (fun j hj => abs_nonneg _) (mem_univ i)
  change |x i| ≤ l1 x at hi
  rw [h] at hi
  exact abs_eq_zero.mp (le_antisymm hi (abs_nonneg _))

/-- An actual all-gap unique symmetric finite half-cycle fixed point,
proved by exact scalar IVT and global contraction, not posited. -/
theorem unique_symmetric_cycle (lam b : ι → ℝ) (a gap lambda0 : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (ha : 4*negativeMass b<a) (hg : 0<gap) :
    ∃! x, box lam b x ∧ halfSwitch lam b a gap x x := by
  have hl' : ∀ i, 0<lam i := fun i=>hl0.trans_le (hl i)
  have ha' : 2*negativeMass b<a := by linarith [(masses_nonneg b).2]
  obtain ⟨t,ht,hg'⟩ := cycleGap_root lam b a gap hl' ha' hg
  let ref := symmetricStart lam b t
  have href : box lam b ref := symmetricStart_box lam b t hl' ht.le
  have hfix : halfSwitch lam b a gap ref ref := by
    refine ⟨t,ht.le,?_,?_⟩
    · dsimp [ref]
      rwa [symmetric_sensor]
    · funext i
      dsimp [ref]
      rw [symmetric_endpoint,neg_neg]
  refine ⟨ref,⟨href,hfix⟩,?_⟩
  intro y hy
  have hh := actual_halfSwitch_contraction lam b ref y ref y a gap lambda0 hl0 hl href hy.1 ha hg hfix hy.2
  have hlt := (contraction_factor b a gap lambda0 ha hg hl0).2
  have hn := l1_nonneg (fun i=>y i-ref i)
  have hz : l1 (fun i=>y i-ref i)=0 := by
    by_contra! h
    have hp : 0<l1 (fun i=>y i-ref i) := lt_of_le_of_ne hn (Ne.symm h)
    have hcontr := mul_lt_mul_of_pos_right hlt hp
    linarith
  funext i
  have he := l1_eq_zero _ hz i
  linarith

/-- Geometric convergence of any actual oriented half-switch sequence to
its fixed point, in the exact finite measured ℓ¹ state norm. -/
theorem halfSwitch_iterate_bound (lam b : ι → ℝ) (a gap lambda0 : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (ha : 4*negativeMass b<a) (hg : 0<gap)
    (x : ℕ → ι → ℝ) (ref : ι → ℝ)
    (hx : box lam b (x 0)) (href : box lam b ref)
    (hfix : halfSwitch lam b a gap ref ref)
    (hh : ∀ n, halfSwitch lam b a gap (x n) (x (n+1))) (n : ℕ) :
    l1 (fun i=>x n i-ref i) ≤
      (1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b)))))^n *
      l1 (fun i=>x 0 i-ref i) := by
  let eta := 1-(a-4*negativeMass b)/(a+2*positiveMass b)*
        (1-Real.exp (-lambda0*(gap/(a+2*positiveMass b))))
  have heta : 0≤eta := (contraction_factor b a gap lambda0 ha hg hl0).1
  have hbox : ∀ k, box lam b (x k) := by
    intro k
    induction k with
    | zero => exact hx
    | succ k ih => exact halfSwitch_box lam b (x k) (x (k+1)) a gap (fun i=>hl0.trans_le (hl i)) ih (hh k)
  change l1 (fun i=>x n i-ref i) ≤ eta^n*l1 (fun i=>x 0 i-ref i)
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := actual_halfSwitch_contraction lam b ref (x n) ref (x (n+1)) a gap lambda0 hl0 hl href (hbox n) ha hg hfix (hh n)
    change l1 (fun i=>x (n+1) i-ref i) ≤ eta*l1 (fun i=>x n i-ref i) at h1
    calc
      _ ≤ eta*l1 (fun i=>x n i-ref i) := h1
      _ ≤ eta*(eta^n*l1 (fun i=>x 0 i-ref i)) := mul_le_mul_of_nonneg_left ih heta
      _ = _ := by rw [pow_succ]; ring

theorem sign_mul_abs (b : ℝ) : sign b*|b| = b := by
  unfold sign
  by_cases hb : b<0
  · rw [if_pos hb,abs_of_neg hb]
    ring
  · rw [if_neg hb,abs_of_nonneg (le_of_not_gt hb)]
    ring

theorem cycleGap_signed_formula (lam b : ι → ℝ) (a t : ℝ) :
    cycleGap lam b a t =
      a*t+∑ i, 2*(b i/lam i)*(1-decay lam t i)/(1+decay lam t i) := by
  unfold cycleGap amplitude
  congr 1
  apply sum_congr rfl
  intro i hi
  rw [show 2*sign (b i)*(|b i| / lam i)=2*(sign (b i)*|b i|)/lam i by ring,sign_mul_abs]
  ring

theorem symmetric_start_fixed (lam b : ι → ℝ) (a gap t : ℝ) (ht : 0≤t)
    (he : cycleGap lam b a t=gap) :
    halfSwitch lam b a gap (symmetricStart lam b t) (symmetricStart lam b t) := by
  refine ⟨t,ht,?_,?_⟩
  · rwa [symmetric_sensor]
  · funext i
    rw [symmetric_endpoint,neg_neg]

theorem cycleGap_root_unique (lam b : ι → ℝ) (a gap lambda0 : ℝ)
    (hl0 : 0<lambda0) (hl : ∀ i, lambda0≤lam i)
    (ha : 4*negativeMass b<a) (hg : 0<gap) :
    ∃! t, 0<t ∧ cycleGap lam b a t=gap := by
  have hl' : ∀ i, 0<lam i := fun i=>hl0.trans_le (hl i)
  have ha' : 2*negativeMass b<a := by linarith [(masses_nonneg b).2]
  obtain ⟨r,hr,hre⟩ := cycleGap_root lam b a gap hl' ha' hg
  refine ⟨r,⟨hr,hre⟩,?_⟩
  intro t ht
  obtain ⟨ref,href,hu⟩ := unique_symmetric_cycle lam b a gap lambda0 hl0 hl ha hg
  have h1 := hu (symmetricStart lam b r) ⟨symmetricStart_box lam b r hl' hr.le,
    symmetric_start_fixed lam b a gap r hr.le hre⟩
  have h2 := hu (symmetricStart lam b t) ⟨symmetricStart_box lam b t hl' ht.1.le,
    symmetric_start_fixed lam b a gap t ht.1.le ht.2⟩
  have he1 : sensor lam b ref a r=gap := by rw [← h1,symmetric_sensor,hre]
  have he2 : sensor lam b ref a t=gap := by rw [← h2,symmetric_sensor,ht.2]
  obtain ⟨w,hw,hwu⟩ := hit_exists_unique lam b ref a gap hl' href.1 ha' hg
  exact (hwu t ⟨ht.1.le,he2⟩).trans (hwu r ⟨hr.le,he1⟩).symm

theorem ordered_hit_Lipschitz (lam b x y : ι → ℝ) (a gap s t : ℝ)
    (hl : ∀ i, 0<lam i) (hy : box lam b y) (ha : 2*negativeMass b<a)
    (hs : 0≤s) (hst : s≤t)
    (hxs : sensor lam b x a s=gap) (hyt : sensor lam b y a t=gap) :
    t-s≤l1 (fun i=>y i-x i)/(a-2*negativeMass b) := by
  have hd : 0<a-2*negativeMass b := by linarith
  have h := (sensor_interval_bounds lam b y a s t hl hy hs hst).1
  rw [hyt,← hxs,sensor_state_difference] at h
  have hsum : (∑ i, sign (b i)*(y i-x i)*(1-decay lam s i)) ≤ l1 (fun i=>y i-x i) := by
    unfold l1
    apply sum_le_sum
    intro i hi
    have hE := decay_bounds lam hl s hs i
    have ha : |sign (b i)*(y i-x i)| = |y i-x i| := by rw [abs_mul,sign_abs,one_mul]
    calc
      _ ≤ |sign (b i)*(y i-x i)| * (1-decay lam s i) :=
        mul_le_mul_of_nonneg_right (le_abs_self _) (sub_nonneg.mpr hE.2)
      _ ≤ |y i-x i| * 1 := by
        rw [ha]
        exact mul_le_mul_of_nonneg_left (by linarith [hE.1]) (abs_nonneg _)
      _ = _ := by simp
  apply (le_div_iff₀ hd).mpr
  nlinarith only [h,hsum]

theorem hit_Lipschitz (lam b x y : ι → ℝ) (a gap s t : ℝ)
    (hl : ∀ i, 0<lam i) (hx : box lam b x) (hy : box lam b y)
    (ha : 2*negativeMass b<a) (hs : 0≤s) (ht : 0≤t)
    (hxs : sensor lam b x a s=gap) (hyt : sensor lam b y a t=gap) :
    |t-s| ≤ l1 (fun i=>y i-x i)/(a-2*negativeMass b) := by
  rcases le_total s t with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    exact ordered_hit_Lipschitz lam b x y a gap s t hl hy ha hs h hxs hyt
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr h)]
    have hh := ordered_hit_Lipschitz lam b y x a gap t s hl hx ha ht h hyt hxs
    unfold l1 at *
    simpa only [abs_sub_comm] using hh
end
end ThermostatFinite

#print axioms ThermostatFinite.sign_abs
#print axioms ThermostatFinite.masses_nonneg
#print axioms ThermostatFinite.amplitude_mul
#print axioms ThermostatFinite.decay_bounds
#print axioms ThermostatFinite.decay_difference
#print axioms ThermostatFinite.advance_bounds
#print axioms ThermostatFinite.signed_advance_bounds
#print axioms ThermostatFinite.sensor_difference
#print axioms ThermostatFinite.sensor_interval_bounds
#print axioms ThermostatFinite.sensor_zero
#print axioms ThermostatFinite.sensor_continuous
#print axioms ThermostatFinite.sensor_strict
#print axioms ThermostatFinite.hit_exists_unique
#print axioms ThermostatFinite.hit_bounds
#print axioms ThermostatFinite.endpoint_preserves_box
#print axioms ThermostatFinite.sensor_state_difference
#print axioms ThermostatFinite.endpoint_state_difference
#print axioms ThermostatFinite.endpoint_ordered_contract
#print axioms ThermostatFinite.endpoint_contract
#print axioms ThermostatFinite.contraction_factor
#print axioms ThermostatFinite.halfSwitch_exists_unique
#print axioms ThermostatFinite.halfSwitch_box
#print axioms ThermostatFinite.actual_halfSwitch_contraction
#print axioms ThermostatFinite.symmetricStart_box
#print axioms ThermostatFinite.symmetric_endpoint
#print axioms ThermostatFinite.symmetric_sensor
#print axioms ThermostatFinite.cycleGap_continuous
#print axioms ThermostatFinite.cycleGap_root
#print axioms ThermostatFinite.l1_nonneg
#print axioms ThermostatFinite.l1_eq_zero
#print axioms ThermostatFinite.unique_symmetric_cycle
#print axioms ThermostatFinite.halfSwitch_iterate_bound
#print axioms ThermostatFinite.sign_mul_abs
#print axioms ThermostatFinite.cycleGap_signed_formula
#print axioms ThermostatFinite.symmetric_start_fixed
#print axioms ThermostatFinite.cycleGap_root_unique
#print axioms ThermostatFinite.ordered_hit_Lipschitz
#print axioms ThermostatFinite.hit_Lipschitz
