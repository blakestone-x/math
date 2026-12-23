import RiisDirectStage3763CFTwoG0
import RiisDirectStage3763CFTwoG1
import RiisDirectStage3763CFTwoG2
import RiisDirectStage3763CFTwoG3
import RiisDirectStage3763CFTwoG4
import RiisDirectStage3763CFTwoG5
import RiisDirectStage3763CFTwoG6
import RiisDirectStage3763CFTwoG7
import RiisDirectStage3763CFTwoG8
import RiisDirectStage3763CFTwoG9
import RiisDirectStage3763CFTwoG10
import RiisDirectStage3763CFTwoG11
open RiisDirectCFSweep RiisDirectCFFilter RiisDirectNumeric RiisDyadicNumeric
namespace RiisDirectStage3763CFTwo
open RiisDirectStage3763Full
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
theorem check : As.all (fun a=>Bs.all (blockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gTwo:Int) a))=true:=by
  simp only [As,List.all_cons,List.all_nil,RiisDirectStage3763CFTwoG0.rowCheck,RiisDirectStage3763CFTwoG1.rowCheck,RiisDirectStage3763CFTwoG2.rowCheck,RiisDirectStage3763CFTwoG3.rowCheck,RiisDirectStage3763CFTwoG4.rowCheck,RiisDirectStage3763CFTwoG5.rowCheck,RiisDirectStage3763CFTwoG6.rowCheck,RiisDirectStage3763CFTwoG7.rowCheck,RiisDirectStage3763CFTwoG8.rowCheck,RiisDirectStage3763CFTwoG9.rowCheck,RiisDirectStage3763CFTwoG10.rowCheck,RiisDirectStage3763CFTwoG11.rowCheck,Bool.true_and]
theorem circular (a b m:Int) (ha:a∈A) (hb:b∈Bv) (hm:m.natAbs≤M) (hne:m≠0 ∨ a≠b):
    (gTwo:Int)≤min ((m*(AF:Int)+a-b)%(DD:Int)) ((DD:Int)-(m*(AF:Int)+a-b)%(DD:Int)):=by
  rw [←As_eq] at ha
  rw [←Bs_eq] at hb
  exact all_blocks_circle _ Q P U T _ _ _ As Bs (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) check a b m ha hb (by omega) hne
#print axioms check
#print axioms circular
end RiisDirectStage3763CFTwo
