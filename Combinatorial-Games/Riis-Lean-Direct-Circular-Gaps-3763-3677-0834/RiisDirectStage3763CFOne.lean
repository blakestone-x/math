import RiisDirectCFSweepFormal
import RiisDirectStage3763FullData
open RiisDirectCFSweep RiisDirectCFFilter RiisDirectNumeric RiisDyadicNumeric
namespace RiisDirectStage3763CFOne
open RiisDirectStage3763Full
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

def P:Int:=832526
def Q:Int:=19379
def U:Int:=5404
def T:Int:=232157

theorem check : (sweptPairs (sortedRows (DD:Int) Q (bound (DD:Int) Q P (AF:Int) (M:Int) (gOne:Int)) A [0])).all
      (fun ab=>crossGood (DD:Int) Q P U (AF:Int) (M:Int) (gOne:Int) ab.1 ab.2)=true:=by decide +kernel

theorem circular (a b m:Int) (ha:a∈A) (hb:b∈[0]) (hm:m.natAbs≤M) (hne:m≠0 ∨ a≠b):
    (gOne:Int)≤min ((m*(AF:Int)+a-b)%(DD:Int)) ((DD:Int)-(m*(AF:Int)+a-b)%(DD:Int)):=by
  exact filtered_circle_sound _ Q P U T _ _ _ A [0] (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) check a b m ha hb (by omega) hne
#print axioms check
#print axioms circular
end RiisDirectStage3763CFOne
