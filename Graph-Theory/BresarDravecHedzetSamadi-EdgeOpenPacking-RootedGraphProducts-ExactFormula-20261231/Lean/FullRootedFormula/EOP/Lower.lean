import EOP.Upper

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V W : Type*} [Fintype V] [Fintype W]
variable {G : Graph V} {H : Graph W} {r : W}

theorem hasLeaf_center (F : Forest G) {v : V} (h : F.HasLeaf v) :
    v∈F.sel ∧ F.parent v=v := by
  obtain ⟨w,hw,he,_⟩ := h
  have hm := F.parent_mem w hw
  have hf := F.parent_fix w hw
  rw [he] at hm hf
  exact ⟨hm,hf⟩

structure LocalCompatible (F : Forest G) (L : V → Forest H) (r : W) : Prop where
  absent : ∀ v, v∉F.sel → AvoidRoot r (L v)
  leaf : ∀ v, v∈F.leaves → Centered r (L v) ∧ ∀ x∈(L v).sel, ¬H.Adj r x
  center : ∀ v, F.HasLeaf v → Centered r (L v)

noncomputable def productParent (F : Forest G) (L : V → Forest H) (r : W)
    (x : V×W) : V×W := by
  classical
  exact if x.2=r ∧ x.1∈F.leaves then (F.parent x.1,r) else (x.1,(L x.1).parent x.2)

theorem product_same_parent_iff {F : Forest G} {L : V → Forest H} {v : V} {a b : W}
    (hc : LocalCompatible F L r) (hne : a≠b) :
    productParent F L r (v,a)=(v,b) ↔ (L v).parent a=b := by
  classical
  unfold productParent
  by_cases h : a=r ∧ v∈F.leaves
  · obtain ⟨rfl,hl⟩ := h
    have hf := (Forest.mem_leaves F).1 hl
    have hh := (hc.leaf v hl).1.2
    simp [hl,hf.2,hh,hne]
  · simp [h]

theorem product_cross_parent_iff {F : Forest G} {L : V → Forest H} {v w : V} {a b : W}
    (hne : v≠w) :
    productParent F L r (v,a)=(w,b) ↔ a=r ∧ v∈F.leaves ∧ F.parent v=w ∧ b=r := by
  classical
  unfold productParent
  by_cases h : a=r ∧ v∈F.leaves
  · simp [h,eq_comm]
  · simp [h,hne]
    tauto

theorem local_root_forces_base {F : Forest G} {L : V → Forest H} {v : V}
    (hc : LocalCompatible F L r) (h : r∈(L v).sel) : v∈F.sel := by
  by_contra hn
  exact hc.absent v hn h

