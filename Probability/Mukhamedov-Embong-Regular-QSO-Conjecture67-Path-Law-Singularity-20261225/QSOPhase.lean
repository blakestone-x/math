import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QSO
noncomputable section
open Filter Topology
open scoped BigOperators

def f (s : ℝ) : ℝ := (24/25)*(1-s)^2+(3/25)*s*(1-s)+(4/25)*s^2
def h (z : ℝ) : ℝ := -z+z^2
def g (z : ℝ) : ℝ := z-2*z^3+z^4
def fac (z : ℝ) : ℝ := 1-z^2*(2-z)

def iter (F : ℝ→ℝ) (x : ℝ) : ℕ→ℝ
  | 0 => x
  | n+1 => F (iter F x n)

def valid (z : ℝ) : Prop := -(2/5:ℝ)≤z ∧ z≤3/5

theorem centered (s : ℝ) : f s-2/5=h (s-2/5) := by unfold f h; ring

theorem double (z : ℝ) : h (h z)=g z := by unfold h g; ring

theorem g_factor (z : ℝ) : g z=z*fac z := by unfold g fac; ring

theorem h_valid {z : ℝ} (hz : valid z) : valid (h z) := by
  obtain ⟨hlo,hhi⟩ := hz
  unfold valid h
  constructor
  · nlinarith [sq_nonneg (z-1/2)]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hhi) (by linarith : 0≤z+2/5)]

theorem g_valid {z : ℝ} (hz : valid z) : valid (g z) := by
  rw [← double]
  exact h_valid (h_valid hz)

theorem fac_bounds {z : ℝ} (hz : valid z) : 0<fac z ∧ fac z≤1 := by
  obtain ⟨hl,hu⟩ := hz
  have ha : z^2≤9/25 := by
    nlinarith [mul_nonneg (by linarith : 0≤z+3/5) (by linarith : 0≤3/5-z)]
  have h2 : 0≤2-z := by linarith
  have hb : 2-z≤12/5 := by linarith
  have hmul := mul_le_mul ha hb h2 (by norm_num : (0:ℝ)≤9/25)
  unfold fac
  constructor
  · nlinarith
  · linarith [mul_nonneg (sq_nonneg z) h2]

theorem fac_strict {z : ℝ} (hz : valid z) (h0 : z≠0) : fac z<1 := by
  have hu := hz.2
  have hp : 0<z^2*(2-z) := mul_pos (sq_pos_of_ne_zero h0) (by linarith)
  unfold fac; linarith

theorem g_pos {z : ℝ} (hz : valid z) (h0 : 0<z) : 0<g z := by
  rw [g_factor]
  exact mul_pos h0 (fac_bounds hz).1

theorem g_neg {z : ℝ} (hz : valid z) (h0 : z<0) : g z<0 := by
  rw [g_factor]
  exact mul_neg_of_neg_of_pos h0 (fac_bounds hz).1

theorem h_sign {z : ℝ} (hz : valid z) (h0 : z≠0) : z*h z<0 := by
  have hhi := hz.2
  unfold h
  have hmul := mul_pos (sq_pos_of_ne_zero h0) (show 0<1-z by linarith)
  nlinarith

theorem g_shrink {z : ℝ} (hz : valid z) (h0 : z≠0) : |g z| < |z| := by
  rw [g_factor,abs_mul,abs_of_pos (fac_bounds hz).1]
  have ha : 0 < |z| := abs_pos.mpr h0
  have hh := mul_lt_mul_of_pos_left (fac_strict hz h0) ha
  simpa using hh

theorem iter_g_valid {z : ℝ} (hz : valid z) (n : ℕ) : valid (iter g z n) := by
  induction n with
  | zero => exact hz
  | succ n ih => exact g_valid ih

theorem iter_g_ne_zero {z : ℝ} (hz : valid z) (h0 : z≠0) (n : ℕ) :
    iter g z n≠0 := by
  induction n with
  | zero => exact h0
  | succ n ih =>
    rw [iter,g_factor]
    exact mul_ne_zero ih (fac_bounds (iter_g_valid hz n)).1.ne'

theorem iter_g_pos {z : ℝ} (hz : valid z) (hp : 0<z) (n : ℕ) : 0 < iter g z n := by
  induction n with
  | zero => exact hp
  | succ n ih => exact g_pos (iter_g_valid hz n) ih

