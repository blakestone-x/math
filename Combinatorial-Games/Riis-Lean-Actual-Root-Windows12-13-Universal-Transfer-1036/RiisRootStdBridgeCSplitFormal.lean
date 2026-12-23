import RiisRootStdBridgeBSplitFormal
import RiisRootTaggedCoverageFormal
open Finset Classical
namespace RiisRootStdBridge
open RiisRootStd
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
theorem makeRow_eq (C:Comp) (d:Desc):oldRow (makeRow C d)=RiisRootIntervals.makeRow C (oldDesc d):=by
  unfold makeRow RiisRootIntervals.makeRow oldRow
  rw [lower0_eq,upper0_eq]
  rfl

theorem topRows_eq (C:Comp):(topRows C).map oldRow=RiisRootLiteralCoverage.topRows C:=by
  unfold topRows RiisRootLiteralCoverage.topRows
  rw [List.map_map]
  change List.map (fun d=>oldRow (makeRow C d)) _ = _
  have E:(fun d:Desc=>oldRow (makeRow C d))=(fun d=>RiisRootIntervals.makeRow C (oldDesc d)):=funext (makeRow_eq C)
  rw [E]
  have F := map_filter_transfer oldDesc (fun d=>decide (lower0 d≤upper0 d))
    (fun d=>decide (RiisRootIntervals.lower0 d≤RiisRootIntervals.upper0 d)) (desc C [])
    (fun d=>by simp only [lower0_eq,upper0_eq])
  calc
    _ = (((desc C []).filter (fun d=>decide (lower0 d≤upper0 d))).map oldDesc).map
        (RiisRootIntervals.makeRow C) := by rw [List.map_map];rfl
    _ = _ := by rw [F,desc_eq]

theorem eligibleBand_eq (b:Nat):eligibleBand b=RiisRootBandDataKernel.eligibleBand b:=rfl

theorem rawBandRows_eq (b:Nat):(rawBandRows b).map oldRow=RiisRootBandDataKernel.rawBandRows b:=by
  unfold rawBandRows RiisRootBandDataKernel.rawBandRows
  rw [List.map_flatMap,eligibleBand_eq]
  apply List.flatMap_congr
  intro C HC
  exact topRows_eq C

theorem adjacentOrdered_eq (R:List Row):adjacentOrdered R=RiisRootLiteralCoverage.adjacentOrdered (R.map oldRow):=by
  induction R with
  | nil=>rfl
  | cons a R ih=>
    cases R with
    | nil=>rfl
    | cons b R=>simp only [adjacentOrdered,RiisRootLiteralCoverage.adjacentOrdered,List.map_cons,oldRow,ih]

theorem rowCaps_eq (R:List Row):rowCaps R=RiisRootEssentialKernel.rowCaps (R.map oldRow):=by
  unfold rowCaps RiisRootEssentialKernel.rowCaps
  rw [List.all_map]
  rfl

theorem candidatesAfter_eq (a:Row) (R:List Row):(candidatesAfter a R).map oldRow=RiisIntervalSweep.candidates (oldRow a) (R.map oldRow):=by
  unfold candidatesAfter RiisIntervalSweep.candidates
  rw [List.takeWhile_map]
  rfl

theorem sweptPairs_eq (R:List Row):(sweptPairs R).map oldPair=RiisIntervalSweep.sweptPairs (R.map oldRow):=by
  induction R with
  | nil=>rfl
  | cons a R ih=>
    simp only [sweptPairs,RiisIntervalSweep.sweptPairs,List.map_cons,List.map_append,ih,List.map_map]
    rw [←candidatesAfter_eq,List.map_map]
    rfl

theorem essential_eq (j:Nat) (ab:Row×Row):essential j ab=RiisRootEssentialKernel.essential j (oldPair ab):=by
  unfold essential RiisRootEssentialKernel.essential
  rw [skip_eq]
  rfl

theorem pairCheck_eq (j:Nat) (P:List (Row×Row)):pairCheck j P=RiisRootLiteralKernel.pairCheck j (P.map oldPair):=by
  unfold pairCheck RiisRootLiteralKernel.pairCheck
  rw [List.all_map]
  apply all_congr_fun
  intro a
  exact rootGood_eq j a.1 a.2

theorem pairSweep_eq (j:Nat) (R:List Row):pairCheck j ((sweptPairs R).filter (essential j))=RiisRootLiteralKernel.pairCheck j ((RiisIntervalSweep.sweptPairs (R.map oldRow)).filter (RiisRootEssentialKernel.essential j)):=by
  rw [pairCheck_eq,map_filter_transfer oldPair (essential j) (RiisRootEssentialKernel.essential j) _ (essential_eq j),sweptPairs_eq]

theorem dataTags_eq (j:Nat) (data:Nat→List Row):allTags j data=RiisRootTaggedCoverage.allTags j (fun b=>(data b).map oldRow):=by
  unfold allTags RiisRootTaggedCoverage.allTags
  simp only [List.length_map]
  rfl

theorem tagCover_eq (j:Nat) (data:Nat→List Row) (T:List Tag):tagCover j data T=RiisRootTaggedCoverage.tagCover j (fun b=>(data b).map oldRow) T:=by
  unfold tagCover RiisRootTaggedCoverage.tagCover
  rw [dataTags_eq]

theorem decoded_eq (data:Nat→List Row) (T:List Tag):(decoded data T).map oldRow=RiisRootTaggedCoverage.decoded (fun b=>(data b).map oldRow) T:=by
  unfold decoded RiisRootTaggedCoverage.decoded
  simp only [List.map_filterMap,List.getElem?_map]

/-- Once this universal bridge is kernel-checked, all heavy finite root
    booleans can be checked independently in Std-only modules. -/
theorem actual_window_of_std_tagged (j:Nat) (data:Nat→List Row) (T:List Tag) (R:List Row)
    (Hcert:∀ b∈windowIndices j,∀r∈rawBandRows b,r∈data b)
    (HT:tagCover j data T=true) (HR:R=decoded data T)
    (Hord:adjacentOrdered R=true) (Hcap:rowCaps R=true)
    (Hpair:pairCheck j ((sweptPairs R).filter (essential j))=true):RiisRootWindowActual.windowCheck j=true:=by
  apply RiisRootTaggedCoverage.tagged_window_sound j (fun b=>(data b).map oldRow) T (R.map oldRow)
  · intro b hb r hr
    rw [←rawBandRows_eq] at hr
    obtain ⟨u,hu,rfl⟩:=List.mem_map.mp hr
    exact List.mem_map.mpr ⟨u,Hcert b hb u hu,rfl⟩
  · exact (tagCover_eq j data T) ▸ HT
  · rw [HR,decoded_eq]
  · exact (adjacentOrdered_eq R) ▸ Hord
  · exact (rowCaps_eq R) ▸ Hcap
  · exact (pairSweep_eq j R) ▸ Hpair
#print axioms actual_window_of_std_tagged
end RiisRootStdBridge
