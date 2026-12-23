import RiisCombined49ActualGeometryFormal
import RiisGap49ActualTransferFormal
import RiisActualScaleGapFormal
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

theorem checked_combined_overlap_pair (j:Nat) (K:CombinedWindow j) (a b:Row) (ha:a∈K.rows) (hb:b∈K.rows)
    (hne:a≠b) (hov:a.lower≤b.upper ∧ b.lower≤a.upper)
    (Hskip:skip49 a.payload.top b.payload.top=false) (Hskip':skip49 b.payload.top a.payload.top=false)
    (Hband:max (bandScan a.payload.top) (bandScan b.payload.top)=j) : combinedGood a b=true := by
  have Horder:RiisIntervalSweep.ordered (K.rows.map oldRow):=RiisRootLiteralCoverage.adjacentOrdered_sound _ ((adjacentOrdered_eq _ ) ▸ K.ordered)
  have HA:oldRow a∈K.rows.map oldRow:=List.mem_map.mpr ⟨a,ha,rfl⟩
  have HB:oldRow b∈K.rows.map oldRow:=List.mem_map.mpr ⟨b,hb,rfl⟩
  have E:=RiisIntervalSweep.sweep_complete (K.rows.map oldRow) Horder (oldRow a) (oldRow b) HA HB (fun H=>hne (oldRow_injective H)) hov
  have Hswept: (a,b)∈sweptPairs K.rows∨(b,a)∈sweptPairs K.rows:=by
    rcases E with E|E
    · rw [←sweptPairs_eq] at E
      obtain ⟨⟨x,y⟩,H,EQ⟩:=List.mem_map.mp E
      have Ex:oldRow x=oldRow a:=congrArg Prod.fst EQ
      have Ey:oldRow y=oldRow b:=congrArg Prod.snd EQ
      rw [oldRow_injective Ex,oldRow_injective Ey] at H
      exact Or.inl H
    · rw [←sweptPairs_eq] at E
      obtain ⟨⟨x,y⟩,H,EQ⟩:=List.mem_map.mp E
      have Ex:oldRow x=oldRow b:=congrArg Prod.fst EQ
      have Ey:oldRow y=oldRow a:=congrArg Prod.snd EQ
      rw [oldRow_injective Ex,oldRow_injective Ey] at H
      exact Or.inr H
  have Hcheck:=K.checked
  unfold combinedPairCheck at Hcheck
  rcases Hswept with H|H
  · have E:essential49 j (a,b)=true:=by simp [essential49,Hskip,Hband]
    exact List.all_eq_true.mp Hcheck _ (List.mem_filter.mpr ⟨H,E⟩)
  · have E:essential49 j (b,a)=true:=by simp [essential49,Hskip',max_comm, Hband]
    exact combinedGood_symm b a (List.all_eq_true.mp Hcheck _ (List.mem_filter.mpr ⟨H,E⟩))

/-- Common source theorem: either real near hypothesis forces the same
    terminal combined predicate. It does not assume either obligation has
    been solved numerically. -/
theorem combined_direction_leaf (U V:Comp) (d e:Desc) (T S:List Comp)
    (HT:RiisDescriptorGenerator.satisfies (oldState d.child) T) (HS:RiisDescriptorGenerator.satisfies (oldState e.child) S)
    (Hskip:skip49 U V=false)
    (Hnz:RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)≠0)
    (Hnear:|RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)|≤combinedTol U V d e)
    (H:combinedDirection (makeCombinedRow U d) (makeCombinedRow V e)=true) : combinedLeaf U V d e (d.block++T) (e.block++S)=true := by
  unfold combinedDirection at H
  simp only [makeCombinedRow,Hskip,if_false] at H
  rw [verifyFast_eq,verifyRestricted_eq] at H
  exact RiisRestrictedDFS.verifyRestricted_sound residualCap (combinedTol U V d e) (combinedLeaf U V d e) (d.child.l+e.child.l+2) d.block e.block T S (oldState d.child) (oldState e.child) HT HS Hnz Hnear H

theorem combined_direction_gap_reject (U V:Comp) (d e:Desc) (T S:List Comp)
    (HT:RiisDescriptorGenerator.satisfies (oldState d.child) T) (HS:RiisDescriptorGenerator.satisfies (oldState e.child) S)
    (Hskip:skip49 U V=false)
    (Hnz:RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)≠0)
    (Hnear:|RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)|≤tol49 U V)
    (H:combinedDirection (makeCombinedRow U d) (makeCombinedRow V e)=true) : False := by
  have E:=combined_direction_leaf U V d e T S HT HS Hskip Hnz (Hnear.trans (le_max_left _ _)) H
  have F:=combinedLeaf_gap U V d e _ _ E
  rw [absI_eq,difference_eq] at F
  exact (not_lt_of_ge Hnear) F

theorem combined_direction_root_leaf (U V:Comp) (d e:Desc) (T S:List Comp)
    (HT:RiisDescriptorGenerator.satisfies (oldState d.child) T) (HS:RiisDescriptorGenerator.satisfies (oldState e.child) S)
    (Hskip:skip49 U V=false) (Hs:skipRoot U V=false)
    (Hnz:RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)≠0)
    (Hnear:|RiisResidualDFS.difference residualCap (d.block++T) (e.block++S)|≤rootPairTol U V d e)
    (H:combinedDirection (makeCombinedRow U d) (makeCombinedRow V e)=true) : leafRoot (q2 U V) (d.block++T) (e.block++S)=true := by
  have Ht:rootPairTol U V d e≤combinedTol U V d e:=by simp only [combinedTol,rootTolIf,Hs,Bool.false_eq_true,if_false];exact le_max_right _ _
  have E:=combined_direction_leaf U V d e T S HT HS Hskip Hnz (Hnear.trans Ht) H
  apply combinedLeaf_root U V d e _ _ Hs _ E
  rw [absI_eq,difference_eq];exact Hnear

end RiisCombined49Actual
#print axioms RiisCombined49Actual.combined_direction_gap_reject
#print axioms RiisCombined49Actual.combined_direction_root_leaf
