import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

noncomputable section
open Finset Set Filter
open scoped BigOperators Topology
namespace FragmentCascade

def weight (n : ℕ) : ℝ := (1/2)^n

def fragment (A : ℕ→ℝ) (n : ℕ) : ℝ := A (n+1)-A n

def mass (A : ℕ→ℝ) (N : ℕ) : ℝ :=
  ∑ n∈range N, weight n * fragment A n

-- A(0)=0 represents the missing predecessor; source generation n is A(n+1).
def rhs (A : ℕ→ℝ) : ℕ→ℝ
  | 0 => 0
  | n+1 => 2*(A n)^2-(A (n+1))^2

theorem weight_succ (n : ℕ) : weight (n+1) = weight n / 2 := by
  simp [weight,pow_succ]; ring

theorem actual_source_gain_loss (A : ℕ→ℝ) (n : ℕ) :
    rhs A (n+2)-rhs A (n+1) =
      2*fragment A n*(2*A n+fragment A n) -
        fragment A (n+1)*(2*A (n+1)+fragment A (n+1)) := by
  unfold rhs fragment
  ring

theorem finite_mass_balance (A : ℕ→ℝ) (h0 : A 0=0) (n : ℕ) :
    mass (rhs A) (n+1) = -weight n*((A (n+1))^2-(A n)^2) := by
  induction n with
  | zero => simp [mass,fragment,rhs,weight,h0]
  | succ n ih =>
    rw [show n+1+1=(n+1)+1 by omega]
    unfold mass at *
    rw [sum_range_succ,ih,weight_succ]
    unfold fragment rhs
    ring

theorem finite_mass_derivative (A : ℕ→ℝ→ℝ) (t : ℝ)
    (h0 : A 0 t=0)
    (h : ∀ n, HasDerivAt (A n) (rhs (fun i=>A i t) n) t) (n : ℕ) :
    HasDerivAt (fun s=>mass (fun i=>A i s) (n+1))
      (-weight n*((A (n+1) t)^2-(A n t)^2)) t := by
  rw [←finite_mass_balance (fun i=>A i t) h0 n]
  unfold mass fragment
  convert (HasDerivAt.sum (u := range (n+1)) (fun i _=>((h (i+1)).sub (h i)).const_mul (weight i))) using 1
  ext s
  simp only [Finset.sum_apply, Pi.sub_apply]

theorem finite_mass_flux_nonnegative (A : ℕ→ℝ) (h0 : A 0=0)
    (hA : Monotone A) (n : ℕ) : mass (rhs A) (n+1)≤0 := by
  rw [finite_mass_balance A h0 n]
  have h1 : 0≤A n := by rw [←h0]; exact hA (Nat.zero_le n)
  have h2 : A n≤A (n+1) := hA (Nat.le_succ n)
  have h3 : 0≤(A (n+1))^2-(A n)^2 := by nlinarith
  have hw : 0≤weight n := by unfold weight; positivity
  nlinarith [mul_nonneg hw h3]

theorem finite_mass_summation (A : ℕ→ℝ) (h0 : A 0=0) (n : ℕ) :
    mass A (n+1) = (1/2)* ∑ i∈range n, weight i*A (i+1)
      + weight n*A (n+1) := by
  induction n with
  | zero => simp [mass,fragment,weight,h0]
  | succ n ih =>
    unfold mass at *
    rw [sum_range_succ,ih]
    rw [sum_range_succ,weight_succ]
    unfold fragment
    ring

def ratio : ℝ := 1/Real.sqrt 2

theorem ratio_pos : 0<ratio := by
  unfold ratio; positivity

theorem ratio_lt_one : ratio<1 := by
  have h : (1:ℝ)<Real.sqrt 2 := by
    have h1 := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
    have h2 := Real.sqrt_nonneg 2
    nlinarith
  unfold ratio
  apply (div_lt_iff₀ (by positivity)).2
  linarith

theorem ratio_sq : ratio^2=1/2 := by
  unfold ratio
  rw [div_pow,Real.sq_sqrt (by norm_num),one_pow]

def scaled (A : ℕ→ℝ) (n : ℕ) : ℝ := ratio^n * A (n+1)

