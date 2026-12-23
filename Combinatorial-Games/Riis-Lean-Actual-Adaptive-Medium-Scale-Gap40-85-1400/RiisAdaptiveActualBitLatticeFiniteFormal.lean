import RiisAdaptiveOriginalBitLatticeFormal
import RiisAdaptiveActualNormalizedFiniteFormal
namespace RiisAdaptiveActualBitLatticeFinite
open RiisAdaptiveOriginalBitLattice
/-! Original bit-scale lattice estimates, with genuine period weights. -/
theorem actual50 : AdaptiveBitLattice 50 40 11 18 :=
  adaptive_bit_of_local 50 40 11 18 RiisAdaptiveActualNormalizedFinite.normalized50

theorem actual85 : AdaptiveBitLattice 85 50 11 19 :=
  adaptive_bit_of_local 85 50 11 19 RiisAdaptiveActualNormalizedFinite.normalized85

end RiisAdaptiveActualBitLatticeFinite
#print axioms RiisAdaptiveActualBitLatticeFinite.actual50
#print axioms RiisAdaptiveActualBitLatticeFinite.actual85