theorem iter_g_neg {z : ℝ} (hz : valid z) (hp : z<0) (n : ℕ) : iter g z n < 0 := by
  induction n with
  | zero => exact hp
  | succ n ih => exact g_neg (iter_g_valid hz n) ih

def q (z : ℝ) : ℝ := 1/z^2

def defect (z : ℝ) : ℝ := (2-z)*(2-z^2*(2-z))/(fac z)^2

theorem q_difference {z : ℝ} (hz : valid z) (h0 : z≠0) :
    q (g z)-q z=defect z := by
  have hf : fac z≠0 := (fac_bounds hz).1.ne'
  unfold q defect
  rw [g_factor,mul_pow]
  field_simp
  unfold fac
  ring

theorem defect_lower {z : ℝ} (hz : valid z) : 1≤defect z := by
  have ⟨hl,hu⟩ := hz
  have hf := fac_bounds hz
  have hf' : 0<(fac z)^2 := sq_pos_of_pos hf.1
  have hfd : (fac z)^2≤1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hf.2) (by linarith : 0≤1+fac z)]
  have ha : 1≤2-z := by linarith
  have hb : 1≤2-z^2*(2-z) := by unfold fac at hf; linarith
  have hmul := mul_le_mul ha hb (by norm_num : (0:ℝ)≤1) (by linarith : 0≤2-z)
  unfold defect
  apply (le_div_iff₀ hf').2
  nlinarith

theorem q_growth {z : ℝ} (hz : valid z) (h0 : z≠0) (n : ℕ) :
    (n:ℝ)+q z≤q (iter g z n) := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    have hd := q_difference (iter_g_valid hz n) (iter_g_ne_zero hz h0 n)
    have hl := defect_lower (iter_g_valid hz n)
    rw [Nat.cast_succ,iter]
    linarith

theorem iter_g_tends_zero {z : ℝ} (hz : valid z) :
    Tendsto (iter g z) atTop (𝓝 0) := by
  by_cases h0 : z=0
  · subst z
    have hz : ∀ n, iter g 0 n=0 := by
      intro n; induction n with
      | zero => rfl
      | succ n ih => rw [iter,ih]; norm_num [g]
    exact tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (hz n).symm))
  · have hq : Tendsto (fun n => q (iter g z n)) atTop atTop := by
      apply tendsto_atTop_mono (q_growth hz h0)
      -- tendsto nat+constant, prove via monotone domination or direct
      exact (tendsto_natCast_atTop_atTop (R:=ℝ)).atTop_add tendsto_const_nhds
    have hinv := hq.inv_tendsto_atTop
    have hsq : Tendsto (fun n => (iter g z n)^2) atTop (𝓝 0) := by
      apply hinv.congr' (Eventually.of_forall _)
      intro n
      change (q (iter g z n))⁻¹=(iter g z n)^2
      unfold q
      simp
    have hAbs := hsq.sqrt
    have hNorm : Tendsto (fun n => ‖iter g z n-0‖) atTop (𝓝 0) := by
      simpa only [Real.sqrt_zero,Real.sqrt_sq_eq_abs,Real.norm_eq_abs,sub_zero] using hAbs
    exact tendsto_iff_norm_sub_tendsto_zero.mpr hNorm

theorem defect_tends_four {z : ℝ} (hz : valid z) :
    Tendsto (fun n => defect (iter g z n)) atTop (𝓝 4) := by
  have h0 := iter_g_tends_zero hz
  have hc : ContinuousAt defect 0 := by
    unfold defect fac
    fun_prop (disch := norm_num)
  have h := hc.tendsto.comp h0
  norm_num [Function.comp_def,defect,fac] at h ⊢
  exact h

theorem q_telescope {z : ℝ} (hz : valid z) (h0 : z≠0) (n : ℕ) :
    (∑ i ∈ Finset.range n, defect (iter g z i)) = q (iter g z n)-q z := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,iter,← q_difference (iter_g_valid hz n) (iter_g_ne_zero hz h0 n)]
    ring

