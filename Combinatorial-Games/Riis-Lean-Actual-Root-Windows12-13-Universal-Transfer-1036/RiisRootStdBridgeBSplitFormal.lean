import RiisRootStdBridgeASplitFormal
import RiisRootWindowActualFormal
open Finset Classical
namespace RiisRootStdBridge
open RiisRootStd
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
theorem difference_eq (cap:Nat) (P Q:List Comp):difference cap P Q=RiisResidualDFS.difference cap P Q:=rfl

theorem intervalReject_eq (cap:Nat) (P Q:List Comp) (A B:State) (tol:Int):
    intervalReject cap P Q A B tol=RiisResidualDFS.intervalReject cap P Q (oldState A) (oldState B) tol:=by
  unfold intervalReject RiisResidualDFS.intervalReject
  rw [difference_eq,lower_eq,lower_eq,upper_eq,upper_eq]
  rfl

theorem modReject_eq (cap:Nat) (P Q:List Comp) (A B:State) (tol:Int):modReject cap P Q A B tol=RiisResidualDFS.modReject cap P Q (oldState A) (oldState B) tol:=rfl

theorem leafGood_eq (cap:Nat) (P Q:List Comp) (tol:Int) (good:List Comp→List Comp→Bool):leafGood cap P Q tol good=RiisResidualDFS.leafGood cap P Q tol good:=by
  unfold leafGood RiisResidualDFS.leafGood
  rw [absI_eq,difference_eq]

theorem verifyRestricted_eq (cap:Nat) (tol:Int) (good:List Comp→List Comp→Bool) (fuel:Nat) (P Q:List Comp) (A B:State):
    verifyRestricted cap tol good fuel P Q A B=RiisRestrictedDFS.verifyRestricted cap tol good fuel P Q (oldState A) (oldState B):=by
  induction fuel generalizing P Q A B with
  | zero=>
    rw [verifyRestricted,RiisRestrictedDFS.verifyRestricted]
    simp only [intervalReject_eq,modReject_eq,leafGood_eq,oldState]
  | succ fuel ih=>
    rw [verifyRestricted,RiisRestrictedDFS.verifyRestricted]
    simp only [intervalReject_eq,modReject_eq,leafGood_eq,difference_eq,upper_eq,lower_eq,
      oldState_z,oldState_o,oldState_l,oldState_req]
    split <;> rename_i H
    · split <;> rename_i H'
      · rfl
      · split <;> rename_i H''
        · rfl
        · split <;> rename_i E
          · rw [←restricted_eq,List.all_map]
            apply all_congr_fun
            intro d
            exact ih (P++d.block) Q d.child B
          · rw [←restricted_eq,List.all_map]
            apply all_congr_fun
            intro d
            exact ih P (Q++d.block) A d.child
    · rfl

theorem I_mass_eq (cap:Nat) (P:List Comp) (j:Nat):I_mass cap P j=RiisSmallHighCount.I_mass cap P j:=rfl
theorem I_S_eq (cap n:Nat) (P Q:List Comp):I_S cap n P Q=RiisSmallHighCount.I_S cap n P Q:=by
  unfold I_S RiisSmallHighCount.I_S
  simp only [absI_eq,I_mass_eq]

theorem leaf_eq (q:Nat):leaf q=RiisRootWindowActual.leaf q:=by
  funext P Q
  unfold leaf RiisRootWindowActual.leaf
  rw [I_S_eq,absI_eq,difference_eq]
  rfl

theorem band_eq (C:Comp):band C=RiisRootSimpleBand.band C:=by
  rw [RiisRootSimpleBand.band_eq];rfl

theorem skip_eq (U V:Comp):skip U V=RiisRootWindowActual.skip U V:=rfl

theorem lower0_eq (d:Desc):lower0 d=RiisRootIntervals.lower0 (oldDesc d):=by
  unfold lower0 RiisRootIntervals.lower0
  rw [scaledMean_eq,lower_eq];rfl

theorem upper0_eq (d:Desc):upper0 d=RiisRootIntervals.upper0 (oldDesc d):=rfl

theorem rootDir_eq (j:Nat) (a b:Row):rootDir j a b=RiisRootWindowActual.rootDir j (oldRow a) (oldRow b):=by
  unfold rootDir RiisRootWindowActual.rootDir
  dsimp only [oldRow,oldDesc]
  rw [skip_eq,band_eq,band_eq,upper0_eq,upper0_eq,leaf_eq,verifyRestricted_eq]
  rfl

theorem rootGood_eq (j:Nat) (a b:Row):rootGood j a b=RiisRootWindowActual.rootGood j (oldRow a) (oldRow b):=by
  unfold rootGood RiisRootWindowActual.rootGood
  rw [rootDir_eq,rootDir_eq]


end RiisRootStdBridge
