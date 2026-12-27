import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.Linarith

/-!
A concrete nonmetrizable compact Hausdorff space whose evaluation maps
give a pointwise chain of uncountably many functions at pairwise distance one.
-/

open scoped Topology
open TopologicalSpace
noncomputable section
namespace OrderedBalls

/-- Antitone maps from the real line into the closed unit interval,
equipped with the topology of pointwise convergence. -/
def CutSpace : Type := {x : ℝ → Set.Icc (0 : ℝ) 1 // Antitone x}

instance : TopologicalSpace CutSpace := by unfold CutSpace; infer_instance
instance : T2Space CutSpace := by unfold CutSpace; infer_instance
instance : CompactSpace CutSpace := by
  unfold CutSpace
  exact isCompact_iff_compactSpace.mp (isClosed_antitone : IsClosed
    {x : ℝ → Set.Icc (0 : ℝ) 1 | Antitone x}).isCompact

/-- The continuous evaluation map at the specified real index. -/
def cuts (i : ℝ) : C(CutSpace, ℝ) :=
  ⟨fun x => (x.val i).val,
    continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)⟩

theorem cut_unit (i : ℝ) (x : CutSpace) : cuts i x ∈ Set.Icc (0 : ℝ) 1 :=
  (x.val i).property

theorem cut_mono (i j : ℝ) (h : i < j) (x : CutSpace) : cuts j x ≤ cuts i x :=
  x.property h.le

private def step (i : ℝ) : CutSpace := by
  let hi : Set.Icc (0 : ℝ) 1 := ⟨1, by simp⟩
  let lo : Set.Icc (0 : ℝ) 1 := ⟨0, by simp⟩
  refine ⟨fun t => if t ≤ i then hi else lo, ?_⟩
  intro a b hab
  by_cases hb : b ≤ i
  · simp [hb, hab.trans hb]
  · by_cases ha : a ≤ i
    · have hlo : lo ≤ hi := show (0 : ℝ) ≤ 1 by norm_num
      simpa only [ite_eq_right hb, ite_eq_left ha] using hlo
    · simp [hb, ha]

theorem cut_gap (i j : ℝ) (h : i < j) : ‖cuts i - cuts j‖ = 1 := by
  apply le_antisymm
  · apply (ContinuousMap.norm_le _ zero_le_one).mpr
    intro x
    rw [sub_apply, Real.norm_of_nonneg (sub_nonneg.mpr (cut_mono i j h x))]
    exact (sub_le_self _ (cut_unit j x).1).trans (cut_unit i x).2
  · have h₁ : cuts i (step i) = 1 := by simp [cuts, step]
    have h₂ : cuts j (step i) = 0 := by simp [cuts, step, h.not_ge]
    simpa only [sub_apply, h₁, h₂, sub_zero, norm_one] using
      (cuts i - cuts j).norm_coe_le_norm (step i)

theorem cut_nonmetric : ¬ TopologicalSpace.MetrizableSpace CutSpace := by
  intro h
  let U (i : ℝ) := Metric.ball (cuts i) (1 / 2)
  have hdisj : Pairwise (fun i j => Disjoint (U i) (U j)) := by
    intro i j hij
    have hd : dist (cuts i) (cuts j) = 1 := by
      rcases lt_or_gt_of_ne hij with ht | ht
      · rw [dist_eq_norm, cut_gap i j ht]
      · rw [dist_comm, dist_eq_norm, cut_gap j i ht]
    apply Set.disjoint_left.mpr
    intro f hfi hfj
    have hf := Metric.mem_ball.mp hfi
    have hg := Metric.mem_ball.mp hfj
    have hh := dist_triangle_left (cuts i) (cuts j) f
    linarith
  have hc : Countable ℝ := Pairwise.countable_of_isOpen_disjoint
    (s := U) hdisj (fun _ => Metric.isOpen_ball)
    (fun i => ⟨cuts i, Metric.mem_ball_self (by norm_num)⟩)
  exact Cardinal.not_countable_real (Set.to_countable _)

end OrderedBalls

#print axioms OrderedBalls.CutSpace
#print axioms OrderedBalls.cuts
#print axioms OrderedBalls.cut_unit
#print axioms OrderedBalls.cut_mono
#print axioms OrderedBalls.cut_gap
#print axioms OrderedBalls.cut_nonmetric
