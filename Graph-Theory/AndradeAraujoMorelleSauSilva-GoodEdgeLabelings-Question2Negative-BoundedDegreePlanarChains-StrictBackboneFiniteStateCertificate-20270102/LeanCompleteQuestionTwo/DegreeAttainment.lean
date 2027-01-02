import GraphStructure
namespace GelLower

theorem chain_degree_seven_attained (M : ℕ) (hM : 4≤M) :
    chainDegree M (Sum.inl ⟨3,by omega⟩)=7 := by
  classical
  let a : ChainVertex M := Sum.inl ⟨3,by omega⟩
  let i0 : Fin M := ⟨0,by omega⟩
  let i1 : Fin M := ⟨1,by omega⟩
  let i2 : Fin M := ⟨2,by omega⟩
  let i3 : Fin M := ⟨3,by omega⟩
  let L : List (ChainVertex M) :=
    [Sum.inl ⟨2,by omega⟩,Sum.inl ⟨4,by omega⟩,Sum.inr (i3,0),Sum.inr (i1,0),
     Sum.inr (i0,1),Sum.inr (i2,2),Sum.inr (i2,3)]
  have hL : L.Nodup := by simp [L,i0,i1,i2,i3,Fin.ext_iff]
  have hs : L.toFinset⊆Finset.univ.filter (chainGraph M a) := by
    intro b hb
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    have hb' := List.mem_toFinset.mp hb
    simp only [L,List.mem_cons,List.not_mem_nil,or_false] at hb'
    rcases hb' with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨i2,0,4,by decide,rfl,rfl⟩
    · exact ⟨i3,4,0,by decide,rfl,rfl⟩
    · exact ⟨i3,4,5,by decide,rfl,rfl⟩
    · exact ⟨i1,6,5,by decide,rfl,rfl⟩
    · exact ⟨i0,7,1,by decide,rfl,rfl⟩
    · exact ⟨i2,0,2,by decide,rfl,rfl⟩
    · exact ⟨i2,0,3,by decide,rfl,rfl⟩
  have hlow := Finset.card_le_card hs
  rw [List.toFinset_card_of_nodup hL] at hlow
  have hhigh := chain_degree_bound M (by omega) a
  exact le_antisymm hhigh hlow

end GelLower

#print axioms GelLower.chain_degree_seven_attained
