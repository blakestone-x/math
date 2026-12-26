import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
open Set Filter Topology
open scoped RealInnerProductSpace ContDiff

/-!
A support function on real ℓ² for the convex approximation problems
of Azagra and Mudarra. The proof of the lower bound uses only the
antisymmetric part of the second-order expansion.
-/

noncomputable section
namespace Quadrant
set_option maxHeartbeats 1200000

abbrev H := lp (fun _ : ℕ => ℝ) 2

def Pos (x : H) : Prop := ∀ i, 0 ≤ x i
def Above (x y : H) : Prop := ∀ i, x i ≤ y i
def axis (i : ℕ) : H := lp.single 2 i 1

theorem zeroPos : Pos 0 := fun _ => le_rfl

theorem posAdd {x h : H} (hx : Pos x) (hh : Pos h) : Pos (x + h) :=
  fun i => add_nonneg (hx i) (hh i)

theorem posScale {x : H} (hx : Pos x) {t : ℝ} (ht : 0 ≤ t) : Pos (t • x) :=
  fun i => mul_nonneg ht (hx i)

theorem axisPos (i : ℕ) : Pos (axis i) := by
  intro j
  simp only [axis, lp.single_apply, Pi.single_apply]
  split <;> simp

theorem axisNorm (i : ℕ) : ‖axis i‖ = 1 := by
  unfold axis
  rw [lp.norm_single (by norm_num), norm_one]

theorem innerPos {x y : H} (hx : Pos x) (hy : Pos y) : 0 ≤ ⟪x, y⟫ := by
  rw [lp.inner_eq_tsum]
  apply tsum_nonneg
  intro i
  simpa [RCLike.inner_apply] using mul_nonneg (hy i) (hx i)

theorem smallAxis (A : H →L[ℝ] ℝ) (d : ℝ) (hd : 0 < d) :
    ∃ i, A (axis i) < d := by
  let a : H := (InnerProductSpace.toDual ℝ H).symm A
  have h := (lp.summable_inner (𝕜 := ℝ) a a).tendsto_atTop_zero
  obtain ⟨i, hi⟩ := (h.eventually_lt_const (show 0 < d*d by positivity)).exists
  have hi' : a i ^ 2 < d * d := by simpa using hi
  have ha : A (axis i) = a i := by
    rw [← InnerProductSpace.toDual_symm_apply]
    unfold axis
    rw [lp.inner_single_right, RCLike.inner_apply]
    simp [a]
  exact ⟨i, by rw [ha]; nlinarith⟩