noncomputable def productForest (F : Forest G) (L : V → Forest H) (r : W)
    (hc : LocalCompatible F L r) : Forest (rootedProduct G H r) := by
  classical
  refine {
    sel := Finset.univ.filter fun x => x.2∈(L x.1).sel
    parent := productParent F L r
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · rintro ⟨v,a⟩ h
    have ha := (Finset.mem_filter.mp h).2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    by_cases hh : a=r ∧ v∈F.leaves
    · have hleaf := (Forest.mem_leaves F).1 hh.2
      have hcenter : F.HasLeaf (F.parent v) := ⟨v,hleaf.1,rfl,Ne.symm hleaf.2⟩
      simpa [productParent,hh] using (hc.center _ hcenter).1
    · simpa [productParent,hh] using (L v).parent_mem a ha
  · rintro ⟨v,a⟩ h
    have ha := (Finset.mem_filter.mp h).2
    by_cases hh : a=r ∧ v∈F.leaves
    · have hleaf := (Forest.mem_leaves F).1 hh.2
      have hcenter : F.HasLeaf (F.parent v) := ⟨v,hleaf.1,rfl,Ne.symm hleaf.2⟩
      have hfix := (hc.center _ hcenter).2
      have hnot : F.parent v∉F.leaves := by
        rw [Forest.mem_leaves]
        simp [F.parent_fix v hleaf.1]
      simp [productParent,hh,hfix,hnot]
    · have hn : ¬((L v).parent a=r ∧ v∈F.leaves) := by
        rintro ⟨hp,hv⟩
        by_cases he : a=r
        · exact hh ⟨he,hv⟩
        · have hadj := (L v).parent_adj ha (by rw [hp]; exact Ne.symm he)
          rw [hp] at hadj
          exact (hc.leaf v hv).2 a ha (H.symm hadj)
      simp [productParent,hh,hn,(L v).parent_fix a ha]
  · rintro ⟨v,a⟩ hx ⟨w,b⟩ hy
    have ha := (Finset.mem_filter.mp hx).2
    have hb := (Finset.mem_filter.mp hy).2
    by_cases hv : v=w
    · subst w
      change (v=v ∧ H.Adj a b) ∨ (a=r ∧ b=r ∧ G.Adj v v) ↔ _
      simp only [G.loopless,and_false,or_false,true_and]
      by_cases he : a=b
      · subst b
        simp [H.loopless]
      · rw [(L v).edge_iff_parent ha hb he]
        have h1 := product_same_parent_iff (v:=v) hc he
        have h2 := product_same_parent_iff (v:=v) hc (Ne.symm he)
        have hne : (v,a)≠(v,b) := fun h => he (congrArg Prod.snd h)
        simp [h1,h2,hne,Ne.symm hne]
    · change (v=w ∧ H.Adj a b) ∨ (a=r ∧ b=r ∧ G.Adj v w) ↔ _
      simp only [hv,false_and,false_or]
      have h1 := product_cross_parent_iff (F:=F) (L:=L) (r:=r) (a:=a) (b:=b) hv
      have h2 := product_cross_parent_iff (F:=F) (L:=L) (r:=r) (a:=b) (b:=a) (Ne.symm hv)
      have hne : (v,a)≠(w,b) := fun h => hv (congrArg Prod.fst h)
      simp only [h1,h2]
      constructor
      · rintro ⟨rfl,rfl,he⟩
        have hxB := local_root_forces_base hc ha
        have hyB := local_root_forces_base hc hb
        rcases (F.edge_iff_parent hxB hyB hv).1 he with h | h
        · exact Or.inl ⟨hne,rfl,(Forest.mem_leaves F).2 ⟨hxB,by rw [h]; exact Ne.symm hv⟩,h,rfl⟩
        · exact Or.inr ⟨Ne.symm hne,rfl,(Forest.mem_leaves F).2 ⟨hyB,by rw [h]; exact hv⟩,h,rfl⟩
      · rintro (⟨_,rfl,hl,hp,rfl⟩ | ⟨_,rfl,hl,hp,rfl⟩)
        · exact ⟨rfl,rfl,(F.edge_iff_parent (local_root_forces_base hc ha) (local_root_forces_base hc hb) hv).2 (Or.inl hp)⟩
        · exact ⟨rfl,rfl,(F.edge_iff_parent (local_root_forces_base hc ha) (local_root_forces_base hc hb) hv).2 (Or.inr hp)⟩

theorem productForest_weight {F : Forest G} {L : V → Forest H} (hc : LocalCompatible F L r)
    (v : V) (a : W) :
    (productForest F L r hc).leafWeight (v,a) = (L v).leafWeight a +
      if a=r then F.leafWeight v else 0 := by
  classical
  simp only [Forest.leafWeight,productForest,Finset.mem_filter,Finset.mem_univ,true_and]
  by_cases h : a=r ∧ v∈F.leaves
  · obtain ⟨rfl,hl⟩ := h
    have hh := (hc.leaf v hl).1
    have he := (Forest.mem_leaves F).1 hl
    simp [productParent,hl,hh.1,hh.2,he.1,he.2]
  · by_cases he : a=r
    · subst a
      have hf : ¬(v∈F.sel ∧ F.parent v≠v) := by
        intro H
        exact h ⟨rfl,(Forest.mem_leaves F).2 H⟩
      have hnot : v∉F.leaves := fun hv => h ⟨rfl,hv⟩
      simp [productParent,hnot,hf]
    · simp [productParent,he]

theorem productForest_score {F : Forest G} {L : V → Forest H} (hc : LocalCompatible F L r) :
    (productForest F L r hc).score = ∑ v : V, ((L v).score+F.leafWeight v) := by
  classical
  rw [Forest.score_sum,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro v _
  simp_rw [productForest_weight hc,Finset.sum_add_distrib]
  rw [← Forest.score_sum,Finset.sum_ite_eq']
  simp

theorem product_realizes (F : Forest G) {A B C D : ℕ}
    (hA : Best (AvoidRoot (H:=H) r) A)
    (hB : Best (AvoidClosed (H:=H) r) B)
    (hC : Best (fun _ : Forest H => True) C)
    (hD : Best (Centered (H:=H) r) D) :
    ∃ P : Forest (rootedProduct G H r), P.score = profile A B C D F := by
  classical
  obtain ⟨FA,hFA,hAs⟩ := hA.1
  obtain ⟨FB,hFB,hBs⟩ := hB.1
  obtain ⟨FC,_,hCs⟩ := hC.1
  obtain ⟨FD,hFD,hDs⟩ := hD.1
  let FB' := FB.adjoinIsolated r hFB.1 hFB.2
  have hB's : FB'.score=B := (Forest.adjoin_score FB r hFB.1 hFB.2).trans hBs
  have hB'c : Centered r FB' := by simp [Centered,FB',Forest.adjoinIsolated]
  have hB'n : ∀ x∈FB'.sel, ¬H.Adj r x := by
    intro x hx
    change x∈insert r FB.sel at hx
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact H.loopless _
    · exact hFB.2 x hx
  let L (v : V) := if v∉F.sel then FA else if F.parent v≠v then FB' else if F.HasLeaf v then FD else FC
  have hc : LocalCompatible F L r := {
    absent := fun v h => by simp [L,h,hFA]
    leaf := fun v h => by
      have h' := (Forest.mem_leaves F).1 h
      simpa [L,h'.1,h'.2] using And.intro hB'c hB'n
    center := fun v h => by
      have h' := hasLeaf_center F h
      simpa [L,h'.1,h'.2,h] using hFD }
  refine ⟨productForest F L r hc,?_⟩
  rw [productForest_score hc,profile]
  apply Finset.sum_congr rfl
  intro v _
  simp only [L,roleScore,Forest.leafWeight]
  by_cases h : v∈F.sel
  · by_cases hp : F.parent v≠v
    · simp [h,hp,hB's]
    · by_cases ht : F.HasLeaf v <;> simp [h,hp,ht,hDs,hCs]
  · simp [h,hAs]

end EOP

#print axioms EOP.hasLeaf_center
#print axioms EOP.product_same_parent_iff
#print axioms EOP.product_cross_parent_iff
#print axioms EOP.local_root_forces_base
#print axioms EOP.productForest_weight
#print axioms EOP.productForest_score
#print axioms EOP.product_realizes