theorem scaled_fragments (A : ℕ→ℝ) (n : ℕ) :
    ratio^(n+1)*fragment A (n+1) =
      scaled A (n+1)-ratio*scaled A n := by
  unfold scaled fragment
  rw [pow_succ]
  ring

theorem actual_scaled_flux (A : ℕ→ℝ) (n : ℕ) :
    weight (n+1)*((A (n+2))^2-(A (n+1))^2) =
      (scaled A (n+1))^2-(1/2)*(scaled A n)^2 := by
  unfold weight scaled
  have he : (ratio^n)^2=(1/2)^n := by rw [←pow_mul, mul_comm, pow_mul,ratio_sq]
  have he' : (ratio^(n+1))^2=(1/2)^(n+1) := by rw [←pow_mul,mul_comm,pow_mul,ratio_sq]
  rw [mul_pow,mul_pow,he,he',pow_succ]
  ring

theorem mass_tail_bound (A : ℕ→ℝ) (Q : ℝ) (hQ : 0≤Q)
    (hA : ∀ n, 0≤A n) (hscaled : ∀ n, scaled A n≤Q) (m k : ℕ) :
    mass A (m+k)-mass A m ≤ Q*ratio^m/(1-ratio) := by
  have hterm (n : ℕ) : weight n*fragment A n≤Q*ratio^n := by
    have hw : 0≤weight n := by unfold weight; positivity
    have hr : 0≤ratio^n := pow_nonneg ratio_pos.le _
    have he : weight n=ratio^n*ratio^n := by
      unfold weight
      rw [←sq,←pow_mul,mul_comm,pow_mul,ratio_sq]
    rw [he]
    unfold fragment
    have h1 := mul_le_mul_of_nonneg_left (sub_le_self (A (n+1)) (hA n)) hr
    have h2 := mul_le_mul_of_nonneg_left (h1.trans (hscaled n)) hr
    nlinarith
  have hbound : ∀ j, mass A (m+j)-mass A m≤
      Q*ratio^m*(1-ratio^j)/(1-ratio) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have hi := hterm (m+j)
      have he : mass A (m+(j+1))=mass A (m+j)+weight (m+j)*fragment A (m+j) := by
        unfold mass
        rw [←Nat.add_assoc,sum_range_succ]
      rw [he]
      have hd : 0<1-ratio := sub_pos.mpr ratio_lt_one
      apply (le_div_iff₀ hd).2
      have hprev := (le_div_iff₀ hd).1 ih
      have hadd := mul_le_mul_of_nonneg_right hi hd.le
      rw [pow_add] at hadd
      rw [pow_succ]
      nlinarith [hprev,hadd]
  apply (hbound k).trans
  apply (div_le_div_iff_of_pos_right (sub_pos.mpr ratio_lt_one)).2
  have hr : 0≤ratio^k := pow_nonneg ratio_pos.le _
  have hm : 0≤Q*ratio^m := mul_nonneg hQ (pow_nonneg ratio_pos.le _)
  nlinarith [mul_nonneg hm hr]

-- Source equilibrium recurrence is exactly q_{n+1}²−q_n²=q_{n+1}r_{n+1}^{−1}.
def equilibrium : ℕ→ℝ
  | 0 => 1
  | n+1 => (ratio^(n+1)+Real.sqrt ((ratio^(n+1))^2+4*(equilibrium n)^2))/2

theorem equilibrium_pos (n : ℕ) : 0<equilibrium n := by
  cases n with
  | zero => norm_num [equilibrium]
  | succ n =>
    rw [equilibrium]
    exact div_pos (add_pos_of_pos_of_nonneg (pow_pos ratio_pos _) (Real.sqrt_nonneg _)) (by norm_num)

theorem equilibrium_recurrence (n : ℕ) :
    (equilibrium (n+1))^2-(equilibrium n)^2 = equilibrium (n+1)*ratio^(n+1) := by
  rw [equilibrium]
  have hs := Real.sq_sqrt (show 0≤(ratio^(n+1))^2+4*(equilibrium n)^2 by positivity)
  nlinarith

theorem equilibrium_growth (n : ℕ) :
    0≤equilibrium (n+1)-equilibrium n ∧
    equilibrium (n+1)-equilibrium n≤ratio^(n+1) := by
  have h := equilibrium_recurrence n
  have hn := equilibrium_pos n
  have hn' := equilibrium_pos (n+1)
  have hr := pow_pos ratio_pos (n+1)
  have hmono : equilibrium n≤equilibrium (n+1) := by
    by_contra! hh
    have hprod := mul_pos (sub_pos.mpr hh) (add_pos hn hn')
    nlinarith [mul_pos hn' hr]
  refine ⟨sub_nonneg.mpr hmono,?_⟩
  by_contra! hh
  have hp := mul_pos (sub_pos.mpr hh) hn'
  nlinarith [mul_nonneg (sub_nonneg.mpr hmono) hn.le]

theorem equilibrium_monotone : Monotone equilibrium := by
  apply monotone_nat_of_le_succ
  intro n
  linarith [(equilibrium_growth n).1]

theorem equilibrium_bound (n : ℕ) :
    equilibrium n≤1+ratio*(1-ratio^n)/(1-ratio) := by
  induction n with
  | zero => simp [equilibrium]
  | succ n ih =>
    have hg := (equilibrium_growth n).2
    have hd : 0<1-ratio := sub_pos.mpr ratio_lt_one
    have he : ratio*(1-ratio^(n+1))/(1-ratio) =
        ratio*(1-ratio^n)/(1-ratio)+ratio^(n+1) := by
      field_simp [ne_of_gt hd]
      rw [pow_succ]; ring
    rw [he]
    linarith

theorem equilibrium_limit :
    ∃ Q : ℝ, 1≤Q ∧ Q≤1+ratio/(1-ratio) ∧ Tendsto equilibrium atTop (𝓝 Q) := by
  have hbound (n : ℕ) : equilibrium n≤1+ratio/(1-ratio) := by
    apply (equilibrium_bound n).trans
    have hr := pow_nonneg ratio_pos.le n
    have h1 : ratio*(1-ratio^n)≤ratio := by nlinarith [mul_nonneg ratio_pos.le hr]
    linarith [(div_le_div_iff_of_pos_right (sub_pos.mpr ratio_lt_one)).2 h1]
  have hb : BddAbove (range equilibrium) := ⟨_,fun x ⟨n,hn⟩=>hn ▸ hbound n⟩
  refine ⟨⨆ n, equilibrium n,?_,?_,tendsto_atTop_ciSup equilibrium_monotone hb⟩
  · have hh := le_ciSup hb 0
    simpa [equilibrium] using hh
  · exact ciSup_le hbound

-- For a nonnegative scaled cascade, the source ODE and a nonnegative time
-- derivative force the one-sided inter-generation bound.
theorem scaled_gap_from_ode (prev next r speed : ℝ)
    (hp : 0≤prev) (_hn : 0≤next) (hr : 0<r) (hs : 0≤speed)
    (hode : speed=next+r*(prev^2-next^2)) :
    next-prev≤1/r := by
  by_contra! hh
  have hgap : 0<next-prev := by linarith [one_div_pos.mpr hr]
  have hn' : 0<next := by linarith
  have hmul := mul_pos (sub_pos.mpr ((div_lt_iff₀ hr).1 hh)) hn'
  have hmore := mul_nonneg hgap.le hp
  nlinarith [mul_nonneg hr.le hmore]

def envelope (g : ℕ→ℝ) (n : ℕ) : ℝ := g n+ratio^(n+1)/(1-ratio)

theorem envelope_antitone (g : ℕ→ℝ)
    (h : ∀ n, g (n+1)-g n≤ratio^(n+1)) : Antitone (envelope g) := by
  apply antitone_nat_of_succ_le
  intro n
  have hd : 0<1-ratio := sub_pos.mpr ratio_lt_one
  have he : ratio^(n+1)/(1-ratio) =
      ratio^(n+1)+ratio^(n+2)/(1-ratio) := by
    field_simp [ne_of_gt hd]
    rw [show n+2=(n+1)+1 by omega,pow_succ]
    ring
  unfold envelope
  rw [he]
  linarith [h n]

theorem generation_limit (g : ℕ→ℝ) (hg : ∀ n, 0≤g n)
    (h : ∀ n, g (n+1)-g n≤ratio^(n+1)) :
    ∃ G : ℝ, 0≤G ∧ Tendsto g atTop (𝓝 G) ∧
      ∀ n, G≤envelope g n := by
  have hnonneg (n : ℕ) : 0≤envelope g n := by
    unfold envelope
    exact add_nonneg (hg n) (div_nonneg (pow_nonneg ratio_pos.le _) (sub_pos.mpr ratio_lt_one).le)
  have hb : BddBelow (range (envelope g)) := ⟨0,fun x ⟨n,hn⟩=>hn ▸ hnonneg n⟩
  let G := ⨅ n, envelope g n
  have ht : Tendsto (envelope g) atTop (𝓝 G) :=
    tendsto_atTop_ciInf (envelope_antitone g h) hb
  have hpow : Tendsto (fun n : ℕ=>ratio^(n+1)) atTop (𝓝 0) := by
    have ht' := tendsto_pow_atTop_nhds_zero_of_lt_one ratio_pos.le ratio_lt_one
    simpa [pow_succ] using ht'.mul_const ratio
  have htail : Tendsto (fun n : ℕ=>ratio^(n+1)/(1-ratio)) atTop (𝓝 0) := by
    simpa using hpow.div_const (1-ratio)
  have hlim : Tendsto g atTop (𝓝 G) := by
    convert ht.sub htail using 1
    · ext n; simp [envelope]
    · simp
  refine ⟨G,?_,hlim,fun n=>ciInf_le hb n⟩
  exact le_ciInf hnonneg

theorem fragment_generation_limit (A : ℕ→ℝ) (G : ℝ)
    (h : Tendsto (scaled A) atTop (𝓝 G)) :
    Tendsto (fun n : ℕ=>ratio^(n+1)*fragment A (n+1)) atTop (𝓝 ((1-ratio)*G)) := by
  have hshift : Tendsto (fun n=>scaled A (n+1)) atTop (𝓝 G) :=
    h.comp (tendsto_add_atTop_nat 1)
  have hsub := hshift.sub (h.const_mul ratio)
  convert hsub using 1
  · ext n; exact scaled_fragments A n
  · ring

theorem flux_generation_limit (A : ℕ→ℝ) (G : ℝ)
    (h : Tendsto (scaled A) atTop (𝓝 G)) :
    Tendsto (fun n : ℕ=>weight (n+1)*((A (n+2))^2-(A (n+1))^2))
      atTop (𝓝 (G^2/2)) := by
  have hshift : Tendsto (fun n=>scaled A (n+1)) atTop (𝓝 G) :=
    h.comp (tendsto_add_atTop_nat 1)
  have hsub := (hshift.pow 2).sub ((h.pow 2).const_mul (1/2:ℝ))
  convert hsub using 1
  · ext n; exact actual_scaled_flux A n
  · ring

-- A quantitative time propagation theorem using the actual scalar ODE.
theorem propagate_one (prev next : ℝ→ℝ) (r a b H L : ℝ)
    (hr : 0<r) (ha : a≤b) (hH : L<H) (hL : 0≤L)
    (hp : ∀ t∈Icc a b, H≤prev t)
    (hn : ∀ t∈Icc a b, 0≤next t)
    (hm : MonotoneOn next (Icc a b))
    (hd : ∀ t∈Icc a b, HasDerivAt next (next t+r*((prev t)^2-(next t)^2)) t)
    (hclock : L≤r*(H^2-L^2)*(b-a)) :
    L≤next b := by
  by_contra! ht
  have hb : b∈Icc a b := ⟨ha,le_rfl⟩
  have hbound (t : ℝ) (ht' : t∈Icc a b) :
      r*(H^2-L^2)≤deriv next t := by
    rw [(hd t ht').deriv]
    have h1 : 0≤H := by linarith
    have h2 : H≤prev t := hp t ht'
    have h3 : 0≤next t := hn t ht'
    have h4 : next t≤L := (hm ht' hb ht'.2).trans ht.le
    have hp2 : H^2≤(prev t)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr h2) (add_nonneg h1 (h1.trans h2))]
    have hn2 : (next t)^2≤L^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr h4) (add_nonneg h3 hL)]
    have hmul := mul_le_mul_of_nonneg_left (sub_le_sub hp2 hn2) hr.le
    linarith
  have hc : ContinuousOn next (Icc a b) := fun t ht'=>(hd t ht').continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ next (interior (Icc a b)) :=
    fun t ht'=>(hd t (interior_subset ht')).differentiableAt.differentiableWithinAt
  have hg := (convex_Icc a b).mul_sub_le_image_sub_of_le_deriv hc hdiff
      (fun t ht'=>hbound t (interior_subset ht')) a ⟨le_rfl,ha⟩ b hb ha
  linarith [hn a ⟨le_rfl,ha⟩]