theorem q_average {z : ℝ} (hz : valid z) (h0 : z≠0) :
    Tendsto (fun n : ℕ => q (iter g z n)/(n:ℝ)) atTop (𝓝 4) := by
  have hC := (defect_tends_four hz).cesaro
  have hI := (tendsto_natCast_atTop_atTop (R:=ℝ)).inv_tendsto_atTop
  have hI' : Tendsto (fun n : ℕ => (n:ℝ)⁻¹*q z) atTop (𝓝 0) := by
    simpa only [zero_mul] using hI.mul_const (q z)
  have hS := hC.add hI'
  rw [add_zero] at hS
  apply hS.congr' (Eventually.of_forall _)
  intro n
  rw [q_telescope hz h0]
  ring

theorem sharp_even_squared {z : ℝ} (hz : valid z) (h0 : z≠0) :
    Tendsto (fun n : ℕ => (n:ℝ)*(iter g z n)^2) atTop (𝓝 (1/4:ℝ)) := by
  have h := (q_average hz h0).inv₀ (by norm_num : (4:ℝ)≠0)
  apply (show Tendsto _ atTop (𝓝 (1/4:ℝ)) from by simpa only [one_div] using h).congr'
    (Eventually.of_forall _)
  intro n
  have hne := iter_g_ne_zero hz h0 n
  unfold q
  rw [inv_div,div_div_eq_mul_div]
  simp


theorem iter_h_even (z : ℝ) (n : ℕ) : iter h z (2*n)=iter g z n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show 2*(n+1)=2*n+1+1 by omega,iter,iter,ih,double,iter]

theorem iter_h_odd (z : ℝ) (n : ℕ) : iter h z (2*n+1)=h (iter g z n) := by rw [iter,iter_h_even]

theorem h_continuous : Continuous h := by unfold h; fun_prop

theorem iter_h_tends_zero {z : ℝ} (hz : valid z) : Tendsto (iter h z) atTop (𝓝 0) := by
  have he : Tendsto (fun n => iter h z (2*n)) atTop (𝓝 0) := by
    simpa only [iter_h_even] using iter_g_tends_zero hz
  have ho : Tendsto (fun n => iter h z (2*n+1)) atTop (𝓝 0) := by
    have hh := h_continuous.continuousAt.tendsto.comp (iter_g_tends_zero hz)
    simpa [Function.comp_def,iter_h_odd,h] using hh
  rw [Metric.tendsto_atTop] at he ho ⊢
  intro ε hε
  obtain ⟨Ne,hNe⟩ := he ε hε
  obtain ⟨No,hNo⟩ := ho ε hε
  refine ⟨2*(max Ne No)+1,?_⟩
  intro n hn
  have hq : max Ne No≤n/2 := by omega
  have hdecomp : n=2*(n/2)+n%2 := by omega
  by_cases hp : n%2=0
  · have h := hNe (n/2) (le_trans (le_max_left _ _) hq)
    have hh : n=2*(n/2) := by omega
    rwa [← hh] at h
  · have h := hNo (n/2) (le_trans (le_max_right _ _) hq)
    have hh : n=2*(n/2)+1 := by omega
    rwa [← hh] at h

theorem iter_f_centered (s : ℝ) (n : ℕ) : iter f s n-2/5=iter h (s-2/5) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter,centered,ih,iter]

/-- Every initial probability, including simplex endpoints, converges to the
same interior fixed point. This is the exact two-state example. -/
theorem global_regularity {s : ℝ} (hlo : 0≤s) (hhi : s≤1) :
    Tendsto (iter f s) atTop (𝓝 (2/5:ℝ)) := by
  have hz : valid (s-2/5) := by unfold valid; constructor <;> linarith
  have h0 := iter_h_tends_zero hz
  have hT := h0.add_const (2/5:ℝ)
  rw [zero_add] at hT
  exact hT.congr' (Eventually.of_forall (fun n => by rw [← iter_f_centered]; ring))

theorem unique_fixed_point {s : ℝ} (hlo : 0≤s) (hhi : s≤1) (hs : f s=s) : s=2/5 := by
  have hT := global_regularity hlo hhi
  have hh : ∀ n, iter f s n=s := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => rw [iter,ih,hs]
  have hT2 : Tendsto (iter f s) atTop (𝓝 s) :=
    tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (hh n).symm))
  exact tendsto_nhds_unique hT2 hT

