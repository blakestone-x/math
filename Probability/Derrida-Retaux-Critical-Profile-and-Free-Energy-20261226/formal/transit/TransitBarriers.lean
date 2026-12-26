import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
Propagation of the graph and Abel time bounds for the geometric
offspring map of mean two. Indices increase into the past.
The one-step graph and time signs are hypotheses. The rational
arithmetic establishing them is checked separately in Python.
-/

open Filter Topology Real Set

namespace TransitBarriers

noncomputable def w (x : ℝ) : ℝ := 1 + x / (2 + x)

theorem w_formula {x : ℝ} (hx : 0 ≤ x) : w x = 2 * (1+x) / (2+x) := by
  unfold w
  field_simp
  ring

structure Orbit (R : ℝ) where
  x : ℕ → ℝ
  h : ℕ → ℝ
  small : R ≤ 1
  xpos : ∀ i, 0 < x i
  xbound : ∀ i, x i ≤ R
  hpos : ∀ i, 0 ≤ h i
  xs : ∀ i, x i = x (i+1) + h (i+1)
  hs : ∀ i, h i = h (i+1) * w (x i)
  tx : Tendsto x atTop (𝓝 0)
  th : Tendsto h atTop (𝓝 0)

variable {R : ℝ}

theorem Orbit.lower (o : Orbit R) (i : ℕ) : o.x i ^ 2 ≤ 6 * o.h i := by
  let g : ℕ → ℝ := fun n => o.x n ^ 2 - 6 * o.h n
  have mono : Monotone g := by
    apply monotone_nat_of_le_succ
    intro n
    have h := o.hpos (n+1)
    have hp := o.xpos n
    have hx := (o.xbound n).trans o.small
    have h₁ : o.x n / 3 ≤ o.x n / (2 + o.x n) := by
      apply (le_div_iff₀ (by positivity)).mpr
      nlinarith
    have h₂ : o.h (n+1) * (1 + o.x n / 3) ≤ o.h n := by
      rw [o.hs n]
      exact mul_le_mul_of_nonneg_left (add_le_add_right h₁ 1) h
    have h₃ : o.x n ^ 2 - o.x (n+1) ^ 2 ≤ 2 * o.h (n+1) * o.x n := by
      rw [o.xs n]
      nlinarith [sq_nonneg (o.h (n+1))]
    dsimp [g]
    linarith
  have hg : Tendsto g atTop (𝓝 0) := by
    simpa [g] using (o.tx.pow 2).sub (o.th.const_mul 6)
  exact sub_nonpos.mp (mono.ge_of_tendsto hg i)

structure GraphData (R : ℝ) (p : ℝ → ℝ) : Prop where
  zero : p 0 = 0
  cont : ContinuousAt p 0
  low : ∀ t ∈ Ioc 0 R, 0 ≤ p t
  high : ∀ t ∈ Ioc 0 R, p t ≤ t ^ 2
  diff : ∀ t ∈ Ioc 0 (2*R), DifferentiableAt ℝ p t
  slopes : ∀ t ∈ Ioc 0 (2*R), t/2 - t^2 ≤ deriv p t ∧ deriv p t ≤ 1

noncomputable def defect (p : ℝ → ℝ) (x y : ℝ) := y * w (x+y) - p (x+y)

private theorem w_diff {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) :
    0 ≤ w t - w s ∧ w t - w s ≤ (t-s)/2 := by
  have ht := hs.trans hst
  have id : w t - w s = 2 * (t-s) / ((2+t)*(2+s)) := by
    unfold w
    field_simp
    ring
  rw [id]
  have hden : 4 ≤ (2+t)*(2+s) := by nlinarith
  constructor
  · exact div_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr hst)) (by positivity)
  · rw [div_le_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hden (sub_nonneg.mpr hst)]

