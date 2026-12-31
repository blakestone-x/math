import EOP.Forest

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
namespace Forest
variable {V U : Type*} [Fintype V] {G : Graph V} {H : Graph U}

noncomputable def pulledParent (F : Forest H) (e : V ↪ U) (x : V) : V := by
  classical
  exact if h : ∃ y, e y = F.parent (e x) then Classical.choose h else x

theorem pulled_eq {F : Forest H} {e : V ↪ U} {x y : V}
    (h : F.parent (e x) = e y) : F.pulledParent e x = y := by
  classical
  have he : ∃ z, e z=F.parent (e x) := ⟨y,h.symm⟩
  rw [pulledParent,dif_pos he]
  exact e.injective ((Classical.choose_spec he).trans h)

theorem pulled_ne_iff {F : Forest H} {e : V ↪ U} {x y : V} (hne : x≠y) :
    F.pulledParent e x=y ↔ F.parent (e x)=e y := by
  constructor
  · intro h
    unfold pulledParent at h
    split at h
    · rename_i hex
      rw [← h]
      exact (Classical.choose_spec hex).symm
    · exact (hne h).elim
  · exact F.pulled_eq

noncomputable def pullback (F : Forest H) (e : V ↪ U)
    (he : ∀ x y, H.Adj (e x) (e y) ↔ G.Adj x y) : Forest G := by
  classical
  refine {
    sel := Finset.univ.filter fun x => e x∈F.sel
    parent := F.pulledParent e
    parent_mem := ?_
    parent_fix := ?_
    edge_iff := ?_ }
  · intro x hx
    have hx' := (Finset.mem_filter.mp hx).2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    unfold pulledParent
    split
    · rename_i h
      rw [Classical.choose_spec h]
      exact F.parent_mem _ hx'
    · exact hx'
  · intro x hx
    have hx' := (Finset.mem_filter.mp hx).2
    unfold pulledParent
    split
    · rename_i h
      let y := Classical.choose h
      have hy : e y=F.parent (e x) := Classical.choose_spec h
      change (if h' : ∃ z, e z=F.parent (e y) then Classical.choose h' else y)=y
      have H : F.parent (e y)=e y := by
        rw [hy,F.parent_fix _ hx']
      exact F.pulled_eq H
    · rfl
  · intro x hx y hy
    have hx' := (Finset.mem_filter.mp hx).2
    have hy' := (Finset.mem_filter.mp hy).2
    rw [← he x y,F.edge_iff _ hx' _ hy']
    constructor
    · rintro (⟨hn,hp⟩ | ⟨hn,hp⟩)
      · exact Or.inl ⟨fun h => hn (congrArg e h),F.pulled_eq hp⟩
      · exact Or.inr ⟨fun h => hn (congrArg e h),F.pulled_eq hp⟩
    · rintro (⟨hn,hp⟩ | ⟨hn,hp⟩)
      · exact Or.inl ⟨fun h => hn (e.injective h),(F.pulled_ne_iff hn).1 hp⟩
      · exact Or.inr ⟨fun h => hn (e.injective h),(F.pulled_ne_iff hn).1 hp⟩

theorem pullback_mem (F : Forest H) (e : V ↪ U)
    (he : ∀ x y, H.Adj (e x) (e y) ↔ G.Adj x y) (x : V) :
    x ∈ (F.pullback e he).sel ↔ e x∈F.sel := by
  classical
  simp [pullback]

theorem pullback_parent (F : Forest H) (e : V ↪ U)
    (he : ∀ x y, H.Adj (e x) (e y) ↔ G.Adj x y) (x : V) :
    (F.pullback e he).parent x = F.pulledParent e x := rfl

theorem pullback_leaf_iff (F : Forest H) (e : V ↪ U)
    (he : ∀ x y, H.Adj (e x) (e y) ↔ G.Adj x y) (x : V) :
    x∈(F.pullback e he).leaves ↔
      e x∈F.sel ∧ ∃ y, x≠y ∧ F.parent (e x)=e y := by
  rw [mem_leaves,pullback_mem,pullback_parent]
  constructor
  · rintro ⟨hx,hn⟩
    refine ⟨hx,F.pulledParent e x,Ne.symm hn,?_⟩
    exact (F.pulled_ne_iff (Ne.symm hn)).1 rfl
  · rintro ⟨hx,y,hn,hy⟩
    exact ⟨hx,by rw [F.pulled_eq hy]; exact Ne.symm hn⟩

end Forest
variable {V W : Type*} [Fintype V] [Fintype W]
variable {G : Graph V} {H : Graph W} {r : W}

def copyEmbedding (v : V) : W ↪ V×W where
  toFun h := (v,h)
  inj' := fun _ _ he => congrArg Prod.snd he

def rootEmbedding (r : W) : V ↪ V×W where
  toFun v := (v,r)
  inj' := fun _ _ he => congrArg Prod.fst he

theorem copy_adj (v : V) (x y : W) :
    (rootedProduct G H r).Adj (copyEmbedding v x) (copyEmbedding v y) ↔ H.Adj x y := by
  simp [rootedProduct,copyEmbedding,G.loopless]

theorem root_adj (x y : V) :
    (rootedProduct G H r).Adj (rootEmbedding r x) (rootEmbedding r y) ↔ G.Adj x y := by
  simp [rootedProduct,rootEmbedding,H.loopless]

noncomputable def copyForest (F : Forest (rootedProduct G H r)) (v : V) : Forest H :=
  F.pullback (copyEmbedding v) (copy_adj v)

noncomputable def baseForest (F : Forest (rootedProduct G H r)) : Forest G :=
  F.pullback (rootEmbedding r) root_adj

theorem copy_mem (F : Forest (rootedProduct G H r)) (v : V) (h : W) :
    h ∈ (copyForest F v).sel ↔ (v,h)∈F.sel := F.pullback_mem _ _ _

theorem base_mem (F : Forest (rootedProduct G H r)) (v : V) :
    v ∈ (baseForest F).sel ↔ (v,r)∈F.sel := F.pullback_mem _ _ _

theorem copy_leaf (F : Forest (rootedProduct G H r)) (v : V) (h : W) :
    h ∈ (copyForest F v).leaves ↔ (v,h)∈F.sel ∧
      ∃ k : W, h≠k ∧ F.parent (v,h)=(v,k) :=
  F.pullback_leaf_iff _ _ _

theorem base_leaf (F : Forest (rootedProduct G H r)) (v : V) :
    v ∈ (baseForest F).leaves ↔ (v,r)∈F.sel ∧
      ∃ w : V, v≠w ∧ F.parent (v,r)=(w,r) :=
  F.pullback_leaf_iff _ _ _

theorem cross_parent_root (F : Forest (rootedProduct G H r)) {v w : V} {h k : W}
    (hs : (v,h)∈F.sel) (hp : F.parent (v,h)=(w,k)) (hne : v≠w) : h=r ∧ k=r := by
  have hne' : F.parent (v,h) ≠ (v,h) := by
    rw [hp]; intro h; exact hne (congrArg Prod.fst h).symm
  have he := F.parent_adj hs hne'
  rw [hp] at he
  rcases he with ⟨h,_⟩ | ⟨h,k,_⟩
  · exact (hne h).elim
  · exact ⟨h,k⟩

theorem weight_decomp (F : Forest (rootedProduct G H r)) (v : V) (h : W) :
    F.leafWeight (v,h) = (copyForest F v).leafWeight h +
      if h=r then (baseForest F).leafWeight v else 0 := by
  classical
  simp only [Forest.leafWeight]
  by_cases hsel : (v,h)∈F.sel
  · by_cases hpar : F.parent (v,h)=(v,h)
    · have hcopy : ¬((copyForest F v).parent h ≠ h) := by
        rw [copyForest,Forest.pullback_parent,F.pulled_eq (show F.parent ((copyEmbedding v) h)=(copyEmbedding v) h from hpar)]
        simp
      by_cases hr : h=r
      · subst h
        have hb : (baseForest F).parent v=v := by
          rw [baseForest,Forest.pullback_parent,F.pulled_eq (show F.parent ((rootEmbedding r) v)=(rootEmbedding r) v from hpar)]
        simp [hpar,hcopy,hb]
      · simp [hpar,hcopy,hr]
    · rcases hp : F.parent (v,h) with ⟨w,k⟩
      by_cases hv : w=v
      · subst w
        have hk : h≠k := fun he => hpar (by rw [hp,he])
        have hc : h∈(copyForest F v).leaves := (copy_leaf F v h).2 ⟨hsel,k,hk,hp⟩
        rw [Forest.mem_leaves] at hc
        by_cases hr : h=r
        · subst h
          have hnb : ¬v∈(baseForest F).leaves := by
            intro H
            obtain ⟨_,w,hw,he⟩ := (base_leaf F v).1 H
            rw [hp] at he
            exact hw (congrArg Prod.fst he)
          rw [Forest.mem_leaves] at hnb
          simp [hsel,Ne.symm hk,hc.1,hc.2,hnb]
        · simp [hsel,Ne.symm hk,hc.1,hc.2,hr]
      · have ⟨hr,hkr⟩ := cross_parent_root F hsel hp (Ne.symm hv)
        subst h; subst k
        have hb : v∈(baseForest F).leaves := (base_leaf F v).2 ⟨hsel,w,Ne.symm hv,hp⟩
        rw [Forest.mem_leaves] at hb
        have hnc : ¬r∈(copyForest F v).leaves := by
          intro H
          obtain ⟨_,k,_,he⟩ := (copy_leaf F v r).1 H
          rw [hp] at he
          exact hv (congrArg Prod.fst he)
        rw [Forest.mem_leaves] at hnc
        simp [hsel,hv,hb.1,hb.2,hnc]
  · have hc : h∉(copyForest F v).sel := fun hh => hsel ((copy_mem F v h).1 hh)
    by_cases he : h=r
    · subst h
      have hb : v∉(baseForest F).sel := fun hh => hsel ((base_mem F v).1 hh)
      simp [hsel,hc,hb]
    · simp [hsel,hc,he]

theorem score_decomp (F : Forest (rootedProduct G H r)) :
    F.score = ∑ v : V, ((copyForest F v).score+(baseForest F).leafWeight v) := by
  classical
  rw [Forest.score_sum F,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro v _
  simp_rw [weight_decomp F,Finset.sum_add_distrib]
  rw [← Forest.score_sum,Finset.sum_ite_eq']
  simp

end EOP

#print axioms EOP.Forest.pulled_eq
#print axioms EOP.Forest.pulled_ne_iff
#print axioms EOP.Forest.pullback_mem
#print axioms EOP.Forest.pullback_parent
#print axioms EOP.Forest.pullback_leaf_iff
#print axioms EOP.copy_adj
#print axioms EOP.root_adj
#print axioms EOP.copy_mem
#print axioms EOP.base_mem
#print axioms EOP.copy_leaf
#print axioms EOP.base_leaf
#print axioms EOP.cross_parent_root
#print axioms EOP.weight_decomp
#print axioms EOP.score_decomp
