import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Normed.Operator.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
open Set Filter Topology Function Metric Finset
noncomputable section

/-!
## From exact scalar pairings to a metric quotient of a closed subspace

The labels need no linearity or continuity.  The map on their closed linear
span is recovered through the closed span of the pairs in a product.
-/

namespace Pairing
set_option maxHeartbeats 800000

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup X] [NormedSpace ℝ X]

def DenseSphere (y : ℕ → X) : Prop :=
  ∀ x : X, ‖x‖ = 1 → ∀ ε : ℝ, 0 < ε → ∃ n, ‖x - y n‖ < ε

def Exact (e : ℕ → E) (y : ℕ → X) : Prop :=
  ∀ b : X →L[ℝ] ℝ, ‖b‖ = 1 →
    ∃ l : E →L[ℝ] ℝ, ‖l‖ ≤ 1 ∧ ∀ n, l (e n) = b (y n)

def graph (e : ℕ → E) (y : ℕ → X) : Submodule ℝ (E × X) :=
  (Submodule.span ℝ (Set.range fun n => (e n, y n))).topologicalClosure

variable {e : ℕ → E} {y : ℕ → X}

theorem graphClosed : IsClosed (graph e y : Set (E × X)) :=
  Submodule.isClosed_topologicalClosure _

theorem graphMem (n : ℕ) : (e n, y n) ∈ graph e y :=
  Submodule.le_topologicalClosure _ (Submodule.subset_span (Set.mem_range_self n))

theorem graphEqual {l : E →L[ℝ] ℝ} {b : X →L[ℝ] ℝ}
    (h : ∀ n, l (e n) = b (y n)) (z : graph e y) :
    l z.val.1 = b z.val.2 := by
  let T := l.comp (ContinuousLinearMap.fst ℝ E X) - b.comp (ContinuousLinearMap.snd ℝ E X)
  have hT : graph e y ≤ T.ker := by
    apply Submodule.topologicalClosure_minimal _ _ T.isClosed_ker
    apply Submodule.span_le.mpr
    rintro _ ⟨n, rfl⟩
    change l (e n) - b (y n) = 0
    exact sub_eq_zero.mpr (h n)
  exact sub_eq_zero.mp (show l z.val.1 - b z.val.2 = 0 from hT z.property)

theorem graphBound (h : Exact e y) (z : graph e y) : ‖z.val.2‖ ≤ ‖z.val.1‖ := by
  by_cases hz : ‖z.val.2‖ = 0
  · rw [hz]
    exact norm_nonneg _
  obtain ⟨b, hb, hval⟩ := exists_dual_vector ℝ z.val.2 hz
  obtain ⟨l, hl, hn⟩ := h b hb
  have heq : l z.val.1 = ‖z.val.2‖ := by
    rw [graphEqual hn z]
    exact hval
  calc
    ‖z.val.2‖ = ‖l z.val.1‖ := by rw [heq, norm_norm]
    _ ≤ ‖l‖ * ‖z.val.1‖ := l.le_opNorm _
    _ ≤ 1 * ‖z.val.1‖ := mul_le_mul_of_nonneg_right hl (norm_nonneg _)
    _ = _ := one_mul _

theorem graphNorm (h : Exact e y) (z : graph e y) :
    ‖z‖ = ‖z.val.1‖ := by
  rw [← Submodule.norm_coe, Prod.norm_def, max_eq_left (graphBound h z)]

def first (h : Exact e y) : graph e y →ₗᵢ[ℝ] E where
  toLinearMap := (LinearMap.fst ℝ E X).comp (graph e y).subtype
  norm_map' z := (graphNorm h z).symm

def second (e : ℕ → E) (y : ℕ → X) : graph e y →L[ℝ] X :=
  (ContinuousLinearMap.snd ℝ E X).comp (graph e y).subtypeL

theorem graphContraction (h : Exact e y) (z : graph e y) : ‖second e y z‖ ≤ ‖z‖ := by
  rw [graphNorm h]
  exact graphBound h z

theorem graphLifts (h : Exact e y) (he : ∀ n, ‖e n‖ ≤ 1) (n : ℕ) :
    ∃ z : graph e y, ‖z‖ ≤ 1 ∧ second e y z = y n := by
  let z : graph e y := ⟨(e n, y n), graphMem n⟩
  exact ⟨z, (graphNorm h z).trans_le (he n), rfl⟩

