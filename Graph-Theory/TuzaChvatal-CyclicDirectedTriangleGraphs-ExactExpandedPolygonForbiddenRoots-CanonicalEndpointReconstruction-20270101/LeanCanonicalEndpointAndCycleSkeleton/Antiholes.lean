import ArcInjectiveMaps
namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
def cycleAdjacent (n:ℕ) (i j:Fin n) : Prop :=
    (i.val+1)%n=j.val∨(j.val+1)%n=i.val
theorem no_long_antihole (F:Finset (Finset (Arc V))) (hF:∀ T∈F,cyclic T)
    (n:ℕ) (hn:7≤n) (g:Fin n→↥F) (hg:Function.Injective g)
    (ha:∀ i j,i≠j→((triangleGraph F).Adj (g i) (g j)↔¬cycleAdjacent n i j)) : False := by
  let i0:Fin n:=⟨0,by omega⟩
  let i1:Fin n:=⟨1,by omega⟩
  let i3:Fin n:=⟨3,by omega⟩
  let i5:Fin n:=⟨5,by omega⟩
  have h35:(triangleGraph F).Adj (g i3) (g i5) := by
    apply (ha i3 i5 (by intro e; have h:=congrArg Fin.val e; dsimp [i3,i5] at h; omega)).mpr
    simp [cycleAdjacent,i3,i5,Nat.mod_eq_of_lt (show 4<n by omega),Nat.mod_eq_of_lt (show 6<n by omega)]
  have h30:(triangleGraph F).Adj (g i3) (g i0) := by
    apply (ha i3 i0 (by intro e; have h:=congrArg Fin.val e; dsimp [i3,i0] at h; omega)).mpr
    simp [cycleAdjacent,i3,i0,Nat.mod_eq_of_lt (show 4<n by omega),Nat.mod_eq_of_lt (show 1<n by omega)]
  have h50:(triangleGraph F).Adj (g i5) (g i0) := by
    apply (ha i5 i0 (by intro e; have h:=congrArg Fin.val e; dsimp [i5,i0] at h; omega)).mpr
    simp [cycleAdjacent,i5,i0,Nat.mod_eq_of_lt (show 6<n by omega),Nat.mod_eq_of_lt (show 1<n by omega)]
  have h31:(triangleGraph F).Adj (g i3) (g i1) := by
    apply (ha i3 i1 (by intro e; have h:=congrArg Fin.val e; dsimp [i3,i1] at h; omega)).mpr
    simp [cycleAdjacent,i3,i1,Nat.mod_eq_of_lt (show 4<n by omega),Nat.mod_eq_of_lt (show 2<n by omega)]
  have h51:(triangleGraph F).Adj (g i5) (g i1) := by
    apply (ha i5 i1 (by intro e; have h:=congrArg Fin.val e; dsimp [i5,i1] at h; omega)).mpr
    simp [cycleAdjacent,i5,i1,Nat.mod_eq_of_lt (show 6<n by omega),Nat.mod_eq_of_lt (show 2<n by omega)]
  have h01:i0≠i1:=by intro e; have h:=congrArg Fin.val e; dsimp [i0,i1] at h; omega
  have hd:=no_induced_diamond F hF _ _ _ _ h35 h30 h50 h31 h51 (fun he=>h01 (hg he))
  have hd':= (ha i0 i1 h01).mp hd
  apply hd'
  exact Or.inl (Nat.mod_eq_of_lt (by omega : 1<n))
end TuzaCyclic

#print axioms TuzaCyclic.cycleAdjacent
#print axioms TuzaCyclic.no_long_antihole