theorem sharp_even_abs {z : ℝ} (hz : valid z) (h0 : z≠0) :
    Tendsto (fun n : ℕ => Real.sqrt (n:ℝ) * |iter g z n|) atTop (𝓝 (1/2:ℝ)) := by
  have hh := (sharp_even_squared hz h0).sqrt
  have he : Real.sqrt (1/4:ℝ)=1/2 := by
    rw [show (1/4:ℝ)=(1/2)^2 by norm_num,Real.sqrt_sq_eq_abs]
    norm_num
  rw [he] at hh
  exact hh.congr' (Eventually.of_forall (fun n => by
    rw [Real.sqrt_mul (show 0≤(n:ℝ) by positivity),Real.sqrt_sq_eq_abs]))

theorem sharp_positive {z : ℝ} (hz : valid z) (h0 : 0<z) :
    Tendsto (fun n : ℕ => Real.sqrt (n:ℝ)*iter g z n) atTop (𝓝 (1/2:ℝ)) := by
  exact (sharp_even_abs hz h0.ne').congr' (Eventually.of_forall (fun n => by
    rw [abs_of_pos (iter_g_pos hz h0 n)]))

theorem sharp_negative {z : ℝ} (hz : valid z) (h0 : z<0) :
    Tendsto (fun n : ℕ => Real.sqrt (n:ℝ)*iter g z n) atTop (𝓝 (-1/2:ℝ)) := by
  have hh := (sharp_even_abs hz h0.ne).neg
  rw [show -(1/2:ℝ)=-1/2 by ring] at hh
  exact hh.congr' (Eventually.of_forall (fun n => by
    rw [abs_of_neg (iter_g_neg hz h0 n)]; ring))

theorem transition_rows_uniform {s : ℝ} (hlo : 0≤s) (hhi : s≤1) :
    (1/25:ℝ)≤24/25-9/10*s ∧ 24/25-9/10*s≤24/25 ∧
    (1/25:ℝ)≤3/50+1/10*s ∧ 3/50+1/10*s≤24/25 := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith


theorem even_odd_limit (u : ℕ→ℝ) (L : ℝ)
    (he : Tendsto (fun n => u (2*n)) atTop (𝓝 L))
    (ho : Tendsto (fun n => u (2*n+1)) atTop (𝓝 L)) :
    Tendsto u atTop (𝓝 L) := by
  rw [Metric.tendsto_atTop] at he ho ⊢
  intro ε hε
  obtain ⟨Ne,hNe⟩ := he ε hε
  obtain ⟨No,hNo⟩ := ho ε hε
  refine ⟨2*(max Ne No)+1,?_⟩
  intro n hn
  have hq : max Ne No≤n/2 := by omega
  by_cases hp : n%2=0
  · have h := hNe (n/2) (le_trans (le_max_left _ _) hq)
    have hh : n=2*(n/2) := by omega
    rwa [← hh] at h
  · have h := hNo (n/2) (le_trans (le_max_right _ _) hq)
    have hh : n=2*(n/2)+1 := by omega
    rwa [← hh] at h

theorem opposite_even_difference {z w : ℝ} (hz : valid z) (hw : valid w)
    (hp : 0<z) (hn : w<0) :
    Tendsto (fun n : ℕ => (n:ℝ)*(iter g z n-iter g w n)^2) atTop (𝓝 1) := by
  have h := (sharp_positive hz hp).sub (sharp_negative hw hn)
  have h' := h.pow 2
  norm_num at h'
  refine h'.congr' (Eventually.of_forall (fun n => ?_))
  rw [← mul_sub,mul_pow,Real.sq_sqrt (show 0≤(n:ℝ) by positivity)]