-- All finite descendants propagate along arbitrary chosen target and clock arrays.
theorem finite_propagation (g : ℕ→ℝ→ℝ) (r : ℕ→ℝ)
    (clock target : ℕ→ℝ) (N : ℕ)
    (hr : ∀ n,0<r n) (hc : Monotone clock)
    (ht : ∀ n,0≤target n ∧ target (n+1)<target n)
    (hg : ∀ n t,clock 0≤t→0≤g n t) (hm : ∀ n,MonotoneOn (g n) (Ici (clock 0)))
    (hd : ∀ n t,clock 0≤t→HasDerivAt (g (n+1))
      (g (n+1) t+r (n+1)*((g n t)^2-(g (n+1) t)^2)) t)
    (hclock : ∀ n,target (n+1)≤r (N+n+1)*((target n)^2-(target (n+1))^2)*
      (clock (n+1)-clock n))
    (hstart : target 0≤g N (clock 0)) :
    ∀ n,target n≤g (N+n) (clock n) := by
  intro n
  induction n with
  | zero => simpa using hstart
  | succ n ih =>
    rw [←Nat.add_assoc]
    have hc0 : clock 0≤clock n := hc (Nat.zero_le n)
    have hcb (t : ℝ) (ht' : t∈Icc (clock n) (clock (n+1))) : clock 0≤t := hc0.trans ht'.1
    exact propagate_one (g (N+n)) (g (N+n+1)) (r (N+n+1))
      (clock n) (clock (n+1)) (target n) (target (n+1))
      (hr _) (hc (Nat.le_succ n)) (ht n).2 (ht (n+1)).1
      (fun t hm'=>ih.trans (hm _ hc0 (hcb t hm') hm'.1))
      (fun t ht'=>hg _ _ (hcb t ht')) ((hm _).mono (fun t ht'=>hcb t ht'))
      (fun t ht'=>hd _ _ (hcb t ht')) (hclock n)

