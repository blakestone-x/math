import RiisSmallHighCountStdFormal
import RiisRootStdBridgeBSplitFormal
open Classical
namespace RiisSmallHighCountStd
open RiisRootStd RiisRootStdBridge
set_option maxHeartbeats 1000000

theorem expand_eq (s:State):(expand s).map oldDesc=RiisDescriptorGenerator.expand (oldState s):=by
  unfold expand RiisDescriptorGenerator.expand
  rw [List.map_append,List.map_flatMap]
  simp only [oldState_req,tops_eq,desc_eq]
  split <;> simp [oldDesc,oldState,emptyState,RiisDescriptorGenerator.emptyState]

theorem lists_eq (k:Nat) (s:State):lists k s=RiisFiniteDescriptorProfiles.lists k (oldState s):=by
  induction k generalizing s with
  | zero=>rfl
  | succ k ih=>
    rw [lists,RiisFiniteDescriptorProfiles.lists]
    simp only [oldState_l,oldState_req]
    split
    · rfl
    · rw [←expand_eq,List.flatMap_map]
      congr 1
      · apply List.flatMap_congr
        intro d hd
        have H:=ih d.child
        simp only [Function.comp_apply,oldDesc,H]

theorem fixedProfiles_eq (C:Comp):fixedProfiles C=RiisFiniteDescriptorProfiles.fixedProfiles C:=by
  unfold fixedProfiles RiisFiniteDescriptorProfiles.fixedProfiles
  rw [←desc_eq,List.flatMap_map]
  apply List.flatMap_congr
  intro d hd
  simp only [Function.comp_apply,oldDesc,lists_eq]
  rfl

theorem fullGate_eq (C:Comp) (P Q:List Comp):fullGate C P Q=RiisSmallHighCount.fullGate C P Q:=by
  unfold fullGate RiisSmallHighCount.fullGate
  simp only [absI_eq,scaledMean_eq,scaledWeight_eq]
  rfl

theorem exactGate_eq (C:Comp) (P Q:List Comp):exactGate C P Q=RiisSmallHighCount.exactGate C P Q:=by
  unfold exactGate RiisSmallHighCount.exactGate
  simp only [absI_eq,scaledMean_eq,I_S_eq]
  rfl

theorem pairGate_eq (C:Comp) (P Q:List Comp):pairGate C P Q=RiisSmallHighCount.pairGate C P Q:=by
  unfold pairGate RiisSmallHighCount.pairGate
  rw [fullGate_eq,exactGate_eq]

theorem rowCheck_eq (C:Comp):rowCheck C=RiisSmallHighCount.rowCheck C:=by
  unfold rowCheck RiisSmallHighCount.rowCheck
  rw [fixedProfiles_eq]
  apply all_congr_fun
  intro P
  apply all_congr_fun
  intro Q
  exact pairGate_eq C P Q

theorem nCheck_eq (n:Nat):nCheck n=RiisSmallHighCount.nCheck n:=by
  unfold nCheck RiisSmallHighCount.nCheck
  apply all_congr_fun
  intro o
  rw [rowCheck_eq]
end RiisSmallHighCountStd
#print axioms RiisSmallHighCountStd.nCheck_eq
