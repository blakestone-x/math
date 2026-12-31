/-
Core adjacency/seed data derived from Michael Amor Righi, witness67.txt
(https://github.com/righi/kempe-degree-five, DOI 10.5281/zenodo.25365237).
The annular extension and checked statements are new.

MIT License

Copyright (c) 2026 Michael Amor Righi

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
-/
import Mathlib.Tactic
import Mathlib.Data.Fintype.BigOperators
namespace UenoSeed111
open scoped BigOperators
def rows : Fin 111→ℕ := ![2586007224469129753915426772878098,1206648241201281062928901,308880759049094601797271562,79073420341467300702239850516,20242795522984834065514553671945,25769872960,465056,1090793792,1073767057,85899363619,51744,37984,43200,53632,42752,31744,8867414112,1900608,22151360,11730944,7208960,47710208,120848384,438894592,7587758208,216006656,2873098240,914358272,868262936576,1651884687360,4311744912,27492706418688,8799331024920,51808108576,111669150240,507074576384,188978561538,4776003633154,7318892707840,3574218096640,372187370356736,14924495957524480,27024209104338946,52783000584200,115450868400128,237494511599624,1039038488248320,74977896921301000,1762517139324928,3870280929771520,7602023394443264,546765142260449280,48415895017488384,58553392225583104,765616334699495426,177892185281134592,39489954070086549512,2073907628404113408,3677189095748009984,15150109146474348546,7926335344172072960,61465127714352529408,31705341376688291840,23634890844440363014,53034389211914960900,20824644676961173516,154441601621342184156430338,39536710373611714003781812228,10121397761935138890523621720072,2591077826867976636185158115917840,1298074215236472716485157390909441,5902958103587056517123,12986507827891524337666,24792424035065637371906,48404256449413863440386,95627921278110315577346,190075250935503219851266,378969910250289028399106,152370106048840896348162,1208999606590924012912646,3022388336012867774971908,6044702885049440711737348,12089331983122586585268228,24178590179268878332329988,48357106571561461826453508,96714139356146628814700548,38685847588597018105217028,309485157395297658401193996,773712672127315261488365576,1547425196680677933300318216,3094850245787403276924223496,6189700344000853964172034056,12379400540427755338667655176,24758800933281558087658897416,9903520757004899968222232584,79228162809412242772896776216,198070406580808749163212701712,396140812866469593147072577552,792281625437791281114792329232,1584563250580434657050231832592,3169126500865721408921110839312,6338253001436294912662868852752,2535301201341902518531464888336,20282409604241966234305956937745,50706024009719471870226833866753,101412048018848647930094962081793,202824096037107000049831218511873,405648192073623704289303731372033,811296384146657112768248757092353,1622592768292723929726138808532993,649037107318624340997388158107649]
def coreRows : Fin 66→ℕ := ![786,9817851791872623109,64563604257983430666,36965730463705464852,5368709385,25769872960,465056,1090793792,1073767057,85899363619,51744,37984,43200,53632,42752,31744,8867414112,1900608,22151360,11730944,7208960,47710208,120848384,438894592,7587758208,216006656,2873098240,914358272,868262936576,1651884687360,4311744912,27492706418688,8799331024920,51808108576,111669150240,507074576384,188978561538,4776003633154,7318892707840,3574218096640,372187370356736,14924495957524480,27024209104338946,52783000584200,115450868400128,237494511599624,1039038488248320,74977896921301000,1762517139324928,3870280929771520,7602023394443264,546765142260449280,48415895017488384,58553392225583104,765616334699495426,177892185281134592,39489954070086549512,2073907628404113408,3677189095748009984,15150109146474348546,7926335344172072960,61465127714352529408,31705341376688291840,23634890844440363014,53034389211914960900,20824644676961173516]
def edge (i j:Fin 111) : Prop := (rows i).testBit j.val=true
instance : DecidableRel edge := fun i j=>inferInstanceAs (Decidable ((rows i).testBit j.val=true))
def coreEdge (i j:Fin 66) : Prop := (coreRows i).testBit j.val=true
instance : DecidableRel coreEdge := fun i j=>inferInstanceAs (Decidable ((coreRows i).testBit j.val=true))
def core (i:Fin 66) : Fin 111 := ⟨i.val,by omega⟩
def inner (i:Fin 5) : Fin 111 := ⟨i.val,by omega⟩
def outer (i:Fin 5) : Fin 111 := ⟨66+i.val,by omega⟩
def path (i:Fin 5) : Fin 10→Fin 111 := ![![0,71,72,73,74,75,76,77,78,66],![1,79,80,81,82,83,84,85,86,67],![2,87,88,89,90,91,92,93,94,68],![3,95,96,97,98,99,100,101,102,69],![4,103,104,105,106,107,108,109,110,70] ] i
def seed : Fin 111→Fin 4 := ![0,1,0,2,3,3,1,0,1,2,1,2,3,2,3,0,2,3,2,1,0,3,1,0,3,2,0,3,1,2,2,1,0,0,1,3,0,2,0,3,0,2,3,3,2,1,3,0,1,2,3,1,0,1,0,3,3,2,0,3,1,2,0,2,3,1,0,2,3,0,1,2,3,0,3,2,0,3,2,2,3,1,2,3,2,1,3,3,0,3,0,3,0,3,0,0,1,2,0,1,0,2,1,1,2,3,1,2,1,3,2]
def exitSeed : Fin 111→Fin 4 := Function.update seed 67 1
def Proper (f:Fin 111→Fin 4) : Prop := ∀ i j,edge i j→f i≠f j
def FullOuter (f:Fin 111→Fin 4) : Prop := ∀ c:Fin 4,∃ i:Fin 5,f (outer i)=c
def AdjacentFan (i:Fin 5) (j:Fin 8) (v:Fin 111) : Prop :=
    v=path i ⟨j.val,by omega⟩ ∨ v=path i ⟨j.val+2,by omega⟩ ∨ v=inner (i+1) ∨ v=outer (i-1)
instance (i:Fin 5) (j:Fin 8) (v:Fin 111) : Decidable (AdjacentFan i j v) := by unfold AdjacentFan;infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem graph_symm : ∀ i j:Fin 111,edge i j↔edge j i := by decide
set_option maxRecDepth 100000 in
theorem graph_irrefl : ∀ i:Fin 111,¬edge i i := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem core_induced : ∀ i j:Fin 66,edge (core i) (core j)↔coreEdge i j := by decide
theorem outer_induced : ∀ i j:Fin 5,edge (outer i) (outer j)↔j=i+1∨j=i-1 := by decide
theorem path_injective : Function.Injective (fun p:Fin 5×Fin 8=>path p.1 ⟨p.2.val+1,by omega⟩) := by decide
theorem path_endpoints : ∀ i:Fin 5,path i 0=inner i ∧ path i 9=outer i := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem fan_neighbor_exact : ∀ i:Fin 5,∀ j:Fin 8,∀ v:Fin 111,
    edge (path i ⟨j.val+1,by omega⟩) v↔AdjacentFan i j v := by decide
theorem fan_apex_match : ∀ i:Fin 5,seed (inner (i+1))=seed (outer (i-1)) := by decide
theorem full_copy : ∀ i:Fin 5,seed (outer i)=seed (inner (i+2)) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem seed_proper : Proper seed := by unfold Proper;decide
theorem seed_full : FullOuter seed := by unfold FullOuter;decide
set_option maxRecDepth 100000 in
theorem isolated_exit : ∀ v:Fin 111,edge 67 v→seed v≠2 ∧ seed v≠1 := by decide
theorem seed_exit_color : seed 67=2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem exit_proper : Proper exitSeed := by unfold Proper;decide
theorem exit_nonfull : ¬FullOuter exitSeed := by unfold FullOuter;decide
theorem graph_order : Fintype.card (Fin 111)=66+5*9 := by decide
theorem core_outer_edges : ∀ i:Fin 66,∀ j:Fin 5,edge (core i) (outer j)↔i.val=(j+1).val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem outer_path_isolation : ∀ v:Fin 111,edge 67 v↔(v=outer 0∨v=outer 2∨v=inner 2∨v=path 1 8∨∃ j:Fin 8,v=path 2 ⟨j.val+1,by omega⟩) := by decide
def BiColor (f:Fin 111→Fin 4) (a b:Fin 4) (v:Fin 111) : Prop := f v=a∨f v=b
def SingleKempe (f g:Fin 111→Fin 4) (v:Fin 111) (a b:Fin 4) : Prop :=
  a≠b ∧ f v=a ∧ (∀ w,edge v w→¬BiColor f a b w) ∧ g=Function.update f v b
theorem actual_exit_swap : SingleKempe seed exitSeed 67 2 1 := by
  refine ⟨by decide,seed_exit_color,?_,rfl⟩
  intro w hw
  have hh:=isolated_exit w hw
  exact fun he=>he.elim hh.1 hh.2
theorem single_preserves {f g:Fin 111→Fin 4} {v:Fin 111} {a b:Fin 4}
    (hf:Proper f) (h:SingleKempe f g v a b) : Proper g := by
  rcases h with ⟨hab,hfv,his,rfl⟩
  intro i j hij
  by_cases hi:i=v
  · subst i
    have hne:j≠v := fun he=>graph_irrefl _ (he ▸ hij)
    rw [Function.update_self,Function.update_of_ne hne]
    exact fun he=>his j hij (Or.inr he.symm)
  · by_cases hj:j=v
    · subst j
      rw [Function.update_self,Function.update_of_ne hi]
      exact fun he=>his i ((graph_symm i v).1 hij) (Or.inr he)
    · rw [Function.update_of_ne hi,Function.update_of_ne hj]
      exact hf i j hij
def PairKempe (f g:Fin 111→Fin 4) (u v:Fin 111) (a b:Fin 4) : Prop :=
  a≠b ∧ u≠v ∧ edge u v ∧ f u=a ∧ f v=b ∧
  (∀ w,w≠v→edge u w→¬BiColor f a b w) ∧
  (∀ w,w≠u→edge v w→¬BiColor f a b w) ∧
  g=Function.update (Function.update f u b) v a
theorem pair_preserves {f g:Fin 111→Fin 4} {u v:Fin 111} {a b:Fin 4}
    (hf:Proper f) (h:PairKempe f g u v a b) : Proper g := by
  rcases h with ⟨hab,huv,huvE,hu,hv,his1,his2,rfl⟩
  intro i j hij
  by_cases hi:i=u
  · subst i
    by_cases hj:j=v
    · subst j; rw [Function.update_of_ne huv,Function.update_self,Function.update_self];exact hab.symm
    · have hju:j≠u := fun he=>graph_irrefl _ (he ▸ hij)
      rw [Function.update_of_ne huv,Function.update_self,Function.update_of_ne hj,Function.update_of_ne hju]
      exact fun he=>his1 j hj hij (Or.inr he.symm)
  · by_cases hi':i=v
    · subst i
      by_cases hj:j=u
      · subst j;rw [Function.update_self,Function.update_of_ne huv,Function.update_self];exact hab
      · have hjv:j≠v := fun he=>graph_irrefl _ (he ▸ hij)
        rw [Function.update_self,Function.update_of_ne hjv,Function.update_of_ne hj]
        exact fun he=>his2 j hj hij (Or.inl he.symm)
    · by_cases hj:j=u
      · subst j
        rw [Function.update_of_ne hi',Function.update_of_ne hi,Function.update_of_ne huv,Function.update_self]
        exact fun he=>his1 i hi' ((graph_symm i u).1 hij) (Or.inr he)
      · by_cases hj':j=v
        · subst j
          rw [Function.update_of_ne hi',Function.update_of_ne hi,Function.update_self]
          exact fun he=>his2 i hi ((graph_symm i v).1 hij) (Or.inl he)
        · rw [Function.update_of_ne hi',Function.update_of_ne hi,Function.update_of_ne hj',Function.update_of_ne hj]
          exact hf i j hij
def internal (i:Fin 5) (j:Fin 8) : Fin 111 := path i ⟨j.val+1,by omega⟩
def prev (i:Fin 5) (j:Fin 8) : Fin 111 := path i ⟨j.val,by omega⟩
def next (i:Fin 5) (j:Fin 8) : Fin 111 := path i ⟨j.val+2,by omega⟩
theorem singleton_fan_swap (f:Fin 111→Fin 4) (i:Fin 5) (j:Fin 8) (a b:Fin 4)
    (hab:a≠b) (h0:f (internal i j)=a)
    (hprev:¬BiColor f a b (prev i j)) (hnext:¬BiColor f a b (next i j))
    (hA:¬BiColor f a b (inner (i+1))) (hB:¬BiColor f a b (outer (i-1))) :
    SingleKempe f (Function.update f (internal i j) b) (internal i j) a b := by
  refine ⟨hab,h0,?_,rfl⟩
  intro w hw
  have hh := (fan_neighbor_exact i j w).1 hw
  rcases hh with h|h|h|h
  · exact h ▸ hprev
  · exact h ▸ hnext
  · exact h ▸ hA
  · exact h ▸ hB
def firstPair (i:Fin 5) (j:Fin 7) : Fin 111 := path i ⟨j.val+1,by omega⟩
def secondPair (i:Fin 5) (j:Fin 7) : Fin 111 := path i ⟨j.val+2,by omega⟩
def prevPair (i:Fin 5) (j:Fin 7) : Fin 111 := path i ⟨j.val,by omega⟩
def nextPair (i:Fin 5) (j:Fin 7) : Fin 111 := path i ⟨j.val+3,by omega⟩
set_option maxRecDepth 100000 in
theorem adjacent_pair_exact : ∀ i:Fin 5,∀ j:Fin 7, firstPair i j≠secondPair i j ∧ edge (firstPair i j) (secondPair i j) := by decide
theorem two_vertex_fan_swap (f:Fin 111→Fin 4) (i:Fin 5) (j:Fin 7) (a b:Fin 4)
    (hab:a≠b) (h0:f (firstPair i j)=a) (h1:f (secondPair i j)=b)
    (hprev:¬BiColor f a b (prevPair i j)) (hnext:¬BiColor f a b (nextPair i j))
    (hA:¬BiColor f a b (inner (i+1))) (hB:¬BiColor f a b (outer (i-1))) :
    PairKempe f (Function.update (Function.update f (firstPair i j) b) (secondPair i j) a)
      (firstPair i j) (secondPair i j) a b := by
  refine ⟨hab,(adjacent_pair_exact i j).1,(adjacent_pair_exact i j).2,h0,h1,?_,?_,rfl⟩
  · intro w hn hw
    have hh := (fan_neighbor_exact i ⟨j.val,by omega⟩ w).1 hw
    rcases hh with h|h|h|h
    · exact h ▸ hprev
    · exact False.elim (hn h)
    · exact h ▸ hA
    · exact h ▸ hB
  · intro w hn hw
    have hh := (fan_neighbor_exact i ⟨j.val+1,by omega⟩ w).1 hw
    rcases hh with h|h|h|h
    · exact False.elim (hn h)
    · exact h ▸ hnext
    · exact h ▸ hA
    · exact h ▸ hB
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem every_vertex_type : ∀ v:Fin 111,
    (∃ c:Fin 66,v=core c)∨(∃ i:Fin 5,v=outer i)∨(∃ i:Fin 5,∃ j:Fin 8,v=internal i j) := by decide
theorem coloring_injective (f g:Fin 111→Fin 4)
    (hC:∀ i,f (core i)=g (core i))
    (hO:∀ i,f (outer i)=g (outer i))
    (hP:∀ i j,f (internal i j)=g (internal i j)) : f=g := by
  funext v
  rcases every_vertex_type v with ⟨i,rfl⟩|⟨i,rfl⟩|⟨i,j,rfl⟩
  · exact hC i
  · exact hO i
  · exact hP i j
theorem copy_equal_endpoint_count :
    (∑ i:Fin 5,if seed (path i 0)=seed (path i 9) then (1:ℕ) else 0)=1 := by decide
theorem copy_path_count_product :
    (∏ i:Fin 5,if seed (path i 0)=seed (path i 9) then (170:ℕ) else 171)=170*171^4 := by decide
theorem seed_relabel_injective : Function.Injective (fun e:Equiv.Perm (Fin 4)=>e∘seed) := by
  intro e g h
  apply Equiv.ext
  intro c
  obtain ⟨i,hi⟩ := seed_full c
  have hh := congrFun h (outer i)
  change e (seed (outer i))=g (seed (outer i)) at hh
  rwa [hi] at hh
theorem seed_relabel_proper (e:Equiv.Perm (Fin 4)) : Proper (e∘seed) :=
  fun i j h=>e.injective.ne (seed_proper i j h)
end UenoSeed111

#print axioms UenoSeed111.graph_symm
#print axioms UenoSeed111.graph_irrefl
#print axioms UenoSeed111.core_induced
#print axioms UenoSeed111.outer_induced
#print axioms UenoSeed111.path_injective
#print axioms UenoSeed111.path_endpoints
#print axioms UenoSeed111.fan_neighbor_exact
#print axioms UenoSeed111.fan_apex_match
#print axioms UenoSeed111.full_copy
#print axioms UenoSeed111.seed_proper
#print axioms UenoSeed111.seed_full
#print axioms UenoSeed111.isolated_exit
#print axioms UenoSeed111.seed_exit_color
#print axioms UenoSeed111.exit_proper
#print axioms UenoSeed111.exit_nonfull
#print axioms UenoSeed111.graph_order
#print axioms UenoSeed111.core_outer_edges
#print axioms UenoSeed111.outer_path_isolation
#print axioms UenoSeed111.actual_exit_swap
#print axioms UenoSeed111.single_preserves
#print axioms UenoSeed111.pair_preserves
#print axioms UenoSeed111.singleton_fan_swap
#print axioms UenoSeed111.adjacent_pair_exact
#print axioms UenoSeed111.two_vertex_fan_swap
#print axioms UenoSeed111.every_vertex_type
#print axioms UenoSeed111.coloring_injective
#print axioms UenoSeed111.copy_equal_endpoint_count
#print axioms UenoSeed111.copy_path_count_product
#print axioms UenoSeed111.seed_relabel_injective
#print axioms UenoSeed111.seed_relabel_proper