-- A common finite terminal time and convergence of targets prove positive
-- generation-limit transmission, not just each finite level separately.
theorem limit_propagation (g : ℕ→ℝ→ℝ) (r : ℕ→ℝ)
    (clock target : ℕ→ℝ) (N : ℕ) (b H G : ℝ)
    (hr : ∀ n,0<r n) (hc : Monotone clock) (hcb : ∀ n,clock n≤b)
    (ht : ∀ n,0≤target n ∧ target (n+1)<target n)
    (hg : ∀ n t,clock 0≤t→0≤g n t) (hm : ∀ n,MonotoneOn (g n) (Ici (clock 0)))
    (hd : ∀ n t,clock 0≤t→HasDerivAt (g (n+1))
      (g (n+1) t+r (n+1)*((g n t)^2-(g (n+1) t)^2)) t)
    (hclock : ∀ n,target (n+1)≤r (N+n+1)*((target n)^2-(target (n+1))^2)*
      (clock (n+1)-clock n))
    (hstart : target 0≤g N (clock 0))
    (htlim : Tendsto target atTop (𝓝 H))
    (hglim : Tendsto (fun n=>g n b) atTop (𝓝 G)) : H≤G := by
  have hshift : Tendsto (fun n=>g (N+n) b) atTop (𝓝 G) := by
    simpa [Nat.add_comm] using hglim.comp (tendsto_add_atTop_nat N)
  exact le_of_tendsto_of_tendsto' htlim hshift (fun n=>
    (finite_propagation g r clock target N hr hc ht hg hm hd hclock hstart n).trans
      (hm _ (hc (Nat.zero_le n)) ((hc (Nat.zero_le n)).trans (hcb n)) (hcb n)))

