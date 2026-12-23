import RiisCombined49StdFormal
import RiisGap49ActualGeometryFormal
import RiisRootStdBridgeCSplitFormal
import RiisActualRationalGapFormal
open Finset Classical
noncomputable section
namespace RiisCombined49Actual
open RiisUnequal RiisProfile RiisBorderCounts RiisP16Normalization RiisRenewalMean RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisImmediateParent
open RiisListedResidualActual RiisResidualStripping RiisLowCountMeans RiisGeometricPeriodMean RiisActualRationalGap RiisRootStdBridge
open RiisGap49Std RiisRootStd RiisCombined49Std RiisGap49Actual
local notation "Comp" => RiisP16FiniteGates.Comp
local notation "len" => RiisP16FiniteGates.len
local notation "Row" => RiisRootStd.Row
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Complete exact data and checking obligations for one combined window. -/
structure CombinedWindow (j:Nat) where
  rows : List Row
  coverage : ∀ b∈windowIndices j,∀ r∈combinedBandRows b,r∈rows
  ordered : adjacentOrdered rows=true
  checked : combinedPairCheck j (sweptPairs rows)=true

theorem row_coverCombined (w:Bits) (n:Nat) (hn : 0 < n) (H:weight (top w n)≤(2:Real)^49) :
    ∃ d T, entries w n=d.block++T ∧ RiisDescriptorGenerator.satisfies (oldState d.child) T ∧
      d.child.z≤residualCap ∧ makeCombinedRow (top w n) d∈combinedBandRows (bandScan (top w n)) := by
  obtain ⟨d0,Hd0,T,HT,HS⟩:=RiisDescriptorGenerator.desc_covers w n hn [] (by simp)
  change d0∈RiisDescriptorGenerator.desc (top w n) [] at Hd0
  rw [←desc_eq] at Hd0
  obtain ⟨d,Hd,rfl⟩:=List.mem_map.mp Hd0
  change entries w n=d.block++T at HT
  change RiisDescriptorGenerator.satisfies (oldState d.child) T at HS
  have Hcap: d.child.z≤residualCap:=by
    have E:=RiisRestrictedExpansion.desc_child_z (top w n) [] (oldDesc d) (by rw [←desc_eq];exact List.mem_map.mpr ⟨d,Hd,rfl⟩)
    exact E.trans (top_caps _ H).1
  have HB:=descriptor_bounds49 d T HS Hcap
  have Hgood:lower49 d≤upper49 d:=HB.1.trans HB.2
  have Htop:0<len (top w n):=by unfold top RiisP16FiniteGates.len;have:=ones_le w n;omega
  have Hcand:=eligible_of_weight (top w n) Htop H
  refine ⟨d,T,HT,HS,Hcap,?_⟩
  unfold combinedBandRows combinedTopRows
  refine List.mem_flatMap.mpr ⟨top w n,Hcand,List.mem_filterMap.mpr ⟨d,Hd,?_⟩⟩
  rw [if_pos Hgood]

end RiisCombined49Actual
#print axioms RiisCombined49Actual.row_coverCombined
