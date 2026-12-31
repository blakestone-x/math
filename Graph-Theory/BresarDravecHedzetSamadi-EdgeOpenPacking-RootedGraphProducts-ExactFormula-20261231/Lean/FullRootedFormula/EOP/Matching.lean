import EOP.BaseProfiles

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {G : Graph V}

def InducedMatching (M : Forest G) : Prop := Thin M ∧ isolated M=∅

def MatchingChoice (G : Graph V) (M : Forest G) (S : Finset V) : Prop :=
  InducedMatching M ∧ independent G S ∧ Disjoint M.sel S ∧
    ∀ x∈M.sel, ∀ y∈S, ¬G.Adj x y

noncomputable def nonisolated (F : Forest G) : Forest G := by
  classical
  exact F.restrict (Finset.univ\isolated F)

theorem nonisolated_sel (F : Forest G) : (nonisolated F).sel=F.sel\isolated F := by
  classical
  ext x
  simp [nonisolated,Forest.restrict,Finset.mem_sdiff]

theorem leaf_not_isolated (F : Forest G) {x : V} (hx : x∈F.leaves) : x∉isolated F := by
  intro h
  exact ((Forest.mem_leaves F).1 hx).2 ((mem_isolated F x).1 h).2.1

theorem parent_not_isolated (F : Forest G) {x : V} (hx : x∈F.sel) (hn : x∉isolated F) :
    F.parent x∉isolated F := by
  by_cases he : F.parent x=x
  · rwa [he]
  · intro h
    exact ((mem_isolated F _).1 h).2.2 ⟨x,hx,rfl,Ne.symm he⟩

theorem nonisolated_parent (F : Forest G) {x : V} (hx : x∈(nonisolated F).sel) :
    (nonisolated F).parent x=F.parent x := by
  classical
  rw [nonisolated_sel,Finset.mem_sdiff] at hx
  have hp := parent_not_isolated F hx.1 hx.2
  simp [nonisolated,Forest.restrict,hp]

theorem nonisolated_leaves (F : Forest G) : (nonisolated F).leaves=F.leaves := by
  classical
  ext x
  constructor
  · intro h
    obtain ⟨hx,hp⟩ := (Forest.mem_leaves _).1 h
    rw [nonisolated_parent F hx] at hp
    rw [nonisolated_sel,Finset.mem_sdiff] at hx
    exact (Forest.mem_leaves F).2 ⟨hx.1,hp⟩
  · intro h
    obtain ⟨hx,hp⟩ := (Forest.mem_leaves F).1 h
    have hx' : x∈(nonisolated F).sel := by
      rw [nonisolated_sel,Finset.mem_sdiff]
      exact ⟨hx,leaf_not_isolated F h⟩
    exact (Forest.mem_leaves _).2 ⟨hx',by rwa [nonisolated_parent F hx']⟩

theorem nonisolated_childSet (F : Forest G) (x : V) :
    childSet (nonisolated F) x=childSet F x := by
  ext y
  rw [mem_childSet,mem_childSet]
  constructor
  · rintro ⟨hl,hp⟩
    rw [nonisolated_parent F ((Forest.mem_leaves _).1 hl).1] at hp
    exact ⟨(nonisolated_leaves F) ▸ hl,hp⟩
  · rintro ⟨hl,hp⟩
    have h : y∈(nonisolated F).leaves := (nonisolated_leaves F).symm ▸ hl
    exact ⟨h,by rwa [nonisolated_parent F ((Forest.mem_leaves _).1 h).1]⟩