private theorem defect_slope {p : ℝ → ℝ} (P : GraphData R p)
    {x h u v : ℝ} (hx : 0 < x) (hxR : x ≤ R) (hR : R ≤ 1)
    (hx2 : x^2 ≤ 6*h) (hu : 0 ≤ u) (huv : u ≤ v)
    (hv : v ≤ R) (hv6 : v ≤ 6*h) :
    0 ≤ defect p x v - defect p x u ∧
    defect p x v - defect p x u ≤ exp (30*h) * (v-u) := by
  rcases huv.eq_or_lt with h₁ | h₁
  · simp [h₁]
  have hv₀ := hu.trans huv
  have hi : ∀ z ∈ Icc (x+u) (x+v), z ∈ Ioc 0 (2*R) := by
    intro z hz
    exact ⟨by linarith [hz.1], by linarith [hz.2]⟩
  have hc : ContinuousOn p (Icc (x+u) (x+v)) := by
    intro z hz
    exact (P.diff z (hi z hz)).continuousAt.continuousWithinAt
  have hd : DifferentiableOn ℝ p (Ioo (x+u) (x+v)) := by
    intro z hz
    exact (P.diff z (hi z (Ioo_subset_Icc_self hz))).differentiableWithinAt
  obtain ⟨z,hz,he⟩ := exists_deriv_eq_slope p (show x+u < x+v by linarith) hc hd
  have hp := P.slopes z (hi z (Ioo_subset_Icc_self hz))
  have hdz : deriv p z * (v-u) = p (x+v) - p (x+u) := by
    rw [eq_div_iff (by linarith : x+v-(x+u) ≠ 0)] at he
    convert he using 2
    ring
  have hz2 : z^2 ≤ 24*h := by
    have hsq : z^2 ≤ (x+v)^2 := by
      nlinarith [hz.1, hz.2]
    have hv2 : v^2 ≤ 6*h := by nlinarith [hv.trans hR]
    nlinarith [sq_nonneg (x-v)]
  have hs : 0 ≤ w (x+v) - deriv p z ∧ w (x+v) - deriv p z + u/2 ≤ exp (30*h) := by
    have hw : 1 ≤ w (x+v) ∧ w (x+v) ≤ 1 + (x+v)/2 := by
      have hdv := w_diff (s := 0) le_rfl (show 0 ≤ x+v by positivity)
      simp [w] at hdv
      unfold w
      constructor <;> linarith
    constructor
    · linarith [hp.2, hw.1]
    · linarith [hp.1, hw.2, hz.1, Real.add_one_le_exp (30*h)]
  have hw := w_diff (show 0 ≤ x+u by positivity) (show x+u ≤ x+v by linarith)
  have eq : defect p x v - defect p x u =
      (v-u)*(w (x+v)-deriv p z) + u*(w (x+v)-w (x+u)) := by
    unfold defect
    linarith
  rw [eq]
  constructor
  · exact add_nonneg (mul_nonneg (sub_nonneg.mpr huv) hs.1) (mul_nonneg hu hw.1)
  · nlinarith [mul_le_mul_of_nonneg_left hw.2 hu,
        mul_le_mul_of_nonneg_left hs.2 (sub_nonneg.mpr huv)]

private theorem defect_step {p : ℝ → ℝ} (P : GraphData R p)
    {e : ℝ} (sgn : e = 1 ∨ e = -1) (o : Orbit R) (n : ℕ)
    (sign : ∀ t ∈ Ioc 0 R, e * defect p t (p t) ≤ 0) :
    max (e * (o.h n - p (o.x n))) 0 ≤
       exp (30 * o.h (n+1)) * max (e * (o.h (n+1) - p (o.x (n+1)))) 0 := by
  let x := o.x (n+1)
  let h := o.h (n+1)
  have hx : x ∈ Ioc 0 R := ⟨o.xpos _, o.xbound _⟩
  have hh : 0 ≤ h := o.hpos _
  have hx2 : x^2 ≤ 6*h := o.lower _
  have ph := P.high x hx
  have hp := P.low x hx
  have px : p x ≤ R := by nlinarith [hx.1, hx.2, o.small]
  have hR : h ≤ R := by
    have ha : o.x n = x + h := o.xs n
    linarith [hx.1, o.xbound n]
  have s := sign x hx
  have hid : o.h n - p (o.x n) = defect p x h := by
    rw [o.hs n, o.xs n]
    rfl
  rw [hid]
  change max (e * defect p x h) 0 ≤ exp (30*h) * max (e * (h-p x)) 0
  have hexp := (Real.exp_pos (30*h)).le
  have nn := mul_nonneg hexp (le_max_right (e*(h-p x)) 0)
  have pos := mul_le_mul_of_nonneg_left (le_max_left (e*(h-p x)) 0) hexp
  apply max_le _ nn
  rcases le_total h (p x) with l | r
  · have ds := defect_slope P hx.1 hx.2 o.small hx2 hh l px (ph.trans hx2)
    rcases sgn with rfl | rfl <;> linarith [ds.1,ds.2]
  · have ds := defect_slope P hx.1 hx.2 o.small hx2 hp r hR (by linarith)
    rcases sgn with rfl | rfl <;> linarith [ds.1,ds.2]

