import EOP.RootFactor

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {G : Graph V}

def CenterLeafChoice (G : Graph V) (I L : Finset V) : Prop :=
  independent G I ∧ independent G L ∧ Disjoint I L ∧
  ∀ x∈L, ∃! y, y∈I ∧ G.Adj x y

theorem forest_choice (F : Forest G) : CenterLeafChoice G (centers F) F.leaves := by
  refine ⟨centers_independent F,leaves_independent F,center_leaf_disjoint F,?_⟩
  intro x hx
  obtain ⟨hsel,hn⟩ := (Forest.mem_leaves F).1 hx
  have hm : F.parent x ∈ centers F :=
    (mem_centers F _).2 ⟨F.parent_mem _ hsel,F.parent_fix _ hsel⟩
  refine ⟨F.parent x,⟨hm,F.parent_adj hsel hn⟩,?_⟩
  intro y h
  exact F.leaf_unique_neighbor hsel ((mem_centers F y).1 h.1).1 hn h.2

noncomputable def chosenParent {I L : Finset V} (h : CenterLeafChoice G I L) (x : V) : V := by
  classical
  exact if hx : x∈L then Classical.choose (h.2.2.2 x hx) else x

theorem chosenParent_mem {I L : Finset V} (h : CenterLeafChoice G I L) {x : V} (hx : x∈L) :
    chosenParent h x∈I := by
  classical
  rw [chosenParent,dif_pos hx]
  exact (Classical.choose_spec (h.2.2.2 x hx)).1.1

theorem chosenParent_adj {I L : Finset V} (h : CenterLeafChoice G I L) {x : V} (hx : x∈L) :
    G.Adj x (chosenParent h x) := by
  classical
  rw [chosenParent,dif_pos hx]
  exact (Classical.choose_spec (h.2.2.2 x hx)).1.2

theorem chosenParent_unique {I L : Finset V} (h : CenterLeafChoice G I L) {x y : V}
    (hx : x∈L) (hy : y∈I) (he : G.Adj x y) : chosenParent h x=y := by
  classical
  rw [chosenParent,dif_pos hx]
  exact ((Classical.choose_spec (h.2.2.2 x hx)).2 y ⟨hy,he⟩).symm

