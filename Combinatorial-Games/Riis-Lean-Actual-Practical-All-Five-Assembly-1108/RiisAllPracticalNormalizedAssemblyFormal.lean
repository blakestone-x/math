import RiisDirectRealLatticeFormal
import RiisDirectStage3763CircleCertificate
import RiisDirectStage6430CircleCertificate
import RiisCFResidueT180GroupedFormal
import RiisCFResidueT224GroupedFormal
open Classical
noncomputable section
namespace RiisAllPracticalNormalizedAssembly
open RiisDirectNumeric RiisDyadicNumeric RiisNormalizedFiniteLattice RiisCFRealLattice RiisDirectRealLattice
open RiisBitLeadingGaps RiisActualBitLattice RiisActualScaleGap RiisBitTailAssembly
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000

theorem normalized3763 : NormalizedLattice 3763 13 21 32 := by
  apply normalized_of_direct 3763 13 21 32 96102 2237 RiisDirectStage3763Full.AF RiisDirectStage3763Full.gOne RiisDirectStage3763Full.gTwo
    RiisDirectCatalogT25Grouped.R RiisDirectCatalogT33Grouped.R (by decide) (by decide) cfHom3_exact
    RiisDirectCatalogT25Grouped.catalog RiisDirectCatalogT33Grouped.catalog
  · rw [←RiisDirectCatalogT25Grouped.values_eq];exact RiisDirectStage3763Full.circleOne
  · rw [←RiisDirectCatalogT25Grouped.values_eq,←RiisDirectCatalogT33Grouped.values_eq];exact RiisDirectStage3763Full.circleTwo

theorem normalized3677 : NormalizedLattice 3677 13 21 32 := by
  apply normalized_of_direct 3677 13 21 32 96102 2237 RiisDirectStage3763Full.AF RiisDirectStage3763Full.gOne RiisDirectStage3763Full.gTwo
    RiisDirectCatalogT25Grouped.R RiisDirectCatalogT33Grouped.R (by decide) (by decide) cfHom4_exact
    RiisDirectCatalogT25Grouped.catalog RiisDirectCatalogT33Grouped.catalog
  · rw [←RiisDirectCatalogT25Grouped.values_eq];exact RiisDirectStage3763Full.circleOne3677
  · rw [←RiisDirectCatalogT25Grouped.values_eq,←RiisDirectCatalogT33Grouped.values_eq];exact RiisDirectStage3763Full.circleTwo3677

theorem normalized6430 : NormalizedLattice 6430 14 23 32 := by
  apply normalized_of_direct 6430 14 23 32 232157 5404 RiisDirectStage6430Full.AF RiisDirectStage6430Full.gOne RiisDirectStage6430Full.gTwo
    RiisDirectCatalogT26Grouped.R RiisDirectCatalogT35Grouped.R (by decide) (by decide) cfHom2_exact
    RiisDirectCatalogT26Grouped.catalog RiisDirectCatalogT35Grouped.catalog
  · rw [←RiisDirectCatalogT26Grouped.values_eq];exact RiisDirectStage6430Full.circleOne
  · rw [←RiisDirectCatalogT26Grouped.values_eq,←RiisDirectCatalogT35Grouped.values_eq];exact RiisDirectStage6430Full.circleTwo

theorem normalized0 : NormalizedLattice (2*10^50) 168 212 241 := by
  exact normalized_of_CF (2*10^50) 168 212 241 4307582409533241789769671778773683906686339625873773 100269108129715689493809301693718892687406318494706
    RiisCFResidueT180Grouped.P RiisCFResidueT180Grouped.Q RiisCFResidueT180Grouped.g
    RiisCFResidueT224Grouped.P RiisCFResidueT224Grouped.Q RiisCFResidueT224Grouped.g
    RiisCFResidueT180Grouped.R RiisCFResidueT224Grouped.R (by decide) (by decide)
    cfHom0_exact RiisCFResidueT180Grouped.certificate RiisCFResidueT224Grouped.certificate

theorem actual_gap0 : ResidualGapBelow ((2:Real)^(2*10^50:Nat)) (1/(2:Real)^(43*485:Nat)) := by
  have G:=bit_residual_gap_of_lattice (2*10^50) 168 212 241 (by decide) (by decide)
    (finite_bit_lattice_of_normalized _ _ _ _ normalized0)
  have H:(212+241+32:Nat)=485:=by decide
  simpa only [dyad,H] using G

theorem actual_gap2 : ResidualGapBelow ((2:Real)^6430) (dyad (43*87)) :=
  bit_residual_gap_of_lattice 6430 14 23 32 (by decide) (by decide) (finite_bit_lattice_of_normalized _ _ _ _ normalized6430)

theorem actual_gap3 : ResidualGapBelow ((2:Real)^3763) (dyad (43*85)) :=
  bit_residual_gap_of_lattice 3763 13 21 32 (by decide) (by decide) (finite_bit_lattice_of_normalized _ _ _ _ normalized3763)

theorem actual_gap4 (H85:ResidualGapBelow ((2:Real)^85) (dyad 40)) : ResidualGapBelow ((2:Real)^3677) (dyad 40) :=
  bit_residual_gap_of_small 3677 13 21 32 (by decide) (by decide) (finite_bit_lattice_of_normalized _ _ _ _ normalized3677)
    (dyad 40) H85 (dyad_antitone (by decide)) (by norm_num [dyad])

theorem practical_gaps_of_85 (H85:ResidualGapBelow ((2:Real)^85) (dyad 40)):PracticalGapCertificates:=
  ⟨actual_gap0,actual_stage20879_gap,actual_gap2,actual_gap3,actual_gap4 H85⟩
#print axioms normalized3763
#print axioms normalized3677
#print axioms normalized6430
#print axioms normalized0
#print axioms actual_gap0
#print axioms practical_gaps_of_85
end RiisAllPracticalNormalizedAssembly