/-- The one-step polynomial sign propagates to the whole orbit.
For e = 1 this is the upper graph, for e = -1 the lower graph. -/
theorem graph_bound {p : ℝ → ℝ} (P : GraphData R p)
    {e : ℝ} (sgn : e = 1 ∨ e = -1) (o : Orbit R)
    (sign : ∀ t ∈ Ioc 0 R, e * defect p t (p t) ≤ 0) (n : ℕ) :
    e * (o.h n - p (o.x n)) ≤ 0 := by
  let F := fun i => exp (-30 * o.x i) * max (e * (o.h i - p (o.x i))) 0
  have mono : Monotone F := by
    apply monotone_nat_of_le_succ
    intro i
    refine (mul_le_mul_of_nonneg_left (defect_step P sgn o i sign)
      (exp_pos (-30 * o.x i)).le).trans ?_
    rw [← mul_assoc, ← Real.exp_add]
    have he : -30 * o.x i + 30 * o.h (i+1) = -30 * o.x (i+1) := by
      rw [o.xs i]
      ring
    rw [he]
  have ht : Tendsto F atTop (𝓝 0) := by
    have hp : Tendsto (fun i => p (o.x i)) atTop (𝓝 0) := by
      rw [← P.zero]
      exact P.cont.tendsto.comp o.tx
    have ha := ((o.th.sub hp).const_mul e).max (tendsto_const_nhds (x := (0:ℝ)))
    have he : Tendsto (fun i => exp (-30 * o.x i)) atTop (𝓝 (exp (-30*0))) :=
      Real.continuous_exp.continuousAt.tendsto.comp (o.tx.const_mul (-30))
    simpa [F] using he.mul ha
  have hm := mono.ge_of_tendsto ht n
  have hl : max (e * (o.h n - p (o.x n))) 0 ≤ 0 := by
    exact nonpos_of_mul_nonpos_right hm (exp_pos _)
  exact (le_max_left _ 0).trans hl

/-- Composition with the graph enclosure followed by summation from
the infinite past. The normalization is the limit of base(x i) + i. -/
theorem time_bound {p : ℝ → ℝ} (P : GraphData R p)
    {e : ℝ} (sgn : e = 1 ∨ e = -1) (o : Orbit R)
    (sign : ∀ t ∈ Ioc 0 R, e * defect p t (p t) ≤ 0)
    {base t : ℝ → ℝ} {c : ℝ}
    (bt : Tendsto (fun i => base (o.x i) + (i : ℝ)) atTop (𝓝 c))
    (tz : t 0 = 0) (tc : ContinuousAt t 0)
    (tm : MonotoneOn (fun z => base z + t z) (Ioc 0 (2*R)))
    (step : ∀ x ∈ Ioc 0 R,
      e * (base (x + p x) + t (x + p x) - (base x + t x) - 1) ≤ 0) :
    e * (base (o.x 0) + t (o.x 0) - c) ≤ 0 := by
  let F := fun i => e * (base (o.x i) + t (o.x i) + (i : ℝ))
  have mono : Monotone F := by
    apply monotone_nat_of_le_succ
    intro i
    have hx : o.x (i+1) ∈ Ioc 0 R := ⟨o.xpos _, o.xbound _⟩
    have hx' : o.x i ∈ Ioc 0 (2*R) :=
      ⟨o.xpos _, by linarith [o.xpos i, o.xbound i]⟩
    have hp : o.x (i+1) + p (o.x (i+1)) ∈ Ioc 0 (2*R) := by
      constructor
      · linarith [P.low _ hx, hx.1]
      · nlinarith [P.high _ hx, hx.1, hx.2, o.small]
    have hr := graph_bound P sgn o sign (i+1)
    have hs := step _ hx
    dsimp only [F]
    rw [Nat.cast_succ]
    rcases sgn with rfl | rfl
    · have hle : o.x i ≤ o.x (i+1) + p (o.x (i+1)) := by linarith [o.xs i]
      have hmono := tm hx' hp hle
      dsimp only at hmono
      linarith
    · have hle : o.x (i+1) + p (o.x (i+1)) ≤ o.x i := by linarith [o.xs i]
      have hmono := tm hp hx' hle
      dsimp only at hmono
      linarith
  have ht : Tendsto (fun i => t (o.x i)) atTop (𝓝 0) := by
    rw [← tz]
    exact tc.tendsto.comp o.tx
  have hf : Tendsto F atTop (𝓝 (e*c)) := by
    have hlim := (bt.add ht).const_mul e
    rw [add_zero] at hlim
    simpa only [F, add_right_comm] using hlim
  have h := mono.ge_of_tendsto hf 0
  simp only [F, Nat.cast_zero, add_zero] at h
  linarith

