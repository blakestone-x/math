import RiisDirectStage6430CFTwoG0
import RiisDirectStage6430CFTwoG1
import RiisDirectStage6430CFTwoG2
import RiisDirectStage6430CFTwoG3
import RiisDirectStage6430CFTwoG4
import RiisDirectStage6430CFTwoG5
import RiisDirectStage6430CFTwoG6
import RiisDirectStage6430CFTwoG7
import RiisDirectStage6430CFTwoG8
import RiisDirectStage6430CFTwoG9
import RiisDirectStage6430CFTwoG10
import RiisDirectStage6430CFTwoG11
import RiisDirectStage6430CFTwoG12
open RiisDirectCFSweep RiisDirectCFFilter RiisDirectNumeric RiisDyadicNumeric
namespace RiisDirectStage6430CFTwo
open RiisDirectStage6430Full
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
theorem check : As.all (fun a=>Bs.all (compactBlockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gTwo:Int) a))=true:=by
  simp only [As,List.all_cons,List.all_nil,RiisDirectStage6430CFTwoG0.rowCheck,RiisDirectStage6430CFTwoG1.rowCheck,RiisDirectStage6430CFTwoG2.rowCheck,RiisDirectStage6430CFTwoG3.rowCheck,RiisDirectStage6430CFTwoG4.rowCheck,RiisDirectStage6430CFTwoG5.rowCheck,RiisDirectStage6430CFTwoG6.rowCheck,RiisDirectStage6430CFTwoG7.rowCheck,RiisDirectStage6430CFTwoG8.rowCheck,RiisDirectStage6430CFTwoG9.rowCheck,RiisDirectStage6430CFTwoG10.rowCheck,RiisDirectStage6430CFTwoG11.rowCheck,RiisDirectStage6430CFTwoG12.rowCheck,Bool.true_and]
theorem circular (a b m:Int) (ha:a∈A) (hb:b∈Bv) (hm:m.natAbs≤M) (hne:m≠0 ∨ a≠b):
    (gTwo:Int)≤min ((m*(AF:Int)+a-b)%(DD:Int)) ((DD:Int)-(m*(AF:Int)+a-b)%(DD:Int)):=by
  rw [←As_eq] at ha
  rw [←Bs_eq] at hb
  exact all_compact_blocks_circle _ Q P U T _ _ _ As Bs (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) check a b m ha hb (by omega) hne
#print axioms check
#print axioms circular
end RiisDirectStage6430CFTwo
