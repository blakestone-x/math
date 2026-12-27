import Dual
import Obstruction
import Cuts

namespace OrderedBalls

theorem negative :
    (¬ TopologicalSpace.MetrizableSpace CutSpace) ∧
    Nonempty (C(CutSpace,ℝ) →ₗᵢ[ℝ] C(DualBall CutSpace,ℝ)) ∧
    ¬ ∃ T : C(CutSpace,ℝ) →ₗᵢ[ℝ] C(DualBall CutSpace,ℝ), Positive T := by
  refine ⟨cut_nonmetric, ⟨evaluation CutSpace⟩, ?_⟩
  rintro ⟨T, hT⟩
  exact obstruction (dualOps CutSpace) cuts cut_unit cut_mono cut_gap T hT

end OrderedBalls

#print axioms OrderedBalls.negative
