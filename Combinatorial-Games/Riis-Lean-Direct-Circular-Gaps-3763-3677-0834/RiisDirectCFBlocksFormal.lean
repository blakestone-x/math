import RiisDirectCFSweepFormal
namespace RiisDirectCFSweep
open RiisDirectCFFilter

def blockCheck (D Q P U AF M g:Int) (A B:List Int):Bool:=
  (sweptPairs (sortedRows D Q (bound D Q P AF M g) A B)).all
    (fun ab=>crossGood D Q P U AF M g ab.1 ab.2)

theorem all_blocks_circle (D Q P U T AF M g:Int) (As Bs:List (List Int))
    (hD:0<D) (hM:0≤M) (hQ:2*M<Q) (hQ1:1<Q)
    (hB:bound D Q P AF M g<D) (HI:P*U=1+T*Q)
    (H:As.all (fun A=>Bs.all (blockCheck D Q P U AF M g A))=true)
    (a b m:Int) (ha:a∈As.flatten) (hb:b∈Bs.flatten) (hm:-M≤m ∧ m≤M) (hne:m≠0 ∨ a≠b):
    g≤min ((m*AF+a-b)%D) (D-(m*AF+a-b)%D):=by
  obtain ⟨A,hA,Ha⟩:=List.mem_flatten.mp ha
  obtain ⟨B,hB',Hb⟩:=List.mem_flatten.mp hb
  have HC:=List.all_eq_true.mp (List.all_eq_true.mp H A hA) B hB'
  exact filtered_circle_sound D Q P U T AF M g A B hD hM hQ hQ1 hB HI HC a b m Ha Hb hm hne
end RiisDirectCFSweep
#print axioms RiisDirectCFSweep.all_blocks_circle
