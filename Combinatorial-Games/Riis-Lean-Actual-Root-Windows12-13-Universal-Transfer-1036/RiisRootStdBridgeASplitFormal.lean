import RiisRestrictedExpansionFormal
import RiisRootIntervalsFormal
import RiisRootStdNumericFormal
open Finset Classical
namespace RiisRootStdBridge
open RiisRootStd
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def oldState (s:State):RiisDescriptorGenerator.State:=⟨s.z,s.o,s.l,s.req⟩
def oldDesc (d:Desc):RiisDescriptorGenerator.Desc:=⟨d.block,oldState d.child⟩
def oldRow (r:Row):RiisIntervalSweep.Row RiisRootIntervals.Payload:=⟨r.lower,r.upper,⟨r.payload.top,oldDesc r.payload.descriptor⟩⟩
def oldPair (p:Row×Row):RiisIntervalSweep.Row RiisRootIntervals.Payload×RiisIntervalSweep.Row RiisRootIntervals.Payload:=(oldRow p.1,oldRow p.2)
theorem oldState_z (s:State):(oldState s).z=s.z:=rfl
theorem oldState_o (s:State):(oldState s).o=s.o:=rfl
theorem oldState_l (s:State):(oldState s).l=s.l:=rfl
theorem oldState_req (s:State):(oldState s).req=s.req:=rfl
theorem all_congr_fun {α:Type} (R:List α) (p q:α→Bool) (H:∀ x,p x=q x):
    R.all p=R.all q:=by rw [show p=q from funext H]

theorem map_filter_transfer {a b:Type} (f:a→b) (p:a→Bool) (q:b→Bool) (R:List a)
    (H:∀ x,p x=q (f x)):(R.filter p).map f=(R.map f).filter q:=by
  induction R with
  | nil=>rfl
  | cons x R ih=>
    simp only [List.filter_cons,List.map_cons,H x]
    split <;> simp_all

theorem absI_eq (x:Int):absI x=|x|:=by
  unfold absI
  split <;> rename_i E
  · exact (abs_of_nonneg E).symm
  · exact (abs_of_neg (lt_of_not_ge E)).symm

theorem scaledWeight_eq (cap:Nat) (C:Comp):scaledWeight cap C=RiisStateBounds.scaledWeight cap C:=rfl
theorem scaledMean_eq (cap:Nat) (P:List Comp):scaledMean cap P=RiisStateBounds.scaledMean cap P:=rfl
theorem upper_eq (cap z o l:Nat):upper cap z o l=RiisStateBounds.upper cap z o l:=rfl

theorem reqSum_eq (cap:Nat) (R:List Comp):reqSum cap R=∑ C∈R.toFinset,RiisStateBounds.scaledWeight cap C:=by
  induction R with
  | nil=>simp [reqSum]
  | cons x R ih=>
    rw [reqSum,List.toFinset_cons]
    by_cases E:x∈R
    · have Q:R.contains x=true:=List.contains_iff_mem.mpr E
      simp only [Q,if_true,Finset.insert_eq_of_mem (List.mem_toFinset.mpr E),ih]
    · have Q:R.contains x=false:=Bool.eq_false_iff.mpr (fun H=>E (List.contains_iff_mem.mp H))
      have hN:x∉R.toFinset:=fun H=>E (List.mem_toFinset.mp H)
      simp only [Q, Bool.false_eq_true, if_false,Finset.sum_insert hN,ih,scaledWeight_eq]

theorem lower_eq (cap:Nat) (s:State):lower cap s=RiisStateEnvelope.lower cap (oldState s):=reqSum_eq cap s.req

theorem desc_eq (C:Comp) (R:List Comp):(desc C R).map oldDesc=RiisDescriptorGenerator.desc C R:=by
  unfold desc RiisDescriptorGenerator.desc
  split <;> simp only [List.map_cons,List.map_nil,List.map_flatMap,List.map_map,Function.comp_apply,oldDesc,oldState] <;> rfl

theorem tops_eq (s:State):tops s=RiisDescriptorGenerator.tops (oldState s):=rfl
theorem topRange_eq (cap:Nat) (L U:Int) (C:Comp):topRange cap L U C=RiisRestrictedExpansion.topRange cap L U C:=rfl

theorem innerRange_eq (cap:Nat) (L U:Int) (d:Desc):innerRange cap L U d=RiisRestrictedExpansion.innerRange cap L U (oldDesc d):=by
  unfold innerRange RiisRestrictedExpansion.innerRange
  rw [scaledMean_eq,lower_eq,upper_eq]
  rfl

theorem restricted_eq (cap:Nat) (s:State) (L U:Int):(restricted cap s L U).map oldDesc=RiisRestrictedExpansion.restricted cap (oldState s) L U:=by
  unfold restricted RiisRestrictedExpansion.restricted
  rw [List.map_append]
  congr 1
  · by_cases H:s.req=[] ∧ L≤0 ∧ 0≤U
    · simp only [oldState_req,H,if_true,List.map_cons,List.map_nil]
      rfl
    · simp only [oldState_req,H,if_false,List.map_nil]
  · rw [List.map_flatMap,tops_eq]
    apply List.flatMap_congr
    intro C HC
    rw [map_filter_transfer oldDesc (innerRange cap L U) (RiisRestrictedExpansion.innerRange cap L U) _ (innerRange_eq cap L U),desc_eq]
    rw [oldState_req]


end RiisRootStdBridge
