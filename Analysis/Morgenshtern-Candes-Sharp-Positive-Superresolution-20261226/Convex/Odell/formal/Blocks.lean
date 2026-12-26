import Model
import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.SetTheory.Ordinal.Exponential

/-!
# Continuous rows on countably many disjoint ordinal blocks

At successors there is room for infinitely many blocks of fixed depth.
At the terminal limit there is room for any sequence of finite depths.
-/

open Set Filter Topology Ordinal Order
noncomputable section
namespace Predictor
set_option maxHeartbeats 1000000

abbrev O := Ordinal.{0}
abbrev height (m : ℕ) : O := ω ^ (m : O)
abbrev summit : O := ω ^ ω
abbrev Stage := ↥(Set.Iic summit)

instance compactStage : CompactSpace Stage := by
  apply isCompact_iff_compactSpace.mp
  rw [← Set.Icc_bot]
  exact isCompact_Icc

theorem continuousShift (a : O) : Continuous (fun x : O => x - a) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_order.mpr
  constructor
  · intro b hb
    filter_upwards [isOpen_Ioi.mem_nhds (show x ∈ Set.Ioi (a+b) from Ordinal.lt_sub.mp hb)] with y hy
    exact Ordinal.lt_sub.mpr hy
  · intro b hb
    filter_upwards [SuccOrder.isOpen_Iic.mem_nhds (show x ∈ Set.Iic x from Set.mem_Iic.mpr le_rfl)] with y hy
    exact lt_of_le_of_lt (Ordinal.sub_le.mpr
      ((show y ≤ x from hy).trans (Ordinal.le_add_sub x a))) hb

structure Blocks (a β : ℕ → O) (Ω : O) : Prop where
  separated : ∀ i j, i < j → a i + 1 + β i ≤ a j
  below : ∀ i, a i + 1 + β i ≤ Ω

theorem assemble {a β : ℕ → O} {Ω : O} (h : Blocks a β Ω)
    (p : Seq) (f : ℕ → O → Seq) (hf : ∀ i, Continuous (f i))
    (ht : ∀ k : ℕ, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, ∀ u ≤ β n,
      |f n u k - p k| < ε) :
    ∃ F : O → Seq, Continuous F ∧ F 0 = p ∧
      (∀ n, ∀ u ≤ β n, ∃ v ≤ Ω, F v = f n u) ∧
      (∀ v, F v = p ∨ ∃ n, ∃ u ≤ β n, F v = f n u) := by
  classical
  let I (i : ℕ) := Set.Ioc (a i) (a i + 1 + β i)
  have hopen (i : ℕ) : IsOpen (I i) := isOpen_Ioi.inter SuccOrder.isOpen_Iic
  have hclosed (i : ℕ) : IsClosed (I i) := by
    have ho : IsClosed (Set.Ioi (a i)) := by
      rw [← Set.compl_Iic]
      exact SuccOrder.isOpen_Iic.isClosed_compl
    exact ho.inter isClosed_Iic
  have huniq {x : O} {i j : ℕ} (hi : x ∈ I i) (hj : x ∈ I j) : i = j := by
    rcases lt_trichotomy i j with hij | hij | hij
    · exact False.elim ((not_lt_of_ge (hi.2.trans (h.separated i j hij))) hj.1)
    · exact hij
    · exact False.elim ((not_lt_of_ge (hj.2.trans (h.separated j i hij))) hi.1)
  let F (x : O) := if H : ∃ i, x ∈ I i then f H.choose (x - (a H.choose + 1)) else p
  have heq {x : O} {i : ℕ} (hx : x ∈ I i) : F x = f i (x - (a i + 1)) := by
    have hh : ∃ j, x ∈ I j := ⟨i,hx⟩
    unfold F
    rw [dite_eq_left hh, huniq hh.choose_spec hx]
  have hout {x : O} (hx : ¬ ∃ i, x ∈ I i) : F x = p := dite_eq_right hx
  refine ⟨F, ?_, hout ?_, ?_, ?_⟩
  · apply continuous_pi
    intro k
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : ∃ n, x ∈ I n
    · obtain ⟨n, hn⟩ := hx
      have hc := ((continuous_apply k).comp ((hf n).comp
        (continuousShift (a n + 1)))).continuousAt (x := x)
      apply (continuousAt_congr _).mpr hc
      filter_upwards [(hopen n).mem_nhds hn] with y hy
      exact congrFun (heq hy) k
    · apply Metric.tendsto_nhds.mpr
      intro ε hε
      obtain ⟨N,hN⟩ := ht k ε hε
      have avoid : ∀ᶠ y in 𝓝 x, ∀ i ∈ Set.Iio N, y ∉ I i := by
        apply (Set.finite_Iio N).eventually_all.mpr
        intro i _
        exact (hclosed i).isOpen_compl.mem_nhds (fun hh => hx ⟨i, hh⟩)
      filter_upwards [avoid] with y hy
      rw [hout hx]
      by_cases hh : ∃ n, y ∈ I n
      · obtain ⟨n, hn⟩ := hh
        rw [heq hn, Real.dist_eq]
        exact hN n (le_of_not_gt fun hlt => hy n hlt hn) _ (Ordinal.sub_le.mpr hn.2)
      · rwa [hout hh, dist_self]
  · rintro ⟨n, hn⟩
    exact (not_lt_of_ge zero_le) hn.1
  · intro n u hu
    have hu' := add_le_add_right hu (a n + 1)
    have hmem : a n + 1 + u ∈ I n :=
      ⟨add_one_le_iff.mp le_self_add,hu'⟩
    refine ⟨_, hu'.trans (h.below n), ?_⟩
    rw [heq hmem, Ordinal.add_sub_cancel]
  · intro v
    by_cases hv : ∃ n, v ∈ I n
    · obtain ⟨n, hn⟩ := hv
      exact Or.inr ⟨n, _, Ordinal.sub_le.mpr hn.2, heq hn⟩
    · exact Or.inl (hout hv)

