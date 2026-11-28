import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Topology.Order.LiminfLimsup
import Mathlib.Tactic.Linarith

/-! The certified decimal and the passage from an ordinary limit to the
published lower-limit question. The permutation estimate is in marked-cycles.tex. -/
namespace MarkedCycles

theorem constant_bounds :
    (1128 / 1000 : ℝ) < 2 / Real.sqrt Real.pi ∧
      2 / Real.sqrt Real.pi < (1129 / 1000 : ℝ) := by
  have hs := Real.sq_sqrt Real.pi_pos.le
  have hp := Real.sqrt_pos.2 Real.pi_pos
  constructor
  · apply (lt_div_iff₀ hp).2
    by_contra! h
    have hh := mul_nonneg (show 0 ≤ (1128 / 1000 : ℝ) * Real.sqrt Real.pi - 2 by linarith)
      (show 0 ≤ (1128 / 1000 : ℝ) * Real.sqrt Real.pi + 2 by positivity)
    nlinarith only [hs, hh, Real.pi_lt_d4]
  · apply (div_lt_iff₀ hp).2
    by_contra! h
    have hh := mul_nonneg (show 0 ≤ 2 - (1129 / 1000 : ℝ) * Real.sqrt Real.pi by linarith)
      (show 0 ≤ 2 + (1129 / 1000 : ℝ) * Real.sqrt Real.pi by positivity)
    nlinarith only [hs, hh, Real.pi_gt_d4]

open Filter
open scoped Topology

theorem lower_limit_bounds {u : ℕ → ℝ}
    (h : Tendsto u atTop (𝓝 (2 / Real.sqrt Real.pi))) :
    (1128 / 1000 : ℝ) ≤ liminf u atTop ∧ liminf u atTop < (1129 / 1000 : ℝ) := by
  rw [h.liminf_eq]
  exact ⟨constant_bounds.1.le, constant_bounds.2⟩

end MarkedCycles
