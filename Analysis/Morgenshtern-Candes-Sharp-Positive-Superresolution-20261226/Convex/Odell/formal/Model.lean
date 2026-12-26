import Greedy
import Odell
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Metrizable.Basic

/-!
# Assembly of the compact set and the clipped functionals

We take the closure of the coherent digit rows inside a countable product
of unit intervals. Each level has countable compact pointwise closure and
the digits vanish uniformly for each fixed input label. Thus the closure
of all levels adds at most the zero row to the union of their closures.
-/

open Set Filter Topology Metric
noncomputable section
namespace Predictor

set_option maxHeartbeats 1000000

def scale (n : ℕ) : ℝ := ((1/2 : ℝ)^n/32) / (2:ℝ)^(n+1)

def digit (i : ℕ) (z : Seq × Seq) : Seq :=
  fun k => Clipping.clip (2^(i+1)*z.2 k - 2*z.1 k)

def advance (i : ℕ) (z : Seq × Seq) : Seq :=
  fun k => 2*z.1 k + digit i z k

theorem digitContinuous (i : ℕ) : Continuous (digit i) := by
  apply continuous_pi
  intro k
  unfold digit Clipping.clip
  exact continuous_const.max (continuous_const.min
    ((continuous_const.mul ((continuous_apply k).comp continuous_snd)).sub
      (continuous_const.mul ((continuous_apply k).comp continuous_fst))))

theorem advanceContinuous (i : ℕ) : Continuous (advance i) := by
  apply continuous_pi
  intro k
  exact (continuous_const.mul ((continuous_apply k).comp continuous_fst)).add
    ((continuous_apply k).comp (digitContinuous i))

def states (A : ℕ → Set Seq) : ℕ → Set Seq
  | 0 => {0}
  | i+1 => advance i '' (states A i ×ˢ A i)

def rows (A : ℕ → Set Seq) (i : ℕ) : Set Seq :=
  digit i '' (states A i ×ˢ A i)

theorem rowsSmall {A : ℕ → Set Seq} (h : ∀ i, Small (A i)) (i : ℕ) :
    Small (rows A i) := by
  have hs (j : ℕ) : Small (states A j) := by
    induction j with
    | zero => exact singletonSmall _
    | succ j ih => exact combine ih (h j) _ (advanceContinuous _)
  exact combine (hs i) (h i) _ (digitContinuous _)

def state (f : ℕ → Seq) : ℕ → Seq
  | 0 => 0
  | i+1 => advance i (state f i,f i)

def output (f : ℕ → Seq) (i : ℕ) := digit i (state f i, f i)

theorem outputMem {A : ℕ → Set Seq} {f : ℕ → Seq} (hf : ∀ i, f i ∈ A i)
    (n : ℕ) : output f n ∈ rows A n := by
  have hs (i : ℕ) : state f i ∈ states A i := by
    induction i with
    | zero => exact Set.mem_singleton _
    | succ i ih => exact ⟨_, ⟨ih, hf i⟩, rfl⟩
  exact ⟨_, ⟨hs n, hf n⟩, rfl⟩

theorem fitsOutput {f : ℕ → Seq} {s : ℝ} {k : ℕ}
    (hf : ∀ i, |s - f i k| ≤ scale i) :
    ∃ r a : ℕ → ℝ, Clipping.Fits r a ∧ r 0 = s ∧
      ∀ i, output f i k = Clipping.signal r a i := by
  let r (i : ℕ) := (2:ℝ)^i * s - state f i k
  let a (i : ℕ) := (2:ℝ)^(i+1) * (f i k - s)
  have heq (i : ℕ) : output f i k = Clipping.signal r a i := by
    change Clipping.clip (_ - _) = Clipping.clip (_ + _)
    congr 1
    dsimp only [r,a]
    ring
  refine ⟨r, a, ⟨?_, ?_⟩, ?_, heq⟩
  · intro i
    unfold a
    rw [abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ 2^(i+1)),
      abs_sub_comm, mul_comm]
    exact (le_div_iff₀ (by positivity : (0:ℝ) < 2^(i+1))).mp (hf i)
  · intro i
    rw [← heq]
    simp only [r, state, advance, output]
    ring
  · simp [r,state]

/- Unit-valued coherent rows are those obtained along one full sequence
of pointwise approximants to the same functional. -/
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def tracks (y : ℕ → H) (A : ℕ → Set Seq) (b : H →L[ℝ] ℝ)
    (f : ℕ → Seq) : Prop :=
  ‖b‖ = 1 ∧ ∀ i, f i ∈ A i ∧ ∀ k, |b (y k) - f i k| ≤ scale i