theorem firstClosed [CompleteSpace E] [CompleteSpace X] (h : Exact e y) :
    IsClosed ((first h).toLinearMap.range : Set E) := by
  let hClosed : IsClosed (graph e y : Set (E × X)) := graphClosed
  let hComplete : CompleteSpace (graph e y) := IsClosed.completeSpace_coe
  exact (first h).isometry.isUniformInducing.isComplete_range.isClosed

section Lifting

variable {T : E →L[ℝ] X}

/-- One step obtained from the dense unit directions. -/
theorem approximateLift (hy : DenseSphere y)
    (hT : ∀ n, ∃ v, ‖v‖ ≤ 1 ∧ T v = y n) (x : X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ v, ‖v‖ ≤ ‖x‖ ∧ ‖x - T v‖ ≤ δ * ‖x‖ := by
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx]⟩
  have hx' := norm_pos_iff.mpr hx
  have hu : ‖‖x‖⁻¹ • x‖ = 1 := by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hx'.ne']
  obtain ⟨n, hn⟩ := hy _ hu δ hδ
  obtain ⟨v, hv, hv'⟩ := hT n
  refine ⟨‖x‖ • v, ?_, ?_⟩
  · rw [norm_smul, norm_norm]
    exact mul_le_of_le_one_right hx'.le hv
  · rw [map_smul, hv']
    have hscaled := mul_le_mul_of_nonneg_left hn.le hx'.le
    calc
      ‖x - ‖x‖ • y n‖ = ‖‖x‖ • (‖x‖⁻¹ • x - y n)‖ := by
        rw [smul_sub, smul_inv_smul₀ hx'.ne']
      _ = ‖x‖ * ‖‖x‖⁻¹ • x - y n‖ := by rw [norm_smul, norm_norm]
      _ ≤ ‖x‖ * δ := hscaled
      _ = _ := mul_comm _ _

/-- A residual shrinking by a factor two gives a convergent sum of lifts. -/
theorem residualSeries [CompleteSpace E]
    (x : X) (v : ℕ → E) (r : ℕ → X) (h0 : r 0 = x)
    (hstep : ∀ n, r (n+1) = r n - T (v n))
    (hv : ∀ n, ‖v n‖ ≤ ‖r n‖)
    (hr : ∀ n, ‖r (n+1)‖ ≤ 1/2 * ‖r n‖) :
    ∃ z, T z = x ∧ ‖z‖ ≤ 2 * ‖x‖ := by
  have bound (n : ℕ) : ‖r n‖ ≤ (1/2 : ℝ)^n * ‖x‖ := by
    induction n with
    | zero => simp [h0]
    | succ n ih =>
      rw [pow_succ', mul_assoc]
      exact (hr n).trans (mul_le_mul_of_nonneg_left ih (by norm_num))
  have hv' (n : ℕ) : ‖v n‖ ≤ (1/2 : ℝ)^n * ‖x‖ := (hv n).trans (bound n)
  have hsum : HasSum (fun n : ℕ => (1/2 : ℝ)^n * ‖x‖) (2 * ‖x‖) := by
    have hh := summable_geometric_two.hasSum
    rw [tsum_geometric_two] at hh
    exact hh.mul_right _
  have vsum : Summable v := .of_norm_bounded hsum.summable hv'
  refine ⟨∑' n, v n, ?_, vsum.hasSum.norm_le_of_bounded hsum hv'⟩
  have lim : Tendsto r atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    have h := (tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0:ℝ) ≤ 1/2 by norm_num) (by norm_num)).mul_const ‖x‖
    rw [zero_mul] at h
    exact squeeze_zero (fun _ => norm_nonneg _) bound h
  have telescope (n : ℕ) : T (∑ k ∈ Finset.range n, v k) = x - r n := by
    induction n with
    | zero => simp [h0]
    | succ n ih =>
      rw [Finset.sum_range_succ, map_add, ih, hstep n]
      abel
  have hlim := (T.continuous.tendsto _).comp vsum.hasSum.tendsto_sum_nat
  simp only [Function.comp_def, telescope] at hlim
  exact tendsto_nhds_unique hlim (by simpa using (tendsto_const_nhds (x := x)).sub lim)

