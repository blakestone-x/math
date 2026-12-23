import RiisCFRealLatticeInterpretSplitFormal
import RiisCFResidueT28Formal
import RiisCFResidueT57GroupedFormal
open Classical
noncomputable section
namespace RiisCFRealLattice
open RiisNormalizedFiniteLattice RiisActualBitLattice RiisActualScaleGap RiisBitLeadingGaps RiisDyadicNumeric
/-- The completed integer T28/T57 certificates, interpreted by the actual
    real-log lattice proof, establish this one entire practical scale gate. -/
theorem normalized_20879 : NormalizedLattice 20879 16 45 72 := by
  exact normalized_of_CF 20879 16 45 72 832526 19379
    RiisCFResidueT28.P RiisCFResidueT28.Q RiisCFResidueT28.g
    RiisCFResidueT57Grouped.P RiisCFResidueT57Grouped.Q RiisCFResidueT57Grouped.g
    RiisCFResidueT28.R RiisCFResidueT57Grouped.R (by decide) (by decide)
    cfHom1_exact RiisCFResidueT28.certificate.toWitness RiisCFResidueT57Grouped.certificate.toWitness

theorem actual_stage20879_gap : ResidualGapBelow ((2:Real)^20879) (dyad (43*149)) := by
  exact bit_residual_gap_of_lattice 20879 16 45 72 (by decide) (by decide)
    (finite_bit_lattice_of_normalized 20879 16 45 72 normalized_20879)
end RiisCFRealLattice
#print axioms RiisCFRealLattice.normalized_20879
#print axioms RiisCFRealLattice.actual_stage20879_gap