-- Explicit geometric schedules for the source's propagation argument.
def geometricTarget (H eps q : ℝ) (n : ℕ) : ℝ :=
  H*(1-eps+eps*q^n)

def clockStep (N : ℕ) (H eps q : ℝ) : ℝ :=
  ratio^(N+1)/(2*(1-eps)*eps*H*(1-q))

def geometricClock (a : ℝ) (N : ℕ) (H eps q : ℝ) (n : ℕ) : ℝ :=
  a+clockStep N H eps q*(1-(ratio/q)^n)/(1-ratio/q)

def clockEnd (a : ℝ) (N : ℕ) (H eps q : ℝ) : ℝ :=
  a+clockStep N H eps q/(1-ratio/q)

theorem geometric_target_properties (H eps q : ℝ) (hH : 0<H)
    (he0 : 0<eps) (he1 : eps<1) (hq0 : 0<q) (hq1 : q<1) :
    geometricTarget H eps q 0=H ∧
    (∀ n,0≤geometricTarget H eps q n ∧
      geometricTarget H eps q (n+1)<geometricTarget H eps q n) ∧
    Tendsto (geometricTarget H eps q) atTop (𝓝 ((1-eps)*H)) := by
  refine ⟨by simp [geometricTarget],?_,?_⟩
  · intro n
    have hp := pow_pos hq0 n
    have hbase : 0<1-eps := sub_pos.mpr he1
    have hgap : 0<H*eps*(1-q)*q^n := mul_pos (mul_pos (mul_pos hH he0) (sub_pos.mpr hq1)) hp
    constructor
    · unfold geometricTarget
      exact mul_nonneg hH.le (add_nonneg hbase.le (mul_nonneg he0.le hp.le))
    · unfold geometricTarget
      rw [pow_succ]
      nlinarith
  · have hpow := tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1
    have hlim := (tendsto_const_nhds (x:=1-eps)).add (hpow.const_mul eps)
    simpa only [geometricTarget,mul_zero,add_zero,mul_comm] using hlim.const_mul H