/-- Lifts the squared even difference asymptotic to every original time.
The exact odd difference factor is z+w-1 and tends to -1. -/
theorem lift_even_difference {z w C : ℝ} (hz : valid z) (hw : valid w)
    (hC : Tendsto (fun n : ℕ => (n:ℝ)*(iter g z n-iter g w n)^2) atTop (𝓝 C)) :
    Tendsto (fun n : ℕ => (n:ℝ)*(iter h z n-iter h w n)^2) atTop (𝓝 (2*C)) := by
  apply even_odd_limit
  · have h := hC.const_mul 2
    refine h.congr' (Eventually.of_forall (fun n => ?_))
    simp only [iter_h_even,Nat.cast_mul,Nat.cast_ofNat]
    ring
  · have hzlim := iter_g_tends_zero hz
    have hwlim := iter_g_tends_zero hw
    have hfac := ((hzlim.add hwlim).sub_const 1).pow 2
    norm_num at hfac
    have hinv := (tendsto_natCast_atTop_atTop (R:=ℝ)).inv_tendsto_atTop
    have hscale := hinv.const_add 2
    rw [add_zero] at hscale
    have hh := (hscale.mul hC).mul hfac
    rw [mul_one] at hh
    refine hh.congr' ?_
    filter_upwards [Ici_mem_atTop 1] with n hn
    change 1≤n at hn
    have hn0 : (n:ℝ)≠0 := by exact_mod_cast (show n≠0 by omega)
    simp only [iter_h_odd,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one]
    change ((2+(n:ℝ)⁻¹)*((n:ℝ)*(iter g z n-iter g w n)^2))*
      (iter g z n+iter g w n-1)^2 =
      (2*(n:ℝ)+1)*(h (iter g z n)-h (iter g w n))^2
    unfold h
    field_simp
    ring

theorem opposite_phase_difference {z w : ℝ} (hz : valid z) (hw : valid w)
    (hp : 0<z) (hn : w<0) :
    Tendsto (fun n : ℕ => (n:ℝ)*(iter h z n-iter h w n)^2) atTop (𝓝 2) := by
  simpa using lift_even_difference hz hw (opposite_even_difference hz hw hp hn)

theorem zero_iter (n : ℕ) : iter g 0 n=0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter,ih]; norm_num [g]

theorem fixed_phase_difference {z : ℝ} (hz : valid z) (h0 : z≠0) :
    Tendsto (fun n : ℕ => (n:ℝ)*(iter h z n-iter h 0 n)^2) atTop (𝓝 (1/2:ℝ)) := by
  have hC : Tendsto (fun n : ℕ => (n:ℝ)*(iter g z n-iter g 0 n)^2) atTop (𝓝 (1/4:ℝ)) := by
    simpa only [zero_iter,sub_zero] using sharp_even_squared hz h0
  have h := lift_even_difference hz (show valid 0 by norm_num [valid]) hC
  norm_num at h
  exact h

def logistic (s : ℝ) : ℝ := s*(1-s)

theorem logistic_interior {s : ℝ} (hs : 0<s ∧ s<1) : 0<logistic s ∧ logistic s<1 := by
  unfold logistic
  constructor
  · exact mul_pos hs.1 (sub_pos.mpr hs.2)
  · nlinarith [sq_nonneg (s-1/2)]

theorem logistic_iter_interior {s : ℝ} (hs : 0<s ∧ s<1) (n : ℕ) :
    0 < iter logistic s n ∧ iter logistic s n < 1 := by
  induction n with
  | zero => exact hs
  | succ n ih => exact logistic_interior ih

theorem logistic_recip_diff {s : ℝ} (hs : 0<s ∧ s<1) :
    (logistic s)⁻¹-s⁻¹=(1-s)⁻¹ := by
  unfold logistic
  have h0 := hs.1.ne'
  have h1 := (sub_pos.mpr hs.2).ne'
  field_simp
  ring

theorem logistic_growth {s : ℝ} (hs : 0<s ∧ s<1) (n : ℕ) :
    (n:ℝ)+s⁻¹ ≤ (iter logistic s n)⁻¹ := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    have h := logistic_recip_diff (logistic_iter_interior hs n)
    have hpos := logistic_iter_interior hs n
    have h1 : 1≤(1-iter logistic s n)⁻¹ := by
      rw [← one_div]
      apply (le_div_iff₀ (sub_pos.mpr hpos.2)).2
      linarith [hpos.1]
    rw [Nat.cast_succ,iter]
    linarith