theorem nonisolated_matching {F : Forest G} (ht : Thin F) : InducedMatching (nonisolated F) := by
  refine ⟨fun v => by rw [nonisolated_childSet]; exact ht v,?_⟩
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨hsel,hfix,hno⟩ := (mem_isolated (nonisolated F) x).1 hx
  have hf := nonisolated_parent F hsel
  have hsel' := hsel
  rw [nonisolated_sel,Finset.mem_sdiff] at hsel'
  have hhas : F.HasLeaf x := by
    by_contra hn
    exact hsel'.2 ((mem_isolated F x).2 ⟨hsel'.1,hf.symm.trans hfix,hn⟩)
  obtain ⟨y,hy,hp,hne⟩ := hhas
  have hly : y∈F.leaves := (Forest.mem_leaves F).2 ⟨hy,by rw [hp]; exact Ne.symm hne⟩
  have hly' : y∈(nonisolated F).leaves := (nonisolated_leaves F).symm ▸ hly
  have hy' := ((Forest.mem_leaves _).1 hly').1
  exact hno ⟨y,hy',(nonisolated_parent F hy').trans hp,hne⟩

theorem thin_matching_choice {F : Forest G} (ht : Thin F) :
    MatchingChoice G (nonisolated F) (isolated F) := by
  refine ⟨nonisolated_matching ht,?_,?_,?_⟩
  · intro x hx y hy
    obtain ⟨hx,hxf,hxn⟩ := (mem_isolated F x).1 hx
    exact F.singleton_no_neighbor hx ((mem_isolated F y).1 hy).1 hxf hxn
  · rw [nonisolated_sel]
    exact Finset.disjoint_left.mpr (fun x hx hy => (Finset.mem_sdiff.mp hx).2 hy)
  · intro x hx y hy he
    rw [nonisolated_sel,Finset.mem_sdiff] at hx
    obtain ⟨hy,hyf,hyn⟩ := (mem_isolated F y).1 hy
    exact F.singleton_no_neighbor hy hx.1 hyf hyn (G.symm he)