theorem geometric_clock_properties (a : ℝ) (N : ℕ) (H eps q : ℝ) (hH : 0<H)
    (he0 : 0<eps) (he1 : eps<1) (hq0 : ratio<q) (hq1 : q<1) :
    geometricClock a N H eps q 0=a ∧ Monotone (geometricClock a N H eps q) ∧
    (∀ n,geometricClock a N H eps q n≤clockEnd a N H eps q) ∧
    (∀ n,geometricClock a N H eps q (n+1)-geometricClock a N H eps q n=
      clockStep N H eps q*(ratio/q)^n) := by
  have hqp : 0<q := ratio_pos.trans hq0
  have hρ : 0<ratio/q := div_pos ratio_pos hqp
  have hρ1 : ratio/q<1 := (div_lt_one hqp).2 hq0
  have hd : 0<1-ratio/q := sub_pos.mpr hρ1
  have hstep : 0<clockStep N H eps q := by
    unfold clockStep
    exact div_pos (pow_pos ratio_pos _) (mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) (sub_pos.mpr he1)) he0) hH) (sub_pos.mpr hq1))
  have hdiff (n : ℕ) : geometricClock a N H eps q (n+1)-geometricClock a N H eps q n=
      clockStep N H eps q*(ratio/q)^n := by
    unfold geometricClock
    rw [pow_succ]
    field_simp [ne_of_gt hd, ne_of_gt hqp, ne_of_gt (sub_pos.mpr hq0)]
    ring
  refine ⟨by simp [geometricClock],?_,?_,hdiff⟩
  · apply monotone_nat_of_le_succ
    intro n
    linarith [hdiff n,mul_nonneg hstep.le (pow_nonneg hρ.le n)]
  · intro n
    unfold geometricClock clockEnd
    have hx : clockStep N H eps q * (1-(ratio/q)^n)≤clockStep N H eps q := by
      nlinarith [mul_nonneg hstep.le (pow_nonneg hρ.le n)]
    linarith [(div_le_div_iff_of_pos_right hd).2 hx]