theorem successorBlocks (m : ℕ) :
    ∃ a, Blocks a (fun _ => height m) (height (m+1)) := by
  let a (n : ℕ) := height m * ((2*n : ℕ) : O)
  have hu (i : ℕ) : a i + 1 + height m ≤ height m * ((2*i+2 : ℕ) : O) := by
    have h1 : 1 ≤ height m := one_le_iff_pos.mpr (Ordinal.opow_pos _ omega0_pos)
    have he : 2*i+2 = (2*i+1)+1 := rfl
    rw [he, Nat.cast_add, Nat.cast_add, Nat.cast_one, mul_add, mul_add, mul_one]
    exact add_le_add_left (add_le_add_right h1 (a i)) _
  refine ⟨a, ?_, ?_⟩
  · intro i j hij
    exact (hu i).trans (mul_le_mul_of_nonneg_left
      (Nat.cast_le.mpr (show 2*i+2 ≤ 2*j by omega)) zero_le)
  · intro i
    exact (hu i).trans (Ordinal.opow_mul_lt_opow (natCast_lt_omega0 _)
      (Nat.cast_lt.mpr (Nat.lt_succ_self m))).le

theorem limitBlocks (m : ℕ → ℕ) :
    ∃ a, Blocks a (fun i => height (m i)) summit := by
  let r : ℕ → ℕ := Nat.rec (m 0) (fun n v => v + 1 + m (n+1))
  have hr : StrictMono r := by
    apply strictMono_nat_of_lt_succ
    intro n
    change r n < r n + 1 + m (n+1)
    omega
  have hm (n : ℕ) : m n ≤ r n := by
    cases n with
    | zero => exact le_rfl
    | succ n => exact Nat.le_add_left _ _
  let a (i : ℕ) := height (r i)
  have hu (i : ℕ) : a i + 1 + height (m i) ≤ height (r i) * ((3 : ℕ) : O) := by
    have h1 : 1 ≤ a i := one_le_iff_pos.mpr (Ordinal.opow_pos _ omega0_pos)
    have h2 : height (m i) ≤ a i := opow_le_opow_right omega0_pos (Nat.cast_le.mpr (hm i))
    have he : 3 = (1+1)+1 := rfl
    rw [he, Nat.cast_add, Nat.cast_add, Nat.cast_one, mul_add, mul_add, mul_one]
    exact add_le_add (add_le_add_right h1 (a i)) h2
  refine ⟨a, ?_, ?_⟩
  · intro i j hij
    exact (hu i).trans (Ordinal.opow_mul_lt_opow (natCast_lt_omega0 _)
      (Nat.cast_lt.mpr (hr hij))).le
  · intro i
    exact (hu i).trans (Ordinal.opow_mul_lt_opow (natCast_lt_omega0 _)
      (natCast_lt_omega0 _)).le

end Predictor

namespace Predictor
theorem stageCountable : Countable Stage := by
  have hc : summit.card ≤ Cardinal.aleph0 := by
    simpa using card_opow_le (ω : O) ω
  have hb : Countable (Set.Iio summit) := by
    apply Cardinal.mk_le_aleph0_iff.mp
    rw [Ordinal.cardinalMk_Iio]
    simpa using Cardinal.lift_le.mpr hc
  apply Set.countable_coe_iff.mpr
  apply Set.Countable.mono _ ((Set.countable_coe_iff.mp hb).insert summit)
  intro t ht
  exact Set.mem_insert_iff.mpr ((show t ≤ summit from ht).eq_or_lt)
end Predictor

#print axioms Predictor.continuousShift
#print axioms Predictor.assemble
#print axioms Predictor.successorBlocks
#print axioms Predictor.limitBlocks
#print axioms Predictor.stageCountable