theorem logistic_tends_zero_interior {s : ℝ} (hs : 0<s ∧ s<1) :
    Tendsto (iter logistic s) atTop (𝓝 0) := by
  have h : Tendsto (fun n => (iter logistic s n)⁻¹) atTop atTop :=
    tendsto_atTop_mono (logistic_growth hs) ((tendsto_natCast_atTop_atTop (R:=ℝ)).atTop_add tendsto_const_nhds)
  have h' := h.inv_tendsto_atTop
  change Tendsto (fun n => ((iter logistic s n)⁻¹)⁻¹) atTop (𝓝 0) at h'
  simpa only [inv_inv] using h'

theorem logistic_tends_zero {s : ℝ} (hlo : 0≤s) (hhi : s≤1) :
    Tendsto (iter logistic s) atTop (𝓝 0) := by
  by_cases hs : 0<s ∧ s<1
  · exact logistic_tends_zero_interior hs
  · have h0 : s=0 ∨ s=1 := by
      rcases not_and_or.mp hs with h|h
      · left; linarith
      · right; linarith
    have hz : ∀ n, iter logistic s (n+1)=0 := by
      intro n; induction n with
      | zero => rcases h0 with h|h <;> subst s <;> norm_num [iter,logistic]
      | succ n ih => rw [iter,ih]; simp [logistic]
    exact (tendsto_add_atTop_iff_nat 1).mp (tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (hz n).symm)))

theorem logistic_telescope {s : ℝ} (hs : 0<s ∧ s<1) (n : ℕ) :
    (∑ i ∈ Finset.range n, (1-iter logistic s i)⁻¹)=(iter logistic s n)⁻¹-s⁻¹ := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,← logistic_recip_diff (logistic_iter_interior hs n),iter]
    ring

theorem logistic_sharp {s : ℝ} (hs : 0<s ∧ s<1) :
    Tendsto (fun n : ℕ => (n:ℝ)*iter logistic s n) atTop (𝓝 1) := by
  have h0 := logistic_tends_zero_interior hs
  have hD := ((tendsto_const_nhds (x:=1)).sub h0).inv₀ (by norm_num : (1-0:ℝ)≠0)
  norm_num at hD
  have hC := hD.cesaro
  have hI := (tendsto_natCast_atTop_atTop (R:=ℝ)).inv_tendsto_atTop
  have hI' := hI.mul_const s⁻¹
  rw [zero_mul] at hI'
  have hh := hC.add hI'
  rw [add_zero] at hh
  have hQ : Tendsto (fun n : ℕ => (iter logistic s n)⁻¹/(n:ℝ)) atTop (𝓝 1) := by
    refine hh.congr' (Eventually.of_forall (fun n => ?_))
    rw [logistic_telescope hs]
    change (n:ℝ)⁻¹*((iter logistic s n)⁻¹-s⁻¹)+(n:ℝ)⁻¹*s⁻¹ = (iter logistic s n)⁻¹/(n:ℝ)
    ring
  have h := hQ.inv₀ (by norm_num : (1:ℝ)≠0)
  rw [inv_one] at h
  refine h.congr' (Eventually.of_forall (fun n => ?_))
  rw [inv_div,div_inv_eq_mul]


section RareVector
variable {m : ℕ}

def total (x : Fin m → ℝ) : ℝ := ∑ i, x i

def rareMap (x : Fin m → ℝ) (i : Fin m) : ℝ := (1-total x)*x i

def rareIter (x : Fin m → ℝ) : ℕ→Fin m→ℝ
  | 0 => x
  | n+1 => rareMap (rareIter x n)

theorem total_rareMap (x : Fin m→ℝ) : total (rareMap x)=logistic (total x) := by
  unfold total rareMap logistic
  unfold total
  rw [← Finset.mul_sum]
  ring

theorem rare_total (x : Fin m→ℝ) (n : ℕ) : total (rareIter x n)=iter logistic (total x) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [rareIter,total_rareMap,ih,iter]

theorem rare_domain {x : Fin m→ℝ} (hx : ∀ i, 0≤x i)
    (hs : total x≤1) : (∀ i, 0≤rareMap x i) ∧ total (rareMap x)≤1 := by
  have htotal0 : 0≤total x := Finset.sum_nonneg (fun i _ => hx i)
  constructor
  · intro i; exact mul_nonneg (sub_nonneg.mpr hs) (hx i)
  · rw [total_rareMap]; unfold logistic
    nlinarith [sq_nonneg (total x-1/2)]