noncomputable def choiceForest {I L : Finset V} (h : CenterLeafChoice G I L) : Forest G := by
  classical
  have hd := Finset.disjoint_left.mp h.2.2.1
  refine {
    sel := I∪L
    parent := chosenParent h
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    by_cases hL : x∈L
    · exact Finset.mem_union.mpr (Or.inl (chosenParent_mem h hL))
    · simpa [chosenParent,hL] using hx
  · intro x hx
    by_cases hL : x∈L
    · have hn := hd (chosenParent_mem h hL)
      change chosenParent h (chosenParent h x)=chosenParent h x
      rw [chosenParent,dif_neg hn]
    · have he : chosenParent h x=x := by simp [chosenParent,hL]
      rw [he,he]
  · intro x hx y hy
    rcases Finset.mem_union.mp hx with hxI|hxL <;>
      rcases Finset.mem_union.mp hy with hyI|hyL
    · have hn1 := hd hxI
      have hn2 := hd hyI
      simp [chosenParent,hn1,hn2,h.1 x hxI y hyI]
    · have hn1 := hd hxI
      have hne : y≠x := fun he => hn1 (he ▸ hyL)
      have he : G.Adj x y ↔ chosenParent h y=x :=
        ⟨fun he => chosenParent_unique h hyL hxI (G.symm he),
          fun he => by have H := chosenParent_adj h hyL; rw [he] at H; exact G.symm H⟩
      rw [he]
      have hxP : chosenParent h x=x := by simp [chosenParent,hn1]
      simp [hxP,hne,Ne.symm hne]
    · have hn2 := hd hyI
      have hne : x≠y := fun he => hn2 (he ▸ hxL)
      have he : G.Adj x y ↔ chosenParent h x=y :=
        ⟨chosenParent_unique h hxL hyI,fun he => by have H := chosenParent_adj h hxL; rwa [he] at H⟩
      rw [he]
      have hyP : chosenParent h y=y := by simp [chosenParent,hn2]
      simp [hyP,hne,Ne.symm hne]
    · have hnx : chosenParent h x≠y := fun he => hd (he ▸ chosenParent_mem h hxL) hyL
      have hny : chosenParent h y≠x := fun he => hd (he ▸ chosenParent_mem h hyL) hxL
      simp [h.2.1 x hxL y hyL,hnx,hny]

theorem choiceForest_centers {I L : Finset V} (h : CenterLeafChoice G I L) :
    centers (choiceForest h)=I := by
  classical
  ext x
  rw [mem_centers]
  change (x∈I∪L ∧ chosenParent h x=x) ↔ x∈I
  constructor
  · rintro ⟨hx,hp⟩
    rcases Finset.mem_union.mp hx with hi|hl
    · exact hi
    · exact hp ▸ chosenParent_mem h hl
  · intro hi
    exact ⟨Finset.mem_union.mpr (Or.inl hi),by simp [chosenParent,Finset.disjoint_left.mp h.2.2.1 hi]⟩

theorem choiceForest_leaves {I L : Finset V} (h : CenterLeafChoice G I L) :
    (choiceForest h).leaves=L := by
  classical
  ext x
  rw [Forest.mem_leaves]
  change (x∈I∪L ∧ chosenParent h x≠x) ↔ x∈L
  constructor
  · rintro ⟨hx,hp⟩
    rcases Finset.mem_union.mp hx with hi|hl
    · simp [chosenParent,Finset.disjoint_left.mp h.2.2.1 hi] at hp
    · exact hl
  · intro hl
    refine ⟨Finset.mem_union.mpr (Or.inr hl),?_⟩
    intro he
    exact Finset.disjoint_left.mp h.2.2.1 (he ▸ chosenParent_mem h hl) hl

noncomputable def sigmaChoice (G : Graph V) : ℕ :=
  (Finset.univ.filter (fun p : Finset V × Finset V => CenterLeafChoice G p.1 p.2)).sup
    (fun p => p.1.card+p.2.card)

theorem sigma_factor_profile (G : Graph V) : sigma G=sigmaChoice G := by
  classical
  apply le_antisymm
  · apply Finset.sup_le
    intro F _
    rw [sel_card]
    exact Finset.le_sup (s:=Finset.univ.filter (fun p : Finset V × Finset V => CenterLeafChoice G p.1 p.2))
      (f:=fun p => p.1.card+p.2.card) (b:=(centers F,F.leaves)) (by simp [forest_choice F])
  · apply Finset.sup_le
    intro p hp
    have h := (Finset.mem_filter.mp hp).2
    have H := Finset.le_sup (s:=Finset.univ) (f:=fun F : Forest G => F.sel.card)
      (Finset.mem_univ (choiceForest h))
    change (choiceForest h).sel.card≤sigma G at H
    rw [sel_card,choiceForest_centers,choiceForest_leaves] at H
    exact H

-- In a thin forest, each center has at most one leaf. Nonisolated selected
-- vertices therefore form a disjoint induced matching; the other components
-- are singletons. The weight counts c per center and one per leaf.
noncomputable def matchingCenters (F : Forest G) : Finset V := (centers F).filter F.HasLeaf

theorem matchingCenters_card {F : Forest G} (ht : Thin F) :
    (matchingCenters F).card=F.leaves.card := by
  classical
  apply (Finset.card_bij (s:=F.leaves) (t:=matchingCenters F)
    (fun x _ => F.parent x) ?_ ?_ ?_).symm
  · intro x hx
    obtain ⟨hs,hn⟩ := (Forest.mem_leaves F).1 hx
    exact Finset.mem_filter.mpr ⟨(mem_centers F _).2 ⟨F.parent_mem _ hs,F.parent_fix _ hs⟩,
      x,hs,rfl,Ne.symm hn⟩
  · intro x hx y hy he
    have hxc : x∈childSet F (F.parent x) := (mem_childSet F _ _).2 ⟨hx,rfl⟩
    have hyc : y∈childSet F (F.parent x) := (mem_childSet F _ _).2 ⟨hy,he.symm⟩
    exact Finset.card_le_one.mp (ht _) x hxc y hyc
  · intro y hy
    obtain ⟨_,x,hx,hp,hn⟩ := Finset.mem_filter.mp hy
    exact ⟨x,(Forest.mem_leaves F).2 ⟨hx,by rw [hp]; exact Ne.symm hn⟩,hp⟩

theorem thin_weight_matching_singles {F : Forest G} (ht : Thin F) (c : ℕ) :
    weight c F=(c+1)*F.leaves.card+c*(isolated F).card := by
  classical
  have he : (centers F).card=(matchingCenters F).card+(isolated F).card := by
    rw [matchingCenters,isolated]
    exact (Finset.card_filter_add_card_filter_not F.HasLeaf).symm
  rw [weight,he,matchingCenters_card ht]
  ring

end EOP

#print axioms EOP.forest_choice
#print axioms EOP.chosenParent_mem
#print axioms EOP.chosenParent_adj
#print axioms EOP.chosenParent_unique
#print axioms EOP.choiceForest_centers
#print axioms EOP.choiceForest_leaves
#print axioms EOP.sigma_factor_profile
#print axioms EOP.matchingCenters_card
#print axioms EOP.thin_weight_matching_singles