noncomputable def matchingMerge {M : Forest G} {S : Finset V} (h : MatchingChoice G M S) : Forest G := by
  classical
  have hd := Finset.disjoint_left.mp h.2.2.1
  refine {
    sel := M.sel∪S
    parent := fun x => if x∈M.sel then M.parent x else x
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    by_cases hM : x∈M.sel
    · exact Finset.mem_union.mpr (Or.inl (by simpa [hM] using M.parent_mem x hM))
    · simpa [hM] using hx
  · intro x hx
    by_cases hM : x∈M.sel
    · simp [hM,M.parent_mem x hM,M.parent_fix x hM]
    · simp [hM]
  · intro x hx y hy
    by_cases hxM : x∈M.sel <;> by_cases hyM : y∈M.sel
    · simpa [hxM,hyM] using M.edge_iff x hxM y hyM
    · have hyS := (Finset.mem_union.mp hy).resolve_left hyM
      have hp : M.parent x≠y := fun he => hyM (he ▸ M.parent_mem x hxM)
      simp [hxM,hyM,hp,h.2.2.2 x hxM y hyS]
    · have hxS := (Finset.mem_union.mp hx).resolve_left hxM
      have hp : M.parent y≠x := fun he => hxM (he ▸ M.parent_mem y hyM)
      have hn : ¬G.Adj x y := fun he => h.2.2.2 y hyM x hxS (G.symm he)
      simp [hxM,hyM,hp,hn]
    · have hxy := h.2.1 x ((Finset.mem_union.mp hx).resolve_left hxM) y ((Finset.mem_union.mp hy).resolve_left hyM)
      simp [hxM,hyM,hxy]

theorem matchingMerge_leaves {M : Forest G} {S : Finset V} (h : MatchingChoice G M S) :
    (matchingMerge h).leaves=M.leaves := by
  classical
  ext x
  simp only [Forest.mem_leaves,matchingMerge]
  by_cases hx : x∈M.sel <;> simp [hx]

theorem matchingMerge_childSet {M : Forest G} {S : Finset V} (h : MatchingChoice G M S) (v : V) :
    childSet (matchingMerge h) v=childSet M v := by
  ext x
  rw [mem_childSet,mem_childSet,matchingMerge_leaves]
  constructor
  · rintro ⟨hx,hp⟩
    have hm := ((Forest.mem_leaves M).1 hx).1
    exact ⟨hx,by simpa [matchingMerge,hm] using hp⟩
  · rintro ⟨hx,hp⟩
    have hm := ((Forest.mem_leaves M).1 hx).1
    exact ⟨hx,by simpa [matchingMerge,hm] using hp⟩

theorem matchingMerge_thin {M : Forest G} {S : Finset V} (h : MatchingChoice G M S) :
    Thin (matchingMerge h) := fun v => by rw [matchingMerge_childSet]; exact h.1.1 v

theorem matchingMerge_iso {M : Forest G} {S : Finset V} (h : MatchingChoice G M S) :
    isolated (matchingMerge h)=S := by
  classical
  ext x
  rw [mem_isolated]
  constructor
  · rintro ⟨hx,hp,hn⟩
    by_cases hm : x∈M.sel
    · have hp' : M.parent x=x := by simpa [matchingMerge,hm] using hp
      have hNo : ¬M.HasLeaf x := by
        rintro ⟨y,hy,he,hne⟩
        exact hn ⟨y,by simp [matchingMerge,hy],by simp [matchingMerge,hy,he],hne⟩
      have hi := (mem_isolated M x).2 ⟨hm,hp',hNo⟩
      rw [h.1.2] at hi
      exact (Finset.notMem_empty _ hi).elim
    · exact (Finset.mem_union.mp hx).resolve_left hm
  · intro hx
    have hm : x∉M.sel := fun he => Finset.disjoint_left.mp h.2.2.1 he hx
    refine ⟨by simp [matchingMerge,hx],by simp [matchingMerge,hm],?_⟩
    rintro ⟨y,hy,hp,hne⟩
    by_cases hyM : y∈M.sel
    · have he : M.parent y=x := by simpa [matchingMerge,hyM] using hp
      exact hm (he ▸ M.parent_mem y hyM)
    · simp [matchingMerge,hyM,hne] at hp

noncomputable def matchingChoiceMax (G : Graph V) (c : ℕ) : ℕ :=
  (Finset.univ.filter (fun p : Forest G × Finset V => MatchingChoice G p.1 p.2)).sup
    (fun p => (c+1)*p.1.score+c*p.2.card)

theorem Wc_factor_profile (G : Graph V) (c : ℕ) : Wc G c=matchingChoiceMax G c := by
  classical
  apply le_antisymm
  · obtain ⟨F,hF,he⟩ := Wc_attained G c
    rw [← he,thin_weight_matching_singles hF]
    have hh := thin_matching_choice hF
    have H := Finset.le_sup
      (s:=Finset.univ.filter (fun p : Forest G × Finset V => MatchingChoice G p.1 p.2))
      (f:=fun p => (c+1)*p.1.score+c*p.2.card)
      (b:=(nonisolated F,isolated F)) (by simp [hh])
    change (c+1)*(nonisolated F).score+c*(isolated F).card≤matchingChoiceMax G c at H
    simpa [Forest.score,nonisolated_leaves] using H
  · apply Finset.sup_le
    intro p hp
    have h := (Finset.mem_filter.mp hp).2
    have H := Wc_bound (matchingMerge h) (matchingMerge_thin h) c
    rw [thin_weight_matching_singles (matchingMerge_thin h),matchingMerge_leaves,matchingMerge_iso] at H
    exact H

end EOP

#print axioms EOP.nonisolated_sel
#print axioms EOP.leaf_not_isolated
#print axioms EOP.parent_not_isolated
#print axioms EOP.nonisolated_parent
#print axioms EOP.nonisolated_leaves
#print axioms EOP.nonisolated_childSet
#print axioms EOP.nonisolated_matching
#print axioms EOP.thin_matching_choice
#print axioms EOP.matchingMerge_leaves
#print axioms EOP.matchingMerge_childSet
#print axioms EOP.matchingMerge_thin
#print axioms EOP.matchingMerge_iso
#print axioms EOP.Wc_factor_profile