theorem rare_iter_domain {x : Fin m→ℝ} (hx : ∀ i, 0≤x i)
    (hs : total x≤1) (n : ℕ) : (∀ i, 0≤rareIter x n i) ∧ total (rareIter x n)≤1 := by
  induction n with
  | zero => exact ⟨hx,hs⟩
  | succ n ih => exact rare_domain ih.1 ih.2

/-- Every subset of rare coordinates has nonincreasing mass. In particular
the initial segment inequalities are precisely b-bistochasticity. -/
theorem rare_partial_decrease {x : Fin m→ℝ} (hx : ∀ i, 0≤x i)
    (S : Finset (Fin m)) :
    ∑ i ∈ S, rareMap x i ≤ ∑ i ∈ S, x i := by
  have ht : 0≤total x := Finset.sum_nonneg (fun i _ => hx i)
  apply Finset.sum_le_sum
  intro i hi
  unfold rareMap
  nlinarith [mul_nonneg ht (hx i)]

theorem rare_mass_converges {x : Fin m→ℝ} (hx : ∀ i, 0≤x i) (hs : total x≤1) :
    Tendsto (fun n => total (rareIter x n)) atTop (𝓝 0) := by
  have ht0 : 0≤total x := Finset.sum_nonneg (fun i _ => hx i)
  simpa only [rare_total] using logistic_tends_zero ht0 hs

theorem rare_coordinate_converges {x : Fin m→ℝ} (hx : ∀ i, 0≤x i) (hs : total x≤1) (i : Fin m) :
    Tendsto (fun n => rareIter x n i) atTop (𝓝 0) := by
  apply squeeze_zero (fun n => (rare_iter_domain hx hs n).1 i) _ (rare_mass_converges hx hs)
  intro n
  exact Finset.single_le_sum (f:=rareIter x n) (fun j _ => (rare_iter_domain hx hs n).1 j) (Finset.mem_univ i)

theorem rare_ratio {x : Fin m→ℝ} (hs : 0<total x ∧ total x<1)
    (n : ℕ) (i : Fin m) :
    rareIter x n i / total (rareIter x n) = x i/total x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := logistic_iter_interior hs n
    rw [← rare_total] at h
    rw [rareIter,rareMap,total_rareMap]
    unfold logistic
    calc
      _ = rareIter x n i/total (rareIter x n) := by
        have h0 := h.1.ne'
        have h1 := (sub_pos.mpr h.2).ne'
        field_simp
        ring
      _ = _ := ih