theorem gain {x y : H} (hx : Pos x) (h : Above x y) :
    ‖y - x‖ ^ 2 ≤ ‖y‖ ^ 2 - ‖x‖ ^ 2 := by
  have hh : Pos (y - x) := fun i => sub_nonneg.mpr (h i)
  have h' := norm_add_sq_real x (y - x)
  rw [add_sub_cancel] at h'
  linarith only [h', innerPos hx hh]

def values (x : H) : Set ℝ :=
  {a | ∃ y : H, Pos y ∧ ‖y‖ ≤ 1 ∧ a = ⟪x, y⟫}

def f (x : H) : ℝ := sSup (values x)

theorem valuesNonempty (x : H) : (values x).Nonempty :=
  ⟨_, 0, zeroPos, by simp, rfl⟩

theorem innerBound (x : H) {y : H} (hy : ‖y‖ ≤ 1) : ⟪x, y⟫ ≤ ‖x‖ := by
  refine (le_abs_self _).trans ((abs_real_inner_le_norm x y).trans ?_)
  exact mul_le_of_le_one_right (norm_nonneg x) hy

theorem leF (x : H) {y : H} (hp : Pos y) (hy : ‖y‖ ≤ 1) : ⟪x, y⟫ ≤ f x := by
  refine le_csSup ?_ ⟨y, hp, hy, rfl⟩
  refine ⟨‖x‖, ?_⟩
  rintro _ ⟨z, _, hz, rfl⟩
  exact innerBound x hz

theorem fLe {x : H} {c : ℝ}
    (h : ∀ y : H, Pos y → ‖y‖ ≤ 1 → ⟪x, y⟫ ≤ c) : f x ≤ c := by
  apply csSup_le (valuesNonempty x)
  rintro _ ⟨y, hp, hy, rfl⟩
  exact h y hp hy

theorem atOrigin : f 0 = 0 := by
  apply le_antisymm
  · apply fLe
    simp
  · simpa using leF 0 zeroPos (by simp)

theorem monotoneLeft (x : H) {h : H} (hh : Pos h) : f (x - h) ≤ f x := by
  apply fLe
  intro y hy hn
  rw [inner_sub_left]
  exact (sub_le_self _ (innerPos hh hy)).trans (leF x hy hn)

theorem normOnCone {x : H} (hx : Pos x) : f x = ‖x‖ := by
  refine le_antisymm (fLe fun y _ hy => innerBound x hy) ?_
  by_cases hz : x = 0
  · simp [hz, atOrigin]
  have hn := norm_pos_iff.mpr hz
  have h1 : ‖‖x‖⁻¹ • x‖ ≤ 1 := by
    rw [norm_smul, Real.norm_of_nonneg (by positivity), inv_mul_cancel₀ hn.ne']
  have h := leF x (posScale hx (by positivity : 0 ≤ ‖x‖⁻¹)) h1
  rw [real_inner_smul_right, real_inner_self_eq_norm_sq, sq, ← mul_assoc,
      inv_mul_cancel₀ hn.ne', one_mul] at h
  exact h

theorem fSub (x y : H) : f x - f y ≤ ‖x-y‖ := by
  rw [sub_le_iff_le_add]
  apply fLe
  intro z hp hn
  have h := innerBound (x-y) hn
  rw [inner_sub_left] at h
  linarith only [h, leF y hp hn]

theorem lipschitz : LipschitzWith 1 f := by
  rw [lipschitzWith_iff_norm_sub_le]
  intro x y
  simp only [Real.norm_eq_abs, NNReal.coe_one, one_mul]
  rw [abs_le']
  refine ⟨fSub x y, ?_⟩
  rw [neg_sub, norm_sub_rev]
  exact fSub y x

theorem convex : ConvexOn ℝ univ f := by
  refine ⟨convex_univ, ?_⟩
  intro x _ y _ a b ha hb _
  apply fLe
  intro z hp hn
  rw [inner_add_left, real_inner_smul_left, real_inner_smul_left, smul_eq_mul, smul_eq_mul]
  exact add_le_add (mul_le_mul_of_nonneg_left (leF x hp hn) ha)
    (mul_le_mul_of_nonneg_left (leF y hp hn) hb)

/-- A closed subset of the positive radius-R ball containing zero has
a coordinatewise maximal element, expressed via the squared norm. -/
theorem maximal {R : ℝ} {S : Set H} (h0 : (0 : H) ∈ S) (hc : IsClosed S)
    (hb : ∀ x ∈ S, Pos x ∧ ‖x‖ ≤ R) :
    ∃ x ∈ S, ∀ y ∈ S, Above x y → ‖y‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have choose_next (n : ℕ) (x : S) :
      ∃ y : S, Above x y ∧
        (∀ z ∈ S, Above x z → ‖z‖ ^ 2 ≤ ‖(y : H)‖ ^ 2 + 1 / ((n : ℝ) + 1)) := by
    let s : Set ℝ := {v | ∃ z ∈ S, Above x z ∧ v = ‖z‖ ^ 2}
    have ne : s.Nonempty := ⟨_, x, x.property, fun _ => le_rfl, rfl⟩
    have bd : BddAbove s := by
      refine ⟨R ^ 2, ?_⟩
      rintro _ ⟨z, hz, _, rfl⟩
      exact pow_le_pow_left₀ (norm_nonneg z) (hb z hz).2 2
    obtain ⟨_, ⟨y, hy, hxy, rfl⟩, hi⟩ := exists_lt_of_lt_csSup ne
      (sub_lt_self (sSup s) (show 0 < 1 / ((n : ℝ) + 1) by positivity))
    refine ⟨⟨y, hy⟩, hxy, ?_⟩
    intro z hz hxz
    have h : ‖z‖ ^ 2 ≤ sSup s := le_csSup bd ⟨z, hz, hxz, rfl⟩
    change ‖z‖ ^ 2 ≤ ‖y‖ ^ 2 + _
    linarith only [hi,h]
  choose next hn using choose_next
  let a : ℕ → S := Nat.rec (motive := fun _ => S) ⟨0,h0⟩ next
  let u : ℕ → H := fun n => (a n).val
  have hmono {n m : ℕ} (h : n ≤ m) : Above (u n) (u m) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ => le_rfl
    | succ m _ ih => exact fun i => (ih i).trans ((hn m (a m)).1 i)
  have hstep (n : ℕ) (z : H) (hz : z ∈ S) (h : Above (u n) z) :
      ‖z‖ ^ 2 ≤ ‖u (n+1)‖ ^ 2 + 1 / ((n : ℝ) + 1) :=
    (hn n (a n)).2 z hz h
  have hC : CauchySeq u := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (show 0 < ε ^ 2 by positivity)
    refine ⟨n+1, ?_⟩
    intro m hm
    rw [dist_eq_norm]
    have h1 := gain (hb _ (a (n+1)).property).1 (hmono hm)
    have h2 := hstep n (u m) (a m).property (hmono (Nat.le_of_succ_le hm))
    nlinarith only [hε, hn', h1,h2]
  obtain ⟨x,hx⟩ := cauchySeq_tendsto_of_complete hC
  have hS : x ∈ S := hc.mem_of_tendsto hx (.of_forall fun n => (a n).property)
  have hx' (n : ℕ) : Above (u n) x := by
    intro i
    have hev : Continuous (fun y : H => y i) :=
      (lp.evalCLM ℝ (fun _ : ℕ => ℝ) 2 i).continuous
    apply ge_of_tendsto (hev.continuousAt.tendsto.comp hx)
    exact (eventually_ge_atTop n).mono fun _ h => hmono h i
  refine ⟨x,hS,?_⟩
  intro y hy hxy
  by_contra! h
  obtain ⟨n,hn'⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
  have h1 := hstep n y hy fun i => (hx' n i).trans (hxy i)
  have h2 := gain (hb _ (a (n+1)).property).1 (hx' (n+1))
  linarith only [hn', h1,h2, sq_nonneg ‖x - u (n+1)‖]

/-- The symmetry estimate used in the obstruction. -/
def OddEstimate (g : H → ℝ) : Prop :=
  ∀ x : H, ∃ A : H →L[ℝ] ℝ, ∀ d : ℝ, 0 < d →
    ∃ r : ℝ, 0 < r ∧ ∀ h : H, ‖h‖ < r →
      |g (x + h) - g (x - h) - 2 * A h| ≤ d * ‖h‖ ^ 2

/-- A pointwise second-order expansion with any even quadratic term suffices. -/
def PeanoTwo (g : H → ℝ) : Prop :=
  ∀ x : H, ∃ A : H →L[ℝ] ℝ, ∃ B : H →L[ℝ] H →L[ℝ] ℝ,
    ∀ d : ℝ, 0 < d → ∃ r : ℝ, 0 < r ∧ ∀ h : H, ‖h‖ < r →
      |g (x + h) - g x - A h - (B h) h / 2| ≤ d * ‖h‖ ^ 2

theorem oddPeano {g : H → ℝ} (h : PeanoTwo g) : OddEstimate g := by
  intro x
  obtain ⟨A,B,hx⟩ := h x
  refine ⟨A, ?_⟩
  intro d hd
  obtain ⟨r,hr,hb⟩ := hx (d/2) (by positivity)
  refine ⟨r,hr,?_⟩
  intro v hv
  have h1 := abs_le.mp (hb v hv)
  have h2 := abs_le.mp (hb (-v) (by simpa))
  simp only [map_neg, show (-B v) v = - (B v) v from rfl, neg_neg, norm_neg, ← sub_eq_add_neg] at h2
  rw [abs_le]
  constructor <;> linarith only [h1.1,h1.2,h2.1,h2.2]

theorem oddDiff {g : H → ℝ} (dg : Differentiable ℝ g)
    (ddg : Differentiable ℝ (fderiv ℝ g)) : OddEstimate g := by
  intro x
  let A := fderiv ℝ g x
  let B := fderiv ℝ (fderiv ℝ g) x
  refine ⟨A, ?_⟩
  intro d hd
  have hO := (ddg x).hasFDerivAt.isLittleO.def (show 0 < d/2 by positivity)
  obtain ⟨r, hr, hr'⟩ := Metric.eventually_nhds_iff.mp hO
  refine ⟨r,hr,?_⟩
  intro h hh
  let F : H → ℝ := fun v => g (x+v) - g (x-v) - 2 * A v
  let D : H → (H →L[ℝ] ℝ) := fun v =>
    fderiv ℝ g (x+v) + fderiv ℝ g (x-v) - (2 : ℝ) • A
  have hD (v : H) : HasFDerivAt F (D v) v := by
    have hp : HasFDerivAt (fun v => g (x+v)) (fderiv ℝ g (x+v)) v := by
      have h1 := (dg (x+v)).hasFDerivAt.comp v ((hasFDerivAt_id v).const_add x)
      simpa [Function.comp_def] using h1
    have hm : HasFDerivAt (fun v => g (x-v)) (-fderiv ℝ g (x-v)) v := by
      have h1 := (dg (x-v)).hasFDerivAt.comp v ((hasFDerivAt_id v).const_sub x)
      simpa [Function.comp_def] using h1
    have h1 := ((hp.sub hm).sub (A.hasFDerivAt.const_smul (2 : ℝ)))
    rw [sub_neg_eq_add] at h1
    exact h1
  have small (v : H) (hv : ‖v‖ < r) :
      ‖fderiv ℝ g (x+v) - A - B v‖ ≤ d/2 * ‖v‖ := by
    have hx : dist (x+v) x < r := by simpa [dist_eq_norm] using hv
    simpa [A,B] using hr' hx
  have hbound (v : H) (hv : v ∈ Metric.closedBall (0 : H) ‖h‖) :
      ‖D v‖ ≤ d * ‖h‖ := by
    have hle : ‖v‖ ≤ ‖h‖ := by simpa [Metric.mem_closedBall] using hv
    have h1 := small v (lt_of_le_of_lt hle hh)
    have h2 := small (-v) (by simpa using lt_of_le_of_lt hle hh)
    simp only [← sub_eq_add_neg, map_neg, norm_neg] at h2
    have he : D v = (fderiv ℝ g (x+v) - A - B v) +
        (fderiv ℝ g (x-v) - A - -(B v)) := by
      unfold D
      rw [two_smul]
      abel
    rw [he]
    refine (norm_add_le _ _).trans ?_
    linarith only [h1,h2,mul_le_mul_of_nonneg_left hle hd.le]
  have H := (convex_closedBall (0 : H) ‖h‖).norm_image_sub_le_of_norm_hasFDerivWithin_le
    (fun v _ => (hD v).hasFDerivWithinAt) hbound
    (show (0 : H) ∈ Metric.closedBall 0 ‖h‖ by simp)
    (show h ∈ Metric.closedBall 0 ‖h‖ by simp [Metric.mem_closedBall])
  simpa [F, Real.norm_eq_abs, sq, mul_assoc] using H

theorem oddC2 {g : H → ℝ} (hg : ContDiff ℝ 2 g) : OddEstimate g :=
  oddDiff (hg.differentiable (by norm_num))
    ((hg.fderiv_right (m := 1) (by norm_num)).differentiable (by norm_num))

/-- Coordinatewise positive part in ℓ². -/
def positivePart (x : H) : H := ⟨fun i => max (x i) 0, by
  refine x.memℓp.mono' ?_
  intro i
  rcases le_total (x i) 0 with h | h
  · simp [max_eq_right h]
  · simp [max_eq_left h]⟩

theorem supportFormula (x : H) : f x = ‖positivePart x‖ := by
  let z := positivePart x
  have hz : Pos z := fun i => le_max_right _ _
  have hd : Pos (z - x) := fun i => sub_nonneg.mpr (le_max_left _ _)
  have hxz : ⟪x,z⟫ = ‖z‖ ^ 2 := by
    rw [← real_inner_self_eq_norm_sq, lp.inner_eq_tsum, lp.inner_eq_tsum]
    apply tsum_congr
    intro i
    change ⟪x i,max (x i) 0⟫ = ⟪max (x i) 0,max (x i) 0⟫
    rcases le_total (x i) 0 with h | h
    · simp [max_eq_right h]
    · simp [max_eq_left h]
  have hu := monotoneLeft z hd
  rw [sub_sub_cancel, normOnCone hz] at hu
  refine le_antisymm hu ?_
  by_cases h0 : z = 0
  · change ‖z‖ ≤ f x
    rw [h0,norm_zero]
    simpa using leF x zeroPos (by simp)
  have hn := norm_pos_iff.mpr h0
  have h1 : ‖‖z‖⁻¹ • z‖ ≤ 1 := by
    rw [norm_smul, Real.norm_of_nonneg (by positivity), inv_mul_cancel₀ hn.ne']
  have h := leF x (posScale hz (by positivity : 0 ≤ ‖z‖⁻¹)) h1
  rw [real_inner_smul_right, hxz, sq, ← mul_assoc, inv_mul_cancel₀ hn.ne', one_mul] at h
  exact h

/-- A convex function bounded above by f plus a constant has
all its increments bounded by f of the displacement. -/
theorem increments {g : H → ℝ} {b : ℝ} (hg : ConvexOn ℝ univ g)
    (hu : ∀ x, g x ≤ f x + b) (x h : H) : g (x+h) - g x ≤ f h := by
  by_contra! hbad
  have pos : 0 < f x + b - g x + 1 := by linarith only [hu x]
  obtain ⟨t,ht,ht'⟩ := exists_between (show 0 < min 1 ((g (x+h) - g x - f h) /
      (f x + b - g x + 1)) from lt_min zero_lt_one (div_pos (sub_pos.mpr hbad) pos))
  obtain ⟨ht1,ht2⟩ := lt_min_iff.mp ht'
  rw [lt_div_iff₀ pos] at ht2
  let y := x + t⁻¹ • h
  have hy : f y ≤ f x + t⁻¹ * f h := by
    apply fLe
    intro z hp hn
    unfold y
    rw [inner_add_left, real_inner_smul_left]
    exact add_le_add (leF x hp hn)
      (mul_le_mul_of_nonneg_left (leF h hp hn) (by positivity))
  have hh := mul_le_mul_of_nonneg_left hy ht.le
  rw [mul_add, ← mul_assoc, mul_inv_cancel₀ ht.ne',one_mul] at hh
  have he : (1 - t) • x + t • y = x + h := by
    unfold y
    rw [sub_smul,one_smul,smul_add,smul_inv_smul₀ ht.ne']
    abel
  have h1 := hg.2 (mem_univ x) (mem_univ y) (sub_nonneg.mpr ht1.le) ht.le (by ring)
  rw [he, smul_eq_mul, smul_eq_mul] at h1
  linarith only [ht,ht2,h1,hh,mul_le_mul_of_nonneg_left (hu y) ht.le]

theorem minorantMono {g : H → ℝ} {b : ℝ} (hg : ConvexOn ℝ univ g)
    (hu : ∀ x, g x ≤ f x + b) (x h : H) (hh : Pos h) : g (x-h) ≤ g x := by
  have h1 := increments hg hu x (-h)
  have h2 := monotoneLeft 0 hh
  rw [zero_sub,atOrigin] at h2
  rw [← sub_eq_add_neg] at h1
  exact sub_nonpos.mp (h1.trans h2)

theorem minorantLip {g : H → ℝ} {b : ℝ} (hg : ConvexOn ℝ univ g)
    (hu : ∀ x, g x ≤ f x + b) : LipschitzWith 1 g := by
  have h (x y : H) : g x - g y ≤ ‖x-y‖ := by
    have h1 := increments hg hu y (x-y)
    rw [add_sub_cancel] at h1
    exact h1.trans (fLe fun z _ hz => innerBound _ hz)
  rw [lipschitzWith_iff_norm_sub_le]
  intro x y
  simp only [Real.norm_eq_abs, NNReal.coe_one, one_mul]
  rw [abs_le']
  refine ⟨h x y, ?_⟩
  rw [neg_sub,norm_sub_rev]
  exact h y x

theorem closedPos : IsClosed {x : H | Pos x} := by
  have he : {x : H | Pos x} = ⋂ i : ℕ, {x : H | 0 ≤ x i} := by
    ext x
    simp [Pos]
  rw [he]
  apply isClosed_iInter
  intro i
  have hev : Continuous (fun y : H => y i) :=
    (lp.evalCLM ℝ (fun _ : ℕ => ℝ) 2 i).continuous
  exact isClosed_le continuous_const hev

/-- Almost-flat points occur on every positive sphere. -/
theorem flat {g : H → ℝ} (hc : Continuous g) (ho : OddEstimate g)
    (hm : ∀ x h : H, Pos h → g (x-h) ≤ g x)
    {R α : ℝ} (hR : 0 < R) (ha : 0 < α) :
    ∃ x : H, Pos x ∧ ‖x‖ = R ∧ g x ≤ g 0 + α * R ^ 2 := by
  let S := {x : H | Pos x ∧ ‖x‖ ≤ R ∧ g x ≤ g 0 + α * ‖x‖ ^ 2}
  have hS : IsClosed S := closedPos.inter <| (isClosed_le continuous_norm
    continuous_const).inter <| isClosed_le hc <| continuous_const.add
    (continuous_const.mul (continuous_norm.pow 2))
  have h0 : (0 : H) ∈ S := ⟨zeroPos, by simpa using hR.le, by simp⟩
  obtain ⟨x,hx,hmax⟩ := maximal h0 hS (R := R) fun _ h => ⟨h.1,h.2.1⟩
  have hnorm : ‖x‖ = R := by
    refine le_antisymm hx.2.1 ?_
    by_contra! hlt
    obtain ⟨A,hA⟩ := ho x
    obtain ⟨r,hr,hodd⟩ := hA (α/2) (by positivity)
    obtain ⟨t,ht,ht'⟩ := exists_between (lt_min hr (sub_pos.mpr hlt))
    obtain ⟨htr,htR⟩ := lt_min_iff.mp ht'
    obtain ⟨i,hi⟩ := smallAxis A (α*t/4) (by positivity)
    let h := t • axis i
    have hh : Pos h := posScale (axisPos i) ht.le
    have hn : ‖h‖ = t := by
      unfold h
      rw [norm_smul, Real.norm_of_nonneg ht.le, axisNorm, mul_one]
    have hA' : A h = t * A (axis i) := by unfold h; rw [map_smul,smul_eq_mul]
    have h1 := (abs_le.mp (hodd h (by rwa [hn]))).2
    rw [hn,hA'] at h1
    have h2 : g (x+h) ≤ g x + α * t ^ 2 := by
      linarith only [h1,hm x h hh,mul_lt_mul_of_pos_left hi ht]
    have h3 : ‖x‖ ^ 2 + t ^ 2 ≤ ‖x+h‖ ^ 2 := by
      rw [norm_add_sq_real,hn]
      linarith only [innerPos hx.1 hh]
    have h4 : x + h ∈ S := by
      refine ⟨posAdd hx.1 hh, ?_, ?_⟩
      · linarith only [norm_add_le x h,hn,htR]
      · linarith only [h2,hx.2.2,mul_le_mul_of_nonneg_left h3 ha.le]
    have h5 := hmax (x + h) h4 fun j => le_add_of_nonneg_right (hh j)
    nlinarith only [h5, h3,ht]
  exact ⟨x,hx.1,hnorm,by rw [← hnorm]; exact hx.2.2⟩

/-- The exact obstruction with arbitrary prescribed radius and two errors.
The lower comparison is needed only on the positive part of the sphere. -/
theorem barrier {g : H → ℝ} {a b R : ℝ} (hR : 0 < R)
    (hg : ConvexOn ℝ univ g) (ho : OddEstimate g)
    (hu : ∀ x, g x ≤ f x + b)
    (hl : ∀ x, Pos x → ‖x‖ = R → f x - a ≤ g x) : R ≤ a+b := by
  by_contra! hbad
  let α := (R - (a+b))/(2*R^2)
  have ha : 0 < α := div_pos (sub_pos.mpr hbad) (by positivity)
  obtain ⟨x,hx,hn,hs⟩ := flat (minorantLip hg hu).continuous ho
      (minorantMono hg hu) hR ha
  have h1 := hl x hx hn
  rw [normOnCone hx, hn] at h1
  have h2 := hu 0
  rw [atOrigin] at h2
  have he : α * (2*R^2) = R - (a+b) := div_mul_cancel₀ _ (by positivity)
  linarith only [he,h1,h2,hs,hbad]

theorem peanoBarrier {g : H → ℝ} {a b R : ℝ} (hR : 0 < R)
    (hg : ConvexOn ℝ univ g) (ho : PeanoTwo g)
    (hu : ∀ x, g x ≤ f x + b)
    (hl : ∀ x, Pos x → ‖x‖ = R → f x - a ≤ g x) : R ≤ a+b :=
  barrier hR hg (oddPeano ho) hu hl

theorem noMinorant {a : ℝ} (ha : a < 1) :
    ¬ ∃ g : H → ℝ, ContDiff ℝ 2 g ∧ ConvexOn ℝ univ g ∧
       (∀ x, g x ≤ f x) ∧ (∀ x ∈ Metric.closedBall (0:H) 1, f x - a ≤ g x) := by
  rintro ⟨g,hc,hg,hu,hl⟩
  have h := barrier (a := a) (b := 0) (R := 1) zero_lt_one hg (oddC2 hc)
    (fun x => by simpa using hu x) (fun x _ hx => hl x (by simp [Metric.mem_closedBall,hx]))
  linarith

theorem noUniform (a : ℝ) :
    ¬ ∃ g : H → ℝ, ContDiff ℝ 2 g ∧ ConvexOn ℝ univ g ∧
          ∀ x, |f x - g x| ≤ a := by
  rintro ⟨g,hc,hg,he⟩
  have hR : 0 < 1 + 2 * |a| := by positivity
  have h := barrier (a := a) (b := a) hR hg (oddC2 hc)
    (fun x => by linarith only [(abs_le.mp (he x)).1])
    (fun x _ _ => by linarith only [(abs_le.mp (he x)).2])
  linarith only [h,le_abs_self a]

/-- Counterexample to Open Problem 1.5. -/
theorem problem15 :
    LipschitzWith 1 f ∧ ConvexOn ℝ univ f ∧
    Convex ℝ (Metric.closedBall (0:H) 1) ∧
    Bornology.IsBounded (Metric.closedBall (0:H) 1) ∧
    ¬ ∃ g : H → ℝ, ContDiff ℝ ∞ g ∧ ConvexOn ℝ univ g ∧
       (∀ x, g x ≤ f x) ∧ (∀ x ∈ Metric.closedBall (0:H) 1, f x - 1/4 ≤ g x) := by
  refine ⟨lipschitz,convex,convex_closedBall _ _,Metric.isBounded_closedBall,?_⟩
  rintro ⟨g,hc,hg,hu,hl⟩
  exact noMinorant (a := 1/4) (by norm_num) ⟨g,hc.of_le (by simp),hg,hu,hl⟩

/-- Counterexample to Open Problem 1.4, even at arbitrary finite error. -/
theorem problem14 (a : ℝ) :
    LipschitzWith 1 f ∧ ConvexOn ℝ univ f ∧
    ¬ ∃ g : H → ℝ, ContDiff ℝ ∞ g ∧ ConvexOn ℝ univ g ∧
          ∀ x, |f x - g x| ≤ a := by
  refine ⟨lipschitz,convex,?_⟩
  rintro ⟨g,hc,hg,he⟩
  exact noUniform a ⟨g,hc.of_le (by simp),hg,he⟩

#print axioms zeroPos
#print axioms posAdd
#print axioms posScale
#print axioms axisPos
#print axioms axisNorm
#print axioms innerPos
#print axioms smallAxis
#print axioms gain
#print axioms valuesNonempty
#print axioms innerBound
#print axioms leF
#print axioms fLe
#print axioms atOrigin
#print axioms monotoneLeft
#print axioms normOnCone
#print axioms fSub
#print axioms lipschitz
#print axioms convex
#print axioms maximal
#print axioms oddPeano
#print axioms oddDiff
#print axioms oddC2
#print axioms supportFormula
#print axioms increments
#print axioms minorantMono
#print axioms minorantLip
#print axioms closedPos
#print axioms flat
#print axioms barrier
#print axioms peanoBarrier
#print axioms noMinorant
#print axioms noUniform
#print axioms problem15
#print axioms problem14
end Quadrant