noncomputable def P (x : ℝ) :=
  x^2/4 - x^3/16 + x^4/128 + 3*x^5/512 - 41*x^6/6144 +
    103*x^7/24576 - 213*x^8/131072

noncomputable def T (x : ℝ) :=
  -x/8 + x^2/96 + 5*x^3/768 - 89*x^4/10240 + 2207*x^5/307200

noncomputable def graph (e x : ℝ) := P x + e*x^9

noncomputable def correction (e x : ℝ) := T x - 4*e*x^6

def Certified (base : ℝ → ℝ) (e : ℝ) : Prop :=
  GraphData (1/5000) (graph e) ∧
  (∀ x ∈ Ioc 0 (1/5000), e * defect (graph e) x (graph e x) ≤ 0) ∧
  MonotoneOn (fun z => base z + correction e z) (Ioc 0 (2*(1/5000))) ∧
  (∀ x ∈ Ioc 0 (1/5000),
    e * (base (x + graph e x) + correction e (x + graph e x) -
      (base x + correction e x) - 1) ≤ 0)

private theorem correction_cont (e : ℝ) : ContinuousAt (correction e) 0 := by
  unfold correction T
  fun_prop

/-- The two simultaneous bounds used to start the directed iteration.
Certified packages only local one-step conditions and derivative bounds. -/
theorem enclosures (o : Orbit (1/5000)) {base : ℝ → ℝ} {c : ℝ}
    (bt : Tendsto (fun i => base (o.x i) + (i : ℝ)) atTop (𝓝 c))
    (plus : Certified base 1) (minus : Certified base (-1)) :
    |o.h 0 - P (o.x 0)| ≤ (o.x 0)^9 ∧
    |c - base (o.x 0) - T (o.x 0)| ≤ 4*(o.x 0)^6 := by
  have tz : ∀ e, correction e 0 = 0 := by
    intro e
    simp [correction, T]
  have gu := graph_bound plus.1 (Or.inl rfl) o plus.2.1 0
  have gl := graph_bound minus.1 (Or.inr rfl) o minus.2.1 0
  have tl := time_bound plus.1 (Or.inl rfl) o plus.2.1 bt (tz 1)
    (correction_cont 1) plus.2.2.1 plus.2.2.2
  have tu := time_bound minus.1 (Or.inr rfl) o minus.2.1 bt (tz (-1))
    (correction_cont (-1)) minus.2.2.1 minus.2.2.2
  simp only [graph] at gu gl
  simp only [correction] at tl tu
  constructor <;> apply abs_le.mpr <;> constructor <;> linarith

end TransitBarriers

#print axioms TransitBarriers.w_formula
#print axioms TransitBarriers.Orbit.lower
#print axioms TransitBarriers.graph_bound
#print axioms TransitBarriers.time_bound
#print axioms TransitBarriers.enclosures