def coherent (y : ℕ → H) (A : ℕ → Set Seq) (i : ℕ) : Set Seq :=
  {z | ∃ b f, tracks y A b f ∧ z = output f i}

def space (y : ℕ → H) (A : ℕ → Set Seq) : Set Seq :=
  closure (⋃ i, coherent y A i)

theorem uniformTail {y : ℕ → H} (hy : ∀ k, ‖y k‖ < 1)
    (A : ℕ → Set Seq) (k : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n ≥ N, ∀ z ∈ coherent y A n, |z k| < ε := by
  obtain ⟨N, hN⟩ := Clipping.uniformVanishing (hy k) hε
  refine ⟨N, ?_⟩
  rintro n hn _ ⟨b, f, hf, rfl⟩
  obtain ⟨r, a, h, h0, hsig⟩ := fitsOutput (fun i => (hf.2 i).2 k)
  rw [hsig]
  apply hN r a h _ n hn
  rw [h0, ← Real.norm_eq_abs]
  simpa only [hf.1, one_mul] using b.le_opNorm (y k)

theorem spaceCountable {y : ℕ → H} (hy : ∀ k, ‖y k‖ < 1)
    {A : ℕ → Set Seq} (ha : ∀ i, Small (A i)) : (space y A).Countable := by
  apply Set.Countable.mono _ ((Set.countable_iUnion (fun i =>
    (rowsSmall ha i).countable)).insert 0)
  intro z hz
  by_cases hzero : z = 0
  · exact Set.mem_insert_iff.mpr (Or.inl hzero)
  obtain ⟨k, hk⟩ : ∃ k, z k ≠ 0 := by
    by_contra! h
    exact hzero (funext h)
  have hp := abs_pos.mpr hk
  obtain ⟨N, hN⟩ := uniformTail hy A k (half_pos hp)
  let U : Set Seq := {v | |v k| ≤ |z k|/2}
  have hU : IsClosed U := isClosed_le (continuous_apply k).abs continuous_const
  have hcover : space y A ⊆ U ∪ Set.accumulate (rows A) N := by
    apply closure_minimal _ (hU.union
      (isCompact_accumulate (fun i => (rowsSmall ha i).compact) N).isClosed)
    intro v hv
    obtain ⟨n,hn⟩ := Set.mem_iUnion.mp hv
    rcases le_total N n with h|h
    · exact Or.inl (hN n h v hn).le
    · obtain ⟨b, f, hf, rfl⟩ := hn
      exact Or.inr (Set.mem_iUnion₂.mpr
        ⟨n, h, outputMem (fun i => (hf.2 i).1) n⟩)
  rcases hcover hz with h|h
  · exact False.elim ((not_le.mpr (half_lt_self hp)) h)
  · obtain ⟨n, -, h'⟩ := Set.mem_iUnion₂.mp h
    exact Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨n,h'⟩)

theorem spaceBound {y : ℕ → H} {A : ℕ → Set Seq} {z : Seq}
    (hz : z ∈ space y A) (k : ℕ) : |z k| ≤ 1 := by
  have h : space y A ⊆ {v | |v k| ≤ (1:ℝ)} := by
    apply closure_minimal _ (isClosed_le (continuous_apply k).abs continuous_const)
    intro w hw
    obtain ⟨i,hi⟩ := Set.mem_iUnion.mp hw
    obtain ⟨b,f,-,rfl⟩ := hi
    exact Clipping.unitClip _
  exact h hz

theorem spaceCompact (y : ℕ → H) (A : ℕ → Set Seq) : IsCompact (space y A) := by
  have h : IsCompact {v : Seq | ∀ k, v k ∈ Set.Icc (-1:ℝ) 1} :=
    isCompact_pi_infinite fun _ => isCompact_Icc
  exact h.of_isClosed_subset isClosed_closure (fun _ hz k => abs_le.mp (spaceBound hz k))

end Predictor

#print axioms Predictor.digitContinuous
#print axioms Predictor.advanceContinuous
#print axioms Predictor.rowsSmall
#print axioms Predictor.outputMem
#print axioms Predictor.fitsOutput
#print axioms Predictor.uniformTail
#print axioms Predictor.spaceCountable
#print axioms Predictor.spaceBound
#print axioms Predictor.spaceCompact
