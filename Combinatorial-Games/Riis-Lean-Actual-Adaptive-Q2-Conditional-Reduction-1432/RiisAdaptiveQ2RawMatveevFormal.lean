import RiisAdaptiveQ2ReductionFormal
import RiisRawMatveevApplicationFormal
open Finset Classical
noncomputable section
namespace RiisAdaptiveQ2Reduction
open RiisUnequal RiisP16Normalization RiisResidualStripping RiisBitLeadingGaps
open RiisCombined49Actual RiisActualScaleGap RiisBitTailAssembly RiisEffectiveTailArithmetic RiisRawMatveevApplication
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Exact original equal-length race exclusion, with the remaining
    finite certificate families and explicit external rational logarithm
    bound as hypotheses. The external analytic contract is NOT proved here. -/
theorem no_triangle_of_raw_matveev
    (K:∀ j≤40,CombinedWindow j)
    (P:ResidualGapBelow ((2:Real)^85) (dyad 40)→PracticalGapCertificates)
    (M:RawMatveevBounds) (a b c:Bits) (n:Nat) :
    ¬(1/2<W p n n a b ∧ 1/2<W p n n b c ∧ 1/2<W p n n c a) := by
  apply no_triangle_of_adaptive_certificates K P _ a b c n
  intro S hS
  exact effective_of_raw M S ((by norm_num [S0] : (0:Real)≤S0).trans hS)
end RiisAdaptiveQ2Reduction
#print axioms RiisAdaptiveQ2Reduction.no_triangle_of_raw_matveev