theorem geometric_clock_suffices (a : ℝ) (N : ℕ) (H eps q : ℝ) (hH : 0<H)
    (he0 : 0<eps) (he1 : eps<1) (hq0 : ratio<q) (hq1 : q<1) (n : ℕ) :
    geometricTarget H eps q (n+1) ≤ (1/ratio^(N+n+1))*
      ((geometricTarget H eps q n)^2-(geometricTarget H eps q (n+1))^2)*
      (geometricClock a N H eps q (n+1)-geometricClock a N H eps q n) := by
  have hqp : 0<q := ratio_pos.trans hq0
  have hp : 0<ratio^ (N+n+1) := pow_pos ratio_pos _
  have hd : 0<2*(1-eps)*eps*H*(1-q) := by
    exact mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) (sub_pos.mpr he1)) he0) hH) (sub_pos.mpr hq1)
  have hstep : 0<clockStep N H eps q := by
    unfold clockStep; exact div_pos (pow_pos ratio_pos _) hd
  have hgap : geometricTarget H eps q n-geometricTarget H eps q (n+1)=
      H*eps*(1-q)*q^n := by
    unfold geometricTarget
    rw [pow_succ]; ring
  have hlow (i : ℕ) : H*(1-eps)≤geometricTarget H eps q i := by
    unfold geometricTarget
    have h := mul_nonneg hH.le (mul_nonneg he0.le (pow_nonneg hqp.le i))
    nlinarith
  have hhi : geometricTarget H eps q (n+1)≤H := by
    unfold geometricTarget
    have hpow : q^(n+1)≤1 := pow_le_one₀ hqp.le hq1.le
    have h := mul_nonneg (mul_nonneg hH.le he0.le) (sub_nonneg.mpr hpow)
    nlinarith
  have hsq : 2*H*(1-eps)*(H*eps*(1-q)*q^n)≤
      (geometricTarget H eps q n)^2-(geometricTarget H eps q (n+1))^2 := by
    have hgap0 : 0≤H*eps*(1-q)*q^n :=
      mul_nonneg (mul_nonneg (mul_nonneg hH.le he0.le) (sub_pos.mpr hq1).le) (pow_nonneg hqp.le _)
    have hmul := mul_le_mul_of_nonneg_right (add_le_add (hlow n) (hlow (n+1))) hgap0
    rw [←hgap] at hmul
    rw [←hgap]
    nlinarith
  rw [(geometric_clock_properties a N H eps q hH he0 he1 hq0 hq1).2.2.2 n]
  have hcomp : H = (1/ratio^(N+n+1))*
      (2*H*(1-eps)*(H*eps*(1-q)*q^n))*(clockStep N H eps q*(ratio/q)^n) := by
    unfold clockStep
    rw [div_pow,show N+n+1=(N+1)+n by omega,pow_add]
    field_simp [ne_of_gt hp,ne_of_gt hqp,ne_of_gt ratio_pos,ne_of_gt hH,ne_of_gt he0,
      ne_of_gt (sub_pos.mpr he1),ne_of_gt (sub_pos.mpr hq1)]
  apply hhi.trans
  nth_rw 1 [hcomp]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hsq (by positivity))
    (mul_nonneg hstep.le (pow_nonneg (div_pos ratio_pos hqp).le _))

-- Exact source propagation at positive times, with its geometric finite clock.
theorem explicit_limit_propagation (g : ℕ→ℝ→ℝ) (N : ℕ) (a b H eps q G : ℝ)
    (hH : 0<H) (he0 : 0<eps) (he1 : eps<1)
    (hq0 : ratio<q) (hq1 : q<1)
    (hg : ∀ n t,a≤t→0≤g n t)
    (hm : ∀ n,MonotoneOn (g n) (Ici a))
    (hd : ∀ n t,a≤t→HasDerivAt (g (n+1))
      (g (n+1) t+(1/ratio^(n+1))*((g n t)^2-(g (n+1) t)^2)) t)
    (hstart : H≤g N a)
    (hend : clockEnd a N H eps q≤b)
    (hglim : Tendsto (fun n=>g n b) atTop (𝓝 G)) :
    (1-eps)*H≤G := by
  obtain ⟨ht0,ht,htlim⟩ := geometric_target_properties H eps q hH he0 he1
    (ratio_pos.trans hq0) hq1
  obtain ⟨hc0,hc,hcb,_⟩ := geometric_clock_properties a N H eps q hH he0 he1 hq0 hq1
  apply limit_propagation g (fun n=>1/ratio^n) (geometricClock a N H eps q)
    (geometricTarget H eps q) N b ((1-eps)*H) G
    (fun n=>one_div_pos.mpr (pow_pos ratio_pos _)) hc (fun n=>(hcb n).trans hend) ht
  · simpa only [hc0] using hg
  · simpa only [hc0] using hm
  · simpa only [hc0] using hd
  · exact geometric_clock_suffices a N H eps q hH he0 he1 hq0 hq1
  · simpa only [ht0,hc0] using hstart
  · exact htlim
  · exact hglim

