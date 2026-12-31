import EOP.Formula

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {W : Type*} [Fintype W] {H : Graph W} {r : W}

def RootChoices (r : W) (S : Finset W) (E : Forest H) : Prop :=
  independent H S ∧ (∀ y∈S, H.Adj r y) ∧
  ∀ x∈E.sel, x≠r ∧ ¬H.Adj r x ∧ ∀ y∈S, x≠y ∧ ¬H.Adj y x

theorem rootChoice_disjoint {S : Finset W} {E : Forest H} (hc : RootChoices r S E) :
    Disjoint (insert r S) E.sel := by
  classical
  rw [Finset.disjoint_left]
  intro x hx he
  have H := hc.2.2 x he
  rcases Finset.mem_insert.mp hx with h|h
  · exact H.1 h
  · exact (H.2.2 x h).1 rfl

theorem rootChoice_root_not {S : Finset W} {E : Forest H} (hc : RootChoices r S E) :
    r∉S := fun hr => H.loopless r (hc.2.1 r hr)

noncomputable def rootMerge {S : Finset W} {E : Forest H} (hc : RootChoices r S E) : Forest H := by
  classical
  let T := insert r S
  have hdis := rootChoice_disjoint hc
  have hr := rootChoice_root_not hc
  refine {
    sel := T ∪ E.sel
    parent := fun x => if x∈T then r else E.parent x
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    by_cases ht : x∈T
    · simp [ht,T]
    · have he : x∈E.sel := (Finset.mem_union.mp hx).resolve_left ht
      exact Finset.mem_union.mpr (Or.inr (by simp [ht,E.parent_mem x he]))
  · intro x hx
    by_cases ht : x∈T
    · simp [ht,T]
    · have he : x∈E.sel := (Finset.mem_union.mp hx).resolve_left ht
      have hh : E.parent x∉T := fun h => Finset.disjoint_left.mp hdis h (E.parent_mem x he)
      simp [ht,hh,E.parent_fix x he]
  · intro x hx y hy
    by_cases hxt : x∈T <;> by_cases hyt : y∈T
    · simp only [hxt,hyt,if_pos]
      rcases Finset.mem_insert.mp hxt with hxr|hxS <;>
        rcases Finset.mem_insert.mp hyt with hyr|hyS
      · subst x; subst y; simp [H.loopless]
      · subst x
        have hn : y≠r := fun h => hr (h ▸ hyS)
        simp [hc.2.1 y hyS,hn,Ne.symm hn]
      · subst y
        have hn : x≠r := fun h => hr (h ▸ hxS)
        simp [H.symm (hc.2.1 x hxS),hn,Ne.symm hn]
      · have hnx : x≠r := fun h => hr (h ▸ hxS)
        have hny : y≠r := fun h => hr (h ▸ hyS)
        simp [hc.1 x hxS y hyS,Ne.symm hnx,Ne.symm hny]
    · have hyE := (Finset.mem_union.mp hy).resolve_left hyt
      have hypar : E.parent y∉T := fun h => Finset.disjoint_left.mp hdis h (E.parent_mem y hyE)
      have hyr : r≠y := (hc.2.2 y hyE).1.symm
      have hyx : E.parent y≠x := fun h => hypar (h.symm ▸ hxt)
      have hn : ¬H.Adj x y := by
        rcases Finset.mem_insert.mp hxt with rfl|hxS
        · exact (hc.2.2 y hyE).2.1
        · exact ((hc.2.2 y hyE).2.2 x hxS).2
      simp [hxt,hyt,hyr,hyx,hn]
    · have hxE := (Finset.mem_union.mp hx).resolve_left hxt
      have hxpar : E.parent x∉T := fun h => Finset.disjoint_left.mp hdis h (E.parent_mem x hxE)
      have hxr : r≠x := (hc.2.2 x hxE).1.symm
      have hxy : E.parent x≠y := fun h => hxpar (h.symm ▸ hyt)
      have hn : ¬H.Adj x y := by
        intro he
        rcases Finset.mem_insert.mp hyt with rfl|hyS
        · exact (hc.2.2 x hxE).2.1 (H.symm he)
        · exact ((hc.2.2 x hxE).2.2 y hyS).2 (H.symm he)
      simp [hxt,hyt,hxr,hxy,hn]
    · have hxE := (Finset.mem_union.mp hx).resolve_left hxt
      have hyE := (Finset.mem_union.mp hy).resolve_left hyt
      simpa [hxt,hyt] using E.edge_iff x hxE y hyE

theorem rootMerge_centered {S : Finset W} {E : Forest H} (hc : RootChoices r S E) :
    Centered r (rootMerge hc) := by
  classical
  simp [Centered,rootMerge]

theorem rootMerge_score {S : Finset W} {E : Forest H} (hc : RootChoices r S E) :
    (rootMerge hc).score=S.card+E.score := by
  classical
  have hdis := rootChoice_disjoint hc
  have hr := rootChoice_root_not hc
  have he : (rootMerge hc).leaves = S∪E.leaves := by
    ext x
    simp only [Forest.mem_leaves]
    change (x∈insert r S∪E.sel ∧ (if x∈insert r S then r else E.parent x)≠x) ↔ _
    by_cases ht : x∈insert r S
    · have hxE : x∉E.sel := fun hh => Finset.disjoint_left.mp hdis ht hh
      rcases Finset.mem_insert.mp ht with h|h
      · subst x
        simp [hr,hxE,Forest.mem_leaves]
      · have hn : r≠x := fun hh => hr (hh.symm ▸ h)
        simp [h,ht,hn]
    · have hxS : x∉S := fun hh => ht (Finset.mem_insert_of_mem hh)
      have hxr : x≠r := fun he => ht (he.symm ▸ Finset.mem_insert_self _ _)
      simp [ht,hxS,hxr,Forest.mem_leaves]
  rw [Forest.score,he,Finset.card_union_of_disjoint]
  · rfl
  · apply hdis.mono
    · exact fun _ hx => Finset.mem_insert_of_mem hx
    · exact fun x hx => ((Forest.mem_leaves E).1 hx).1

theorem centered_decomp (F : Forest H) (hF : Centered r F) :
    ∃ S : Finset W, ∃ E : Forest H, RootChoices r S E ∧ F.score=S.card+E.score := by
  classical
  let S := childSet F r
  let T := insert r S
  let E := F.restrict (Finset.univ\T)
  have hS (x : W) (hx : x∈S) : x∈F.leaves ∧ F.parent x=r := (mem_childSet F r x).1 hx
  have hroot : independent H S := by
    intro x hx y hy; exact leaves_independent F x (hS x hx).1 y (hS y hy).1
  have hadj (x : W) (hx : x∈S) : H.Adj r x := by
    obtain ⟨hl,hp⟩ := hS x hx
    obtain ⟨hsel,hn⟩ := (Forest.mem_leaves F).1 hl
    have hh := F.parent_adj hsel hn
    rw [hp] at hh
    exact H.symm hh
  have hfar : ∀ x∈E.sel, x≠r ∧ ¬H.Adj r x ∧ ∀ y∈S, x≠y ∧ ¬H.Adj y x := by
    intro x hx
    obtain ⟨hxF,hxT⟩ := Finset.mem_inter.mp hx
    have hnT := (Finset.mem_sdiff.mp hxT).2
    have hxr : x≠r := fun he => hnT (he ▸ Finset.mem_insert_self _ _)
    have hxS : x∉S := fun he => hnT (Finset.mem_insert_of_mem he)
    refine ⟨hxr,?_,?_⟩
    · intro he
      rcases (F.edge_iff r hF.1 x hxF).1 he with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · exact h1 (hF.2.symm.trans h2)
      · exact hxS ((mem_childSet F r x).2 ⟨(Forest.mem_leaves F).2 ⟨hxF,by rw [h2]; exact hxr.symm⟩,h2⟩)
    · intro y hy
      refine ⟨fun he => hxS (he.symm ▸ hy),?_⟩
      intro he
      obtain ⟨hl,hp⟩ := hS y hy
      obtain ⟨hyF,hn⟩ := (Forest.mem_leaves F).1 hl
      exact hxr ((F.leaf_unique_neighbor hyF hxF hn he).trans hp)
  refine ⟨S,E,⟨hroot,hadj,hfar⟩,?_⟩
  have hleaves : E.leaves=F.leaves\S := by
    ext x
    rw [Forest.mem_leaves,Finset.mem_sdiff,Forest.mem_leaves]
    constructor
    · rintro ⟨hx,hp⟩
      obtain ⟨hxF,hxT⟩ := Finset.mem_inter.mp hx
      have hnT := (Finset.mem_sdiff.mp hxT).2
      have hxS : x∉S := fun h => hnT (Finset.mem_insert_of_mem h)
      have hparen : F.parent x≠x := by
        intro h
        change (if F.parent x∈Finset.univ\T then F.parent x else x)≠x at hp
        simp [h] at hp
      exact ⟨⟨hxF,hparen⟩,hxS⟩
    · rintro ⟨⟨hx,hp⟩,hxS⟩
      have hxr : x≠r := fun he => hp (he ▸ hF.2)
      have hxT : x∉T := fun h => (Finset.mem_insert.mp h).elim hxr hxS
      have hpr : F.parent x≠r := fun he => hxS ((mem_childSet F r x).2 ⟨(Forest.mem_leaves F).2 ⟨hx,hp⟩,he⟩)
      have hpS : F.parent x∉S := by
        intro he
        have hchild := (Forest.mem_leaves F).1 (hS _ he).1
        exact hchild.2 (F.parent_fix x hx)
      have hpT : F.parent x∉T := fun h => (Finset.mem_insert.mp h).elim hpr hpS
      refine ⟨Finset.mem_inter.mpr ⟨hx,by simp [hxT]⟩,?_⟩
      change (if F.parent x∈Finset.univ\T then F.parent x else x)≠x
      simp [hpT,hp]
  have hsub : S⊆F.leaves := fun x hx => (hS x hx).1
  rw [Forest.score,Forest.score,hleaves,Finset.card_sdiff_of_subset hsub]
  have H := Finset.card_le_card hsub
  omega

noncomputable def rootChoiceMax (H : Graph W) (r : W) : ℕ :=
  (Finset.univ.filter (fun p : Finset W × Forest H => RootChoices r p.1 p.2)).sup
    (fun p => p.1.card+p.2.score)

theorem D_factor_formula (H : Graph W) (r : W) : D H r=rootChoiceMax H r := by
  classical
  obtain ⟨F,hF,hk⟩ := (D_best H r).1
  obtain ⟨S,E,hc,he⟩ := centered_decomp F hF
  have hlow : S.card+E.score≤rootChoiceMax H r :=
    Finset.le_sup (s:=Finset.univ.filter (fun p : Finset W × Forest H => RootChoices r p.1 p.2))
      (f:=fun p => p.1.card+p.2.score) (b:=(S,E)) (by simp [hc])
  rw [← he,hk] at hlow
  apply le_antisymm hlow
  apply Finset.sup_le
  intro p hp
  have hh := (Finset.mem_filter.mp hp).2
  have H := (D_best H r).2 (rootMerge hh) (rootMerge_centered hh)
  rwa [rootMerge_score] at H

end EOP

#print axioms EOP.rootChoice_disjoint
#print axioms EOP.rootChoice_root_not
#print axioms EOP.rootMerge_centered
#print axioms EOP.rootMerge_score
#print axioms EOP.centered_decomp
#print axioms EOP.D_factor_formula
