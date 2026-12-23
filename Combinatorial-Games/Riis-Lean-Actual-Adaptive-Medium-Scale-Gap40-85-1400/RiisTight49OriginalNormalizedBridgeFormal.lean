import RiisTight49ActualNormalizedFiniteFormal
import RiisTight49LatticeFormal
open Classical
noncomputable section
namespace RiisTight49OriginalNormalizedBridge
open RiisDyadicNumeric RiisNormalizedFiniteLattice
open RiisBitLeadingGaps RiisP16FiniteGates RiisLowCountMeans RiisLeadingApproximationRigidity
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem alpha_eq : RiisDirectNormalizedRealCore.alpha=alpha:=rfl
theorem dyad_eq (E:Nat):RiisDirectNormalizedRealCore.dyad E=dyad E:=rfl
theorem catalog_eq (T:Nat):periodTypes T=mixedPeriodCatalog T:=rfl

theorem gamma_eq (T:Nat) (C:Comp) (H:C∈periodTypes T):
    RiisDirectNormalizedRealCore.gamma C=gamma C:=by
  rcases C with ⟨z,o⟩
  unfold periodTypes at H
  obtain ⟨o',ho',HC⟩:=List.mem_flatMap.mp H
  obtain ⟨z',hz',EQ⟩:=List.mem_map.mp HC
  rcases Prod.mk.inj EQ with ⟨Ez,Eo⟩
  subst o'
  subst z'
  have HH:=of_decide_eq_true (List.mem_filter.mp hz').2
  have hz:0<z:=HH.1
  have ho:0<o:=HH.2.1
  unfold RiisDirectNormalizedRealCore.gamma gamma RiisDirectNormalizedRealCore.lb
  unfold len lb beta
  rw [coefficient_formula (z+o) z hz (by omega)]
  have hp:0<1-(15:Real)^z/16^(z+o):=by linarith [RiisDyadicLogBounds.period_rho_upper z o ho]
  rw [Real.log_div (by norm_num) hp.ne',Real.log_one,zero_sub]

theorem original_of_local (B E1 E2 E3:Nat)
    (K:RiisDirectNormalizedRealCore.TightNormalizedLattice (M B) E1 E2 E3):
    RiisTight49.TightNormalizedLattice B E1 E2 E3 := by
  constructor
  · intro m k hm hn
    rw [←alpha_eq,←dyad_eq]
    exact K.hom m k hm (by rwa [alpha_eq])
  · intro m k C hm HC hn
    have HC':C∈periodTypes (E1+6):=by rwa [catalog_eq]
    rw [←alpha_eq,←gamma_eq _ _ HC',←dyad_eq]
    exact K.one m k C hm HC' (by rwa [alpha_eq,gamma_eq _ _ HC'])
  · intro m k C D hm HC HD hn
    have HC':C∈periodTypes (E1+6):=by rwa [catalog_eq]
    have HD':D∈periodTypes (E2+6):=by rwa [catalog_eq]
    rw [←alpha_eq,←gamma_eq _ _ HC',←gamma_eq _ _ HD',←dyad_eq]
    exact K.two m k C D hm HC' HD' (by rwa [alpha_eq,gamma_eq _ _ HC',gamma_eq _ _ HD'])

theorem actual50 : RiisTight49.TightFiniteBitLattice 50 5 12 22 :=
  RiisTight49.tight_bit_lattice_of_normalized 50 5 12 22
    (original_of_local 50 5 12 22 RiisTight49ActualNormalizedFinite.normalized50)

theorem actual85 : RiisTight49.TightFiniteBitLattice 85 5 13 22 :=
  RiisTight49.tight_bit_lattice_of_normalized 85 5 13 22
    (original_of_local 85 5 13 22 RiisTight49ActualNormalizedFinite.normalized85)

end RiisTight49OriginalNormalizedBridge
#print axioms RiisTight49OriginalNormalizedBridge.actual50
#print axioms RiisTight49OriginalNormalizedBridge.actual85
