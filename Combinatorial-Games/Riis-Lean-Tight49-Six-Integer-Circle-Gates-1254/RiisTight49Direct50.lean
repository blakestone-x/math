import RiisTight49Catalog11
import RiisTight49Catalog18
import RiisDirectCFCompactFormal
import RiisDirectCircleWitnessFormal
open RiisDirectCFSweep RiisDirectCFFilter RiisDirectNumeric RiisDyadicNumeric
namespace RiisTight49Direct50
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
def M:Nat:=14
def AF:Nat:=49529755329949340511
def gHom:Nat:=36028797018963984
def gOne:Nat:=281474976710672
def gTwo:Nat:=274877906960
def A:List Int:=RiisTight49Catalog11.values
def Bv:List Int:=RiisTight49Catalog18.values
def P:Int:=7561
def Q:Int:=176
def U:Int:=25
def T:Int:=1074
theorem alphaExact:alphaRepCheck AF=true:=by decide +kernel
theorem homCheck:(mValues M).all (fun m=>decide (m=0∨(gHom:Int)≤min ((m*(AF:Int))%(DD:Int)) ((DD:Int)-(m*(AF:Int))%(DD:Int))))=true:=by decide +kernel
theorem circleHom:DirectCircleWitness M 5 gHom AF [0] [0]:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  have Ea:a=0:=by simpa using ha
  have Eb:b=0:=by simpa using hb
  subst a;subst b
  have E:=of_decide_eq_true (List.all_eq_true.mp homCheck m (mValues_coverage M m hm))
  rcases E with E|E
  · exact False.elim (hne.elim (fun H=>H E) (fun H=>H rfl))
  · simpa using E
-- Exact compressed circular theorem, not native evaluation.
theorem oneCheck:compactBlockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gOne:Int) A [0]=true:=by decide +kernel
theorem twoCheck:compactBlockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gTwo:Int) A Bv=true:=by decide +kernel
theorem circleOne:DirectCircleWitness M 12 gOne AF A [0]:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  exact filtered_circle_compact_sound _ Q P U T _ _ _ A [0] (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) oneCheck a b m ha hb (by omega) hne
theorem circleTwo:DirectCircleWitness M 22 gTwo AF A Bv:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  exact filtered_circle_compact_sound _ Q P U T _ _ _ A Bv (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) twoCheck a b m ha hb (by omega) hne
#print axioms circleHom
#print axioms circleOne
#print axioms circleTwo
end RiisTight49Direct50