theorem liftTwo [CompleteSpace E] (hy : DenseSphere y)
    (hT : ∀ n, ∃ v, ‖v‖ ≤ 1 ∧ T v = y n) (x : X) :
    ∃ z, T z = x ∧ ‖z‖ ≤ 2 * ‖x‖ := by
  choose pick hp using fun u => approximateLift hy hT u (show (0:ℝ) < 1/2 by norm_num)
  let step := fun u => u - T (pick u)
  let r : ℕ → X := fun n => step^[n] x
  have hstep (n : ℕ) : r (n+1) = r n - T (pick (r n)) := by
    simpa only [r, step] using iterate_succ_apply' step n x
  refine residualSeries (T := T) x (fun n => pick (r n)) r rfl hstep
    (fun n => (hp _).1) ?_
  intro n
  rw [hstep]
  exact (hp _).2

/-- After an accurate initial lift the residual can use the cruder uniform bound. -/
theorem exactLift [CompleteSpace E] (hy : DenseSphere y)
    (hT : ∀ n, ∃ v, ‖v‖ ≤ 1 ∧ T v = y n) (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ z, T z = x ∧ ‖z‖ < ‖x‖ + ε := by
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx, hε]⟩
  have hp := norm_pos_iff.mpr hx
  have hδ : 0 < (ε/4) / ‖x‖ := div_pos (by linarith) hp
  obtain ⟨v, hv, hr⟩ := approximateLift hy hT x hδ
  rw [div_mul_cancel₀ _ hp.ne'] at hr
  obtain ⟨w, hw, hw'⟩ := liftTwo hy hT (x - T v)
  refine ⟨v+w, by rw [map_add, hw, add_sub_cancel], ?_⟩
  exact (norm_add_le v w).trans_lt (by linarith)

end Lifting

section MetricQuotient

variable (T : E →L[ℝ] X)

def NearLifts : Prop :=
  ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ z, T z = x ∧ ‖z‖ < ‖x‖ + ε

theorem onto (hl : NearLifts T) : Surjective T := by
  intro x
  obtain ⟨z, hz, _⟩ := hl x 1 zero_lt_one
  exact ⟨z, hz⟩

theorem openBallImage (hc : ∀ z, ‖T z‖ ≤ ‖z‖) (hl : NearLifts T) (r : ℝ) :
    T '' Metric.ball 0 r = Metric.ball 0 r := by
  ext x
  simp only [Set.mem_image, Metric.mem_ball, dist_zero_right]
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact (hc z).trans_lt hz
  · intro hx
    obtain ⟨z, hz, hz'⟩ := hl x (r - ‖x‖) (sub_pos.mpr hx)
    exact ⟨z, by linarith, hz⟩

theorem quotientIsometry (hc : ∀ z, ‖T z‖ ≤ ‖z‖) (hl : NearLifts T) :
    Nonempty ((E ⧸ T.ker) ≃ₗᵢ[ℝ] X) := by
  let A := T.toLinearMap.quotKerEquivOfSurjective (onto T hl)
  have hA (v : E) : A (Submodule.Quotient.mk v) = T v :=
    LinearMap.quotKerEquivOfSurjective_apply_mk _ _ _
  refine ⟨{ A with norm_map' := ?_ }⟩
  intro q
  change ‖A q‖ = ‖q‖
  apply le_antisymm
  · apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨v, eq, hv⟩ := Submodule.Quotient.norm_mk_lt q hε
    have hh : A q = T v := (congrArg A eq.symm).trans (hA v)
    rw [hh]
    exact (hc v).trans hv.le
  · apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨v, eq, hv⟩ := hl (A q) ε hε
    have hq : (Submodule.Quotient.mk v : E ⧸ T.ker) = q :=
      A.injective ((hA v).trans eq)
    exact (congrArg norm hq.symm).trans_le ((Submodule.Quotient.norm_mk_le T.ker v).trans hv.le)

end MetricQuotient

/-- Contraction, all open balls, the original equations and a linear isometry
of the quotient by the kernel.  The linear map realizes all input pairs. -/
theorem subquotient [CompleteSpace E] [CompleteSpace X]
    (he : ∀ n, ‖e n‖ ≤ 1) (hy : DenseSphere y) (h : Exact e y) :
    ∃ (M : Submodule ℝ E), IsClosed (M : Set E) ∧
    ∃ Q : M →L[ℝ] X, ‖Q‖ ≤ 1 ∧ Surjective Q ∧
       (∀ n, ∃ v : M, (v : E) = e n ∧ Q v = y n) ∧
       (∀ r : ℝ, Q '' Metric.ball 0 r = Metric.ball 0 r) ∧
       IsClosed (Q.ker : Set M) ∧ Nonempty ((M ⧸ Q.ker) ≃ₗᵢ[ℝ] X) := by
  let hClosed : IsClosed (graph e y : Set (E × X)) := graphClosed
  let hComplete : CompleteSpace (graph e y) := IsClosed.completeSpace_coe
  let M := (first h).toLinearMap.range
  let I : graph e y ≃ₗᵢ[ℝ] M := (first h).equivRange
  let Q : M →L[ℝ] X := (second e y).comp I.symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hQ (z : graph e y) : Q (I z) = second e y z := by
    change second e y (I.symm (I z)) = _
    rw [I.symm_apply_apply]
  have hc (v : M) : ‖Q v‖ ≤ ‖v‖ := by
    change ‖second e y (I.symm v)‖ ≤ _
    exact (graphContraction h _).trans_eq (I.symm.norm_map v)
  have hl : NearLifts Q := by
    intro x ε hε
    obtain ⟨z, hz, hz'⟩ := exactLift hy (graphLifts h he) x hε
    exact ⟨I z, (hQ z).trans hz, (I.norm_map z).trans_lt hz'⟩
  refine ⟨M, firstClosed h, Q, Q.opNorm_le_bound zero_le_one (fun v => by
    rw [one_mul]; exact hc v), onto Q hl, ?_, openBallImage Q hc hl, Q.isClosed_ker,
    quotientIsometry Q hc hl⟩
  intro n
  let z : graph e y := ⟨(e n, y n), graphMem n⟩
  exact ⟨I z, rfl, hQ z⟩

end Pairing


/-!
## Real scalar clipping and exact recovery

Indexing starts at zero.  The term at n below is the entry with weight
2^(-(n+1)) in the manuscript.
-/
namespace Clipping

def clip (x : ℝ) : ℝ := max (-1) (min 1 x)

def signal (r a : ℕ → ℝ) (n : ℕ) : ℝ := clip (2*r n + a n)

def Fits (r a : ℕ → ℝ) : Prop :=
  (∀ n, |a n| ≤ (1/2 : ℝ)^n / 32) ∧
  (∀ n, r (n+1) = 2*r n - signal r a n)

theorem unitClip (x : ℝ) : |clip x| ≤ 1 := by
  unfold clip
  rw [abs_le]
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

theorem oneStep (x a δ : ℝ) (ha : |a| ≤ δ) :
    |2*x - clip (2*x+a)| ≤ max (2*|x|-1) δ := by
  have ha' := abs_le.mp ha
  have h₁ := le_abs_self x
  have h₂ := neg_le_abs x
  have h₃ : 2*|x|-1 ≤ max (2*|x|-1) δ := le_max_left _ _
  have h₄ : δ ≤ max (2*|x|-1) δ := le_max_right _ _
  have h₅ := abs_nonneg a
  by_cases up : 1 ≤ 2*x+a
  · rw [clip, min_eq_left up, max_eq_right (by norm_num), abs_le]
    constructor <;> linarith
  by_cases down : 2*x+a ≤ -1
  · rw [clip, min_eq_right (by linarith : 2*x+a ≤ 1), max_eq_left down, abs_le]
    constructor <;> linarith
  rw [clip, min_eq_right (le_of_not_ge up), max_eq_right (le_of_not_ge down), abs_le]
  constructor <;> linarith

variable {r a : ℕ → ℝ}

theorem stepSize (h : Fits r a) (n : ℕ) :
    |r (n+1)| ≤ max (2*|r n|-1) ((1/2 : ℝ)^n /32) := by
  rw [h.2 n]
  exact oneStep _ _ _ (h.1 n)

theorem noiseSmall (n : ℕ) : (1/2 : ℝ)^n /32 ≤ 1/32 := by
  have h : (1/2 : ℝ)^n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  linarith

/-- A uniform bound depending only on the initial margin from the endpoints. -/
theorem marginBound (h : Fits r a) {R : ℝ} (hR : R ≤ 1)
    (h0 : |r 0| ≤ R) (n : ℕ) :
    |r n| ≤ max (3/4) (1-((n:ℝ)+1)*(1-R)) := by
  induction n with
  | zero => exact h0.trans ((show R ≤ 1-((0:ℕ)+1:ℝ)*(1-R) by norm_num).trans
                       (le_max_right _ _))
  | succ n ih =>
    push_cast
    refine (stepSize h n).trans (max_le ?_ ?_)
    · rcases le_max_iff.mp ih with ih|ih
      · exact le_max_of_le_left (by linarith)
      · apply le_max_of_le_right
        have hn : 0 ≤ (n:ℝ)*(1-R) := mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hR)
        linarith
    · exact le_max_of_le_left (by linarith [noiseSmall n])

theorem uniformSmall {R : ℝ} (hR : R < 1) :
    ∃ N : ℕ, ∀ r a : ℕ → ℝ, Fits r a → |r 0| ≤ R → ∀ n ≥ N,
       |r (n+1)| ≤ (1/2 : ℝ)^n /32 := by
  obtain ⟨m, hm⟩ := exists_nat_gt (1/(1-R))
  have hr : 0 < 1-R := sub_pos.mpr hR
  rw [div_lt_iff₀ hr] at hm
  refine ⟨m+2, ?_⟩
  intro u b hu h0 n hn
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [show m + 2 + i = (m+i)+2 by omega]
  let k := m+i
  have h₁ : |u k| ≤ 3/4 := by
    refine (marginBound hu hR.le h0 k).trans (max_le le_rfl ?_)
    have hk : (m:ℝ) ≤ k := by exact_mod_cast Nat.le_add_right m i
    linarith [mul_le_mul_of_nonneg_right hk hr.le]
  have h₂ : |u (k+1)| ≤ 17/32 := by
    exact (stepSize hu k).trans (max_le (by linarith) (by linarith [noiseSmall k]))
  have h₃ : |u (k+2)| ≤ 3/32 := by
    exact (stepSize hu (k+1)).trans
      (max_le (by linarith) (by linarith [noiseSmall (k+1)]))
  refine (stepSize hu (k+2)).trans (max_le ?_ le_rfl)
  exact (show 2 * |u (k+2)| - 1 ≤ 0 by linarith).trans
    (div_nonneg (pow_nonneg (by norm_num) _) (by norm_num))

theorem uniformVanishing {R : ℝ} (hR : R < 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ r a : ℕ → ℝ, Fits r a → |r 0| ≤ R → ∀ n ≥ N,
       |signal r a n| < ε := by
  obtain ⟨m, hm⟩ := uniformSmall hR
  have hl := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0:ℝ) ≤ 1/2 by norm_num) (by norm_num)
  obtain ⟨l, hl'⟩ := eventually_atTop.1 (hl.eventually (gt_mem_nhds hε))
  refine ⟨max l m + 1, ?_⟩
  intro u b hu h0 n hn
  cases n with
  | zero => omega
  | succ k =>
    have hk : (1/2:ℝ)^k < ε := hl' k (by omega)
    have h₁ := hm u b hu h0 k (by omega)
    have h₂ := hm u b hu h0 (k+1) (by omega)
    rw [pow_succ] at h₂
    rw [abs_le] at h₁ h₂
    rw [abs_lt]
    constructor <;> linarith [hu.2 (k+1)]