theorem rare_coordinate_sharp {x : Fin m→ℝ} (hs : 0<total x ∧ total x<1) (i : Fin m) :
    Tendsto (fun n : ℕ => (n:ℝ)*rareIter x n i) atTop (𝓝 (x i/total x)) := by
  have h := (logistic_sharp hs).mul_const (x i/total x)
  rw [one_mul] at h
  refine h.congr' (Eventually.of_forall (fun n => ?_))
  have hpos := logistic_iter_interior hs n
  rw [← rare_total] at hpos
  rw [← rare_total,← rare_ratio hs n i]
  field_simp [hpos.1.ne']
  ring

end RareVector

/-- Exact quotient polynomial of g(x)-g(y), valid also when x=y. -/
def multiplier (x y : ℝ) : ℝ :=
  1-2*(x^2+x*y+y^2)+(x^3+x^2*y+x*y^2+y^3)

theorem difference_factor (x y : ℝ) :
    g x-g y=(x-y)*multiplier x y := by unfold g multiplier; ring

/-- For common-sign orbits the first nontrivial coefficient of the
difference multiplier is exactly 3/2. -/
theorem same_phase_multiplier {z w : ℝ} (hz : valid z) (hw : valid w)
    (hsgn : (0<z ∧ 0<w) ∨ (z<0 ∧ w<0)) :
    Tendsto (fun n : ℕ => (n:ℝ)*(1-multiplier (iter g z n) (iter g w n)))
      atTop (𝓝 (3/2:ℝ)) := by
  have hz0 : z≠0 := by rcases hsgn with h|h; exact h.1.ne'; exact h.1.ne
  have hw0 : w≠0 := by rcases hsgn with h|h; exact h.2.ne'; exact h.2.ne
  have hcross : Tendsto (fun n : ℕ => (n:ℝ)*iter g z n*iter g w n) atTop (𝓝 (1/4:ℝ)) := by
    rcases hsgn with h|h
    · have hT := (sharp_positive hz h.1).mul (sharp_positive hw h.2)
      norm_num at hT
      refine hT.congr' (Eventually.of_forall (fun n => ?_))
      calc
        _ = (Real.sqrt (n:ℝ))^2 * iter g z n * iter g w n := by ring
        _ = _ := by rw [Real.sq_sqrt (show 0≤(n:ℝ) by positivity)]
    · have hT := (sharp_negative hz h.1).mul (sharp_negative hw h.2)
      norm_num at hT
      refine hT.congr' (Eventually.of_forall (fun n => ?_))
      calc
        _ = (Real.sqrt (n:ℝ))^2 * iter g z n * iter g w n := by ring
        _ = _ := by rw [Real.sq_sqrt (show 0≤(n:ℝ) by positivity)]
  have hx := sharp_even_squared hz hz0
  have hy := sharp_even_squared hw hw0
  have hzx := iter_g_tends_zero hz
  have hwy := iter_g_tends_zero hw
  have hquad := ((hx.add hcross).add hy).const_mul 2
  have hxc := hx.mul hzx
  have hxcy := hx.mul hwy
  have hycx := hy.mul hzx
  have hyc := hy.mul hwy
  have hcube := ((hxc.add hxcy).add hycx).add hyc
  have hh := hquad.sub hcube
  norm_num at hh
  refine hh.congr' (Eventually.of_forall (fun n => ?_))
  unfold multiplier
  ring

theorem same_phase_eventual_contraction {z w : ℝ} (hz : valid z) (hw : valid w)
    (hsgn : (0<z ∧ 0<w) ∨ (z<0 ∧ w<0)) (ε : ℝ) (he : 0<ε) :
    ∀ᶠ n : ℕ in atTop, 0≤multiplier (iter g z n) (iter g w n) ∧
      multiplier (iter g z n) (iter g w n) ≤ 1-(3/2-ε)/(n:ℝ) := by
  have hT := same_phase_multiplier hz hw hsgn
  rw [Metric.tendsto_atTop] at hT
  obtain ⟨N,hN⟩ := hT ε he
  have hm : Tendsto (fun n => multiplier (iter g z n) (iter g w n)) atTop (𝓝 1) := by
    have hc : ContinuousAt (fun p : ℝ×ℝ => multiplier p.1 p.2) (0,0) := by unfold multiplier; fun_prop
    have hh := hc.tendsto.comp ((iter_g_tends_zero hz).prodMk_nhds (iter_g_tends_zero hw))
    norm_num [Function.comp_def,multiplier] at hh
    exact hh
  rw [Metric.tendsto_atTop] at hm
  obtain ⟨M,hM⟩ := hm (1/2) (by norm_num)
  filter_upwards [Ici_mem_atTop (max (max N M) 1)] with n hn
  change max (max N M) 1≤n at hn
  have hNn : N≤n := by omega
  have hMn : M≤n := by omega
  have hnn : 0<(n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have hh := hN n hNn
  have hh' := hM n hMn
  rw [Real.dist_eq] at hh hh'
  have h1 := (abs_lt.mp hh).1
  have h2 := (abs_lt.mp hh').1
  constructor
  · linarith
  · have hdiv : (3/2-ε)/(n:ℝ) ≤ 1-multiplier (iter g z n) (iter g w n) := by
      apply (div_le_iff₀ hnn).2
      linarith
    linarith

#print axioms same_phase_multiplier
#print axioms same_phase_eventual_contraction
#print axioms global_regularity
#print axioms unique_fixed_point
#print axioms sharp_even_squared
#print axioms sharp_even_abs
#print axioms sharp_positive
#print axioms sharp_negative
#print axioms transition_rows_uniform
#print axioms opposite_phase_difference
#print axioms fixed_phase_difference
#print axioms logistic_tends_zero
#print axioms logistic_sharp
#print axioms rare_partial_decrease
#print axioms rare_coordinate_converges
#print axioms rare_ratio
#print axioms rare_coordinate_sharp
end
end QSO
