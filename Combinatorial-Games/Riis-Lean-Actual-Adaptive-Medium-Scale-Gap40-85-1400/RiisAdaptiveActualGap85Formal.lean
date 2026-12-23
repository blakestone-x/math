import RiisAdaptiveActualStageFormal
import RiisCombined49ActualGapFormal
open Classical
noncomputable section
namespace RiisAdaptiveActualGap85
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderPeriods RiisP16FiniteGates RiisProfileLists
open RiisP16Normalization RiisRenewalMean RiisResidualStripping RiisStateBounds RiisLowCountMeans RiisGeometricPeriodMean RiisActualLogProfile RiisActualMatveevAssembly RiisEffectiveLogStages
open RiisCanonicalDominanceActual RiisActualScaleGap RiisBitLeadingGaps RiisCombined49Actual RiisAdaptiveActualStage
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Actual genuine residual words at the moderate scale. Neither a finite
    checker hypothesis nor an external log-lattice hypothesis remains in this
    theorem. It is not a race theorem or a result for arbitrarily large words. -/
theorem sharp_gap_40_85 (a b:Bits) (m n:Nat) (hm : 0 < m) (hn : 0 < n)
    (hne:top a m≠top b n) (HD:¬canonicalDominance (top a m) (top b n))
    (HA:weight (top a m) ≤ (2:Real)^85) (HB:weight (top b n) ≤ (2:Real)^85)
    (Hsize:(2:Real)^40 ≤ max (weight (top a m)) (weight (top b n))) :
    dyad 29*max (weight (top a m)) (weight (top b n))< |listMean (entries a m)-listMean (entries b n)| := by
  by_cases Hmax:max (weight (top a m)) (weight (top b n)) ≤ (2:Real)^50
  · exact stage_gap 50 12 40 (by omega) RiisTight49OriginalNormalizedBridge.actual50
      RiisAdaptiveActualBitLatticeFinite.actual50 a b m n hm hn hne HD
      ((le_max_left _ _).trans Hmax) ((le_max_right _ _).trans Hmax) Hsize
  · exact stage_gap 85 13 50 (by omega) RiisTight49OriginalNormalizedBridge.actual85
      RiisAdaptiveActualBitLatticeFinite.actual85 a b m n hm hn hne HD HA HB (le_of_not_ge Hmax)

/-- Only the low combined windows 0..40 are needed for the original
    uniform separation below 2^85. The medium scale is resolved exactly above. -/
theorem gap85_of_combined40 (K:∀ j ≤ 40,CombinedWindow j) : ResidualGapBelow ((2:Real)^85) (dyad 40) := by
  intro a b m n hm hn hne HD HA HB
  by_cases Hmax:max (weight (top a m)) (weight (top b n)) ≤ (2:Real)^40
  · exact residual_gap40_of_combined_windows K a b m n hm hn hne HD
      ((le_max_left _ _).trans Hmax) ((le_max_right _ _).trans Hmax)
  · have S:=sharp_gap_40_85 a b m n hm hn hne HD HA HB (le_of_not_ge Hmax)
    exact (mul_le_mul_of_nonneg_right (dyad_antitone (show 29 ≤ 40 by omega))
      (le_trans (by unfold weight beta;positivity) (le_max_left _ _))).trans S.le
end RiisAdaptiveActualGap85
#print axioms RiisAdaptiveActualGap85.sharp_gap_40_85
#print axioms RiisAdaptiveActualGap85.gap85_of_combined40