def weight (n : ℕ) : ℝ := (1 / 2 : ℝ)^n * (1 / 2)

theorem weightSum : HasSum weight 1 := by
  have hh := summable_geometric_two.hasSum
  rw [tsum_geometric_two] at hh
  unfold weight
  simpa using hh.mul_right (1/2 : ℝ)

theorem weightPos (n : ℕ) : 0 ≤ weight n :=
  mul_nonneg (pow_nonneg (by norm_num) _) (by norm_num)

theorem recovers (h : Fits r a) (h0 : |r 0| ≤ 1) :
    Tendsto (fun n => ∑ k ∈ Finset.range n, weight k * signal r a k) atTop (𝓝 (r 0)) := by
  have heq (n : ℕ) :
      ∑ k ∈ Finset.range n, weight k * signal r a k =
        r 0 - (1/2 : ℝ)^n * r n := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih, h.2 n, pow_succ, weight]; ring
  have hlim : Tendsto (fun n : ℕ => (1/2 : ℝ)^n * r n) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) ?_
      (tendsto_pow_atTop_nhds_zero_of_lt_one (show (0:ℝ) ≤ 1/2 by norm_num) (by norm_num))
    intro n
    have hr : |r n| ≤ 1 := by
      refine (marginBound h le_rfl h0 n).trans (max_le (by norm_num) ?_)
      simp
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg
      (show 0 ≤ (1/2:ℝ)^n from pow_nonneg (by norm_num) _)]
    exact mul_le_of_le_one_right (pow_nonneg (by norm_num) _) hr
  simp only [heq]
  simpa using (tendsto_const_nhds (x := r 0)).sub hlim

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Uniformly bounded evaluation functionals with the prescribed clipped values
give one norm-bounded functional with exact pairings on the entire sequence. -/
theorem average (e : ℕ → E) (s : ℕ → ℝ)
    (f : ℕ → E →L[ℝ] ℝ) (hf : ∀ n, ‖f n‖ ≤ 1)
    (h : ∀ n, ∃ r a : ℕ → ℝ, Fits r a ∧ r 0 = s n ∧ |r 0| ≤ 1 ∧
          ∀ k, f k (e n) = signal r a k) :
    ∃ l : E →L[ℝ] ℝ, ‖l‖ ≤ 1 ∧ ∀ n, l (e n) = s n := by
  let u (k : ℕ) := weight k • f k
  have hb (k : ℕ) : ‖u k‖ ≤ weight k := by
    unfold u
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (weightPos k)]
    exact mul_le_of_le_one_right (weightPos k) (hf k)
  have hs : Summable u := .of_norm_bounded weightSum.summable hb
  refine ⟨∑' k, u k, hs.hasSum.norm_le_of_bounded weightSum hb, ?_⟩
  intro n
  obtain ⟨v, b, hv, heq, h0, hsig⟩ := h n
  let A := ContinuousLinearMap.apply ℝ ℝ (e n)
  have hl := (hs.hasSum.map A A.continuous).tendsto_sum_nat
  have hs' (k : ℕ) : u k (e n) = weight k * signal v b k := by
    change weight k * f k (e n) = _
    rw [hsig]
  simp only [Function.comp_def, A, ContinuousLinearMap.apply_apply, hs'] at hl
  exact (tendsto_nhds_unique hl (recovers hv h0)).trans heq

/-- Exact isometric subquotient from the real scalar recursive approximation. -/
theorem subquotient [CompleteSpace E] [CompleteSpace X]
    (e : ℕ → E) (y : ℕ → X) (he : ∀ n, ‖e n‖ ≤ 1) (hy : Pairing.DenseSphere y)
    (h : ∀ b : X →L[ℝ] ℝ, ‖b‖ = 1 →
       ∃ f : ℕ → E →L[ℝ] ℝ, (∀ k, ‖f k‖ ≤ 1) ∧
       ∀ n, ∃ r a : ℕ → ℝ, Fits r a ∧ r 0 = b (y n) ∧ |r 0| ≤ 1 ∧
         ∀ k, f k (e n) = signal r a k) :
    ∃ (M : Submodule ℝ E), IsClosed (M : Set E) ∧
    ∃ Q : M →L[ℝ] X, ‖Q‖ ≤ 1 ∧ Surjective Q ∧
       (∀ n, ∃ v : M, (v : E) = e n ∧ Q v = y n) ∧
       (∀ r : ℝ, Q '' Metric.ball 0 r = Metric.ball 0 r) ∧
       IsClosed (Q.ker : Set M) ∧ Nonempty ((M ⧸ Q.ker) ≃ₗᵢ[ℝ] X) := by
  apply Pairing.subquotient he hy
  intro b hb
  obtain ⟨f, hf, hsig⟩ := h b hb
  exact average e (fun n => b (y n)) f hf hsig

end Clipping

#print axioms Pairing.graphClosed
#print axioms Pairing.graphMem
#print axioms Pairing.graphEqual
#print axioms Pairing.graphBound
#print axioms Pairing.graphNorm
#print axioms Pairing.graphContraction
#print axioms Pairing.graphLifts
#print axioms Pairing.firstClosed
#print axioms Pairing.approximateLift
#print axioms Pairing.residualSeries
#print axioms Pairing.liftTwo
#print axioms Pairing.exactLift
#print axioms Pairing.onto
#print axioms Pairing.openBallImage
#print axioms Pairing.quotientIsometry
#print axioms Pairing.subquotient
#print axioms Clipping.unitClip
#print axioms Clipping.oneStep
#print axioms Clipping.stepSize
#print axioms Clipping.noiseSmall
#print axioms Clipping.marginBound
#print axioms Clipping.uniformSmall
#print axioms Clipping.uniformVanishing
#print axioms Clipping.weightSum
#print axioms Clipping.weightPos
#print axioms Clipping.recovers
#print axioms Clipping.average
#print axioms Clipping.subquotient