-- From arbitrarily large unscaled values at critical time, strictly positive
-- order parameter reaches every later time. This is the actual source threshold
-- propagation mechanism, conditional on cascade positivity/monotonicity/ODE.
theorem postcritical_positive (g : ℕ→ℝ→ℝ) (a b G : ℝ)
    (hab : a<b)
    (hg : ∀ n t,a≤t→0≤g n t)
    (hm : ∀ n,MonotoneOn (g n) (Ici a))
    (hd : ∀ n t,a≤t→HasDerivAt (g (n+1))
      (g (n+1) t+(1/ratio^(n+1))*((g n t)^2-(g (n+1) t)^2)) t)
    (hdiv : ∀ K : ℝ, ∃ N : ℕ,K<g N a/ratio^N)
    (hlim : Tendsto (fun n=>g n b) atTop (𝓝 G)) : 0<G := by
  let q : ℝ := (1+ratio)/2
  have hq0 : ratio<q := by dsimp [q]; linarith [ratio_lt_one]
  have hq1 : q<1 := by dsimp [q]; linarith [ratio_lt_one]
  have hqp : 0<q := ratio_pos.trans hq0
  let C : ℝ := ratio/(2*(1-(1/2:ℝ))*(1/2)*(1-q)*(1-ratio/q))
  have hD : 0<1-ratio/q := sub_pos.mpr ((div_lt_one hqp).2 hq0)
  have hC : 0<C := by
    dsimp [C]
    exact div_pos ratio_pos (mul_pos (mul_pos (by norm_num) (sub_pos.mpr hq1)) hD)
  obtain ⟨N,hN⟩ := hdiv (C/(b-a))
  let H := g N a
  have hR : 0<ratio^N := pow_pos ratio_pos _
  have hB : 0<b-a := sub_pos.mpr hab
  have hH : 0<H := by
    have hpos : 0<g N a/ratio^N := (div_pos hC hB).trans hN
    exact (div_pos_iff_of_pos_right hR).mp hpos
  have hend : clockEnd a N H (1/2) q≤b := by
    have he : clockEnd a N H (1/2) q=a+C/(H/ratio^N) := by
      unfold clockEnd clockStep C
      rw [pow_succ]
      field_simp [ne_of_gt hH,ne_of_gt hR,ne_of_gt hD,ne_of_gt (sub_pos.mpr hq1)]
    have hp : 0<H/ratio^N := div_pos hH hR
    have h1 : C≤(b-a)*(H/ratio^N) := by
      have ht := (div_lt_iff₀ hB).mp hN
      dsimp [H] at *
      nlinarith
    have h2 := (div_le_iff₀ hp).2 h1
    rw [he]
    linarith
  have hG := explicit_limit_propagation g N a b H (1/2) q G hH
    (by norm_num) (by norm_num) hq0 hq1 hg hm hd le_rfl hend hlim
  nlinarith

#print axioms weight_succ
#print axioms actual_source_gain_loss
#print axioms finite_mass_balance
#print axioms finite_mass_derivative
#print axioms finite_mass_flux_nonnegative
#print axioms finite_mass_summation
#print axioms ratio_pos
#print axioms ratio_lt_one
#print axioms ratio_sq
#print axioms scaled_fragments
#print axioms actual_scaled_flux
#print axioms mass_tail_bound
#print axioms equilibrium_pos
#print axioms equilibrium_recurrence
#print axioms equilibrium_growth
#print axioms equilibrium_monotone
#print axioms equilibrium_bound
#print axioms equilibrium_limit
#print axioms scaled_gap_from_ode
#print axioms envelope_antitone
#print axioms generation_limit
#print axioms fragment_generation_limit
#print axioms flux_generation_limit
#print axioms propagate_one
#print axioms finite_propagation
#print axioms limit_propagation
#print axioms geometric_target_properties
#print axioms geometric_clock_properties
#print axioms geometric_clock_suffices
#print axioms explicit_limit_propagation
#print axioms postcritical_positive

end FragmentCascade
